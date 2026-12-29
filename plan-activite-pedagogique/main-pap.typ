#import "../resources/common/typst-cours/lib.typ": biomecaniqc-document
#import "misc.typ": summable-table
#import "lectures.typ": lectures, session-criteria
#import "working-times.typ": project-working-times, student-working-times
#import "references.typ": mandatory-references, recommended-references
#import "exams.typ": final-exam, midterm-exam
#show: biomecaniqc-document.with()

= Calendrier
#(
  lectures
    .enumerate()
    .map(element => {
      let i = element.at(0) + 1
      let lecture = element.at(1)
      [
        - *Semaine #i --- #lecture.title*
          #lecture.items
      ]
    })
    .join()
)

= Évaluations
#figure(caption: [Grille d'évaluation du cours], summable-table(
  unit: [%],
  ([Élément], [Pondération]),
  ..session-criteria,
))



= Répartition du temps de travail attendu pour le cours
#figure(
  caption: [Temps de travail anticipé pour les étudiant·e·s],
  summable-table(
    ([Élément], [Temps (h)]),
    ..student-working-times,
  ),
)

#figure(
  caption: [Temps de travail estimé pour le projet de session],
  summable-table(
    ([Tâche], [Temps (h)]),
    ..project-working-times,
  ),
)

= Examens
L'examen de mi-session est un examen de connaissance sous forme de questions à choix multiples (QCM).
La matière couverte par l'examen est la matière présentée dans tous les cours jusqu'à la date de l'examen, incluant la matière présentée par les collègues.
L'examen est d'une durée de #midterm-exam.duration-hours heures.
Des exemples de questions sont disponibles dans le manuel suggéré _La biomécanique à taguer_.
Une feuille d'équations, similaire à celle à la fin des notes de cours, est fournie.
De plus, une feuille de notes manuscrite #midterm-exam.notes-sheet-size est permise.

L'examen de fin de session est un examen oral.
La matière couverte par l'examen est la matière présentée dans l'entièreté du cours, incluant la matière présentée par les collègues.
Des plages horaires de #final-exam.slot-minutes minutes seront mises à disposition durant les #final-exam.booking-weeks dernières semaines du semestre, chaque personne étudiante doit prendre rendez-vous pour une plage.
L'examen est d'une durée de #final-exam.duration-minutes minutes.
Une question est tirée au hasard, puis la personne étudiante et la personne enseignante discutent de la thématique ou problématique.
À tout moment, la personne étudiante peut demander des indices ou de l'aide, ou la personne enseignante peut proposer de recadrer la discussion si celle-ci s'aventure dans la mauvaise direction.
En tout, jusqu'à #final-exam.question-count-max questions seront tirées au hasard.



#include "main-project.typ"


= Manuels de référence
#table(
  columns: 3,
  align: (horizon + left, horizon + center, horizon + center),
  table.header(
    [Matériel ou documents obligatoires], [Coûts\ approximatifs], [Endroit]
  ),
  ..mandatory-references
    .map(ref => (ref.title, ref.price, ref.place))
    .flatten(),
)

#table(
  columns: 3,
  align: (horizon + left, horizon + center, horizon + center),
  table.header(
    [Matériel ou documents recommandés], [Coûts\ approximatifs], [Endroit]
  ),
  ..recommended-references
    .map(ref => (ref.title, ref.price, ref.place))
    .flatten(),
)


= Éléments à se souvenir
- Choix multiples : échelle de Bloom
- 150\$ par groupe cours pour une aide (élève de 3e année => étudiant potentiel?)
- IDÉES: Une vidéo par cours durant la présentation du cours pour sucsiter l'intérêt?
- Contrôle moteur : donné la même séance
- Achats:
  - Plaque rotative


EPS230 - Lundi/Lundi/Mardi
16 novembre (beeps.fasap\@usherbrooke.ca)
maximum de 40% de note d'équipe
minimum 30% corrigé de la note avant la date limite d'abandon
Travail cours: 45h
Travail hors cours: 90h
Évaluations formatives, idéalement


Regarder porte-folio avec David?
Regarder attitude professionnelle avec David?
Regarder formulaire de suivi avec David?
Mentorat avec David Larivière

CCI: h2027-eps230\@listes.usherbrooke.ca

véronique marchand pour les heures dans le tableau (horaires.fasap\@usherbrooke.ca)

Ressources:
https://sites.google.com/recitdp.qc.ca/capture-vido/accueil
https://sites.google.com/recitdp.qc.ca/compteurseps/accueil?pli=1&authuser=0
https://www.quebec.ca/education/prescolaire-primaire-et-secondaire/programmes-formations-evaluation/programme-formation-ecole-quebecoise/primaire/education-physique-sante (Progression des apprentissages (PDF 1,60 Mo))
https://enseigner.hec.ca/pedagogie/evaluation-orale/#pourquoi


= Notes pour l'années prochaine
