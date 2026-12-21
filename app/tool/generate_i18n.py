"""Rebuild Flutter localizations and the ordered Indonesian display adapter."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from check_i18n import load_json


APP = Path(__file__).resolve().parents[1]
OUTPUT = Path("lib/i18n/generated")
LOOKUP = "i18n_presentation_lookup.g.dart"
ARGUMENT = re.compile(r"\{arg(\d+)\}")


def require(condition, message):
    """Reject invalid generation inputs even when Python runs with optimizations."""
    if not condition:
        raise ValueError(message)


def selected_keys(spec):
    """Always emit exact matches before patterns regardless of JSON object order."""
    require(isinstance(spec, dict), "Expected a mapping specification")
    require(set(spec) == {"literals", "patterns"}, "Expected literals and patterns")
    for group in ("literals", "patterns"):
        keys = spec[group]
        require(isinstance(keys, list), f"Expected a list for {group}")
        require(keys, f"Expected a nonempty list for {group}")
        for key in keys:
            yield group, key


def display_value(catalog, key):
    """Require an existing Dart message identifier and Indonesian text."""
    require(isinstance(key, str), "Expected a message key")
    require(re.fullmatch(r"[a-z][a-zA-Z0-9_]*", key), "Invalid message key")
    value = catalog.get(key)
    require(isinstance(value, str), f"Missing Indonesian display for {key}")
    require(value, f"Empty Indonesian display for {key}")
    return value


def pattern_parts(key, value):
    """Split a pattern only at consecutive, unambiguous argN captures."""
    args = ARGUMENT.findall(value)
    require(args, f"Missing placeholders for {key}")
    require(args == list(map(str, range(len(args)))), f"Wrong argument order for {key}")
    parts = ARGUMENT.split(value)[::2]
    require(all(parts[1:-1]), f"Adjacent captures for {key}")
    # Any braces left after splitting indicate unsupported ICU syntax.
    require(not re.search(r"[{}'\r\n]", "".join(parts)), f"Unsupported pattern for {key}")
    return parts


def message_parts(group, key, value):
    """Literal entries must resolve to getters without arguments."""
    if group == "patterns":
        return pattern_parts(key, value)
    require(not re.search(r"[{}]", value), f"Unexpected placeholder in literal {key}")
    return [value]


def entries(spec, catalog):
    """Resolve keys in priority order, rejecting ambiguous source text."""
    seen = set()
    for group, key in selected_keys(spec):
        value = display_value(catalog, key)
        require(value not in seen, f"Duplicate Indonesian display for {key}")
        seen.add(value)
        yield key, message_parts(group, key, value)


def pattern_match(key, parts):
    """Pass each nonempty capture to its corresponding getter argument."""
    args = ", ".join(f"match.group({i}) ?? ''" for i in range(1, len(parts)))
    return f"""final match{key} = _pattern{key}.firstMatch(value);
if (match{key} != null) {{
  final match = match{key};
  return strings.{key}({args});
}}"""


def render(spec, catalog):
    """Emit exact matches first, then nonempty captures in priority order."""
    patterns, literals, matches = [], [], []
    for key, parts in entries(spec, catalog):
        if len(parts) == 1:
            quoted = json.dumps(parts[0], ensure_ascii=False).replace("$", r"\$")
            literals.append(f"{quoted} => strings.{key},")
            continue
        expression = "(.+?)".join(map(re.escape, parts))
        patterns.append(f"final _pattern{key} = RegExp(r'^{expression}$');")
        matches.append(pattern_match(key, parts))

    return "\n".join([
        "// GENERATED CODE - DO NOT MODIFY BY HAND.",
        "// Source: app/lib/i18n/arb/*.arb.",
        "",
        "import 'package:pangankita/i18n/generated/app_localizations.dart';",
        "",
        *patterns,
        "",
        "/// Translates display strings without changing their domain identifiers.",
        "String translateI18nPresentation(AppLocalizations? strings, String value) {",
        "if (strings == null) return value;",
        "final literal = switch (value) {",
        *literals,
        "_ => null,",
        "};",
        "if (literal != null) return literal;",
        "return _translateInterpolated(strings, value);",
        "}",
        "",
        "String _translateInterpolated(AppLocalizations strings, String value) {",
        *matches,
        "return value;",
        "}",
        "",
    ])


def run_tool(root, name, *args):
    """Resolve Flutter and Dart on both Windows and Unix hosts."""
    executable = shutil.which(name)
    require(executable, f"Missing {name} on PATH")
    subprocess.run([executable, *args], cwd=root, check=True)


def validate_signatures(spec, catalog, api):
    """Check Flutter's template-derived argument order, independent of sentence order."""
    methods = dict(re.findall(r"(?m)^[ \t]*String\s+(\w+)\s*\(([^()]*)\)\s*;", api))
    for key in spec["patterns"]:
        require(key in methods, f"Missing Flutter method for pattern {key}")
        expected = [f"String arg{i}" for i in ARGUMENT.findall(catalog[key])]
        parameters = methods[key].strip().removesuffix(",")
        actual = [" ".join(param.split()) for param in parameters.split(",")]
        require(
            actual == expected,
            f"Check template placeholders for {key}: expected ({', '.join(expected)}), "
            f"got ({parameters})",
        )


def generate(root):
    """Build from repository inputs alone, without reading existing outputs."""
    for name in ("pubspec.yaml", "pubspec.lock", "l10n.yaml"):
        shutil.copyfile(APP / name, root / name)
    arb = Path("lib/i18n/arb")
    shutil.copytree(APP / arb, root / arb)
    spec = load_json(APP / "tool/presentation.json")
    catalog = load_json(root / arb / "app_id.arb")
    source = render(spec, catalog)
    run_tool(root, "flutter", "gen-l10n")
    api = root / OUTPUT / "app_localizations.dart"
    require(api.is_file(), "Missing Flutter output")
    validate_signatures(spec, catalog, api.read_text(encoding="utf-8"))
    lookup = root / OUTPUT / LOOKUP
    lookup.write_bytes(source.encode("utf-8"))
    run_tool(root, "dart", "format", str(OUTPUT / LOOKUP))


def compare(fresh, existing, write):
    """Report drift in either direction. Refuse to overwrite an unexpected file set."""
    files = sorted(fresh.glob("*.dart"))
    require(files, "Empty localization output")
    unexpected = sorted({p.name for p in existing.glob("*.dart")} - {p.name for p in files})
    if unexpected:
        message = "Unexpected Dart files in generated output: " + ", ".join(unexpected)
        require(not write, message + ". Review them before using --write.")
        print(message)
    stale = []
    for file in files:
        data = file.read_bytes()
        print(hashlib.sha256(data).hexdigest(), file.name)
        dest = existing / file.name
        if not dest.exists() or dest.read_bytes() != data:
            stale.append(file.name)
            if write:
                existing.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)
    return sorted(stale + unexpected)


def main():
    """Check drift by default, or install freshly generated outputs."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="Update changed generated files")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        generate(root)
        changed = compare(root / OUTPUT, APP / OUTPUT, args.write)
    if changed and not args.write:
        raise SystemExit("Localization output differs: " + ", ".join(changed))


if __name__ == "__main__":
    try:
        main()
    except ValueError as error:
        raise SystemExit(str(error)) from error
