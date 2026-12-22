EZEE AI2.1b — Model registry scanner coverage

This is a focused extension to the already-integrated AI2.1 (W1) model registry.
It makes recognised alternate/unsafe model-weight formats visible as UNSUPPORTED
instead of silently skipping them. The scanner never loads or executes them.
It also records config.json and the Safetensors shard index in Hugging Face
side-file metadata. No migration, database schema, runtime, frontend, or version
change is included.

1. Close EZEE PORTAL.
2. Extract this ZIP over the EZEE PORTAL project folder.
3. From that folder, run in PowerShell:

   backend\.venv\Scripts\python.exe apply_ai2_1b.py
   backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_1_model_registry.py
   backend\.venv\Scripts\python.exe -m pytest -q backend\tests
   backend\.venv\Scripts\python.exe tools\verify_migrations.py --db "D:\EZEE PORTAL DATA\ezee_portal.db"

The migration check must print RESULT: OK before starting the app.
The roadmap records AI2.0 as accepted from your confirmation and the latest
handoff test log (3176 passed, 38 skipped, 0 failed). AI2.1 remains unchecked
until you send the updated test output for this overlay.

Backups ending in .before_ai2_1b are created before each changed file is patched.
The script checks exact anchors and can be safely run again.
