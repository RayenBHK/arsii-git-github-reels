# ARSII Git & GitHub reels

This repository holds the editable HTML and exported MP4s for Reel 0 and the three follow-up reels. Reel 0 has ten scenes. Reels 1–3 have six each.

| Folder | Contents |
| --- | --- |
| `assets/` | Shared ARSII logo, fonts, font licenses, and GSAP |
| `reel-00/`, `reel-01/`, `reel-02/`, `reel-03/` | The individual reels and their storyboards |
| `reel-*/scenes/scene-*/` | Editable `index.html`, render settings, and any assets specific to that scene |
| `reel-*/videos/` | The full MP4 for each reel |
| `reel-*/videos/scenes/` | The 28 individual scene MP4s |
| `reel-00/Voiceover-Script.md` | Timed narration script for the silent Reel 0 cut |
| `reel-02/examples/` | The `ci.yml` example shown in Reel 2 |
| `reel-03/media/` | Reel 3’s English narration mix, captions, cover, and voice credits |

## Edit a scene

1. Clone the repository and create a branch for the change.
2. Edit the scene’s `index.html` in your editor. Open it in Chrome to preview the animation. Keep the folder structure so the preview can load the shared fonts, logo, and GSAP.
3. Export the changed scene and review the MP4. Commit the HTML and any assets it uses. Add the new scene MP4 when you want reviewers to have the rendered cut.
4. Open a pull request so the team can review the edit. Update the full-reel MP4 after assembling the approved scenes.

## Export an edited scene

The helper uses HyperFrames. You’ll need Node.js 24 with npm, Chrome or Chromium, and FFmpeg available on your machine. From the repository root, run the following command to export Reel 3, Scene 4.

```bash
bash scripts/render-scene.sh 03 04
```

The preview MP4 goes to `renders/`. Once it looks right, copy it over the corresponding scene export under `reel-03/videos/scenes/`. If the renderer needs help finding Chrome, set `HYPERFRAMES_BROWSER_PATH` to the browser’s executable path when running the command.

The full-reel MP4s for Reels 0, 1, and 2 are silent. Reel 0 has a timed script for recording its narration. Reel 3’s full MP4 includes captions and English narration. Its individual scene exports include the on-screen captions. When updating the full Reel 3 cut, use the narration mix under `reel-03/media/` and preserve the scene timings, or retime the narration and captions if a scene’s duration changes.

## Put the project on GitHub

Create an empty repository for the project. Use a private repository if the team wants to review the reels before publishing. Push the contents of the folder that contains this README, and invite the team as collaborators.

```bash
git init -b main
git add .
git commit -m "Add ARSII reel sources and exports"
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```

The included videos fit GitHub’s standard file limits. [GitHub Docs on file limits](https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github) · [GitHub Docs on uploading an existing project](https://docs.github.com/en/get-started/git-basics/adding-locally-hosted-code-to-github)
