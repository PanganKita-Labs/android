"""Merge the line-only LCOV reports produced by flutter test --coverage."""

import re
from collections import Counter
from collections.abc import Iterator
from pathlib import Path


def _summary(hits: dict[int, int]) -> tuple[str, str, str]:
    return f"LF:{len(hits)}", f"LH:{sum(count > 0 for count in hits.values())}", "end_of_record"


def _read_hits(lines: Iterator[str], path: Path) -> dict[int, int]:
    """Consume one source's line counts and check its totals and end marker."""
    hits: dict[int, int] = {}
    row = next(lines, "")
    while row.startswith("DA:"):
        match = re.fullmatch(r"DA:([1-9][0-9]*),([0-9]+)", row)
        if not match or int(match[1]) in hits:
            raise ValueError(f"Invalid or duplicate LCOV line in {path}")
        hits[int(match[1])] = int(match[2])
        row = next(lines, "")
    if (row, next(lines, ""), next(lines, "")) != _summary(hits):
        raise ValueError(f"Invalid or incomplete LCOV summary in {path}")
    return hits


def _source_name(header: str, path: Path) -> str:
    tag, _, source = header.partition(":")
    if tag != "SF" or not source.strip():
        raise ValueError(f"Invalid LCOV source in {path}")
    return source


def _read_coverage(path: Path) -> dict[str, dict[int, int]]:
    """Reject incomplete or unsupported records instead of dropping coverage."""
    files: dict[str, dict[int, int]] = {}
    lines = iter(path.read_text(encoding="utf-8").splitlines())
    for header in lines:
        source = _source_name(header, path)
        if source in files:
            raise ValueError(f"Duplicate LCOV source in {path}")
        files[source] = _read_hits(lines, path)
    if not any(files.values()):
        raise ValueError(f"No LCOV line data in {path}")
    return files


def _write_coverage(merged: dict[str, Counter[int]], output: Path) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", encoding="utf-8", newline="\n") as report:
        for source, hits in sorted(merged.items()):
            print(f"SF:{source}", file=report)
            for line, count in sorted(hits.items()):
                print(f"DA:{line},{count}", file=report)
            print(*_summary(hits), sep="\n", file=report)


def merge_coverage(inputs: list[Path], output: Path) -> None:
    """Sum counts across shards, retaining lines never hit by any test."""
    if not inputs:
        raise ValueError("No coverage reports supplied")
    merged: dict[str, Counter[int]] = {}
    for path in inputs:
        for source, hits in _read_coverage(path).items():
            merged.setdefault(source, Counter()).update(hits)
    _write_coverage(merged, output)
