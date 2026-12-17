# Fiche Pédagogique

## Informations étudiant·e

- **Nom :** KIM

- **Prénom :** Seryoung



## Profil et connaissances

### Présentation personnelle

- **Objectif à court terme :** Dans ce cours, je souhaite relier un objet réel à un espace virtuel interactif, autour des petits secrets et plaintes du quotidien.
- **Objectif à long terme :** Pour mon diplôme (DNA), je veux continuer à explorer mon thème principal — « ce qui se cache derrière le quotidien et les systèmes familiers » — à travers des installations interactives simples.

### Compétences

**CODE CRÉATIF**
<br>J'ai déjà vu les bases de la programmation (variables, conditions, boucles) à travers le web et le jeu vidéo, mais je débute en C# et dans le code lié au son et aux shaders.

**GIT ET VERSIONING**
<br>C'est la première fois dans ce cours que j'utilise GitHub Desktop et le format Markdown pour documenter régulièrement mes recherches et mon code.

**INTERACTIVITÉ ET RENDU TEMPS RÉEL**
<br>Jusqu'ici, mes projets restaient surtout à l'intérieur de l'écran (web, 3D, jeux). Je découvre l'interaction en temps réel avec un capteur externe comme le micro ainsi que la création de shaders.

**INSTALLATION ET MISE EN ESPACE**
<br>J'ai encore peu d'expérience dans la mise en espace reliant un écran à un objet physique du quotidien pour inviter le public à participer intuitivement.

**PRÉSENTATION ET ARGUMENTATION**
<br>Je peux présenter simplement mes idées, mais comme je ne maîtrise pas encore bien le français, j'ai besoin de m'entraîner à structurer mon propos et à argumenter mes choix avec des références.



## Projets

### Projet 1

#### Sujet du projet

- **Titre du projet :** Tasse à souci
- **Description du projet (environ 150 mots) :**
    <br>Tasse à souci est une installation interactive composée d'une tasse vide posée sur une table, équipée d'un petit micro caché, et d'un écran placé devant elle. Le projet part des petits stress du quotidien et de la pause-café comme moment pour les relâcher. Lorsque le visiteur murmure ses soucis dans la tasse physique, le micro capte le son de sa voix en temps réel. Sur l'écran — qui montre la surface graphique du café vue de dessus — des symboles Unicode abstraits et illisibles apparaissent depuis le bord de la tasse. Comme les signes dans les bulles de bande dessinée, ils gardent la trace d'une parole sans en révéler le sens. Après quelques secondes de silence, un tourbillon se forme au centre comme si on remuait avec une cuillère : les fragments fondent doucement dans le café jusqu'à retrouver une surface calme.

#### Thématiques de recherche

- **Thématiques que vous souhaitez explorer :**
<br>La visualisation de l'invisible (la voix) sous de nouvelles formes, et l'interaction entre un objet du quotidien et un écran.

- **Pourquoi cette thématique vous intéresse-t-elle ? (environ 100 mots) :**
<br>Je m'intéresse à ce qui se cache derrière le quotidien et les systèmes familiers. Jusqu'ici, j'abordais surtout des sujets assez larges uniquement à l'intérieur de l'écran, mais j'ai voulu réduire l'échelle pour observer les objets ordinaires et les sensations invisibles qui nous entourent. Je m'intéresse particulièrement à la manière de rendre perceptible quelque chose d'immatériel et d'éphémère comme la voix. De plus, relier un objet familier à un écran plutôt que d'utiliser un clavier ou une souris permet de créer une interaction beaucoup plus intuitive et intime.

### Outils et techniques
* **Outils que vous comptez utiliser (logiciels, langages de programmation, etc.) :**
  * Unity
  * Hydra (prototypage visuel des shaders)
  * Matériel physique : tasse et microphone
  * Git / GitHub (suivi et versioning)
  * Gemini

* **Techniques spécifiques que vous souhaitez maîtriser ou expérimenter :**
  * Capture sonore en temps réel via le micro (détection du volume) reliée à l'apparition de glyphes dans Unity
  * Animation et trajectoire des fragments à la surface du café (apparition depuis le bord de la tasse et dissolution progressive)
  * Création et synchronisation de shaders en temps réel

#### Références artistiques

