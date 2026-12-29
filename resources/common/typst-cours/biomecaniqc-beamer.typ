#import "@preview/touying:0.7.4": *
#import themes.university: *

#import "config.typ": is-student
#import "typography.typ": french-punctuation

/// Cover for `#pause` and co.: fades the text itself. touying's
/// `semi-transparent-cover` draws a bar over it, too short for accented
/// capitals (Ê), and its `alpha-changing-cover` straightens the apostrophes.
/// Content without text (images, ...) still gets the semi-transparent overlay.
#let fade-cover(self: none, alpha: 15%, body) = {
  if not utils._contains-text(body, false) {
    return utils.semi-transparent-cover(self: self, alpha: 100% - alpha, body)
  }
  context {
    // Reaches the quotes, which the regex skips so they stay typographic
    set text(fill: utils.update-alpha(text.fill, alpha))
    // Reaches the text with its own color (e.g. #emph)
    show regex("[^'\"]+"): it => context {
      text(fill: utils.update-alpha(text.fill, alpha), it)
    }
    body
  }
}

#let _skipped-slides = state("biomecaniqc-skipped-slides", 0)

/// Skip `count` slide numbers after the current slide. Use it when a slide of
/// the student version replaces several projected slides, so that the following
/// ones have the same number in both versions.
#let skip-slide-numbers(count) = _skipped-slides.update(count)

