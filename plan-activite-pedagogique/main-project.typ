
#import "lectures.typ": lectures
#import "../resources/common/typst-cours/lib.typ": biomecaniqc-document
#import "misc.typ": summable-table
#import "project.typ": (
  peer-evaluation, project-evaluation-grid, project-items, project-lecture,
)

#show: biomecaniqc-document.with()

= Projet de session --- Enseignement d'un cours de biomécanique
== Résumé
Le projet de session, en équipe, consiste à préparer et enseigner une heure d'une des séances de cours de la session.
Plus spécifiquement, il s'agit de présenter une portion de la théorie biomécanique du cours, et d'utiliser ces connaissances pour analyser un geste en lien avec la thématique.
L'analyse consiste à identifier les problématiques biomécaniques d'une version perfectible du geste en la comparant à une version idéale, et de proposer des stratégies d'enseignement pour l'améliorer.
Ce travail vise à favoriser la maitrise de la théorie en biomécanique, en la concrétisant par son application dans des situations réelles de pédagogie en éducation physique.

Le travail est premièrement évalué sur la qualité, la pertinence et la méthode d'enseignement de la théorie biomécanique enseignée.
Il est également évalué sur la qualité de l'analyse et de la démonstration des gestes perfectible et idéal.
Finalement, l'évaluation porte sur la qualité des éducatifs proposés pour améliorer le geste.

== Généralités
- Le projet se réalise en équipe de #project-lecture.team-count-min à #project-lecture.team-count-max personnes.
- Chaque équipe choisit une thématique (une différente par équipe) parmi celles présentées dans la seconde colonne du @table:project-topics.
#figure(
  caption: [Thématiques pour le projet de session],
  table(
    columns: 3,
    align: (center, left, left),
    table.header([Semaine], [Thématique], [Suggestion de geste]),
    ..lectures
      .enumerate()
      .filter(lecture => lecture.at(1).project != none)
      .map(e => ([#(e.at(0) + 1)], e.at(1).title, emph[#e.at(1).project]))
      .flatten(),
  ),
)<table:project-topics>

- Chaque équipe choisit un geste associé à cette thématique.
  Une suggestion de geste est faite dans la troisième colonne du @table:project-topics.
  Il n'est cependant pas obligatoire de choisir ce geste.
  Si vous souhaitez travailler sur un autre geste, vous devez le faire valider au plus tard deux semaines avant le cours.
- Enseigner une séance de cours lors de la semaine spécifiée dans la première colonne du @table:project-topics.

== Exigences du cours à enseigner
- Le format de présentation est libre.
  Une attention particulière doit être portée à la théorie biomécanique associée à votre thématique puisque ce que vous présentez sera utilisé lors des examens.
- Chaque personne étudiante doit participer à la présentation orale.
- La présentation de la séance de cours doit être d'une durée de #project-lecture.time-min minutes à #project-lecture.time-max minutes.
- Les éléments d'évaluation sont les suivants :
  #align(center, box(width: 80%)[
    #figure(
      caption: [Éléments à couvrir et leur pondération respective.],
      summable-table(
        unit: [%],
        ([Élément de cours], [Pondération]),
        ..project-items.map(
          item => (
            item.name,
            item.indicators.fold(0, (prev-e, e) => prev-e + e.score)
              / project-lecture.total-score
              * 100,
          ),
        ),
      ),
    )<table:project-description>])

#(
  project-items
    .map(item => [
      + #item.name
        #item.description.full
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


== Grille d'évaluation
La grille d'évaluation (@project:criteria-full) est présentée plus bas.
En plus des éléments décrits, les éléments suivants sont considérés :
- _Pondération de la note_ --- La note est d'équipe, mais sera pondérée par l'appréciation des pairs
  - Chaque personne étudiante est anonymement évaluée par tous les autres membres de l'équipe selon les critères suivants, chaque critère valant #peer-evaluation.criterion-points points
    #peer-evaluation.criteria.map(c => [+ #c]).join()
  - Un coefficient est calculé en utilisant les notes moyennes : $"coefficient" = overline(x)_"évaluation" / overline(x)_"groupe"$
  - Le coefficient multiplie finalement la note de la personne étudiante
- _Respect de la durée prescrite_ --- Si le temps ne respecte pas les bornes mentionnées, #project-lecture.time-penalty point par minute hors plage de temps (arrondi à la minute inférieure) sera déduit de la note finale.
- _Qualité de la langue_ --- Conformément aux directives facultaires, la qualité du français écrit et parlé est évaluée, jusqu'à concurrence de #project-lecture.grammar-penalty-percent%.

#figure(
  caption: [Grille d'évaluation du projet de session],
  project-evaluation-grid(),
)<project:criteria-full>



