EZEE AI2.2 overlay — W2 Runtime Adapters and Compatibility

Scope:
- Hardens llama.cpp startup with a bounded readiness check and process-failure cleanup.
- Ensures terminate -> kill is followed by a bounded process wait.
- Makes runtime status and compatibility reads loopback-only, like the mutating runtime routes.
- Adds real-adapter contract and failure-containment tests.
- Records AI2.1 user confirmation and AI2.2 delivery in MASTER_ROADMAP / AI2 progress log.

Apply:
1. Close EZEE PORTAL.
2. Extract this ZIP over the EZEE PORTAL project root.
3. Run: backend\.venv\Scripts\python.exe apply_ai2_2.py

Verify (PowerShell, from the project root):
  backend\.venv\Scripts\python.exe -m compileall -q backend\src\ezee_portal\runtime_adapters.py backend\src\ezee_portal\runtime_routes.py backend\tests\test_ai2_2_runtime_contracts.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_2_runtimes.py backend\tests\test_ai2_2_runtime_contracts.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests
  backend\.venv\Scripts\python.exe tools\roadmap_status.py

Before starting the portal after applying any overlay, run:
  backend\.venv\Scripts\python.exe tools\verify_migrations.py --db "D:\EZEE PORTAL DATA\ezee_portal.db"
Expected: RESULT: OK

Notes:
- The sandbox used to prepare this overlay does not have the keyring dependency installed; a complete pytest run is not claimed here.
- AI2.2 remains unchecked until the updated test output is returned.
- No runtime binary is installed, no model is loaded, and no database migration is added.
