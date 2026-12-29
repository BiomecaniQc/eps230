#!/usr/bin/env python3
"""Export the lectures' PDFs, with videos that play inside the slides.

For each lecture (`cours-*`):
  1. make the missing video posters (see main_make_posters.py);
  2. compile `main.typ` twice, with `typst` or else the tinymist bundled with
     VS Code: `cours-N.pdf` (projected version) and `cours-N_etudiants.pdf`
     (student version: white pages, no background lines);
  3. turn the links to video files into Movie annotations, so Okular plays the
     video inside the slide instead of an external player.

Usage:
    python3 main_export_pdf.py              # every lecture (cours-*)
    python3 main_export_pdf.py cours-1 ...  # only these lectures
    python3 main_export_pdf.py --redo-posters  # remake every poster too

The video is referenced by its relative path: keep the PDF next to media/.
Link flags from the #video helper are understood: ?loop -> repeat.
Standard library only (plus ffmpeg for the posters).
"""
import argparse
import re
import shutil
import subprocess
import sys
from pathlib import Path

from main_make_posters import ROOT, VIDEO_EXT, lecture_folders, make_posters

# Output PDFs: (file name suffix, Typst inputs). The template reads the
# `version` input (sys.inputs) to make the student version.
VERSIONS = [
    ("", {}),
    ("_etudiants", {"version": "etudiants"}),
]


def compilers():
    """Commands that compile Typst: typst on the PATH, then VS Code's tinymist."""
    found = []
    if typst := shutil.which("typst"):
        found.append([typst, "compile"])
    if tinymist := shutil.which("tinymist"):
        found.append([tinymist, "compile"])
    extensions = Path.home() / ".vscode" / "extensions"
    for tinymist in sorted(extensions.glob("myriad-dreamin.tinymist-*/out/tinymist"), reverse=True):
        found.append([str(tinymist), "compile"])
    return found


def compile_pdf(lecture, pdf, inputs):
    """Compile the lecture's main.typ into `pdf`, with the Typst `inputs`.
    Returns True on success."""
    source = lecture / "main.typ"
    if not source.is_file():
        return False
    input_args = [arg for key, value in inputs.items() for arg in ("--input", f"{key}={value}")]
    for command in compilers():
        print(f"  compiling {pdf.name} with {Path(command[0]).name}...")
        result = subprocess.run(command + ["--root", str(ROOT), *input_args, str(source), str(pdf)])
        if result.returncode == 0 and pdf.is_file() and pdf.stat().st_size > 0:
            return True
        pdf.unlink(missing_ok=True)
    return False


def embed_videos(path):
    """Embed the video links of one PDF. Returns a message for the user."""
    data = path.read_bytes()

    # Find link annotations whose URI is a video file
    link_re = re.compile(rb"(\d+) 0 obj\s*<<(/Type/Annot/Subtype/Link(?:(?!endobj).)*?)>>\s*endobj", re.S)
    new_objs = []
    for m in link_re.finditer(data):
        body = m.group(2)
        uri = re.search(rb"/URI\(([^)]*)\)", body)
        rect = re.search(rb"/Rect\[([^\]]*)\]", body)
        if not uri or not rect:
            continue
        target, _, query = uri.group(1).decode("latin-1").partition("?")
        if not target.lower().endswith(VIDEO_EXT):
            continue
        flags = set(query.split("&")) if query else set()
        x0, y0, x1, y1 = (float(v) for v in rect.group(1).split())
        mode = "/Repeat" if "loop" in flags else "/Once"
        sp = re.search(rb"/StructParent \d+", body)
        obj = (
            f"{m.group(1).decode()} 0 obj\n"
            f"<</Type/Annot/Subtype/Movie/Rect[{rect.group(1).decode()}]/Border[0 0 0]/F 4"
            f"{sp.group(0).decode() if sp else ''}"
            f"/T({target})/Contents({target})"
            f"/Movie<</F({target})/Aspect[{round(x1 - x0)} {round(y1 - y0)}]/Poster false>>"
            f"/A<</ShowControls true/Mode{mode}>>>>\nendobj\n"
        ).encode("latin-1")
        new_objs.append((int(m.group(1)), obj))

    if not new_objs:
        return "no video links"

    # Previous trailer and xref position
    trailer = data[data.rindex(b"trailer") :]
    prev = int(re.findall(rb"startxref\s+(\d+)", data)[-1])
    size = re.search(rb"/Size (\d+)", trailer).group(1).decode()
    keep = "".join(
        m.group(0).decode("latin-1")
        for key in (rb"/Root \d+ 0 R", rb"/Info \d+ 0 R", rb"/ID\s*\[[^\]]*\]")
        if (m := re.search(key, trailer))
    )

    # Append the incremental update
    out = bytearray(data if data.endswith(b"\n") else data + b"\n")
    offsets = []
    for num, obj in new_objs:
        offsets.append((num, len(out)))
        out += obj
    xref_pos = len(out)
    out += b"xref\n"
    for num, off in sorted(offsets):
        out += f"{num} 1\n{off:010d} 00000 n\r\n".encode()
    out += f"trailer\n<</Size {size}{keep}/Prev {prev}>>\nstartxref\n{xref_pos}\n%%EOF\n".encode("latin-1")

    path.write_bytes(out)
    return f"{len(new_objs)} video(s) embedded"


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("lectures", nargs="*", help="Lecture folders, e.g. cours-1 (default: all)")
    parser.add_argument("--redo-posters", action="store_true", help="Remake the posters that already exist")
    args = parser.parse_args()

    if shutil.which("ffmpeg") is None:
        sys.exit("ffmpeg not found: install it first (needed for the posters).")

    failed = []
    for lecture in lecture_folders(args.lectures):
        print(f"{lecture.name}:")
        if not (lecture / "main.typ").is_file():
            print("  no main.typ, skipped")
            continue
        made = make_posters(lecture, force=args.redo_posters)
        if made:
            print(f"  {made} poster(s) made")
        for suffix, inputs in VERSIONS:
            pdf = lecture / f"{lecture.name}{suffix}.pdf"
            if not compile_pdf(lecture, pdf, inputs):
                print(f"  compilation of {pdf.name} failed")
                failed.append(pdf.name)
                continue
            print(f"  {pdf.name}: {embed_videos(pdf)}")

    if failed:
        sys.exit(f"Failed: {', '.join(failed)}")


if __name__ == "__main__":
    main()
