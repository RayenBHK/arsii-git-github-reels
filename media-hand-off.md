Your contributor should **edit the HTML scenes, render them in order, and assemble one full MP4**. For this repo, there’s one easy-to-miss step. **Reels 01 and 02 open each scene after the first with a still image from the previous scene.** If those images keep the old branding, the old logo or colors will flash between scenes.

## 1. Accept the invite and clone the repo

On your side, go to **Settings → Collaborators → Add people**. Once your contributor accepts the invitation, they can clone the private repo and work on their own branch. [GitHub’s collaborator guide](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/repository-access-and-collaboration/inviting-collaborators-to-a-personal-repository)

They’ll need **Git, Bash, Node.js 24 with npm, Chrome or Chromium, and FFmpeg with `ffprobe`**. The repo’s render script downloads the pinned HyperFrames version through `npx`. [Repo setup and render instructions](https://github.com/RayenBHK/arsii-git-github-reels#export-an-edited-scene)

```bash
git clone https://github.com/RayenBHK/arsii-git-github-reels.git
cd arsii-git-github-reels
git switch -c theme/reel-02
```

## 2. Edit the logo and colors

Use **Reel 02** as the example below. Open its first scene’s `index.html` in an editor and in Chrome. Save and refresh Chrome to preview the changes.

- **Logo for just Reel 02:** Add the new PNG as `assets/reel-02-logo.png`. In each of Reel 02’s six HTML scenes, change the logo’s `src` to `../../../assets/reel-02-logo.png` and update the `alt` text if the brand name changes. For a series-wide rebrand, replace the shared `assets/arsii-logo.png` and re-export all affected reels.
- **Colors:** Edit the CSS in each scene’s `index.html`. Start with the variables near `:root`, then check hard-coded colors in gradients, borders, SVGs, and animation settings. Approve one scene’s look before applying it to the rest.
- **Timing:** Keep the scene durations and order so the existing `Voiceover-Script.md` still matches. A theme-only edit can keep all the existing animation timings.

## 3. Render and assemble the reel

From the repo root, paste this into **Bash**. It renders Reel 02’s six scenes in order and refreshes each transition image before rendering the next scene.

```bash
(
  set -e
  mkdir -p renders
  : > renders/reel-02-clips.txt

  for scene in 01 02 03 04 05 06; do
    clip="reel-02-scene-$scene.mp4"
    bash scripts/render-scene.sh 02 "$scene" "renders/$clip"
    printf "file '%s'\n" "$clip" >> renders/reel-02-clips.txt

    if [[ "$scene" != 06 ]]; then
      next=$(printf '%02d' "$((10#$scene + 1))")
      frames=$(ffprobe -v error -select_streams v:0 \
        -show_entries stream=nb_frames -of csv=p=0 "renders/$clip")

      ffmpeg -v error -y -i "renders/$clip" \
        -vf "select=eq(n\,$((frames - 1)))" -frames:v 1 -update 1 \
        "reel-02/scenes/scene-$next/assets/scene-$scene-end.png"
    fi
  done

  ffmpeg -v error -y -f concat -safe 0 -i renders/reel-02-clips.txt \
    -map 0:v:0 -c:v copy -movflags +faststart \
    renders/Reel-02-Silent.mp4
)
```

Reel 01 uses the same transition-image workflow. Reels 00 and 03 can skip the PNG extraction. Reel 00 has ten scenes. I verified the last-frame extraction and the concat step on the existing Reel 02 clips. The assembled file was **67 seconds at 1080 × 1920**. [FFmpeg concat documentation](https://ffmpeg.org/ffmpeg-formats.html#concat)

## 4. Finish the Instagram version and hand it back

1. **Add your voiceover if this post uses narration.** Import the silent master into a video editor, record or place your narration using the [Reel 02 voiceover script](https://github.com/RayenBHK/arsii-git-github-reels/blob/main/reel-02/Voiceover-Script.md), and line up each cue with the picture. Export `Reel-02-Instagram.mp4` as **H.264 MP4, 1080 × 1920, 30 fps**, with AAC audio for narration. For a silent post, the assembled MP4 is ready for review as-is.
2. **Watch the actual export on a phone.** Check for flashes of the old branding, readable text, and voiceover sync if included. Preview it in Instagram to check whether the app’s controls cover any important text or logos. If the reel has a branded cover, refresh that too.
3. **Open a pull request.** Include the edited HTML, logo asset, refreshed transition PNGs, and approved scene and master MP4s in the repo’s existing `videos` folders. `renders/` is ignored by Git, so copy approved exports out of it before committing. Give the person posting the **exact final MP4** to upload, along with the cover if you’re using one.
