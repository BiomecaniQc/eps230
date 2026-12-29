#import "typography.typ": french-punctuation

/// Fill color of table headers in documents.
#let table-header-color = luma(70%)

/// Document template for BiomécaniQc course documents (PAP, project
/// instructions, ...): US letter pages, bold table headers on a gray fill and,
/// in French, the narrow non-breaking space before `:`, `;`, `?` and `!`.
///
/// Use it as a show rule at the top of the document:
/// ```typ
/// #show: biomecaniqc-document.with()
/// ```
///
/// It can be applied more than once, for example by a document that is
/// compiled alone and also included in another one using this template.
///
/// - lang (str): Language of the document. With `"fr"`, adds the narrow
///   non-breaking space required before `:`, `;`, `?` and `!`.
/// - paper (str): Paper size of the pages.
/// - body (content): The document.
/// -> content
#let biomecaniqc-document(lang: "fr", paper: "us-letter", body) = {
  show table.cell.where(y: 0): set text(weight: "bold")
  set table(align: center, fill: (x, y) => if y == 0 { table-header-color })
  set text(lang: lang)

  set page(paper: paper)

  if lang == "fr" { french-punctuation(body) } else { body }
}
