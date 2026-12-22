EZEE AI2.11b overlay: Runtimes screen (EN/FA). Needs AI2.11a. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11b.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass (sandbox: 5 new tests, no failures).
Then open the menu item "Runtimes": check status, try Compatibility with a model. Start/Stop needs a model and the confirmation box. Guide: docs\user\RUNTIMES.md
