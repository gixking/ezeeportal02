EZEE AI2.3 TEST RESTORE

The supplied handoff archive contains the original AI2.3 test module, but the
working copy reported by PowerShell is empty. This overlay restores the
focused test module and replaces the invalid always-dead process mock with a
process that is alive on its first poll and exits during startup.

Instructions:
1. Extract this ZIP into the EZEE PORTAL project root.
2. Run:
   backend\.venv\Scripts\python.exe restore_ai2_3_tests.py
3. Run only the restored tests:
   backend\.venv\Scripts\python.exe -m pytest -v backend\tests\test_ai2_3_resources.py

This does not modify application/runtime code or the roadmap.
