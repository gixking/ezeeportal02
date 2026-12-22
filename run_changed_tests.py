from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DEFAULT_TESTS = ["backend/tests/test_ai2_3_resources.py"]


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Run only the focused pytest files listed for the current change."
    )
    parser.add_argument(
        "tests", nargs="*", metavar="TEST_FILE",
        help="Specific test file(s), relative to the project root. Defaults to the AI2.3 resource tests.",
    )
    args = parser.parse_args()
    selected = args.tests or DEFAULT_TESTS

    resolved: list[str] = []
    missing: list[str] = []
    for item in selected:
        path = (ROOT / item).resolve()
        try:
            path.relative_to(ROOT)
        except ValueError:
            print(f"ERROR: test path must stay inside the project: {item}")
            return 2
        if not path.is_file():
            missing.append(item)
        else:
            resolved.append(str(path.relative_to(ROOT)))

    if missing:
        print("ERROR: these test files do not exist:")
        for item in missing:
            print(f"  - {item}")
        return 2

    if not resolved:
        print("ERROR: no test files selected")
        return 2

    print("Focused test run — only selected files will execute:")
    for item in resolved:
        print(f"  - {item}")
    print()
    command = [sys.executable, "-m", "pytest", "-q", *resolved]
    print("COMMAND:", " ".join(command), flush=True)
    return subprocess.call(command, cwd=ROOT)


if __name__ == "__main__":
    raise SystemExit(main())
