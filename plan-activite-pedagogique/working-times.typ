
#let project-working-times = (
  ([Recherches et lectures sur la théorie biomécanique], 15),
  ([Préparation et analyse d'un exemple pertinent], 10),
  ([Préparation de la situation d'apprentissage], 5),
  ([Préparation de la présentation], 5),
)
#let project-working-total-time = {
  project-working-times.fold(0, (prev, e) => (prev + e.at(1)))
}
#let student-working-times = (
  ([Présence en classe], 45),
  ([Projet de session], project-working-total-time),
  ([Étude examen mi-session], 26),
  ([Étude examen final], 29),
)
