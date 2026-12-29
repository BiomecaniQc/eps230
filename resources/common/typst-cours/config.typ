/// Build settings shared by the template files, read from the command line.

/// Student version: `typst compile --input version=etudiants ...`
/// (`scripts/main_export_pdf.py` makes it as `cours-N_etudiants.pdf`).
/// White pages, no background lines, no images (unless `student-images: true`
/// is given to `biomecaniqc-lecture`) and no links to the videos, since students
/// don't get the video files.
#let is-student = sys.inputs.at("version", default: none) == "etudiants"
