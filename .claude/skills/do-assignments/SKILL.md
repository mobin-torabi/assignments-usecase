---
name: do-assignments
description: Check the assignments inbox and complete any new assignment or exam to a ready-to-submit standard. Use when the user says things like "check the folder", "check my assignments", "do my assignments", "any new assignment?", or otherwise asks to process the watch folder.
---

# Do Assignments

On-demand workflow: scan the watch folder for new assignments/exams, complete each
one to the user's standard, and place a polished, ready-to-submit file in the Done
folder.

> This skill is intentionally **generic**. All personal/identifying details and
> learned conventions live in a local, untracked file — see "Personalization".

## Personalization (load first, onboard if missing)

Personal settings live next to this skill in **`profile.local.md`** (git-ignored —
never committed or shared). `profile.example.md` shows its shape.

On every run, load `profile.local.md`. **If it does not exist, onboard first:** ask
the user the questions below, write the answers into a new `profile.local.md`,
confirm, then continue. Treat `profile.local.md` as the authoritative rubric.

Onboarding questions:
1. Name to put on finished work (headers / file names).
2. Watch (inbox) and Done (output) folder paths — default `NewAssignments/` and
   `DoneAssignments/` in this project.
3. Default language rule (e.g. "match the assignment's own language").
4. Default output format (e.g. Word `.docx`, PDF, code).
5. Voice / style: how the writing should sound.
6. Finished-file naming convention.
7. Any starting per-course conventions (optional; more are learned over time).

## Folder organization

Watch folder is organized **by course, then assignment**:
`<Watch>/<Course>/<Assignment>/`. **Mirror the same structure** under
`<Done>/<Course>/<Assignment>/` — one folder per assignment, grouped by course.

## Procedure

1. List the watch folder, walking into each `<Course>/<Assignment>` folder.
2. An assignment is **new** if its folder name does **not** end in `-done`. If
   unsure whether something was already done, ask before redoing it.
3. **If an assignment is unclear, ask the user before starting it.**
4. For each new assignment/exam:
   - Read and fully understand it (open every file: prompts, attachments, data).
   - Follow any per-assignment README/note beside it (it overrides defaults).
   - Complete it per the loaded `profile.local.md` rubric.
   - Save the finished file into the mirrored `<Done>/<Course>/<Assignment>/`.
   - Do **not** modify the originals.
   - **Mark done:** rename the source folder to append `-done`.
   - **Redo trigger:** if the user removes `-done`, redo as a new version
     (increment the version number; don't overwrite the previous finished file).
5. Report a short summary: what was found, what was done, exact output path(s).
6. **Auto-learn on approval (without being asked):** when the user approves a
   result, or gives corrections you apply and they accept, fold any new reusable
   convention into **`profile.local.md`** (never into this committed file). Briefly
   tell the user what you added.

## Handling multiple assignments

Do them **one at a time (sequential)** — one isolated sub-agent per assignment, never
in parallel (quality over speed). Scan and list the inbox first, then dispatch one
by one, and give a single consolidated summary with all output paths at the end.

## Delivery

Ready file in the Done folder. **Never auto-submit** — the user does the final
submit click.

## Rubric

The working rubric (language, format, depth, voice, naming, headers, per-course
conventions, verification steps, etc.) lives entirely in `profile.local.md`. Keep
it there; never write personal specifics into this committed file. Update
`profile.local.md` whenever the user adds or changes a rule, and confirm back.

## Privacy

Everything that identifies the user or reflects their personal preferences stays in
`profile.local.md`, which is git-ignored. This committed skill must stay generic.
