#!/usr/bin/env python3
"""
build.py

Layout:

    src/
      SaveInstnaceHeader.lua   # bootstrap, prepended raw
      main.lua                 # app entry ({{VERSION}} substituted)
      module/                  # logic apps (Explorer, Properties, Lib, …)
      component/
        ui/                    # UI widgets (Checkbox, Button, Window, …)

Combines header + every *.lua under src/module and src/component/ui
(and nested) into dist/main.lua. Each file is embedded as
EmbeddedModules["<basename>"] = function() … end

If the same basename appears in both trees, component/ui wins.
"""

import argparse
import os
import sys

REPO_ROOT = os.path.dirname(os.path.abspath(__file__))
SRC_DIR = "src"
DEFAULT_HEADER = os.path.join(SRC_DIR, "SaveInstnaceHeader.lua")
DEFAULT_MAIN = os.path.join(SRC_DIR, "main.lua")
DEFAULT_OUTPUT = os.path.join("dist", "main.lua")
DEFAULT_VERSION_FILE = "version.txt"
VERSION_PLACEHOLDER = "{{VERSION}}"
MODULE_DIR = os.path.join(SRC_DIR, "module")
UI_DIR = os.path.join(SRC_DIR, "component", "ui")


def read_file(path: str) -> str:
    with open(path, "r", encoding="utf-8") as f:
        return f.read()


def require_file(path: str) -> str:
    if not os.path.isfile(path):
        sys.exit(f"build.py: missing required file '{path}'")
    return read_file(path)


def read_version(version_file: str) -> str:
    path = version_file if os.path.isabs(version_file) else os.path.join(REPO_ROOT, version_file)
    if not os.path.isfile(path):
        sys.exit(f"build.py: missing '{version_file}'")
    version = read_file(path).strip()
    if not version:
        sys.exit(f"build.py: '{version_file}' is empty")
    return version


def collect_lua_tree(abs_dir: str, display_prefix: str):
    """Yield (module_name, abs_path, display) for every .lua under abs_dir (non-recursive)."""
    if not os.path.isdir(abs_dir):
        return
    for f in sorted(os.listdir(abs_dir)):
        if not f.endswith(".lua"):
            continue
        yield (
            os.path.splitext(f)[0],
            os.path.join(abs_dir, f),
            f"{display_prefix}/{f}",
        )


def collect_modules():
    """module/ first, then component/ui (ui overwrites same basename)."""
    by_name = {}
    for name, path, display in collect_lua_tree(
        os.path.join(REPO_ROOT, MODULE_DIR), MODULE_DIR.replace("\\", "/")
    ):
        by_name[name] = (name, path, display)
    for name, path, display in collect_lua_tree(
        os.path.join(REPO_ROOT, UI_DIR), UI_DIR.replace("\\", "/")
    ):
        by_name[name] = (name, path, display)
    return sorted(by_name.values(), key=lambda e: e[0].lower())


def build(header_name: str, main_name: str, output_name: str, version_file: str) -> str:
    header_path = os.path.join(REPO_ROOT, header_name)
    main_path = os.path.join(REPO_ROOT, main_name)

    header_source = require_file(header_path)
    main_source = require_file(main_path)
    version = read_version(version_file)
    main_source = main_source.replace(VERSION_PLACEHOLDER, version)

    module_entries = collect_modules()
    if not module_entries:
        sys.exit("build.py: no .lua files found under src/module or src/component/ui")

    parts = [header_source, "\n\nlocal EmbeddedModules = {\n"]
    for module_name, module_path, _display in module_entries:
        module_source = read_file(module_path)
        parts.append(f'["{module_name}"] = function()\n{module_source}\nend,\n')
    parts.append("}\n")
    parts.append(main_source)

    output_path = os.path.join(REPO_ROOT, output_name)
    os.makedirs(os.path.dirname(output_path) or ".", exist_ok=True)
    with open(output_path, "w", encoding="utf-8") as f:
        f.write("".join(parts))

    print(
        f"built {output_name} (version {version}) from {header_name} + "
        f"{len(module_entries)} modules + {main_name}"
    )
    for _name, _path, display in module_entries:
        print(f"  - {display}")
    return version


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-o", "--output", default=DEFAULT_OUTPUT)
    parser.add_argument("-H", "--header", default=DEFAULT_HEADER)
    parser.add_argument("-m", "--main", default=DEFAULT_MAIN)
    parser.add_argument("-v", "--version-file", default=DEFAULT_VERSION_FILE)
    args = parser.parse_args()
    build(args.header, args.main, args.output, args.version_file)


if __name__ == "__main__":
    main()
