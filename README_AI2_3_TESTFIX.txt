EZEE AI2.3 focused test correction

Purpose:
Fixes the AI2.3 resource test double. The old fake process reported itself exited
on its very first poll, so start() correctly rejected it before the test could
exercise crash cleanup. The replacement fake process is initially alive and
then exits during startup. The test now verifies:
- oversized models are rejected without reserving resources;
- a process crash during startup fails closed;
- the reservation is released and the adapter drops its process reference.

No production runtime code or roadmap status is changed.

Apply (from the EZEE PORTAL project root, after extracting this ZIP there):
  backend\.venv\Scripts\python.exe apply_ai2_3_testfix.py

Focused verification:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_3_resources.py

Then full regression:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests

Expected focused result: 2 passed.
The full suite must complete with 0 failed before AI2.3 is marked complete.
