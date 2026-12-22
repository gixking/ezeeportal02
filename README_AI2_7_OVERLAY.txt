EZEE AI2.7 — W6 Memory Fabric security hardening

The supplied handoff already contains the Memory Fabric implementation. Review
found that POST/verify/delete/consolidate routes were loopback-only, but GET
/items and GET /recall exposed stored memory without the same restriction.
This overlay applies _require_local to both read routes and adds a regression
test for remote denial and local allowance.

Extract into the EZEE PORTAL project root, then run:
  backend\.venv\Scripts\python.exe apply_ai2_7.py

Focused tests only:
  backend\.venv\Scripts\python.exe -m pytest -v backend\tests\test_ai2_7_memory_fabric.py

The overlay does not mark the roadmap complete. Confirm the focused suite passes
on the project machine before closing AI2.7.
