EZEE AI2.1 overlay: model library, registry and scanner (backend only; screen is AI2.11).
1. Close the portal. Extract this ZIP over the EZEE PORTAL folder.
2. In PowerShell, in that folder:
   backend\.venv\Scripts\python.exe apply_ai2_1.py
   backend\.venv\Scripts\python.exe -m pytest -q backend\tests
3. Send the test output. Copies of the patched files are kept as *.before_ai2_1.
Files: backend/src/ezee_portal/model_registry.py, model_registry_routes.py,
backend/tests/test_ai2_1_model_registry.py, docs/user/MODEL_REGISTRY.md, apply_ai2_1.py
