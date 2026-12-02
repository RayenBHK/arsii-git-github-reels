# Meet Your Robot

ARSII Git/GitHub follow-up · Reel 02, Scene 01 · 00:00–00:09 · 1080 × 1920 · 30 fps

The laptop pushes code to a repository with a workflow configured for push events. A GitHub-hosted runner starts the build, the laptop powers off, and the runner finishes the build and test steps.

## Scene 2 — Workflow triggers

00:09–00:20. Each configured event sends its own pulse into the workflow and starts a separate example run. The examples are push, pull request, and schedule.

## Scene 3 — Jobs and runners

00:20–00:32. The workflow branches into independent build and test jobs on separate GitHub-hosted runners. The test job keeps running after the build finishes.

## Scene 4 — Steps and reusable actions

00:32–00:44. The test job shows checkout, install, and test running in sequence on the same runner. The checkout step uses a reusable action. The install and test steps run shell commands.

## Scene 5 — Read the workflow

00:44–01:00. The animation highlights the trigger, test job, hosted Ubuntu runner, and steps in the accompanying ci.yml example.

## Scene 6 — From code to users

01:00–01:07. A change travels from pull request through review and checks to production, previewing Part 3.

The six scenes are assembled in ARSII-Reel-02-Meet-Your-Robot.mp4. The 67-second cut and the individual exports are silent. Use [Voiceover-Script.md](Voiceover-Script.md) to record narration. Open `index.html` in a browser for a looping preview. Edit its HyperFrames timeline to change the timing or copy.

[GitHub Docs on workflow triggers](https://docs.github.com/en/actions/concepts/workflows-and-actions/workflows) · [GitHub Docs on hosted runners](https://docs.github.com/en/actions/concepts/runners/github-hosted-runners)
