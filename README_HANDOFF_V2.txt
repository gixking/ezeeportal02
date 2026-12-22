HANDOFF BUILDER v2 - overlay
Changed: tools/make_handoff_zip.py, tools/MAKE_HANDOFF_ZIP.bat, tools/MAKE_HANDOFF_ZIP_WITH_CHECKS.bat (new)

Unzip over the project root (C:\EZEE PORTAL). Nothing else changes. Then run tools\MAKE_HANDOFF_ZIP.bat
(or tools\MAKE_HANDOFF_ZIP_WITH_CHECKS.bat for a slow version that also runs pytest, tsc and vitest).

New files inside the handoff ZIP (handoff\):
  INTEGRITY_CHECK.md   migrations applied in YOUR database but missing from the code; i18n keys used but not defined;
                       files that got shorter since the last handoff (a stale overlay overwrote newer work)
  DB_SCHEMA.sql        real table definitions of your database. Schema only, never row data. Opened read-only.
  TOOLCHAIN.txt        pip freeze of backend\.venv and npm ls of frontend
  DELIVERY_HISTORY.txt every delivery note / apply script ever left at the root (also those not shipped), with its "Changed:" line
  HASHES.txt           sha1 of every included file
Progress is printed at every step (6 steps, normally under 10 seconds without --checks).
Also: the newest 8 delivery notes are kept (was 3); LATEST_TEST_RESULTS.txt holds real test output when --checks is used.
If the database is not found automatically: set HANDOFF_DB=C:\path\ezee_portal.db before running the .bat.
Verify: python tools\make_handoff_zip.py   (prints an INTEGRITY line at the end).