/// Slide template for BiomécaniQc lectures, based on touying's university
/// theme (16:9). Adds the title slide and the outline before the content.
///
/// Use it as a show rule at the top of `main.typ`:
/// ```typ
/// #show: biomecaniqc-lecture.with()
/// ```
///
/// - lecture-title (str): The name of the lecture.
/// - lecture-number (int): The number of the lecture.
/// - subtitle (content): The subtitle of the lecture.
/// - author (content): Name of the professor.
/// - institution (contet): Name of the University.
/// - contact (content): Email or phone information.
/// - logo (content): The logo of the University.
/// - lang (str): Language of the slides. With `"fr"`, adds the narrow
///   non-breaking space required before `:`, `;`, `?` and `!`.
/// - text-color (color): Color of the main text (body and title-slide
///   author/date block). Titles and the slide number keep the theme's
///   primary color.
/// - student (bool): Student version: white pages, no background lines, no
///   images, no links to the videos, and one page per slide (the last
///   animation step). Defaults to the `version` input (see
///   config.typ).
/// - body (content): The slides.
/// -> content
#let biomecaniqc-lecture(
  lecture-title: none,
  lecture-number: none,
  subtitle: none,
  author: [Benjamin Michaud],
  institution: [Université de Sherbrooke],
  contact: [Benjamin.Michaud4\@usherbrooke.ca],
  date: datetime.today(),
  lang: "fr",
  text-color: rgb("#13183e"),
  student: is-student,
  body,
) = {
  // Watermark: the logo is drawn behind the content, then faded by covering it
  // with a semi-transparent layer of the page color (Typst images have no
  // opacity setting). Raise `watermark-fade` to make the logo fainter.
  // Title and section ("=") slides show it large and centered; other slides
  // show it small in the top-right corner.
  // Student version: white pages, no background lines.
  let page-color = if student { white } else { rgb("ffffee") }

  // Background flow lines: a ribbon of `count` smooth curves crossing the page
  // from left (height `from`) to right (height `to`). Each line is shifted by
  // `spread` on the left and `spread * fan` on the right, so the ribbon opens
  // up (fan > 1) or closes (fan < 1). `wave` sets how much the lines bend.
  // Outer lines are fainter than the first one, for depth.
  let flow-lines(
    from: 80%,
    to: 40%,
    count: 6,
    spread: 2%,
    fan: 1.5,
    wave: 10%,
    color: rgb("#176B87"),
    opacity: 70%,
    thickness: 1pt,
  ) = if not student {
    for i in range(count) {
      let a = from + i * spread
      let b = to + i * spread * fan
      let w = wave * (1 + 0.1 * i)
      let fade = calc.min(opacity + i * (100% - opacity) / (count + 1), 98%)
      place(curve(
        stroke: (
          paint: color.transparentize(fade),
          thickness: thickness,
          cap: "round",
        ),
        curve.move((-5%, a)),
        curve.cubic((20%, a - w), (35%, (a + b) / 2 + w), (55%, (a + b) / 2)),
        curve.cubic(auto, (85%, b + w), (105%, b)),
      ))
    }
  }
  // Title slide: two crossing ribbons, the most visible variant.
  let lines-title = {
    flow-lines(
      from: 18%,
      to: -8%,
      count: 5,
      spread: 1.5%,
      fan: 0.6,
      wave: -6%,
      color: rgb("#448C95"),
      opacity: 65%,
    )
    flow-lines(
      from: 120%,
      to: 95%,
      count: 8,
      spread: -1.8%,
      wave: 12%,
      opacity: 55%,
      thickness: 1.4pt,
    )
  }
  // Section slides: one ribbon running under the section title.
  let lines-section = flow-lines(
    from: 15%,
    to: 12%,
    count: 7,
    spread: 2%,
    fan: 2,
    wave: 9%,
    opacity: 60%,
    thickness: 1.2pt,
  )
  // Content slides: a thin, faint ribbon along the bottom edge.
  let lines-body = flow-lines(
    from: 8%,
    to: 9%,
    count: 4,
    spread: -3pt,
    fan: 0.4,
    wave: 4%,
    opacity: 90%,
    thickness: 0.8pt,
  )

  let watermark(
    position,
    width,
    dx: 0pt,
    dy: 0pt,
    watermark-fade: 95%,
  ) = {
    place(
      position,
      dx: dx,
      dy: dy,
      image("BiomecaniQc-logo-orig.png", width: width),
    )
    place(
      rect(
        width: 100%,
        height: 100%,
        fill: page-color.transparentize(100% - watermark-fade),
      ),
    )
  }
  let watermark-corner = watermark.with(top + right, 15%, dx: -1em, dy: 1em)
  // Slide number, drawn in the page footer (the canonical place: the page
  // background is drawn before touying advances its slide counter, so it can
  // show the wrong number). utils.slide-counter gives one number per slide,
  // however many animation steps (#pause, #uncover, ...) it has. This replaces
  // the theme's footer, whose colored bands left a thin line at the bottom.
  let page-number(self) = align(right + bottom, pad(
    right: 1em,
    bottom: 6pt,
    text(
      size: 0.8em,
      fill: self.colors.primary,
      context utils.slide-counter.display(),
    ),
  )) + context {
    // Once the number is shown, so that only the next slides are affected
    let skipped = _skipped-slides.get()
    if skipped > 0 {
      utils.slide-counter.update(n => n + skipped)
      utils.last-slide-counter.update(n => n + skipped)
      _skipped-slides.update(0)
    }
  }

  show: university-theme.with(
    aspect-ratio: "16-9",
    progress-bar: false,
    config-info(
      title: if lecture-number != none [Cours #lecture-number],
      subtitle: lecture-title,
      author: author,
      date: date,
      institution: institution,
      contact: contact,
    ),
    header-right: self => {},
    config-page(
      fill: page-color,
      background: [
        #lines-body
      ],
    ),
    config-common(
      // Student version: one page per slide, showing its last animation step
      handout: student,
      slide-fn: slide.with(config: config-page(footer: page-number)),
      new-section-slide-fn: new-section-slide.with(
        config: config-page(background: [
          #lines-section
        ]),
      ),
    ),
    config-methods(
      cover: fade-cover,
    ),
    config-colors(neutral-darkest: text-color),
  )
  set text(fill: text-color)

  show image: it => if student { hide(it) } else { it }
  // Students don't get the video files
  show link: it => if (
    student and type(it.dest) == str and it.dest.contains(".mp4")
  ) { it.body } else { it }

  let preambule = [
    #let watermark-title = config-page(
      background: [
        #watermark-corner(watermark-fade: 40%)
        #lines-title
      ],
    )
    #title-slide(config: watermark-title)

    == Au menu aujourd'hui <touying:unoutlined>

    #components.adaptive-columns(outline(
      title: none,
      indent: 1em,
      depth: 2,
    ))
  ]

  set list(marker: level => text(size: (0.9 - level * 0.1) * 1em)[➢])
  show list.item: it => {
    show list.item: set text(size: 0.85em)
    it
  }

  show enum.item: it => {
    let (number, body, ..fields) = it.fields()
    if body.func() == block { return it }

    body = block(breakable: false, body)
    enum.item(number, body, ..fields)
  }

  show table.cell.where(y: 0): it => strong[
    #set text(fill: white)
    #it
  ]

  if lang == "fr" { french-punctuation(preambule + body) } else {
    preambule + body
  }
}

#let biomecaniqc-table = table.with(
  fill: (x, y) => if y == 0 { rgb("#003070") },
  inset: (left: 12pt, right: 12pt, top: 8pt, bottom: 8pt),
)
