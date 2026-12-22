EZEE AI2.10d overlay (needs AI2.10c). No apply script: no database or permission changes.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_10a_placement.py backend\tests\test_ai2_10b_capabilities.py backend\tests\test_ai2_10c_artifacts.py backend\tests\test_ai2_10d_inputs_cancel.py backend\tests\test_p17t3_lan_nodes.py

Sends input images to a paired node and cancels its ComfyUI jobs. Guide: docs\user\DISTRIBUTED_COMPUTE.md
