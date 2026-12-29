/// French typography: adds the narrow non-breaking space required before
/// `:`, `;`, `?` and `!`, replacing any space already typed there.
///
/// Punctuation directly followed by a letter, digit or `/` is not sentence
/// punctuation (`https://...`, `page?id=1`, `10:30`) and is left untouched.
///
/// - body (content): The content to typeset.
/// -> content
#let french-punctuation(body) = {
  let narrow-space = sym.space.nobreak.narrow
  show regex("\\s*[:;?!][\\w/]?"): it => {
    let mark = it.text.trim()
    if mark.len() == 1 { narrow-space + mark } else { it.text }
  }
  body
}
