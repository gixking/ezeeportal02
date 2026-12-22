EZEE AI2.11i overlay: Network and extensions screen (EN/FA). Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11i.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
Then open the menu group "AI workspace" > "Network and extensions".
