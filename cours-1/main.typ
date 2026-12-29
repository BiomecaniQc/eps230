#import "../resources/common/typst-cours/lib.typ": *
#import "../plan-activite-pedagogique/misc.typ": summable-table
#import "../plan-activite-pedagogique/working-times.typ": (
  project-working-times, student-working-times,
)
#import "../plan-activite-pedagogique/lectures.typ": lectures, session-criteria
#import "../plan-activite-pedagogique/project.typ": (
  project-items, project-lecture,
)
#import "../plan-activite-pedagogique/exams.typ": final-exam, midterm-exam
#import "../plan-activite-pedagogique/references.typ": (
  mandatory-references, recommended-references,
)
#import "misc.typ": fade-regions, prepare-extra-content
#let notes-base-path = "../resources/notes-cours-analyse-mouvement-humain/chapters/"
#import notes-base-path + "../common/palette.typ": palette

#let lecture-number = 0
#show: biomecaniqc-lecture.with(
  lecture-title: lectures.at(lecture-number).title,
  lecture-number: lecture-number + 1,
  date: datetime(year: 2027, month: 1, day: 11),
)
#let biomecaniqc-video = biomecaniqc-video.with(base: path("."))

= Plan d'activité pédagogique

== Qui suis-je?
#panes(left: [
  - Études
    - B.Sc. Kinésiologie (2007---2010),
    - M.Sc. Sciences de l'activité physique (2010---2012)
    - Ph.D. Sciences de l'activité physique (2019---2022)
  - Emplois
    - Assistant de recherche Laboratoire S2M (2012---2018)
    - Assistant de recherche CRME (2022---2026)
    - Professeur Université de Sherbrooke (2026---...)
])

---
#panes(left: [
  - Intérêts variés
    - Musique
    - Danse
    - Politique
    - Voyage
    - Programmeur
      - biomécanique
      - jeux vidéos
    - Balado et vulgarisation\ scientifique

  #only("2-", place-on-page(dx: 60%, dy: 10%)[
    #image("media/benjamin-violin.jpg", width: 30%)])
  #only("3-", place-on-page(dx: 40%, dy: 5%)[
    #image("media/benjamin-dance.jpg", width: 24%)])
  #only("4-", place-on-page(dx: 50%, dy: 33%)[
    #image("media/benjamin-politics.jpg", width: 25%)])
  #only("5-", place-on-page(dx: 70%, dy: 3%)[
    #image("media/benjamin-groenland.jpg", width: 25%)])
  #only("6-", place-on-page(dx: 43%, dy: 12%)[
    #image("media/benjamin-game.jpg", width: 24%)])
  #only("6-", place-on-page(dx: 69%, dy: 5%)[
    #image("media/benjamin-pyomeca.png", width: 15%)])
  #only("7-", place-on-page(dx: 55%, dy: 26%)[
    #image("media/benjamin-podcast.jpg", width: 24%)])
  #only("7-", place-on-page(dx: 30%, dy: 72%)[
    #image("media/benjamin-vulgarisation.jpg", width: 66%)])
])

---
#panes(
  left: [
    - Thèse sur la fatigue articulaire chez les violinistes
      - Simulation informatique
  ],
  bottom: [
    #only("1", optical-center(above: 30%, box(width: 80%, grid(
      columns: (1fr, 1fr),
      column-gutter: 2em,
      image("media/violin-front.png"), image("media/violin-side.png"),
    ))))
    #only("2", optical-center(above: 30%, box(
      width: 80%,
      biomecaniqc-video("media/violin.mp4"),
    )))
  ],
)

---
#panes(
  left: [
    - Problème de dos lors du portage de bébé chez les femmes en période post-partum
      - Mesure des techniques utilisées
      - Modélisation des modifications musculaires
      - Simulation du portage de bébé avec ou sans matériel
  ],
  bottom: optical-center(above: 40%, image("media/portage.png", height: 40%)),
)


