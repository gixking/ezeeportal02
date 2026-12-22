EZEE AI2.11c overlay: Model resources screen (EN/FA). Needs AI2.3. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11c.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
The script also adds Model library and Runtimes to the menu if they are not there yet.
Then open the menu item "Model resources". Guide: docs\user\RESOURCES.md
