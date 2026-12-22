EZEE AI2.11k overlay: Action policy screen (EN/FA), W8. Needs AI2.0 and AI2.11j. Version stays 0.74.0.
Close the portal, extract over EZEE PORTAL, then from the project folder:
  python apply_ai2_11k.py
  backend\.venv\Scripts\python.exe -m pytest backend\tests\test_ai2_11k_policy_routes.py backend\tests\test_ai2_0_action_policy.py -q
  cd frontend
  npm run build
  npx vitest run
Then open menu group 'System' > 'Action policy'.