== Détail des cours
#let extra-content = prepare-extra-content(
  lectures,
  (
    "Introduction": (right: image("media/giovanni-borelli.jpg", height: 85%)),
    "Notions de base": (right: image("media/plane.png", height: 100%)),
    "Préparation de cours": (bottom: image("media/travail.jpg", height: 75%)),
    "Anthropométrie": (right: image("media/balance.jpg", height: 80%)),
    "Cinématique linéaire et rotative": (
      right: image("media/kinematics.png", height: 60%),
    ),
    "Cinétique linéaire": (right: image("media/kinetics.png", height: 60%)),
    "Examen mi-session": (bottom: image("media/exam.jpg", height: 70%)),
    "Technologie en biomécanique": (
      right: image("media/techno.jpg", height: 56%),
    ),
    "Cinétique rotative": (right: image("media/moment-arm.png", height: 70%)),
    "Travail & puissance": (right: image("media/work.jpg")),
    "Mécanique musculaire": (right: image("media/muscles.png", height: 70%)),
    "Mécanique des fluides": (right: image("media/fluid-mechanics.jpg")),
    "Blessures": (right: image("media/injuries.jpg", height: 50%)),
    "Révision": (right: image("media/revision.jpg", height: 70%)),
    "Examen final": (bottom: image("media/oral-exam.jpg", height: 70%)),
  ),
)
#(
  lectures
    .enumerate()
    .map(element => {
      let i = element.at(0) + 1
      let lecture = element.at(1)
      let extra = extra-content.at(element.at(0))
      panes(
        columns: (1fr, auto),
        height: if "right" in extra { 1fr } else { auto },
        bottom-height: if "right" in extra { auto } else { 1fr },
        left: [
          - *Semaine #i --- #lecture.title*
            #lecture.items
        ],
        right: if "right" in extra { optical-center(extra.right) },
        bottom: if "bottom" in extra { optical-center(extra.bottom) },
      )
    })
    .join([---])
)



== Exigences du cours
#panes(
  left: [
    - Répartition du temps de travail attendu
  ],
  bottom: summable-table(
    table-fn: biomecaniqc-table,
    ([Élément], [Temps (h)]),
    ..student-working-times,
  ),
)

---
#panes(
  left: [
    - Détail du temps de travail attendu pour le projet de session
  ],
  bottom: summable-table(
    table-fn: biomecaniqc-table,
    ([Tâche], [Temps (h)]),
    ..project-working-times,
  ),
)


---
#panes(
  left: [
    - Évaluations
  ],
  bottom: grid(
    columns: (1fr, auto),
    row-gutter: 1em,
    ..session-criteria.map(e => (e.at(0), [#e.at(1)%])).flatten(),
  ),
)

---
- Décision sur les pauses
  - Cours sans présentation orale
  - Cours avec présentation orale


== Examens
#panes(
  left: [
    - Examen mi-session
      - Questions à choix multiples (QCM)
      - Matière des cours précédents, incluant celle des collègues
      - Durée de #midterm-exam.duration-hours heures
      - Feuille d'équations fournie
      - Une feuille de notes manuscrite recto-verso #midterm-exam.notes-sheet-size permise
    #pause
    - Examen final
      - Examen oral, matière de l'entièreté du cours
      - Rendez-vous de #final-exam.slot-minutes minutes durant les #final-exam.booking-weeks dernières semaines
      - Durée de #final-exam.duration-minutes minutes, jusqu'à #final-exam.question-count-max questions tirées au hasard
      - Discussion avec indices et recadrage au besoin
  ],
)


== Projet de session
#panes(
  left: [
    - Généralités
      - Enseignement d'une séance du semestre
      - Équipe de #project-lecture.team-count-min à #project-lecture.team-count-max personnes
      - Durée de #project-lecture.time-min minutes à #project-lecture.time-max minutes
      - Chaque personne étudiante doit participer à la présentation orale
      - Le cours que vous présentez sera utilisé lors des évaluations
    #pause
    - Pondération
      - La note est d'équipe, pondérée par l'appréciation des pairs
      - Note maximale de #project-lecture.points-max points
        - Une pénalité de #project-lecture.time-penalty point par minute hors de la plage de temps
        - Qualité du français (pénalisé jusqu'à #(project-lecture.grammar-penalty-percent)%)
  ],
)


---
#panes(
  left: [
    - Une thématique différente par équipe
      - Choisir un geste à analyser (suggestion en _italique_)
  ],
  bottom: biomecaniqc-table(
    columns: 3,
    align: (center, left, left),
    table.header([Semaine], [Thématique], [Suggestion de geste]),
    ..lectures
      .enumerate()
      .filter(lecture => lecture.at(1).project != none)
      .map(e => ([#(e.at(0) + 1)], e.at(1).title, emph[#e.at(1).project]))
      .flatten(),
  ),
)

---
- Éléments attendus de la présentation
#(
  project-items
    .map(item => [
      + _#(item.name)_
        #item.description.brief
        - Critères d'évaluation :
          #(
            item
              .indicators
              .map(e => [
                - #e.name (#(e.score / project-lecture.total-score * 100)%)
              ])
              .join()
          )
    ])
    .join()
)

== Manuels de référence
#biomecaniqc-table(
  columns: 3,
  align: (horizon + left, horizon + center, horizon + center),
  table.header(
    [Matériel ou documents obligatoires],
    [Coûts\ approximatifs],
    [Endroit],
  ),
  ..mandatory-references
    .map(ref => (ref.title, ref.price, ref.place))
    .flatten(),
)
#{
  let width = 38%
  only("2", place-on-page(dx: 50% - width / 2, dy: 5%, image(
    "media/reference-biomechanics.jpg",
    width: width,
  )))
}
---

