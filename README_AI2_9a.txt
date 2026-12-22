EZEE AI2.9a overlay. No apply script: no database or permission changes.
Close the portal, extract over EZEE PORTAL, then run:
  backend\.venv\Scripts\python.exe -m pytest -q backend\tests\test_ai2_9a_connectivity.py

AI2.9a: GET /api/v1/connectivity/states gives separate ok / problem / unknown states for network, proxy,
provider, model, sign-in and rate limit, from the last 30 minutes of the AI connection log. Read only, no polling.
Not included: a screen (AI2.11), plugin manifests and isolation, webhooks, OpenAPI contract.
