"""Exercise the optional pre-commit script directly in disposable Git repositories."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

SCRIPTS = Path(__file__).resolve().parent
HOOK = SCRIPTS.parents[1] / "app" / ".githooks" / "pre-commit"


class PreCommitTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.repo = Path(directory.name) / "example repo"
        self.repo.mkdir()
        self.env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
        self.env.update(GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=os.devnull)
        self.git("init", "--quiet")
        scripts = self.repo / ".github" / "scripts"
        scripts.mkdir(parents=True)
        for name in ("check_mojibake.py", "check_trailing_whitespace.py"):
            shutil.copyfile(SCRIPTS / name, scripts / name)
        shutil.copyfile(HOOK, self.repo / "check.sh")

        # Keep tooling tests independent of the Flutter SDK in CI.
        dart = Path(directory.name) / "dart"
        dart.write_bytes(
            b'#!/usr/bin/env bash\n'
            b'if [[ "$#" == 2 && "$1" == format ]]; then exit 0; fi\n'
            b'[[ "$#" == 4 && "$1" == format && "$2" == --output=none && '
            b'"$3" == --set-exit-if-changed && -f "$4" ]] || exit 19\n'
            b'echo "checked $4"\n'
            b'exit "${FORMAT_RESULT:-0}"\n'
        )
        dart.chmod(0o755)
        self.env["PATH"] = str(dart.parent) + os.pathsep + self.env["PATH"]

    def git(self, *args):
        return subprocess.check_output(["git", *args], cwd=self.repo, env=self.env)

    def stage(self, path, content):
        file = self.repo / path
        file.write_bytes(content)
        self.git("add", "--", path)
        return file

    def snapshot(self):
        return (
            self.git("diff", "--cached", "--binary"),
            self.git("diff", "--binary"),
            self.git("ls-files", "--stage", "-z"),
            {p: p.read_bytes() for p in self.repo.iterdir() if p.is_file()},
        )

    def run_check(self, expected):
        bash = "bash"
        if os.name == "nt":
            bash = Path(shutil.which("git")).parents[1] / "bin" / "bash.exe"
        before = self.snapshot()
        result = subprocess.run(
            [bash, "check.sh"], cwd=self.repo, env=self.env,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=30,
        )
        self.assertEqual(before, self.snapshot())
        self.assertEqual(expected, result.returncode, result.stdout)
        return result.stdout

    def test_mixed_hunks_in_path_with_spaces(self):
        name = "two hunks.dart"
        middle = b"// unchanged\n" * 12
        self.stage(name, b"// old\n" + middle + b"// last\n")
        self.git("-c", "user.name=Test", "-c", "user.email=test@example.invalid",
                 "commit", "-qm", "fixture")
        file = self.stage(name, b"// staged\n" + middle + b"// last\n")
        file.write_bytes(b"// staged\n" + middle + b"// working\n")
        self.assertIn(b"unstaged", self.run_check(1))

    def test_partial_text_with_staged_whitespace(self):
        self.stage("notes.txt", b"original  \n").write_bytes(b"original\n")
        self.assertIn(b"unstaged", self.run_check(1))

    def test_formatter_failure_propagates(self):
        self.stage("broken.dart", b"void main(\n")
        self.env["FORMAT_RESULT"] = "17"
        self.assertIn(b"broken.dart", self.run_check(17))

    def test_trailing_whitespace(self):
        self.stage("notes.txt", b"trailing \n")
        self.assertIn(b"whitespace", self.run_check(1))

    def test_invalid_utf8(self):
        self.stage("notes.txt", b"invalid \xff\n")
        self.assertIn(b"UTF-8", self.run_check(1))

    def test_clean_dart_and_unrelated_unstaged_work(self):
        self.stage("notes.txt", b"before\n")
        self.git("-c", "user.name=Test", "-c", "user.email=test@example.invalid",
                 "commit", "-qm", "fixture")
        (self.repo / "notes.txt").write_bytes(b"after\n")
        self.stage("with space.dart", b"void main() {}\n")
        self.assertIn(b"checked ./with space.dart", self.run_check(0))
