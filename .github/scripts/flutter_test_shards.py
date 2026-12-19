"""Run whole Flutter test files in parallel jobs, then verify their union."""

import argparse
import json
import os
from pathlib import Path
import subprocess

from merge_flutter_coverage import merge_coverage


def _raise_walk_error(error: OSError) -> None:
    raise error


def discover_tests() -> list[str]:
    """Match Flutter's recursive test/ discovery without following directory links."""
    files = []
    for root, _, names in os.walk("test", onerror=_raise_walk_error):
        for name in names:
            path = Path(root, name)
            if name.endswith("_test.dart") and path.is_file():
                # Flutter treats a '?' in an explicit path as a test selector.
                if "?" in path.as_posix():
                    raise ValueError(f"Ambiguous Flutter test path: {path!r}")
                files.append(path.as_posix())
    if not files:
        raise ValueError("No Flutter tests found")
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
    # Verify what Flutter actually loaded. Keep raw events out of artifacts.
    loaded = []
    complete = False
    with report.open(encoding="utf-8") as events:
        for line in events:
            event = json.loads(line)
            if event["type"] == "suite":
                path = Path(event["suite"]["path"])
                loaded.append(path.relative_to(Path.cwd()).as_posix())
            elif event["type"] == "done":
                complete = event.get("success") is True
    if not complete:
        raise ValueError("Flutter did not report a successful test run")
    if sorted(loaded) != sorted(selected):
        raise ValueError("Flutter did not load exactly the selected test files")
    (output / "suites.json").write_text(json.dumps(loaded), encoding="utf-8")


def combine(directory: Path) -> None:
    """Reject missing or repeated suites, even if all submitted jobs passed."""
    loaded = []
    shards = sorted(directory.glob("flutter-coverage-*"))
    for shard in shards:
        suites = json.loads((shard / "suites.json").read_text(encoding="utf-8"))
        if not isinstance(suites, list) or not suites:
            raise ValueError(f"Invalid suite inventory in {shard}")
        loaded.extend(suites)
    if sorted(loaded) != sorted(discover_tests()):
        raise ValueError("Shards must cover every Flutter test file exactly once")
    output = Path("coverage/lcov.info")
    merge_coverage([shard / "lcov.info" for shard in shards], output)
    print(f"Verified {len(loaded)} test files across {len(shards)} shards")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--shard", nargs=2, type=int, metavar=("INDEX", "COUNT"))
    mode.add_argument("--combine", type=Path)
    args = parser.parse_args()
    if args.shard:
        run_shard(*args.shard)
    else:
        combine(args.combine)
