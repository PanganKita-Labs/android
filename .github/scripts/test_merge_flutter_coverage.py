"""Regression tests for the Flutter line coverage merge."""

import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from merge_flutter_coverage import merge_coverage


class MergeCoverageTests(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.first = Path(temp.name) / "first.info"
        self.second = Path(temp.name) / "second.info"
        self.output = Path(temp.name) / "coverage" / "lcov.info"
        self.record = "SF:lib/a.dart\nDA:2,3\nDA:10,0\nLF:2\nLH:1\nend_of_record\n"
        self.first.write_text(self.record, encoding="utf-8")

    def test_sums_hits_unions_lines_and_retains_uncovered_files(self):
        uncovered = "SF:lib/b.dart\nDA:2,0\nLF:1\nLH:0\nend_of_record\n"
        self.second.write_text(
            uncovered + "SF:lib/a.dart\nDA:2,4\nDA:3,1\nLF:2\nLH:2\nend_of_record\n",
            encoding="utf-8",
        )
        merge_coverage([self.second, self.first], self.output)
        self.assertEqual(
            self.output.read_text(encoding="utf-8"),
            "SF:lib/a.dart\nDA:2,7\nDA:3,1\nDA:10,0\nLF:3\nLH:2\nend_of_record\n" + uncovered,
        )

    def test_missing_reports_fail(self):
        with self.assertRaises(ValueError):
            merge_coverage([], self.output)
        with self.assertRaises(FileNotFoundError):
            merge_coverage([self.first, self.second], self.output)
        self.assertFalse(self.output.exists())

    def test_invalid_second_report_never_writes_partial_coverage(self):
        for invalid in (
            "",
            "SF:lib/a.dart\nLF:0\nLH:0\nend_of_record\n",
            self.record + "SF:lib/b.dart\nDA:1,2\n",
            self.record.removesuffix("end_of_record\n"),
            self.record.replace("lib/a.dart", ""),
            self.record.replace("lib/a.dart", "  "),
            self.record.replace("SF:", "TN:"),
            self.record.replace("DA:2,3", "DA:0,3"),
            self.record.replace("DA:2,3", "DA:2,-1"),
            self.record.replace("DA:10,0", "DA:2,0"),
            self.record.replace("LF:2", "LF:1"),
            self.record.replace("LH:1", "LH:2"),
            self.record.replace("LH:1", "LH:1\nBRDA:2,0,0,1"),
            self.record * 2,
        ):
            with self.subTest(invalid=invalid):
                self.second.write_text(invalid, encoding="utf-8")
                with self.assertRaises(ValueError):
                    merge_coverage([self.first, self.second], self.output)
                self.assertFalse(self.output.exists())