- **Argumentaire expliquant la pertinence de votre projet (environ 150 mots) :**
<br>Ce projet s'appuie sur un objet et un rituel très familiers — la pause-café — afin de rendre l'interaction immédiatement intuitive, sans mode d'emploi. Contrairement aux interfaces numériques classiques (clavier ou souris), parler doucement dans une tasse permet un geste naturel et intime.
<br>La pertinence du dispositif repose aussi sur le choix de l'illisibilité et de l'effacement : les paroles ne sont ni archivées ni lisibles par les autres, mais transformées en fragments graphiques (dans un rendu visuel évoquant la surface du café) qui finissent par se dissoudre dans un tourbillon. Ce fonctionnement offre un espace sûr pour déposer les petits soucis du quotidien sans crainte d'être jugé. Enfin, le système fonctionne en boucle autonome en temps réel, ce qui permet à chaque visiteur de vivre une expérience personnelle courte et fluide dans l'espace d'exposition.

- **Références artistiques qui inspirent votre travail (livres, artistes, œuvres, etc.) :**
  - **Golan Levin / Zachary Lieberman, *Messa di Voce* (2003)**
  <br>Pour la manière dont la voix captée par un micro se transforme en temps réel en formes abstraites et en fragments visuels qui tombent et s'accumulent à l'écran.
  <br><img src="img/messadivoce.png" width="250">
  <br>([Messa di Voce](https://www.flong.com/archive/projects/messa/index.html))
  - **Hiroshi Ishii / MIT Media Lab, *musicBottles* (1999)** 
  <br>Pour l'utilisation d'un contenant ordinaire (une bouteille, comme ici une tasse) comme interface physique intuitive à la place d'un clavier ou d'une souris.
    <br><img src="img/musicbottle.png" width="250">
  - **Henri Michaux / *Untitled (Alphabet)* (1944)**
  <br>Pour l'invention de signes graphiques illisibles qui ressemblent à une écriture secrète, permettant de garder une trace visuelle des paroles tout en cachant leur sens.([Henri Michaux / Untitled](https://www.moma.org/collection/works/479570))
  - **Patricio Gonzalez Vivo & Jen Lowe, *The Book of Shaders***
  <br>Pour la génération de mouvements organiques et fluides par le code grâce au bruit (*noise*).([thebookofshaders.com](https://thebookofshaders.com/11/))
  - **Olivia Jack, *Hydra***
  <br>Outil de synthèse vidéo et de live coding utilisé pour expérimenter et prototyper les mouvements fluides de la surface du café en temps réel. ([hydra.ojack.xyz](https://hydra.ojack.xyz/))
  - **Christa Sommerer & Laurent Mignonneau, *Life Writer* (2006)**
  <br>Pour le dispositif d'installation sur table reliant un objet physique familier à un écran où la saisie se transforme en formes visuelles autonomes.
  - **Byung-Chul Han, *La Société de la transparence* (2012)**
  <br>Pour la réflexion sur le droit à l'opacité et à l'effacement face aux systèmes numériques qui enregistrent et exposent tout.
  - **Donald Norman, *The Design of Everyday Things* (1988)**
  <br>Pour la notion d'affordance des objets du quotidien et l'approche graphique proche du skeuomorphisme qui rend l'interaction intuitive sans mode d'emploi.
  - **N. Dozome, « Grawlixes: More than just a euphemistic way to ∃*%@&! in comics » (Medium, 2023)**
  <br>Pour la référence visuelle aux symboles utilisés dans la bande dessinée afin de masquer le sens littéral des paroles tout en conservant la trace émotionnelle d'une plainte ou d'un grommellement.([Grawlixes](https://dozome.medium.com/grawlixes-more-than-just-a-euphemistic-way-to-in-comics-9926017a8ace/))
  <br><img src="img/grawlixes.png" width="250">



### Accrochage de rendu

// Décrivez ce que vous allez présenter et comment vous comptez le mettre en espace : 

- **Dispositif et mise en espace :** Sur une table sont disposés une véritable tasse vide et, juste devant elle, un moniteur Mac affichant en plein écran la surface graphique du café vue de dessus. À l'intérieur de la tasse se trouve un petit microphone sans fil, dissimulé sous une fine feuille de papier qui laisse passer le son tout en conservant l'apparence ordinaire de l'objet.
- **Geste et place du public :** Sans mode d'emploi, le visiteur saisit la tasse et reproduit le geste familier de boire un café : en portant la tasse à sa bouche, il peut y murmurer ses petits soucis de façon intime et naturelle, tout en observant directement devant lui sur le moniteur Mac la transformation puis l'effacement de sa parole.
- **Dimension sonore :** Il n'y a aucune bande-son ni enregistrement vocal : seule l'amplitude de la voix est captée en temps réel. Lorsque les signes se dissolvent, un léger son de cuillère remuant le café est diffusé par les haut-parleurs du Mac.
- **Fonctionnement autonome :** Calibré selon le bruit ambiant de la salle, le système tourne en boucle continue. Après deux secondes de silence, un tourbillon dissout les glyphes, suivi d'une pause de trois secondes avant de retrouver une surface calme pour le visiteur suivant.

  <br><img src="img/installation.jpg" width="450">




## Planification

### Planning de travail

- Établissez un planning des étapes clés de votre projet :
  - **Étape 1 :** Définition du concept, mise en scène visuelle, storyboard et vidéo de simulation, exploration technique (reconnaissance vocale, choix du micro).
  - **Étape 2 :** Finalisation de la logique audio et de détection dans Unity, choix visuel entre symboles Unicode et images 2D (PNG), début de création du shader en temps réel pour le fond de café.
  - **Étape 3 :** Assemblage du dispositif physique (tasse, micro et écran), réglage de la sensibilité du micro selon le bruit ambiant de la salle, tests d'autonomie en boucle et mise en espace finale.


## Journal de bord

Ajoutez une entrée à chaque jour de cours, la plus récente en haut.

###### 11/12/2026
-   **Ce que j'ai fait :** Installation et présentation finale (*accrochage de rendu*). Ajout de `final.md`, de la vidéo et du code source (`code/`).
-   **Problèmes rencontrés :** Incompatibilité macOS et finitions de l'installation à améliorer (détails dans `final.md`).
-   **Prochaine étape :** Fin du cours.
-   **Captures / liens :**
    <br>- [Page finale et bilan (`final.md`)](final.md)
    <br>- [Vidéo finale](https://youtu.be/Veh-zVfmIBQ)
    <br>- [Code source (`code/`)](code/)


###### 09/12/2026
*   **Ce que j'ai fait :**  QCM en cours. Achat d'un micro-cravate sans fil pour l'exposition et réflexion sur la manière de le cacher dans la tasse (avec du papier). Correction de bugs dans `CupManager.cs` découverts après l'export (possibilité de régler la sensibilité avec les flèches `↑`/`↓` même dans le silence, et sauvegarde du réglage au redémarrage de l'app), suivie d'un nouvel export.
*   **Problèmes rencontrés :** Sur le fichier exporté, les touches de réglage de sensibilité (`↑`/`↓`) ne répondaient pas quand il n'y avait pas de bruit, et la valeur se réinitialisait à chaque ouverture de l'application : j'ai corrigé ces deux points dans le script avant de réexporter.
*   **Prochaine étape :** Comme c'est le dernier jour, réaliser l'installation finale sur place (tasse, micro sans fil et écran), régler la sensibilité selon le bruit de la salle et relire le texte de présentation.
*   **Captures / liens :**

###### 08/12/2026
*   **Ce que j'ai fait :** Modification des cinq parties de la section `Compétences` dans la `fiche_pedagogique.md` pour préciser mon niveau de départ. Ajout d'un effet sonore de touillage de tasse (`AudioSource`) dans `CupManager.cs` qui se déclenche uniquement lorsque les symboles tourbillonnent et disparaissent. Suppression du test au clavier (`Input.anyKey`) et ajout d'un affichage en français (`D`) permettant de régler et sauvegarder la sensibilité du micro en direct avec les flèches (`↑`/`↓`). Exportation finale du projet Unity en fichiers exécutables pour Windows (`.exe`) et Mac (`.app`) : installation du module Mac dans Unity Hub, réglage de l'architecture pour les anciens Mac Intel, ajout de l'autorisation micro macOS et de l'icône de l'application. Tests sur Windows et Mac (en branchant le micro avant de lancer l'application) pour vérifier que l'image, le micro et le son fonctionnent bien.
*   **Problèmes rencontrés :** Au début, l'image exportée était un peu floue et le Mac bloquait l'ouverture de l'application par sécurité, ce que j'ai réglé dans les paramètres. De plus, le micro n'était pas reconnu si on le branchait après le lancement du programme (résolu en connectant le micro et en le sélectionnant dans les réglages son avant d'ouvrir l'app). Enfin, comme on ne pouvait plus changer la sensibilité une fois exporté et qu'appuyer sur les touches faisait apparaître des symboles à l'écran, j'ai corrigé ces deux points dans le code.
*   **Prochaine étape :** Installer la vraie tasse, le micro sans fil et l'écran sur place, et régler définitivement la sensibilité du micro selon le bruit de la salle grâce à l'affichage de réglage (`D`).
*   **Captures / liens :**

###### 07/12/2026
*   **Ce que j'ai fait :** Finalisation des réglages colorimétriques et des détails visuels du shader de café (`coffeeShader`). Intégration de la convention graphique des *grawlixes* dans la bande dessinée — qui consiste à remplacer des jurons censurés ou un grommellement par des symboles typographiques pour visualiser la parole sans en révéler les mots — comme référence directe pour le traitement du texte. Adaptation de ce principe à l'atmosphère du projet en enrichissant la liste `unicodeGlyphs` (`CupManager.cs`) à 36 caractères : les signes trop agressifs ou informatiques ainsi que les lettres issues d'alphabets existants ont été écartés au profit de glyphes plus abstraits et organiques, fragments géométriques et symboles musicaux. Ajout de références théoriques complémentaires pour consolider l'argumentaire. Passage du QCM en cours, suivi d'une révision ciblée des notions mal comprises.
*   **Problèmes rencontrés :** Reprendre tels quels les symboles classiques des jurons de BD risquait de créer une tonalité trop agressive ou informatique par rapport au calme de la pause-café ; le filtrage des glyphes a permis de conserver le principe narratif de la BD tout en l'harmonisant avec l'esthétique du café. Quelques notions floues repérées lors du QCM ont également été retravaillées après le test.
*   **Prochaine étape :** Vérifier que les 36 nouveaux caractères Unicode s'affichent correctement sans bug, tester la sensibilité du micro, et faire des essais pour choisir entre un affichage sur écran de Mac ou par vidéoprojecteur, ainsi que la meilleure façon d'installer et de disposer l'ensemble dans l'espace.
*   **Captures / liens :**<br><img src="img/test5.png" width="450">


###### 04/12/2026
*   **Ce que j'ai fait :** Refonte du shader de fond (`coffeeShader`) à partir d'une nouvelle version Hydra en trame de points : la surface ondule doucement au repos, se déforme progressivement lorsque les fragments s'accumulent, puis forme un tourbillon uniquement au centre.<br>Déclenchement automatique après quelques secondes de silence au lieu d'une limite fixe, apparition depuis le bord inférieur de la tasse avec un atterrissage plus naturel, dissolution progressive du centre vers l'extérieur avec un décalage temporel et un fondu de couleur dans le café, ajout d'une pause (*cooldown*) de 3 secondes avant le cycle suivant, et réglage des paramètres de bruit dans l'Inspector.
*   **Problèmes rencontrés :** Au début, toute la surface tournait comme un disque et le retour à l'état calme donnait un effet de lecture à l'envers (résolu en limitant la torsion au centre et en adoucissant la décélération). J'ai aussi corrigé une erreur de syntaxe dans un `[Header]` du shader (affichage magenta) et des à-coups lors de l'apparition des fragments.
<br>J'ai clarifié le choix des caractères Unicode face aux retours : situés entre l'alphabet lisible (qui pousserait à déchiffrer les mots) et de simples formes géométriques (qui perdraient le lien avec la parole), ces signes rigides gardent l'apparence d'un langage tout en restant illisibles, avant de se dissoudre et de s'apaiser dans le café.

*   **Prochaine étape :** Assembler le dispositif physique (vraie tasse, micro et écran) pour la semaine prochaine, calibrer la sensibilité du micro selon le bruit ambiant de la salle, et tester l'autonomie en boucle de l'installation.
*   **Captures / liens :**
                          <br>- [04/12/2026 Vidéo de simulation](https://youtu.be/zkT-FB7AL_k)

###### 02/12/2026
*   **Ce que j'ai fait :** Présentation de mi-parcours du projet et retour de l'enseignant. Les points positifs soulignés : le lien clair entre le geste de murmurer dans la tasse et la réaction à l'écran, le choix technique de détecter le volume sonore plutôt que de transcrire les paroles, ainsi que la cohérence entre les références artistiques et les choix visuels et techniques.
*   **Problèmes rencontrés :** J'ai beaucoup expliqué comment le dispositif fonctionne techniquement, mais l'intention du projet (pourquoi murmurer dans une tasse, pourquoi rendre les signes illisibles et minimiser les informations visuelles) n'était pas assez claire. De plus, je n'ai pas précisé comment le son capté par le micro est préparé et traité comme matériau.
*   **Prochaine étape :** Clarifier l'intention principale du projet (mettre l'accent sur l'écoute sans distraction visuelle ou sur le fait de laisser partir les soucis sans trace) et mieux expliquer le traitement du son. Finaliser les réglages techniques sur Unity (synchronisation des shaders, choix final des symboles) et préparer l'installation physique avec la vraie tasse et le micro.
*   **Captures / liens :**

###### 01/12/2026
*   **Ce que j'ai fait :** Test d'un effet de tourbillon en trame de points sur Hydra, puis intégration de cet effet dans Unity avec un shader de fond personnalisé (`HydraFlowBackground`) et un shader de dissolution pour le texte (`LegacyTextHydraDissolve`). Mise à jour du script `CupManager.cs` pour transmettre les données du fond via une `RenderTexture` : le micro fait apparaître des symboles Unicode, et une fois la limite atteinte, le fond accélère et les symboles se dissolvent.
*   **Problèmes rencontrés :** Bug d'affichage temporaire dans Unity 6 où les symboles apparaissaient sous forme de carrés blancs à cause d'un problème de liaison de la texture de police. Surtout, il est encore difficile de faire en sorte que les symboles fondent naturellement en suivant les formes et les vagues du shader de fond (l'animation du fond s'est bloquée après le passage au contrôle par script et l'effet de disparition n'est pas encore assez fluide).
*   **Prochaine étape :** Corriger la liaison entre le shader de fond et le shader de texte dans Unity pour que les symboles se fondent naturellement dans le motif du café. Ajuster les réglages visuels (couleurs, intensité de déformation, durée), choisir définitivement entre les symboles Unicode ou des dessins 2D (PNG), puis préparer le dispositif physique (tasse, micro, écran) pour la présentation.
*   **Captures / liens :** <br><img src="img/hydra1.png" width="450">
                           <br><img src="img/hydra2.png" width="450">
                           <br><img src="img/hydra3.png" width="450">
                           <br>- [01/12/2026 Vidéo de simulation](https://youtu.be/u1IkhhYz_Z4)

###### 30/11/2026
*   **Ce que j'ai fait :** Mise en place de la structure de base du projet sur Unity 2D (objet manager et prefab pour les fragments) et écriture du script prototype (`CupManager.cs`) pour tester l'audio et les mouvements (détection du volume du micro, apparition d'objets, mouvement physique, puis tourbillon vers le centre et réinitialisation une fois un seuil atteint). Test de la reconnaissance vocale en temps réel (`Speech-to-Text`) et clarification de la direction : comme le but n'est pas d'archiver les paroles, il n'est pas nécessaire de reconnaître le « vrai » contenu des mots, mais plutôt de les convertir en caractères Unicode ou symboles abstraits et d'ajouter un effet de shader.
*   **Problèmes rencontrés :** La détection audio simple (le volume du son) fonctionne, mais lorsque j'ai essayé d'utiliser la reconnaissance vocale (`Speech-to-Text`) pour transcrire les paroles, la reconnaissance ne fonctionnait pas. De plus, j'hésite encore sur le rendu visuel : utiliser des images de lettres abstraites dessinées moi-même (PNG) ou garder des symboles Unicode comme dans le test d'aujourd'hui.
*   **Prochaine étape :** Maintenant que j'ai vérifié que le fonctionnement de base est possible, je vais découper le code en petites étapes pour tester chaque fonction séparément. Je compte terminer au maximum la logique audio cette semaine et commencer le shader, afin de pouvoir mettre en place la forme générale de l'installation pour la semaine prochaine.
*   **Captures / liens :** <br><img src="img/test4.png" width="450">
                           <br><img src="img/301126.jpg" width="450">

###### 27/11/2026
*   **Ce que j'ai fait :** Réalisation d'une nouvelle vidéo test avec un rendu plus proche d'un vrai café, suivie d'un échange individuel avec le prof pour comparer les essais. Le prof a trouvé que la version graphique était plus intéressante et faisait mieux passer le sens du projet, en mentionnant le style du *skeuomorphisme* (tout en gardant cette évocation du café pour l'affiner ensuite).
Nous avons aussi défini la direction technique : utiliser **Unity** et envisager un effet de **shader** généré en temps réel plutôt qu'une vidéo préenregistrée en arrière-plan, afin de pouvoir ajuster les couleurs et les formes. Enfin, mise au clair et ajout des références et pistes discutées.
*   **Problèmes rencontrés :** Une vidéo préenregistrée est peu flexible, mais créer un shader en temps réel demande des notions de mathématiques un peu complexes à coder soi-même. Il faut aussi éviter de vouloir réaliser tout de suite l'effet final trop complexe (avec les lettres qui se mélangent) et avancer par étapes.
*   **Prochaine étape :** Commencer le développement sur Unity par la base la plus simple : d'abord relier l'entrée vocale à l'affichage d'un texte à l'écran, puis ajouter de la physique aux lettres pour les faire bouger, et développer le projet progressivement.
*   **Captures / liens :**<br><img src="img/test1.png" width="450">
                          <br><img src="img/test2.png" width="450">
                          <br><img src="img/test3.png" width="450">

###### 25/11/2026
*   **Ce que j'ai fait :** Mise à jour de la `fiche_pedagogique.md` avec la rédaction de l'étape 1 du planning de travail et l'ajout de références artistiques.
Réalisation de deux versions de vidéo test pour l'écran en vue de la maquette vidéo. 
Réflexion pour simplifier la logique de code : au lieu de déformer les lettres en temps réel, préparer à l'avance 26 images PNG abstraites et illisibles (correspondant aux lettres de A à Z) pour que chaque lettre reconnue fasse tomber le symbole correspondant à l'écran.
*   **Problèmes rencontrés :** Après avoir réalisé les deux vidéos tests, j'hésite sur le rendu visuel : est-ce que l'image à l'écran doit avoir un aspect plus graphique ou ressembler davantage à une vraie boisson (café/liquide) ? Il reste aussi à vérifier par le tournage quel dispositif fonctionne le mieux (écran posé sur la table ou projection).
*   **Prochaine étape :** Tourner la maquette vidéo avec la vraie tasse et les vidéos tests pour comparer les différents rendus visuels.

*   **Captures / liens :**<br><img src="img/251126.jpg" width="450">

##### 24/11/2026
- **Ce que j'ai fait :** Rédaction des parties « Présentation personnelle » et « Thématiques de recherche » dans la `fiche_pedagogique.md`, et recherche de références. Échange individuel avec le prof autour de l'installation et mise au clair du mot-clé du projet (passer de « surpris » à « souci »). Début du storyboard pour la maquette vidéo(fake it)
- **Problèmes rencontrés :** Pour fixer la composition de l'écran, il reste plusieurs choix à tester (noir et blanc ou couleurs du café, fragments de texte seuls ou avec des formes abstraites, écran ou vidéoprojection), ainsi que l'outil de reconnaissance vocale (speech-to-text). La maquette vidéo  va servir à tester ces options.
- **Prochaine étape :** Finir le storyboard, rédiger le planning de travail, explorer les outils techniques nécessaires (reconnaissance vocale, choix du micro, etc.) et préparer les visuels d'écran pour tourner la vidéo.
- **Captures / liens :** <br><img src="img/241126.jpg" width="450">

##### 23/11/2026
- **Ce que j'ai fait :** Création du dépôt GitHub public (`DAD-NNN-Seryoung`) et début de la `fiche_pedagogique.md` (rédaction de la description du projet). Courte présentation de l'idée, puis mise au clair du concept et recherche de références.
- **Problèmes rencontrés :** Première utilisation de GitHub Desktop et du Markdown (`.md`), donc j'ai mis un peu de temps à comprendre comment ranger les fichiers et faire des commits. Difficile aussi de développer le projet tout en restant dans ce que je peux coder moi-même. Je me demande encore si je dois vraiment définir un type de stress précis.
- **Prochaine étape :** Remplir les autres parties de la `fiche_pedagogique.md`. Partager à nouveau l'idée précisée avec le prof (reconnaissance vocale + effet de tourbillon dans le café) et lui demander des références.
- **Captures / liens :** <br><img src="img/231126.jpg" width="450">
                         <br>[Dépôt GitHub](https://github.com/sukk05/DAD-NNN-Seryoung)