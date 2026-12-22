EZEE AI2.11f overlay: Agent tasks screen (EN/FA). Needs AI2.6 and AI2.11e. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11f.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
Then open the menu item "Agent tasks". Guide: docs\user\AGENT_TASKS.md
