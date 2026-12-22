EZEE AI2.9c overlay (needs AI2.9b). No apply script: webhook_record is a normal migration.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_9a_connectivity.py backend\tests\test_ai2_9b_plugins.py backend\tests\test_ai2_9c_webhooks.py

Webhooks: /api/v1/webhooks (this computer only). Register shows the signing secret once. Off until enabled.
Signature: X-Ezee-Signature = sha256 HMAC of <X-Ezee-Timestamp>.<body>. Only a manual test ping is sent.
Not included: automatic event delivery, plugin/runtime/agent SDKs, a screen (AI2.11).
