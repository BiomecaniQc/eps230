#let _Lecture(title, items, project: none) = (
  title: title,
  items: items,
  project: project,
)

#let _lectures = ()

#_lectures.push(_Lecture[Introduction][
  - Plan d'activité pédagogique (PAP)
    - Introduction
    - Cours
    - Évaluations
    - Projet de session
  - La biomécanique
    - Vue d'ensemble
    - Contexte historique
    - Domaines d'application
    - Définitions et terminologies
])




#_lectures.push(_Lecture[Notions de base][
  - Généralités
    - Plan et axes
    - Notions fondamentales de mathématique
    - Phases et périodes
  - Technologies d'évaluation du mouvement
    - Exemple d'analyse de données (Kinovea)
])


#_lectures.push(_Lecture[Préparation de cours][
  - Temps libre sur le projet de session
])


#_lectures.push(_Lecture(project: [Saut en hauteur])[Anthropométrie][
  - Modèles anthropométriques
  - Centre de masse / gravité
  - Centre de pression
    - Situation d'équilibre
])


#_lectures.push(_Lecture(
  project: [Saut en longueur],
)[Cinématique linéaire et rotative][
  - Cinématique en translation
    - Position, vitesse, accélération
    - Trajectoire aérienne
  - Cinématique en rotation
    - Angle, vitesse angulaire, accélération angulaire
    - Rotation aérienne
  - Cinématique tangentielle
    - Lien entre translation et rotation
])


#_lectures.push(_Lecture(project: [Lancer du poids])[Cinétique linéaire][
  - Lois de Newton
  - Cinétique en translation
    - Impulsion linéaire
  - Quantité de mouvement
    - Conservation
    - Transfert de quantité de mouvement segmentaire
])


#_lectures.push(_Lecture[Examen mi-session][
  - Examen de connaissance (QCM)
])


#_lectures.push(_Lecture[Technologie en biomécanique][
  - Retour sur examen et notions apprises
  - Technologies d'évaluation du mouvement
    - Cinématique (Vidéo)
    - Cinétique (plateforme de force)
    - Musculaire (EMG)
])


#_lectures.push(_Lecture(project: [Backflip])[Cinétique rotative][
  - Moment d'inertie
  - Mise en rotation
    - Moment de force
    - Leviers
  - Quantité de rotation
    - Sommation et transfert segmentaire
])


#_lectures.push(_Lecture(project: [Sprint en patin])[Travail & puissance][
  - Énergie
  - Travail
  - Puissance
])


#_lectures.push(_Lecture(
  project: [Coup droit au badminton],
)[Mécanique musculaire][
  - Mécanique musculaire
  - Coordination musculaire
])


#_lectures.push(_Lecture(project: [Crawl en natation])[Mécanique des fluides][
  - Frottements
  - Mécanique des fluides
    - Aérodynamisme
      - Vitesses relatives
      - Portance/Trainée
    - Hydrodynamisme
      - Poussée d'Archimède
      - Résistance visqueuse
      - Résistance de vagues
])


#_lectures.push(_Lecture(project: [Port du sac à dos])[Blessures][
  - Mécanisme des blessures
    - Traumatisme
    - Usure
  - Protection et équipements
    - Sécurité
    - Performance
    - Réglementation
])


#_lectures.push(_Lecture[Révision][
  - Révision
  - Préparation de l'examen oral
  - Évaluation de l'appréciation du cours
])


#_lectures.push(_Lecture[Examen final][
  - Examen oral
])

#let lectures = (.._lectures,)

#let session-criteria = (
  ([Projet de session --- Enseignement d'un cours], 40),
  ([Examen écrit (mi-session)], 30),
  ([Examen oral (final)], 30),
)
