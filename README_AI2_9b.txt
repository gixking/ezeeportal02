EZEE AI2.9b overlay (needs AI2.9a). No apply script: the new plugin_record table is a normal migration.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_9a_connectivity.py backend\tests\test_ai2_9b_plugins.py

AI2.9b: plugin manifests at /api/v1/plugins (register, enable, disable, uninstall). No plugin code is loaded or run.
No isolated check is connected yet, so no plugin can be enabled in the running app.
Next: AI2.9c webhooks and OpenAPI contract.
