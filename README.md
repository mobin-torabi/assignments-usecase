# Assignments Use-Case

An on-demand helper that completes new assignments/exams to a ready-to-submit standard.

## How to start it

Double-click **`Start-Assignments.bat`**.

A terminal opens and starts an interactive Claude Code session that:

- Scans the **`NewAssignments`** folder for anything new.
- Completes each new assignment/exam following the rubric.
- Saves the finished, ready-to-submit file into **`DoneAssignments`**.
- Tells you which assignment it's working on.
- **Asks you** if something is unclear or not covered by the rubric.
- Lets you **type extra notes** for a specific assignment at any time (just type in
  the terminal and press Enter).

To finish, press `Ctrl+C` or type `/exit`.

## Folders

| Folder | Purpose |
| --- | --- |
| `NewAssignments` | Drop new assignments / exams here (the inbox). |
| `DoneAssignments` | Finished, ready-to-submit files appear here. Originals are never changed. |

## The rules (rubric)

How assignments get done is defined by the **`do-assignments`** skill at:

```
C:\Users\Asus\.claude\skills\do-assignments\SKILL.md
```

It lives there (not in this folder) so you can also just say **"check the folder"** in
any Claude Code session, not only via the launcher.

### Adding or changing a rule

Tell Claude, e.g. *"add a rule: always include references"* — it will update the
**Rubric** section of the skill file and confirm. You don't edit anything by hand.

## Without the launcher

You don't need the launcher. In any Claude Code session you can just say:

- "check the folder" / "do my assignments" -> runs the same workflow.
