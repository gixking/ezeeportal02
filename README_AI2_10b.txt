EZEE AI2.10b overlay (needs AI2.10a). Adds database migration 0118.
Close the portal, back up the database, extract over EZEE PORTAL, then run from the project folder:
  backend\.venv\Scripts\python.exe apply_ai2_10b.py
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_10a_placement.py backend\tests\test_ai2_10b_capabilities.py backend\tests\test_p17t3_lan_nodes.py

Paired nodes now report CPU, RAM and video memory at pairing and at each check. Update the node computer too.
Placement accepts min_ram_mb and min_vram_mb. Guide: docs\user\DISTRIBUTED_COMPUTE.md
Still not in W11: artifact transfer, remote cancel.
