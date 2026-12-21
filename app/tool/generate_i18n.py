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


def group_keys(spec, group):
    """Each group is an ordered, nonempty list of message keys."""
    keys = spec[group]
    if not isinstance(keys, list) or not keys:
        raise ValueError(f"Expected a nonempty list for {group}")
    return keys


def selected_keys(spec):
    """Always emit exact matches before patterns regardless of JSON object order."""
    if not isinstance(spec, dict) or set(spec) != {"literals", "patterns"}:
        raise ValueError("Expected literals and patterns")
    for group in ("literals", "patterns"):
        for key in group_keys(spec, group):
            yield group, key


def display_value(catalog, key):
    """Require an existing Dart message identifier and Indonesian text."""
    if not isinstance(key, str) or not re.fullmatch(r"[a-z][a-zA-Z0-9_]*", key):
        raise ValueError("Invalid message key")
    value = catalog.get(key)
    if not isinstance(value, str) or not value:
        raise ValueError(f"Missing Indonesian display for {key}")
    return value


def pattern_parts(key, value):
    """Split a pattern only at consecutive, unambiguous argN captures."""
    args = ARGUMENT.findall(value)
    if not args or args != list(map(str, range(len(args)))):
        raise ValueError(f"Expected consecutive placeholders for {key}")
    parts = ARGUMENT.split(value)[::2]
    if not all(parts[1:-1]):
        raise ValueError(f"Adjacent captures for {key}")
    # Any braces left after splitting indicate unsupported ICU syntax.
    if re.search(r"[{}'\r\n]", "".join(parts)):
        raise ValueError(f"Unsupported pattern for {key}")
    return parts


def message_parts(group, key, value):
    """Literal entries must resolve to getters without arguments."""
    if group == "patterns":
        return pattern_parts(key, value)
    if re.search(r"[{}]", value):
        raise ValueError(f"Unexpected placeholder in literal {key}")
    return [value]


def entries(spec, catalog):
    """Resolve keys in priority order, rejecting ambiguous source text."""
    seen = set()
    for group, key in selected_keys(spec):
        value = display_value(catalog, key)
        if value in seen:
            raise ValueError(f"Duplicate Indonesian display for {key}")
        seen.add(value)
        yield key, message_parts(group, key, value)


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
        args = ", ".join(f"match.group({i}) ?? ''" for i in range(1, len(parts)))
        matches.append(f"""final match{key} = _pattern{key}.firstMatch(value);
if (match{key} != null) {{
  final match = match{key};
  return strings.{key}({args});
}}""")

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


def generate(root):
    """Build from repository inputs alone, without reading existing outputs."""
    for name in ("pubspec.yaml", "pubspec.lock", "l10n.yaml"):
        shutil.copyfile(APP / name, root / name)
    arb = Path("lib/i18n/arb")
    shutil.copytree(APP / arb, root / arb)
    source = render(load_json(APP / "tool/presentation.json"), load_json(root / arb / "app_id.arb"))
    subprocess.run([shutil.which("flutter") or "flutter", "gen-l10n"], cwd=root, check=True)
    if not (root / OUTPUT / "app_localizations.dart").is_file():
        raise ValueError("Missing Flutter localization output")
    lookup = root / OUTPUT / LOOKUP
    lookup.write_bytes(source.encode("utf-8"))
    subprocess.run([shutil.which("dart") or "dart", "format", str(OUTPUT / LOOKUP)],
                   cwd=root, check=True)


def compare(fresh, existing, write):
    """Return paths with missing or stale bytes. Only write on explicit request."""
    stale = []
    if not any(fresh.glob("*.dart")):
        raise ValueError("Empty localization output")
    for file in sorted(fresh.glob("*.dart")):
        data = file.read_bytes()
        print(hashlib.sha256(data).hexdigest(), file.name)
        dest = existing / file.name
        if not dest.exists() or dest.read_bytes() != data:
            stale.append(file.name)
            if write:
                existing.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)
    return stale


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
        raise SystemExit("Regenerate with --write: " + ", ".join(changed))


if __name__ == "__main__":
    main()
