EZEE AI2.8c overlay (needs AI2.8b applied). No apply script: no database or permission changes.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_8a_learning_lab.py backend\tests\test_ai2_8b_experiments.py backend\tests\test_ai2_8c_checks.py backend\tests\test_p22b2_benchmark_reports.py backend\tests\test_p21d2_lifecycle_proposals.py

AI2.8c: benchmark regression detection (GET /api/v1/learning/regressions) and a what-if simulation
(POST /api/v1/learning/what-if: remove_model_ids, disable_runtimes, free_vram_mb, free_ram_mb). Both only read.
Not included: a screen (AI2.11) and a sandbox runner for experiments.
