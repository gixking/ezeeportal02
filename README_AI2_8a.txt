EZEE AI2.8a overlay (needs AI2.7). Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe apply_ai2_8a.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_8a_learning_lab.py backend\tests\test_ai2_0_action_policy.py

AI2.8a: pattern mining, learning proposals, priority. API: /api/v1/learning/patterns and /proposals.
Next: AI2.8b sandbox experiments, rollback test, promotion. AI2.8c regression detection and simulation.
