EZEE AI2.10c overlay (needs AI2.10b). No apply script: no database or permission changes.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_10a_placement.py backend\tests\test_ai2_10b_capabilities.py backend\tests\test_ai2_10c_artifacts.py backend\tests\test_p17t3_lan_nodes.py

Fetches ComfyUI outputs from a paired node with a SHA-256 check. Guide: docs\user\DISTRIBUTED_COMPUTE.md
Still not in W11: sending input files to a node, remote cancel.
