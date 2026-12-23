#!/bin/bash

# SPDX-FileCopyrightText: 2025 Rasmus Karlsson <rasmus.karlsson@pajlada.com>
#
# SPDX-License-Identifier: CC0-1.0

set -eu

python3 - << 'EOF'
import sys
from pathlib import Path

failed = False
for path in sorted(Path("src").rglob("*")):
    if not path.is_file() or path.suffix.lower() not in {".hpp", ".cpp"}:
        continue
    count = path.read_bytes().count(b"\r\n")
    if count > 0:
        print(
            f"File '{path}' contains {count} DOS line-endings, it should only be using unix line-endings!",
            file=sys.stderr,
        )
        failed = True

if failed:
    print("At least one file is not using unix line-endings - check the output above", file=sys.stderr)
    sys.exit(1)

print("Every file seems to be using unix line-endings. Good job!", file=sys.stderr)
EOF
