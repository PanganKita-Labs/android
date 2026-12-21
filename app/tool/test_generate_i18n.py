"""Contract tests for the ordered presentation mapping specification."""

from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from generate_i18n import compare, render, run_tool, validate_signatures


class PresentationTest(unittest.TestCase):
    def setUp(self):
        self.spec = {"literals": ["fixed"], "patterns": ["specific", "generic"]}
        self.catalog = {"fixed": "X", "specific": "A {arg0} / {arg1}", "generic": "A {arg0}"}

    def test_missing_tool_reports_prerequisite(self):
        with patch("generate_i18n.shutil.which", return_value=None):
            with self.assertRaisesRegex(ValueError, "Missing flutter on PATH"):
                run_tool(Path.cwd(), "flutter", "gen-l10n")

    def test_order_and_escaping(self):
        self.catalog["fixed"] = 'Price "$5"'
        output = render(self.spec, self.catalog)
        self.assertIn(r'Price \"\$5\"', output)
        self.assertLess(output.index("strings.fixed"), output.index("strings.specific"))
        self.assertLess(output.index("strings.specific"), output.index("strings.generic"))
        self.assertIn("strings.specific(match.group(1) ?? '', match.group(2) ?? '')", output)

    def test_invalid_group_structure(self):
        for spec in (None, {}, {**self.spec, "literals": []}, {**self.spec, "patterns": "generic"}):
            with self.subTest(spec=spec), self.assertRaises(ValueError):
                render(spec, self.catalog)

    def test_duplicate_or_unknown_keys(self):
        for key in ("absent", "fixed", "specific", "fixed()"):
            with self.subTest(key=key), self.assertRaises(ValueError):
                render({**self.spec, "literals": ["fixed", key]}, self.catalog)

    def test_reject_placeholder_in_literal(self):
        with self.assertRaises(ValueError):
            render(self.spec, {**self.catalog, "fixed": "X {arg0}"})

    def test_invalid_or_ambiguous_pattern(self):
        for message in (
            "A {arg0}", "{arg1} / {arg0}", "{arg0}{arg1}", "{name}",
            "plain", "A '{arg0}'", "{arg0} + {other}",
        ):
            with self.subTest(message=message), self.assertRaises(ValueError):
                render(self.spec, {**self.catalog, "specific": message})

    def test_translated_sentence_can_reverse_display_order(self):
        api = """
          /// **'{arg1} from {arg0}'**
          String specific(
            String arg0,
            String arg1,
          );
          String generic(String arg0);
        """
        validate_signatures(self.spec, self.catalog, api)

    def test_reject_reordered_or_missing_template_parameters(self):
        for method in (
            "String specific(String arg1, String arg0);",
            "String specific(String arg0);",
            "String specific(String arg0, String other);",
            "String get specific;",
        ):
            with self.subTest(method=method), self.assertRaisesRegex(ValueError, "specific"):
                api = method + "\nString generic(String arg0);"
                validate_signatures(self.spec, self.catalog, api)

    def drift_fixture(self):
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        current = Path(folder.name)
        fresh = current / "generated"
        fresh.mkdir()
        (fresh / "a.dart").write_bytes(b"expected")
        (fresh / "b.dart").write_bytes(b"missing")
        (current / "a.dart").write_bytes(b"changed")
        (current / "notes.txt").write_bytes(b"keep")
        return fresh, current

    def test_unexpected_output_blocks_writes_without_removing_files(self):
        fresh, current = self.drift_fixture()
        obsolete = current / "app_localizations_removed.dart"
        obsolete.write_bytes(b"obsolete")
        self.assertEqual(compare(fresh, current, False), ["a.dart", obsolete.name, "b.dart"])
        with self.assertRaisesRegex(ValueError, obsolete.name):
            compare(fresh, current, True)
        self.assertEqual((current / "a.dart").read_bytes(), b"changed")
        self.assertFalse((current / "b.dart").exists())
        self.assertEqual(obsolete.read_bytes(), b"obsolete")
        self.assertEqual((current / "notes.txt").read_bytes(), b"keep")

    def test_drift_reports_changed_and_missing_files_without_repair(self):
        fresh, current = self.drift_fixture()
        self.assertEqual(compare(fresh, current, False), ["a.dart", "b.dart"])
        self.assertEqual((current / "a.dart").read_bytes(), b"changed")
        self.assertFalse((current / "b.dart").exists())
        compare(fresh, current, True)
        self.assertEqual(compare(fresh, current, False), [])
        self.assertEqual((current / "notes.txt").read_bytes(), b"keep")
