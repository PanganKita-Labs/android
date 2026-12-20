"""Check complete Flutter JSON event streams against reviewed test identities."""

import json
from pathlib import Path


INVENTORY = Path(__file__).with_name("flutter_test_names.json")


def _require(condition: bool, message: str) -> None:
    """Keep protocol checks active even when Python runs with optimizations."""
    if not condition:
        raise ValueError(message)


class _TestRun:
    """Track the interleaved suite and test events from one Flutter process."""

    def __init__(self) -> None:
        self.paths: dict[int, str] = {}
        self.cases: dict[str, list[str]] = {}
        self.started: set[int] = set()
        self.pending: dict[int, dict] = {}
        self.suite_count: int | None = None
        self.handlers = {
            "suite": self.add_suite,
            "allSuites": self.declare_count,
            "testStart": self.start_test,
            "testDone": self.finish_test,
        }

    def add_suite(self, event: dict) -> None:
        suite = event["suite"]
        path = Path(suite["path"]).relative_to(Path.cwd()).as_posix()
        _require(suite["id"] not in self.paths, "Repeated suite ID")
        _require(path not in self.cases, "Repeated suite path")
        self.paths[suite["id"]] = path
        self.cases[path] = []

    def declare_count(self, event: dict) -> None:
        _require(self.suite_count is None, "Repeated Flutter suite count")
        _require(type(event["count"]) is int, "Invalid Flutter suite count")
        self.suite_count = event["count"]

    def start_test(self, event: dict) -> None:
        test = event["test"]
        test_id = test["id"]
        _require(test_id not in self.started, "Duplicate test ID")
        self.started.add(test_id)
        self.pending[test_id] = test

    def finish_test(self, event: dict) -> None:
        test = self.pending.pop(event["testID"], None)
        _require(test is not None, "Unmatched Flutter test completion")
        _require(event["result"] == "success", f"Failed test {event['testID']}")
        _require(event["skipped"] is False, f"Skipped test {event['testID']}")
        if event["hidden"] is False:
            self.cases[self.paths[test["suiteID"]]].append(test["name"])

    def observe(self, event: dict) -> None:
        kind = event["type"]
        if kind in ("start", "done", "error"):
            raise ValueError("Error or repeated Flutter run marker")
        # Group and print events carry no test outcomes.
        handler = self.handlers.get(kind)
        if handler is not None:
            handler(event)

    def require_complete(self) -> None:
        _require(not self.pending, "Incomplete Flutter test")
        _require(self.suite_count == len(self.paths), "Missing or incorrect Flutter suite count")
        _require(bool(self.cases), "No Flutter test suites")
        _require(all(self.cases.values()), "Empty Flutter test suite")

    def result(self) -> dict[str, list[str]]:
        self.require_complete()
        for names in self.cases.values():
            names.sort()
        return self.cases


def _validate_boundaries(events: list[dict]) -> None:
    _require(len(events) >= 2, "Incomplete Flutter test run")
    _require(events[0]["type"] == "start", "Missing start of Flutter test run")
    _require(events[-1]["type"] == "done", "Missing successful test run marker")
    _require(events[-1]["success"] is True, "Expected a successful test run")


def read_results(report: Path) -> dict[str, list[str]]:
    """Keep duplicate names and require a unique completion for each start."""
    with report.open(encoding="utf-8") as stream:
        events = list(map(json.loads, stream))
    _validate_boundaries(events)
    run = _TestRun()
    for event in events[1:-1]:
        run.observe(event)
    return run.result()


def read_inventory() -> dict[str, list[str]]:
    """Read the reviewed expectations once for the whole verification pass."""
    return json.loads(INVENTORY.read_text(encoding="utf-8"))


def verify_cases(observed: dict, selected: list[str], expected: dict) -> None:
    if sorted(observed) != sorted(selected):
        raise ValueError("Flutter did not load exactly the selected test files")
    for path in selected:
        if observed[path] != expected.get(path):
            raise ValueError(f"Unexpected Flutter test identities in {path!r}")
