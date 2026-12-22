EZEE PORTAL — AI2.4 OVERLAY

Apply from the project root after closing EZEE PORTAL:
  backend\.venv\Scripts\python.exe apply_ai2_4.py

Focused tests only:
  backend\.venv\Scripts\python.exe -m pytest -v backend\tests\test_ai2_4_observability.py backend\tests\test_ai2_2_runtimes.py

Changes: explicit loopback-only access for observability timeline/health; unexpected runtime exceptions count toward the circuit breaker and return sanitized error text; one focused regression test added.

Roadmap checkboxes are intentionally unchanged because AI2.2/AI2.3 acceptance/dependency status remains separate.
