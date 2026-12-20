"""Run whole Flutter test files in parallel jobs, then verify their union."""

import argparse
from collections.abc import Iterator
import hashlib
import json
import os
from pathlib import Path
import subprocess

from flutter_results import INVENTORY, read_inventory, read_results, verify_cases
from merge_flutter_coverage import merge_coverage


def _raise_walk_error(error: OSError) -> None:
    raise error


def _test_paths() -> Iterator[str]:
    """Match Flutter's recursive test/ discovery without following directory links."""
    for root, _, names in os.walk("test", onerror=_raise_walk_error):
        for name in names:
            path = Path(root, name)
            if name.endswith("_test.dart") and path.is_file():
                yield path.as_posix()


def discover_tests() -> list[str]:
    """Reject empty suites and paths Flutter would treat as test selectors."""
    files = list(_test_paths())
    if not files:
        raise ValueError("No Flutter tests found")
    for name in files:
        if "?" in name:
            raise ValueError(f"Ambiguous Flutter test path: {name!r}")
    return files


def select_shard(files: list[str], index: int, count: int) -> list[str]:
    """Spread large suites across runners, using the path to break ties."""
    if not 1 <= index <= count <= len(files):
        raise ValueError("Invalid or empty Flutter test shard")
    ordered = sorted(files, key=lambda name: (-Path(name).stat().st_size, name))
    return ordered[index - 1 :: count]


def run_shard(index: int, count: int) -> None:
    selected = select_shard(discover_tests(), index, count)
    print(f"Running {len(selected)} files in shard {index}/{count}", flush=True)
    output = Path(f"coverage/flutter-coverage-{index}")
    output.mkdir(parents=True, exist_ok=True)
    report = Path(f"coverage/shard-{index}.jsonl")
    subprocess.run(
        [
            "flutter.bat" if os.name == "nt" else "flutter",
            "test",
            "--no-pub",
            "--coverage",
            f"--coverage-path={output.as_posix()}/lcov.info",
            f"--file-reporter=json:{report.as_posix()}",
            *selected,
        ],
        check=True,
    )
    cases = read_results(report)
    verify_cases(cases, selected, read_inventory())
    record = _receipt(output, index, count)
    record["cases"] = cases
    (output / "suites.json").write_text(json.dumps(record), encoding="utf-8")


def _receipt(directory: Path, index: int, count: int) -> dict:
    return {
        "revision": os.environ.get("GITHUB_SHA", "local"),
        "run": os.environ.get("GITHUB_RUN_ID", "local"),
        "attempt": os.environ.get("GITHUB_RUN_ATTEMPT", "local"),
        "shard": index,
        "count": count,
        "lcov": hashlib.sha256((directory / "lcov.info").read_bytes()).hexdigest(),
    }


def _check_shard(directory: Path, index: int, count: int, expected: dict) -> None:
    record = json.loads((directory / "suites.json").read_text(encoding="utf-8"))
    if not isinstance(record, dict) or "cases" not in record:
        raise ValueError("Invalid shard inventory")
    cases = record.pop("cases")
    if record != _receipt(directory, index, count):
        raise ValueError(f"Invalid coverage or shard provenance for {index}")
    verify_cases(cases, select_shard(list(expected), index, count), expected)


def combine(directory: Path) -> None:
    """Verify every named test and exact partition before combining coverage."""
    files = discover_tests()
    expected = read_inventory()
    if sorted(files) != sorted(expected):
        raise ValueError("Test files differ from reviewed inventory")
    shards = sorted(directory.glob("flutter-coverage-*"))
    count = len(shards)
    for index, shard in enumerate(shards, 1):
        _check_shard(shard, index, count, expected)
    merge_coverage([shard / "lcov.info" for shard in shards], Path("coverage/lcov.info"))
    print(f"Verified {len(files)} test files across {count} shards")


def record_inventory(report: Path) -> None:
    """Explicit local refresh from an independent, full Flutter test run."""
    cases = read_results(report)
    if sorted(cases) != sorted(discover_tests()):
        raise ValueError("Only an unsharded report can update test identities")
    INVENTORY.write_text(
        json.dumps(cases, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--shard", nargs=2, type=int, metavar=("INDEX", "COUNT"))
    mode.add_argument("--combine", type=Path)
    mode.add_argument("--record", type=Path)
    args = parser.parse_args()
    if args.shard:
        run_shard(*args.shard)
    elif args.combine:
        combine(args.combine)
    else:
        record_inventory(args.record)
