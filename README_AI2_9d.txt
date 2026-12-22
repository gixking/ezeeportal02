EZEE AI2.9d overlay (needs AI2.9c). No apply script: no database or permission changes.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_9a_connectivity.py backend\tests\test_ai2_9b_plugins.py backend\tests\test_ai2_9c_webhooks.py backend\tests\test_ai2_9d_sdk.py

GET /api/v1/sdk lists the plugin, runtime and agent contracts (version 1.0).
A plugin manifest may now name its SDK version; an incompatible one is refused. No plugin code is loaded.
