"""Check complete Flutter JSON event streams against reviewed test identities."""

import json
from pathlib import Path


INVENTORY = Path(__file__).with_name("flutter_test_names.json")


def _index(events: list[dict], kind: str, field: str) -> dict:
    items = [event[field] for event in events if event["type"] == kind]
    result = {item["id"]: item for item in items}
    if len(items) != len(result):
        raise ValueError(f"Duplicate {kind} ID")
    return result


def _passed(event: dict) -> bool:
    if event["result"] != "success" or event["skipped"] is not False:
        raise ValueError(f"Failed or skipped test {event['testID']}")
    return event["hidden"] is False


def _validate_events(events: list[dict]) -> None:
    kinds = [event["type"] for event in events]
    if kinds[:1] != ["start"] or kinds[-1:] != ["done"]:
        raise ValueError("Missing successful test run markers")
    if events[-1]["success"] is not True:
        raise ValueError("Expected a successful test run")
    if {"error", "start", "done"}.intersection(kinds[1:-1]):
        raise ValueError("Error or repeated Flutter run marker")


def _completions(events: list[dict]) -> list[dict]:
    """A completion must consume a previously started, still pending test."""
    pending = set()
    completed = []
    for event in events:
        if event["type"] == "testStart":
            pending.add(event["test"]["id"])
        if event["type"] != "testDone":
            continue
        if event["testID"] not in pending:
            raise ValueError("Unmatched Flutter test completion")
        pending.remove(event["testID"])
        completed.append(event)
    if pending:
        raise ValueError("Incomplete Flutter test")
    return completed


def read_results(report: Path) -> dict[str, list[str]]:
    """Preserve duplicate case names and match every start to one completion."""
    with report.open(encoding="utf-8") as stream:
        events = [json.loads(line) for line in stream]
    _validate_events(events)
    suites = _index(events, "suite", "suite")
    if [e["count"] for e in events if e["type"] == "allSuites"] != [len(suites)]:
        raise ValueError("Missing or incorrect Flutter suite count")
    tests = _index(events, "testStart", "test")
    done = _completions(events)
    paths = {key: Path(s["path"]).relative_to(Path.cwd()).as_posix() for key, s in suites.items()}
    return _case_names(paths, tests, done)


def _case_names(paths: dict, tests: dict, done: list[dict]) -> dict[str, list[str]]:
    names = {path: [] for path in paths.values()}
    if len(names) != len(paths):
        raise ValueError("Repeated suite")
    for event in done:
        test = tests[event["testID"]]
        if _passed(event):
            names[paths[test["suiteID"]]].append(test["name"])
    if not names or not all(names.values()):
        raise ValueError("Empty Flutter test suite")
    return {path: sorted(cases) for path, cases in names.items()}


def verify_cases(observed: dict, selected: list[str]) -> None:
    expected = json.loads(INVENTORY.read_text(encoding="utf-8"))
    if sorted(observed) != sorted(selected):
        raise ValueError("Flutter did not load exactly the selected test files")
    for path in selected:
        if observed[path] != expected.get(path):
            raise ValueError(f"Unexpected Flutter test identities in {path!r}")