#biomecaniqc-table(
  columns: 3,
  align: (horizon + left, horizon + center, horizon + center),
  table.header(
    [Matériel ou documents recommandés],
    [Coûts\ approximatifs],
    [Endroit],
  ),
  ..recommended-references
    .map(ref => (ref.title, ref.price, ref.place))
    .flatten(),
)
#{
  let width = 35%
  only("2", place-on-page(dx: 50% - width / 2, dy: 5%, image(
    "media/reference-tague.jpg",
    width: width,
  )))
}
= La biomécanique

== Vue d'ensemble
- La bio#emph[#strong[mécanique]], c'est :
  - Étude du mouvement des corps
  - Étude des forces (mouvement et déformations)
#pause
- La #emph[#strong[bio]]mécanique, c'est :
  - Application de la mécanique à un organisme vivant

---
#panes(
  columns: (1fr, auto),
  left: [
    - Informer les choix d'exercice, selon
      - l'analyse du mouvement
      - besoins et difficultés
      - capacités des participants
    #pause
    - Être capable de comprendre
      - contraintes du mouvement
      - raisons de problèmes techniques
      - l'aspect sécuritaire des équipements
  ],
  right: [
    #meanwhile
    #optical-center(above: 40%, scaled-include(
      path(notes-base-path + "introduction/media/choix-activites.typ"),
      height: 55%,
    ))],
)



== Contexte historique
#panes(
  columns: (2fr, 1fr),
  left: [
    - L'Antiquité
      - Aristote étudie le mouvement et l'intention
    #pause
    - Renaissance
      - Da Vinci imagine des machines améliorant les capacités humaines inspirées d'animaux
      - Descartes propose l'idée de corps-machine
    #pause
    - Modernité
      - Marey utilise la cinématographie
  ],
  right: [
    #only("1", optical-center(image("media/aristote.jpg", height: 60%)))
    #only("2", optical-center(image("media/ornithoptere.jpg", height: 50%)))
    #only("3", optical-center(image("media/marey.jpg", height: 60%)))
  ],
)

#{
  let width = 65%
  only(
    "4",
    place-on-page(dx: 50% - width / 2, dy: 10%, image(
      "media/marey-1.jpg",
      width: width,
    )),
  )
}
#{
  let width = 75%
  only(
    "5",
    place-on-page(dx: 50% - width / 2, dy: 20%, image(
      "media/marey-2.jpg",
      width: width,
    )),
  )
}

#{
  let width = 65%
  only(
    "6",
    place-on-page(dx: 50% - width / 2, dy: 10%, image(
      "media/marey-3.jpg",
      width: width,
    )),
  )
}

#{
  let width = 65%
  only(
    "7",
    place-on-page(dx: 50% - width / 2, dy: 10%, image(
      "media/marey-4.jpg",
      width: width,
    )),
  )
}


