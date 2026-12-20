"""Check complete Flutter JSON event streams against reviewed test identities."""

import json
from pathlib import Path


INVENTORY = Path(__file__).with_name("flutter_test_names.json")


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
        if suite["id"] in self.paths or path in self.cases:
            raise ValueError("Repeated suite")
        self.paths[suite["id"]] = path
        self.cases[path] = []

    def declare_count(self, event: dict) -> None:
        if self.suite_count is not None:
            raise ValueError("Repeated Flutter suite count")
        if type(event["count"]) is not int:
            raise ValueError("Invalid Flutter suite count")
        self.suite_count = event["count"]

    def start_test(self, event: dict) -> None:
        test = event["test"]
        test_id = test["id"]
        if test_id in self.started:
            raise ValueError("Duplicate test ID")
        self.started.add(test_id)
        self.pending[test_id] = test

    def finish_test(self, event: dict) -> None:
        test = self.pending.pop(event["testID"], None)
        if test is None:
            raise ValueError("Unmatched Flutter test completion")
        if event["result"] != "success" or event["skipped"] is not False:
            raise ValueError(f"Failed or skipped test {event['testID']}")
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
        if self.pending:
            raise ValueError("Incomplete Flutter test")
        if self.suite_count != len(self.paths):
            raise ValueError("Missing or incorrect Flutter suite count")
        if not self.cases or not all(self.cases.values()):
            raise ValueError("Empty Flutter test suite")

    def result(self) -> dict[str, list[str]]:
        self.require_complete()
        for names in self.cases.values():
            names.sort()
        return self.cases


def _validate_boundaries(events: list[dict]) -> None:
    if not events or events[0]["type"] != "start":
        raise ValueError("Missing start of Flutter test run")
    if events[-1]["type"] != "done" or events[-1]["success"] is not True:
        raise ValueError("Missing successful test run marker")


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
