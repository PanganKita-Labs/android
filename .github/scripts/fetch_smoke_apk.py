"""Wait for the parallel APK producer, then verify this run's immutable ZIP."""

import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import time
from zipfile import ZipFile


def _api(endpoint: str) -> bytes:
    return subprocess.check_output(
        ["gh", "api", f"repos/{os.environ['GITHUB_REPOSITORY']}/actions/{endpoint}"],
        timeout=60,
    )


def _published(result: dict, run: str, name: str) -> dict:
    (artifact,) = result["artifacts"]
    if artifact["name"] != name or artifact["expired"]:
        raise ValueError("Wrong or expired smoke artifact")
    if artifact["workflow_run"]["id"] != int(run):
        raise ValueError("Unexpected workflow run")
    return artifact


def _build_complete(run: str) -> bool:
    jobs = json.loads(_api(f"runs/{run}/jobs"))["jobs"]
    for job in jobs:
        if job["name"] == "Build integration test APK":
            if job["conclusion"] not in (None, "success"):
                raise RuntimeError("The smoke APK build did not succeed")
            return job["conclusion"] == "success"
    return False


def _wait_for_artifact(run: str, name: str) -> dict:
    """Poll only for publication. API and verification failures are terminal."""
    deadline = time.monotonic() + 600
    while time.monotonic() < deadline:
        if _build_complete(run):
            result = json.loads(_api(f"runs/{run}/artifacts?name={name}"))
            return _published(result, run, name)
        time.sleep(8)
    raise TimeoutError("The build did not publish the smoke APK in time")


def _verify(archive: bytes, digest: str, revision: str) -> bytes:
    if "sha256:" + hashlib.sha256(archive).hexdigest() != digest:
        raise ValueError("Smoke artifact digest mismatch")
    with ZipFile(io.BytesIO(archive)) as bundle:
        if sorted(bundle.namelist()) != ["app-debug.apk", "revision"]:
            raise ValueError("Unexpected smoke artifact contents")
        if bundle.read("revision") != (revision + "\n").encode():
            raise ValueError("Smoke APK built from a different revision")
        return bundle.read("app-debug.apk")


def main() -> None:
    revision = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    if revision != os.environ["GITHUB_SHA"]:
        raise ValueError("Checkout does not match workflow revision")
    name = f"smoke-{revision}-{os.environ['GITHUB_RUN_ATTEMPT']}"
    artifact = _wait_for_artifact(os.environ["GITHUB_RUN_ID"], name)
    archive = _api(f"artifacts/{int(artifact['id'])}/zip")
    apk = _verify(archive, artifact["digest"], revision)
    destination = Path(os.environ["RUNNER_TEMP"]) / "smoke.apk"
    with destination.open("xb") as output:
        output.write(apk)
    print(f"Verified smoke APK for {revision}, artifact {artifact['id']}")


if __name__ == "__main__":
    main()
