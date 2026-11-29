# From Code to Users

ARSII Git/GitHub follow-up · Reel 03 · 70 seconds · 1080 × 1920 · 30 fps

The reel follows a fictional cart fix from a pull request to a production release. The visual example uses Build 42 for staging and production. The team restores Build 41 in the rollback example.

| Time | Scene | Picture |
| --- | --- | --- |
| 00:00–00:09 | The pull request | A developer opens a pull request to fix a shopping cart total. The change targets main. |
| 00:09–00:22 | Review and required checks | A teammate reviews the change while CI builds and tests it. The protected branch permits a merge once the configured requirements are met. |
| 00:22–00:33 | Merge and package | The pull request merges into main. The release pipeline packages the app as Build 42. |
| 00:33–00:47 | Staging and smoke tests | Build 42 goes to staging. Smoke tests confirm the app loads and the corrected total appears. |
| 00:47–01:02 | Production and rollback | Production receives Build 42. A simulated error spike prompts the team to restore Build 41, the previous healthy version. |
| 01:02–01:10 | The complete path | The complete release path lights up. A final callout recaps review, tests, release, and verification. |

## Narration

### 00:00–00:09 · The pull request

Your pull request is open. What has to happen before users see your change?

### 00:09–00:22 · Review and required checks

A teammate reviews the diff while CI builds the app. Then the automated tests run. Branch protection can require review and passing checks before merge.

### 00:22–00:33 · Merge and package

Once both are green, we merge into main. The release pipeline packages the app as Build 42.

### 00:33–00:47 · Staging and smoke tests

We deploy Build 42 to staging first. A smoke test checks that the app loads. The cart total is correct. Then it’s ready to promote.

### 00:47–01:02 · Production and rollback

The same build goes to production. Now we watch error rates. If the release causes errors, the team can roll back. Here, they restore Build 41, the last healthy version.

### 01:02–01:10 · The complete path

One change, from pull request to production. Review it. Test it. Release it. Verify it.

## Source and production notes

The English narration is synthesized locally with Piper using the LibriTTS-R medium model. The ARSII logo and colors come from the local 2025 club charter. Captions are in the video and available in SRT format. Open a scene’s HTML for a looping visual preview. Edit the scene’s index.html directly and use the render script documented in the repository README.

[GitHub Docs on protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) · [Piper voice model](https://huggingface.co/rhasspy/piper-voices/tree/main/en/en_US/libritts_r/medium) · [LibriTTS-R by Koizumi et al., CC BY 4.0](https://www.openslr.org/141/)
