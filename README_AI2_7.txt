EZEE AI2.7 overlay (needs AI2.6). Close the portal, extract over EZEE PORTAL, then run in this order:
  backend\.venv\Scripts\python.exe apply_ai2_6.py   (not yet applied in the 2026-12-21 handoff)
  backend\.venv\Scripts\python.exe apply_ai2_7.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests
Also included: a test-only fix so low RAM or disk no longer makes test_p26a2_e2e_scenarios fail at random.
