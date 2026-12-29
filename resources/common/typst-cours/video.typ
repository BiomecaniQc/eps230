#import "config.typ": is-student

/// Shows a video as its poster image, linked to the video file.
///
/// The poster is the first frame, made beforehand by
/// `scripts/main_make_posters.py` (`media/x.mp4` -> `media/x_poster.jpg`).
/// Clicking it opens the video in an external player. To play it inside the
/// slide in Okular, export the PDF with `python3 scripts/main_export_pdf.py
/// cours-N` (it also makes the posters). pdfpc plays it in the slide without
/// that step.
///
/// The PDF must stay in the course folder, next to the video files: the link
/// is relative to it.
///
/// In the student version (see config.typ), there is no link, since students
/// don't get the video files. The poster is hidden like the other images, unless
/// `student-images: true` is given to `biomecaniqc-lecture`.
///
/// Setup, once in `main.typ`:
/// ```typ
/// #let video = video.with(base: path("."))
/// ```
/// Then:
/// ```typ
/// #video("media/M_error.mp4", height: 80%)
/// ```
///
/// - file (str): The video, relative to the course folder (where `main.typ`
///   and the PDF are), e.g. `"media/M_error.mp4"`.
/// - base (path): The course folder. Must be `path(".")` written in `main.typ`,
///   so that it is resolved from there; it can't be given a default here.
/// - autostart (bool): Starts the video when the slide is shown (pdfpc only).
/// - loop (bool): Plays the video in a loop (pdfpc, and Okular after
///   `main_export_pdf.py`).
/// - ..args (any): Passed on to `image` for the poster, e.g. `height: 80%`.
/// -> content
#let biomecaniqc-video(
  file,
  base: none,
  autostart: false,
  loop: false,
  ..args,
) = {
  assert(
    type(base) == path,
    message: "video: add `#let video = video.with(base: path(\".\"))` in main.typ",
  )
  // repr(path(".")) gives `path("/…")`: the course folder, from the Typst root
  let base = repr(base).slice(6, -2).trim("/", at: end)
  let poster = path(base + "/" + file.replace(regex("\.mp4$"), "_poster.jpg"))
  let flags = (if autostart { "autostart" }, if loop { "loop" }).filter(f => (
    f != none
  ))
  // The link is relative to the PDF, which sits in the course folder
  let dest = if flags.len() > 0 { file + "?" + flags.join("&") } else { file }
  let poster-image = box(image(poster, ..args))
  if is-student {
    poster-image
  } else {
    link(dest, poster-image)
  }
}
