EZEE AI2.8b overlay (needs AI2.8a applied). Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe apply_ai2_8b.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_8a_learning_lab.py backend\tests\test_ai2_8b_experiments.py backend\tests\test_ai2_0_action_policy.py

AI2.8b: sandbox experiments, rollback test, promotion (POST /api/v1/learning/proposals/{id}/promote).
No sandbox runner is connected yet, so nothing can be promoted in the running app.
Next: AI2.8c regression detection and simulation.
