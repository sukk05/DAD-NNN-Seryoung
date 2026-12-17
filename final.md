# Tasse à souci

**Installation interactive** — KIM Seryoung

<img src="img/img_final.jpg" width="600" alt="Installation Tasse à souci">

- **Vidéo finale :** [Lien YouTube](https://youtu.be/Veh-zVfmIBQ)
- **Code source (Unity / C# & shaders) :** [Dossier `code/`](code/)
- **Exécution :** brancher le micro avant le lancement ; réglage du seuil en direct (`D`, `↑`/`↓`).
- **Dossier complet (processus, références et journal) :** [fiche_pedagogique.md](fiche_pedagogique.md)

---

## Intention et concept

Je m'intéresse à ce qui se cache derrière le quotidien et les systèmes familiers — notamment les traces que l'on préfère effacer. *Tasse à souci* ramène cette recherche à la **pause-café** pour aborder les petits stress quotidiens que l'on ravale en silence.

Face aux outils numériques qui enregistrent et exposent tout (Byung-Chul Han, *La Société de la transparence*), l'installation propose l'inverse : murmurer dans une tasse vide qui ne comprend ni ne conserve les mots, pour lâcher prise sans crainte d'être lu ni jugé.

Une tasse vide — avec un micro sans fil caché sous une fine feuille de papier — fait face à un moniteur montrant la surface graphique du café vue de dessus. L'approche proche du **skeuomorphisme** rend le geste immédiatement intuitif sans mode d'emploi, tandis que le rendu généré en temps réel rappelle qu'il s'agit d'un espace symbolique où les traces peuvent disparaître. L'écran reste volontairement sobre pour recentrer l'attention sur la voix.

---

## Son et signes

**La voix comme matériau principal :** Aucune bande-son ni enregistrement. Après un essai infructueux de *Speech-to-Text*, j'ai opté pour la détection du **volume** en temps réel, plus cohérente avec l'idée de ne rien archiver. Le signal est comparé à un seuil calibré selon le bruit ambiant : au-delà, des signes surgissent depuis le bord et la surface se déforme. Après deux secondes de silence, un tourbillon et un léger son de cuillère dissolvent tout dans le café, suivis d'une pause de trois secondes.

**Des signes illisibles :** De vraies lettres pousseraient à lire ; de simples formes perdraient le lien avec la parole. Partie des ***grawlixes*** de la bande dessinée, j'ai écarté les signes trop agressifs ou informatiques (`@`, `#`, etc.) et les lettres existantes pour ne retenir que des **glyphes Unicode plus doux et abstraits**, qui gardent la trace de la voix avant de fondre.

---

## Dispositif et visuels

Installé en boucle autonome sur une table, le dispositif relie la tasse (micro sans fil sous papier) au moniteur en plein écran (`Unity`, `C#`, shaders prototypés sur `Hydra`). Pour être lancé sans Unity, le projet a été exporté en deux versions exécutables : Windows (`.exe`) et macOS (`.app`, architecture Intel, macOS 11+).

<p>
  <img src="img/test1.png" width="260">
  <img src="img/test2.png" width="260">
  <img src="img/test5.png" width="260">
</p>

→ Détail étape par étape dans [fiche_pedagogique.md](fiche_pedagogique.md) ; fichiers sources dans [code/](code/).

---

## Bilan et pistes d'évolution

- **Points positifs :** Idée, profondeur des références, présentation orale, rendu graphique et discret son de cuillère (atmosphère poétique).
- **Compatibilité macOS :** J'avais prévu l'architecture Intel et les autorisations de sécurité, mais pas la version du système du Mac de l'école (**macOS 10.13.6 High Sierra** contre **macOS 11+** requis par Unity 6). La reconstruction sur place sous Unity 2021.3 LTS n'a pas pu aboutir avant le passage. *À retenir :* vérifier la version exacte de l'OS en amont.
- **Finitions minimalistes :** L'installation a paru inachevée (papier cachant le micro, câbles, placement). Dans un dispositif très minimal, le moindre détail ressort : le montage et les finitions doivent être préparés et répétés comme une part entière du projet.
- **Pistes possibles :** intégrer le moniteur à plat dans la table ou le lier à une machine à café voisine ; affiner la détection audio (filtrage ou capteur de proximité) face aux bruits parasites ; afficher en parallèle des images des références étrangères ou moins connues citées à l'oral.

---

[← Retour à l'accueil](README.md) · [Fiche pédagogique, références & journal](fiche_pedagogique.md)