== Domaines d'application
#{
  let tree = scaled-include(
    path(notes-base-path + "la-biomecanique/media/diversite-biomecanique.typ"),
    height: 100%,
  )
  // Regions of the figure still faded at each step (one level less every time).
  // To adjust if the layout of the figure changes in the course notes.
  let steps = (
    ((0, 0.086, 1, 1),), // biomécanique
    ((0, 0.266, 1, 1),), // animale, végétale
    ((0, 0.448, 1, 1),), // autre, homme
    ((0.342, 0.632, 1, 1),), // sport and the other applications (on the left)
    ((0.342, 0.814, 1, 1),), // blessures, performance, équipements
    (), // théorique, expérimentale
  )
  for (i, regions) in steps.enumerate(start: 1) {
    only(str(i), fade-regions(tree, regions))
  }
}

---

#{
  let diagram = scaled-include(
    path(
      notes-base-path + "la-biomecanique/media/sous-disciplines-mecanique.typ",
    ),
    width: 100%,
  )

  // In the order of the figure. `faded` are the regions of the figure still
  // faded at that step, to adjust if its layout changes in the course notes.
  let disciplines = (
    (
      title: [Cinématique],
      shade: palette.gold,
      definition: [Étude du mouvement des corps en faisant abstraction de ses causes],
      concepts: (
        [Position, vitesse, accélération],
        [Translation, rotation],
      ),
      faded: ((0.308, 0, 1, 0.262), (0, 0.262, 1, 1)),
    ),
    (
      title: [Géométrie des masses],
      shade: palette.neutral,
      definition: [Étude de la répartition de la matière (inertie) des corps],
      concepts: ([Masse], [Moment d'inertie], [Matrice d'inertie]),
      faded: ((0, 0.262, 1, 1),),
    ),
    (
      title: [Cinétique],
      shade: palette.green,
      definition: [Étude du mouvement en considérant l'inertie des corps],
      concepts: (
        [Quantité de mouvement],
        [Quantité de rotation (moment cinétique)],
      ),
      faded: ((0.582, 0.37, 1, 0.64), (0, 0.64, 1, 1)),
    ),
    (
      title: [Force],
      shade: palette.red,
      definition: [Étude des causes du mouvement],
      concepts: ([Force], [Moment de force], [Couple articulaire]),
      faded: ((0, 0.64, 1, 1),),
    ),
    (
      title: [Dynamique],
      shade: palette.dark,
      definition: [Étude du mouvement des corps en considérant ses causes],
      concepts: (
        [Principe fondamental de la dynamique (2#super[e] loi de Newton)],
        [Théorème du moment cinétique (principe d'Euler)],
      ),
      faded: (),
    ),
  )

  let card(discipline) = block(
    width: 100%,
    inset: 0.6em,
    radius: 0.3em,
    fill: discipline.shade.fill,
    stroke: 1.2pt + discipline.shade.line,
    {
      set text(fill: discipline.shade.text)
      set align(left)
      // Not `strong`: the theme gives it its own color
      text(weight: "bold", discipline.title)
      linebreak()
      discipline.definition
      if is-student {
        // More compact, as all the cards are on the same slide
        linebreak()
        emph(text(fill: discipline.shade.text, discipline.concepts.join[ ; ]))
      } else { list(..discipline.concepts) }
    },
  )

  panes(
    columns: (1.25fr, 1fr),
    height: 1fr,
    left: {
      // The whole figure first, then one discipline at a time
      only("1", optical-center(diagram))
      for (i, discipline) in disciplines.enumerate(start: 2) {
        only(str(i), optical-center(fade-regions(diagram, discipline.faded)))
      }
    },
    right: if is-student {
      // Students only get the last step: give them every definition
      set text(size: 0.48em)
      optical-center(stack(spacing: 0.7em, ..disciplines.map(card)))
    } else {
      set text(size: 0.8em)
      for (i, discipline) in disciplines.enumerate(start: 2) {
        only(str(i), optical-center(card(discipline)))
      }
    },
  )
}

---
#{
  // One slide per domain when projected. Students don't get the images, so they
  // get a single slide with the list of the domains instead.
  let domains = (
    (
      title: [Kinésiologie],
      figure: image("media/kinesiology.jpg", height: 75%),
    ),
    (
      title: [Mécanique tissulaire],
      figure: biomecaniqc-video("media/break-bone.mp4", height: 75%),
    ),
    (
      title: [Modélisation mécanique],
      figure: grid(
        columns: 3,
        gutter: 0.6em,
        align: horizon,
        image("media/model-knee.jpg", height: 45%),
        biomecaniqc-video("media/lumbar-spine.mp4", height: 60%),
        image("media/model-spine.jpg", height: 45%),
      ),
    ),
    (
      title: [Ergonomie],
      figure: grid(
        columns: 2,
        gutter: 5em,
        align: horizon,
        image("media/ergonomics-chair.png", height: 70%),
        image("media/ergonomics-filing.jpg", height: 70%),
      ),
    ),
    (
      title: [Physiothérapie],
      figure: grid(
        columns: 2,
        gutter: 2em,
        align: horizon,
        image("media/physio-gait.jpg", height: 75%),
        stack(
          spacing: 0.6em,
          image("media/physio-manual.jpg", height: 36%),
          image("media/physio-clinic.jpg", height: 36%),
        ),
      ),
    ),
    (
      title: [Prothèses et orthèses],
      figure: grid(
        columns: 3,
        gutter: 1em,
        align: horizon,
        image("media/prosthesis-runner.jpg", height: 75%),
        image("media/prosthesis-fitting.jpg", height: 50%),
        image("media/orthosis-knee.jpg", height: 50%),
      ),
    ),
    (
      title: [Animaux],
      figure: grid(
        columns: 2,
        gutter: 1em,
        align: horizon,
        image("media/animal-horse.jpg", height: 70%),
        image("media/animal-elephant.jpg", height: 70%),
      ),
    ),
    (
      title: [Chirurgie orthopédique],
      figure: grid(
        columns: 3,
        gutter: 0.6em,
        align: horizon,
        image("media/surgery-1.jpg", height: 48%),
        image("media/surgery-2.jpg", height: 48%),
        image("media/surgery-3.jpg", height: 65%),
      ),
    ),
    (
      title: [Biologie végétale],
      figure: grid(
        columns: 2,
        gutter: 1em,
        align: horizon,
        image("media/strawberries.jpg", height: 45%),
        image("media/tree.png", height: 65%),
      ),
    ),
    (
      title: [Sport : analyse de la performance],
      figure: grid(
        columns: (1fr, auto),
        gutter: 1em,
        align: horizon,
        image("media/sport-analysis.png", width: 100%),
        image("media/sport-markers.jpg", height: 50%),
      ),
    ),
    (
      title: [Sport : modèles],
      figure: grid(
        columns: 2,
        gutter: 2em,
        align: horizon,
        image("media/sport-model-leg.jpg", height: 70%),
        image("media/sport-model-bike.jpg", height: 70%),
      ),
    ),
    (
      title: [Équipements sportifs],
      figure: grid(
        columns: 2,
        gutter: 2em,
        align: horizon,
        grid(
          columns: 2,
          gutter: 0.6em,
          align: center + horizon,
          grid.cell(
            colspan: 2,
            image("media/equipment-capture.jpg", height: 38%),
          ),
          image("media/equipment-gym.jpg", height: 38%),
          image("media/equipment-floor.png", height: 32%),
        ),
        image("media/equipment-elliptical.png", height: 75%),
      ),
    ),
  )

  if is-student {
    let titles = domains.map(domain => domain.title)
    let half = calc.ceil(titles.len() / 2)
    grid(
      columns: (1fr, 1fr),
      ..titles.chunks(half).map(column => list(..column)),
    )
    // Same slide numbers as the projected version afterwards
    skip-slide-numbers(domains.len() - 1)
  } else {
    domains
      .map(domain => {
        heading(depth: 3, domain.title)
        optical-center(domain.figure)
      })
      .join(pagebreak())
  }
}


== À vous la parole
- Quelles sont vos attentes pour un cours de biomécanique?




