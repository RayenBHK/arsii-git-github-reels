# Read the workflow

ARSII Git/GitHub follow-up · Reel 02, Scene 05 · 00:44–01:00 · 1080 × 1920 · 30 fps

The opening picks up from Scene 4’s last frame. The animation highlights the trigger, test job, Ubuntu runner, and steps in a Node.js CI example. The ZIP includes the same `ci.yml` shown in the video. It expects a Node.js project with a committed lockfile and an npm test script. Checkout and setup-node use their documented v7 major tags.

Draft narration cue “A workflow lives in dot github, slash workflows. On defines what starts it. Jobs groups the work. Runs-on picks the runner. And steps lists what it does. This job checks out the code, sets up Node, installs dependencies, and runs tests.”

The export is silent. Open `index.html` in a browser for a looping preview.

[GitHub’s workflow syntax](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax) · [Official checkout action](https://github.com/actions/checkout) · [Official setup-node action](https://github.com/actions/setup-node)
