@echo off
title Assignments Use-Case - Claude Code
cd /d "D:\Mobin\Automation Programs\Assignments-usecase"

where claude >nul 2>nul
if errorlevel 1 (
  echo.
  echo  [!] Could not find the "claude" command.
  echo      Make sure Claude Code is installed and this terminal can run "claude".
  echo.
  pause
  exit /b 1
)

echo ============================================================
echo   ASSIGNMENTS USE-CASE
echo ============================================================
echo   Watch folder : NewAssignments
echo   Done  folder : DoneAssignments
echo.
echo   I'll scan for new assignments and prepare ready-to-submit
echo   files. This is an interactive session: I'll tell you which
echo   assignment I'm on, ask if anything is unclear, and you can
echo   type extra notes at any time. Type your message and press
echo   Enter to talk to me. Exit with Ctrl+C or /exit.
echo ============================================================
echo.

claude "Run the do-assignments skill now: scan the NewAssignments folder, and for each new assignment or exam, complete it to a ready-to-submit standard following the rubric, saving the finished file into DoneAssignments. As you work, announce which assignment you are on. If anything is unclear or not covered by the rubric, ask me before finalizing that assignment. I may type extra notes for a specific assignment at any time - incorporate them."

echo.
echo ------------------------------------------------------------
echo  Session ended.
pause
