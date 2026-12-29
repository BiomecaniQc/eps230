#!/usr/bin/env python3
"""Make a poster image (first frame) for every video of the lectures.

For each `cours-*/media/x.mp4` without a `x_poster.jpg`, ffmpeg extracts the
first frame next to it. The `#video` Typst helper shows that image in the slide.

Usage:
    python3 main_make_posters.py              # every lecture (cours-*)
    python3 main_make_posters.py cours-1 ...  # only these lectures
    python3 main_make_posters.py --force      # remake posters that exist
"""

import argparse
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent.parent  # the 2027 folder
VIDEO_EXT = (".mp4", ".webm", ".mov", ".avi", ".mkv", ".ogv")


def lecture_folders(names):
    """The lecture folders to process: those named, or every cours-* folder."""
    if not names:
        return sorted(p for p in ROOT.glob("cours-*") if p.is_dir())
    folders = [ROOT / name for name in names]
    missing = [f.name for f in folders if not f.is_dir()]
    if missing:
        sys.exit(f"Lecture folder(s) not found in {ROOT}: {', '.join(missing)}")
    return folders


def make_posters(lecture, force):
    """Make the missing posters of one lecture. Returns how many were made."""
    media = lecture / "media"
    if not media.is_dir():
        return 0
    made = 0
    for video in sorted(media.iterdir()):
        if video.suffix.lower() not in VIDEO_EXT:
            continue
        poster = video.with_name(f"{video.stem}_poster.jpg")
        if poster.exists() and not force:
            continue
        print(f"  {video.relative_to(ROOT)} -> {poster.name}")
        subprocess.run(
            ["ffmpeg", "-v", "error", "-y", "-ss", "0", "-i", str(video)]
            + ["-frames:v", "1", "-vf", "scale=1280:-1", str(poster)],
            check=True,
        )
        made += 1
    return made


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("lectures", nargs="*", help="Lecture folders, e.g. cours-1 (default: all)")
    parser.add_argument("--force", action="store_true", help="Remake posters that already exist")
    args = parser.parse_args()

    if shutil.which("ffmpeg") is None:
        sys.exit("ffmpeg not found: install it first.")

    for lecture in lecture_folders(args.lectures):
        print(f"{lecture.name}:")
        made = make_posters(lecture, args.force)
        print(f"  {made} poster(s) made" if made else "  nothing to do")


if __name__ == "__main__":
    main()
