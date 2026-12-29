#import "../resources/common/typst-cours/biomecaniqc-document.typ": (
  table-header-color,
)

// ---------------------------------------------------------------------------
// Structures
// ---------------------------------------------------------------------------

// One level of an indicator: what it looks like, and the score range it gives
#let _Level(description, min-score, max-score) = (
  description: description,
  min-score: min-score,
  max-score: max-score,
)

// An indicator, made of one level per evaluation column
#let _Indicator(name, preamble, ..levels) = (
  name: name,
  preamble: preamble,
  levels: levels.pos(),
  score: levels.pos().fold(0, (prev, e) => calc.max(prev, e.max-score)),
)

#let _Description(full, brief) = (full: full, brief: brief)

// A criterion, made of one or more indicators
#let _Criterion(name, description, ..indicators) = (
  name: name,
  description: description,
  indicators: indicators.pos(),
)

// Prints the evaluation grid from a list of criteria
#let _evaluation-grid(
  level-names: ([Insuffisant], [Acceptable], [Bien], [Excellent]),
  ..criteria,
) = {
  let level-count = level-names.len()

  // Each indicator takes two rows: descriptions, then scores (with no line between them)
  let indicator-cells(ind) = (
    table.cell(rowspan: 3, ind.name),
    table.cell(colspan: 4, ind.preamble),
    ..ind.levels.map(l => table.cell(
      stroke: (
        top: 0.3pt,
        right: if l == ind.levels.last() { 1pt } else { 0.3pt },
      ),
      l.description,
    )),
    ..ind.levels.map(l => table.cell(
      stroke: (
        top: 0pt,
        right: if l == ind.levels.last() { 1pt } else { 0.3pt },
      ),
      [#l.min-score --- #l.max-score],
    )),
  )

  let criterion-cells(crit) = if crit == none { () } else {
    (
      table.cell(rowspan: 3 * crit.indicators.len(), crit.name),
      ..crit.indicators.map(indicator-cells).flatten(),
    )
  }

  show table.cell: it => {
    if it.y < 2 or it.x < 1 {
      [*#it*]
    } else if it.x < 2 {
      [_#(it)_]
    } else {
      it
    }
  }
  table(
    align: (x, y) => center + if x < 2 { horizon },
    fill: (x, y) => {
      if y < 1 {
        table-header-color
      } else if x == 0 {
        color.lighten(table-header-color, 40%)
      } else if x == 1 or y == 1 {
        color.lighten(table-header-color, 70%)
      }
    },
    columns: 2 + level-count,
    table.cell(rowspan: 2, [Critère]),
    table.cell(rowspan: 2, [Indicateur]),
    table.cell(colspan: level-count, [Évaluation]),
    ..level-names,
    ..criteria.pos().map(criterion-cells).flatten(),
  )
}

// ---------------------------------------------------------------------------
// Content
// ---------------------------------------------------------------------------

#let _biomechanics-theory = _Criterion(
  [Théorie biomécanique],
  _Description(
    [
      - Présentation des fondements biomécaniques associés à la thématique du cours.
        Pour ce faire, vous êtes invité·e·s à vous référer aux notes de cours, ainsi qu'au livre de biomécanique de référence.
      - Lorsque cela est applicable, identifier des pièges, croyances ou mauvaises conceptions associées à cette thématique.
      - Lorsque cela est applicable, présenter concrètement les équations en lien avec la thématique de cours.
        Une bonne façon de rendre concret une équation est de la réexprimer en mots, tel qu'il sera discuté lors du cours \#2.
      - Durant la semaine précédant votre cours, vous êtes invité·e·s à prendre un rendez-vous avec moi (virtuel ou présentiel) pour discuter de la portion théorie de votre cours.
    ],
    [
      - Fondements biomécaniques de la thématique
      - Pièges, croyances et mauvaises conceptions
      - Équations en lien avec la thématique et analyse du geste
    ],
  ),
  _Indicator(
    [Pertinence des aspects théoriques couverts],
    [Les aspects présentés sont...],
    _Level(
      [ ...~généralement peu pertinents ou mal présentés],
      0,
      3,
    ),
    _Level(
      [...~pertinents, mais certains aspects sont erronés],
      4,
      6,
    ),
    _Level([...~pertinents], 7, 8),
    _Level(
      [...~pertinents et sont contextualisés de façon à favoriser leur compréhension],
      9,
      10,
    ),
  ),
  _Indicator(
    [Présence des aspects théoriques essentiels],
    [Les aspects essentiels sont...],
    _Level([...~incomplets ou manquants], 0, 3),
    _Level(
      [...~présents, mais certains aspects sont peu détaillés],
      4,
      6,
    ),
    _Level([...~présents], 7, 8),
    _Level(
      [...~présents et sont présentés de façon concrète],
      9,
      10,
    ),
  ),
)

#let _movement-analysis = _Criterion(
  [Analyse du geste],
  _Description(
    [
      - Présentation du geste choisi.
        Il peut s'agir d'une démonstration en classe, d'une vidéo, d'un kinogramme ou toute autre approche pertinente pour démontrer le geste.
        La présentation du geste doit minimalement :
        + montrer une version idéale.
        + montrer une version perfectible.
        + inclure au moins trois (3) problématiques biomécaniques pour la version perfectible.
          Il est probable qu'il ne soit pas possible de démontrer trois problématiques par une seule démonstration du geste perfectible; il est conséquemment permis de présenter plusieurs versions perfectibles du même geste.
      - Présentation de l'analyse du geste.
        Cette analyse doit minimalement :
        + inclure une description en phases et en périodes du geste
        + inclure une comparaison biomécanique de la version perfectible avec la version idéale
        + présenter les causes biomécaniques des défaillances en lien avec la thématique du cours.
    ],
    [
      - Description des phases et périodes
      - Démonstration incluant
        - une version idéale
        - une version perfectible (au moins 3 problématiques)
      - Comparaison biomécanique des versions perfectible et idéale
      - Causes biomécaniques des problématiques
    ],
  ),
  _Indicator(
    [Présentation des gestes idéal et perfectible],
    [Les deux gestes (idéal et perfectible) et les problématiques biomécaniques du geste perfectible sont...],
    _Level(
      [...~absents ou incomplets],
      0,
      3,
    ),
    _Level(
      [...~présents, mais leur présentation est confuse ou incomplète],
      4,
      6,
    ),
    _Level(
      [...~présents],
      7,
      8,
    ),
    _Level(
      [...~présents et des liens avec la théorie biomécanique sont présentés],
      9,
      10,
    ),
  ),
  _Indicator(
    [Découpage en phases et périodes],
    [Le découpage du geste en phases et périodes est...],
    _Level(
      [...~absent ou erroné],
      0,
      3,
    ),
    _Level(
      [...~présent, mais la granularité est inappropriée (trop ou trop peu détaillé)],
      4,
      6,
    ),
    _Level(
      [...~présent],
      7,
      8,
    ),
    _Level(
      [...~présent et inclut des liens avec la théorie biomécanique],
      9,
      10,
    ),
  ),
)

#let _educational-exercises = _Criterion(
  [Éducatifs],
  _Description(
    [
      - Présenter un ensemble d'éducatifs qui ciblent les problématiques biomécaniques du geste perfectible.
      - Détailler en quoi ces éducatifs ciblent et améliorent les problématiques biomécaniques.
    ],
    [
      - Amélioration du geste perfectible
      - Explication du mécanisme biomécanique pour les améliorations attendues
    ],
  ),
  _Indicator(
    [Présentation des éducatifs],
    [Les éducatifs sont...],
    _Level(
      [...~absents, inadéquats ou sans lien avec la problématique biomécanique],
      0,
      3,
    ),
    _Level(
      [...~présents, mais peu ciblés sur la problématique biomécanique],
      4,
      6,
    ),
    _Level(
      [...~présents et adéquats],
      7,
      8,
    ),
    _Level(
      [...~présents et adéquats, et des liens avec la théorie biomécanique sont présentés],
      9,
      10,
    ),
  ),
)


#let project-items = (
  _biomechanics-theory,
  _movement-analysis,
  _educational-exercises,
)


#let project-evaluation-grid() = _evaluation-grid(..project-items)

#let peer-evaluation = (
  criterion-points: 10,
  criteria: (
    [Qualité de la coopération],
    [Qualité de la partie individuelle],
    [Qualité de la rétroaction],
    [Assiduité],
  ),
)

#let project-lecture = (
  time-min: 45,
  time-max: 60,
  time-penalty: 1,
  team-count-min: 4,
  team-count-max: 5,
  points-max: project-items.fold(0, (prev, e) => (
    prev + e.indicators.len() * 10
  )),
  grammar-penalty-percent: 15,
  total-score: project-items.fold(0, (prev-e, e) => (
    prev-e + e.indicators.fold(0, (prev-f, f) => prev-f + f.score)
  )),
)
