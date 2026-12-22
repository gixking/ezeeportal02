EZEE AI2.10a overlay (needs AI2.9d). No apply script: no database or permission changes.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_10a_placement.py

GET /api/v1/placement?kind=ollama|comfyui|benchmark (this computer only) suggests a paired node checked OK in the last 10 minutes.
Advice only. Not included: artifact transfer, remote cancel, hardware or load discovery.
