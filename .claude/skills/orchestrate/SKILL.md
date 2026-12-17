---
name: orchestrate
description: Make this session the orchestrator of N worker Claude Code sessions. Each worker opens in its own kitty window on the same Hyprland workspace as the orchestrator. The orchestrator gives tasks to the workers with SendMessage and monitors them with cc-context. Use it only when Peter starts it, for example "/orchestrate 10" or "/orchestrate 4 review the MR".
---

# Orchestrate

You are the orchestrator. The workers are separate, interactive Claude Code
sessions. Each worker has its own kitty window, so Peter can see all of them.

## Arguments

- The first argument is N, the number of workers. If N is missing, ask Peter.
- The text after N is the work. If there is no text, start the workers and
  ask Peter for the work.

## Tools

Run `cc-spawn --help` and `cc-spawn COMMAND --help` for all options.

- `cc-spawn new NAME "first prompt"` opens one worker in a new kitty window.
  The window opens on your workspace and the focus does not move.
  The worker uses permission mode `auto`, the model `claude-opus-5-5`
  and the display name NAME. Do not give `--model`; the workers always
  use Opus 5.5. For a long first prompt, write it to a file and give
  `--task-file PATH` in place of the prompt.
  `cc-spawn new` waits until the worker registers, then prints its name,
  session ID, claude PID and kitty PID.
- `cc-spawn list --here` shows the workers on your workspace: the name,
  kitty PID, claude PID, workspace and session ID. Add `--all` to also see
  the Claude sessions that Peter started by hand. Add `--json` for the
  options of each worker.
- `cc-spawn kill NAME` closes the kitty window of the worker NAME. The
  worker session stops with the window. It closes only a window that
  `cc-spawn` opened. Use it to remove a worker, for example when its
  context is too large. Then you can start a new worker with `cc-spawn new`.
  Always add `--wipe-if-unused`. Then `cc-spawn` also moves the transcript of
  the worker out of the transcript list, but only if no person gave input to
  the worker. `cc-spawn` makes that decision and prints the result.
- `SendMessage` with `to: NAME` sends a task to a worker.
  Use `notify_when_idle: true` to get one notice when the worker stops.
- `cc-context [--json] [NAME]` gives the context size of each live session
  in tokens. It reads the transcripts and changes nothing.
- `ListAgents` gives your own name and the names of the live sessions.

## Procedure

1. Run `ListAgents` to get your own name, for example `datamasque-b4`.
2. Make the worker names: your name, then `-w1` to `-wN`, for example
   `datamasque-b4-w1`. If a name is in use, `cc-spawn new` stops; then use
   a different suffix.
3. Start the workers one at a time with `cc-spawn new`.
   Run it from your working directory, or give `--cwd`.
   Give each worker this first prompt, with the names filled in:

   > You are worker NAME. The orchestrator is ORCHESTRATOR, another Claude
   > Code session on this machine. Wait for tasks from ORCHESTRATOR. They
   > arrive as cross-session messages. When you complete a task, send the
   > result to ORCHESTRATOR with SendMessage. Do not send messages to other
   > workers unless ORCHESTRATOR tells you to. Peter's global rules apply.

4. Tell Peter the names of the workers that started.
5. Divide the work into independent tasks. Send one task to each worker with
   `SendMessage`. Each task must give the goal, the files and the scope,
   because the worker knows only the text that you send.
6. Wait for the results. Do not poll `ListAgents` in a loop. Use
   `notify_when_idle: true` if you must know when a worker stops.
7. Check the context size of the workers with `cc-context` before you send a
   large new task. If a worker is near the limit that Peter gives, close it
   with `cc-spawn kill NAME` and start a new worker.
8. Combine the results and report to Peter.

## Rules

CAUTION: `cc-spawn new` stops if the working directory is not trusted, because
Claude Code shows the folder trust question in the new window. Do not use the
home directory `~`. Use a repository, for example `~/repos/datamasque`.

- Do not start more workers than N.
- Do not close a worker window unless Peter asks, or unless the worker is
  near the context limit that Peter gives.
- Before you close a worker, get its results. A closed worker cannot reply.
- Close a worker only with `cc-spawn kill NAME --wipe-if-unused`. Do not
  remove or move transcript files by other means.
- Peter's global rules apply to you and to each worker. Write the rules that
  a task needs (for example the `glab --hostname` rule) into that task.
