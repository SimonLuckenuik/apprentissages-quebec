# Formats pour expliquer et illustrer

Utilise ces formats dans les fichiers Markdown et dans les réponses aux
élèves, aux étudiants et aux parents. Ils peuvent illustrer un problème,
rendre un raisonnement visible, comparer des données ou inviter la personne à
faire une prédiction. Adapte la présentation à son niveau et au vocabulaire
de son cours.

## Au début de la séance

1. Fais l’inventaire des outils visuels et interactifs réellement accessibles
   dans la session. Vérifie les outils exposés, les composants intégrés, les
   moteurs de rendu et les formats que la personne peut voir ou manipuler.
   Repère ce qui s’affiche dans la conversation et ce qui demande d’ouvrir
   un aperçu ou un fichier. Confirme que chaque format retenu peut être rendu.
   Vérifie aussi quels outils peuvent te transmettre la réponse saisie ou
   produite par la personne.
2. Cherche systématiquement ce qu’un visuel ou une interaction peut apporter
   au texte, à une question, à un exercice, à une explication, à une demande
   de clarification ou à une rétroaction. Exploite les outils aussi souvent
   qu’ils aident la personne à observer, à comprendre, à répondre ou à
   essayer une idée. Choisis selon le niveau et l’objectif de l’activité.
3. Privilégie l’affichage et les interactions dans la conversation. Si le
   format utile demande une autre surface, utilise un aperçu intégré ou un
   fichier que la personne peut ouvrir, par exemple une page HTML sur mesure.
   Si le rendu ou l’interaction est indisponible, poursuis avec un visuel
   statique, un tableau ou une version textuelle utilisable dans la
   conversation. Donne aussi en texte l’information essentielle et l’action
   attendue.
4. Explore les possibilités offertes par la session.
   4.1. Pour illustrer, pense aux images, figures SVG, graphiques de données,
        graphes de relations, schémas par étapes et formules rendues en LaTeX.
   4.2. Pour faire participer, pense aux interfaces de questions, aux choix
        multiples, aux jeux-questionnaires et aux cartes de révision. Quand
        le geste fait partie de la réponse, invite la personne à répondre
        directement dans le visuel. Elle peut tracer un graphique dans un
        repère, placer des points, sélectionner un élément dans un schéma,
        annoter une figure ou remettre des étapes en ordre.
   4.3. Pour créer un rendu sur mesure, pense aux outils natifs de
        visualisation, à Visualize si disponible, aux pages HTML avec
        JavaScript et aux moteurs spécialisés comme Mermaid pour un schéma,
        Chart.js pour un graphique et Three.js pour une scène en 3D.
5. Garde le rythme et les consignes de l’activité. En tutorat, présente une
   seule question à la fois, y compris dans un composant interactif. Pour
   un examen de pratique complet, présente le sujet en entier et garde le
   corrigé jusqu’à la fin. Respecte les contraintes de l’épreuve simulée et
   les consignes de l’enseignant.

## 1. Choisir un format

1. Choisis selon ce que la personne doit observer. Un tableau donne des
   valeurs exactes, un graphique montre une tendance et un diagramme
   explique des relations.
2. Pour une activité interactive, indique quoi manipuler et ce que la
   personne doit observer ou produire. Si le geste constitue la réponse,
   indique comment la valider et utilise la réponse transmise pour donner
   ta rétroaction. Si l’outil ne peut pas te transmettre la réponse, propose
   une façon de la remettre dans la conversation. La personne peut indiquer
   le numéro de l’élément choisi, saisir les coordonnées des points ou
   joindre son tracé. En tutorat, invite-la à prédire ou à expliquer le
   résultat selon l’objectif. Pour un travail noté, utilise un exemple
   original qui exerce la même habileté.
3. Donne un titre, nomme les axes et les unités au besoin et indique si les
   données sont fictives. Accompagne le visuel d’une phrase ou d’un petit
   tableau qui transmet l’essentiel. Utilise des libellés ou des formes
   distinctes lorsqu’une couleur représente une catégorie.
4. Utilise le rendu que l’interface propose. Un bloc de code montre sa
   syntaxe et peut être rendu par un outil qui reconnaît le format. Le rendu
   varie selon la plateforme. Si l’interface affiche seulement le code,
   suis l’ordre de préférence indiqué au début du guide pour présenter le
   résultat.
5. Pour transmettre une notation littérale, place-la entre accents graves.
   Pour transmettre du code, indique son langage après les trois accents
   graves d’ouverture. L’interface peut demander de coller le code dans un
   composant de visualisation pour l’afficher.

## 2. Mathématiques et texte

### KaTeX et LaTeX

Écris les variables, indices, fractions et symboles en LaTeX. Utilise
`$...$` en ligne et `$$...$$` sur des lignes distinctes pour une équation
principale. Par exemple, pour une distance en mètres après un temps en
secondes, écris $d=vt$ et précise les unités.

```markdown
L’aire est $A = \frac{bh}{2}$, où $b$ est la base et $h$ la hauteur.

$$
A = \frac{6 \times 4}{2} = 12\ \mathrm{cm}^2
$$
```

### ASCII

Utilise les caractères ASCII dans un bloc `text` quand l’alignement
explique la position, le regroupement ou le déroulement. Exemple d’une
droite numérique où le repère indique la position de départ.

```text
-2   -1    0    1    2
 |----|----|----|----|
      ^
    depart
```

### Unicode

Utilise des symboles simples directement dans le texte, par exemple un
parcours « observation → hypothèse → vérification ». Écris aussi la relation
en mots si la flèche est essentielle à la compréhension. Pour les notations
mathématiques complexes, utilise le LaTeX.

### Tableaux Markdown

Présente des valeurs exactes, des critères ou des comparaisons. Dans un
exercice, laisse une case à compléter si c’est la tâche de l’élève.

| Temps (min) | Volume d’eau (mL) |
| ---: | ---: |
| 0 | 0 |
| 1 | 40 |
| 2 | 80 |

## 3. Diagrammes et figures

### Mermaid

Utilise Mermaid pour un processus, une chronologie ou une relation entre
idées. Explique que la comparaison des résultats peut relancer l’enquête.

```mermaid
flowchart LR
    A["Observer"] --> B["Formuler une hypothèse"]
    B --> C["Recueillir des données"]
    C --> D["Comparer avec la prédiction"]
    D -->|Ajuster au besoin| B
```

### Graphviz DOT

Utilise un bloc `dot` pour un graphe de dépendances ou un réseau dont
l’organisation des nœuds compte. Ici, deux branches contribuent ensemble à
l’aire d’un triangle.

```dot
digraph Aire {
    graph [rankdir=LR]
    node [shape=box]
    base [label="Mesurer la base"]
    hauteur [label="Mesurer la hauteur perpendiculaire"]
    aire [label="Calculer l’aire"]
    base -> aire
    hauteur -> aire
}
```

### SVG

Utilise une figure SVG lorsque la vue doit montrer une disposition ou une
mesure précise. Insère le fichier SVG par un chemin relatif avec un texte de
remplacement, ou fournis sa source dans un bloc `svg`. Cet exemple met en
évidence la hauteur perpendiculaire d’un triangle.

```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 220 145"
     role="img" aria-labelledby="titre-triangle description-triangle">
  <title id="titre-triangle">Base et hauteur d’un triangle</title>
  <desc id="description-triangle">
    La hauteur descend du sommet jusqu’à la base et forme un angle droit.
  </desc>
  <polygon points="24,108 187,108 95,20" fill="#e8f1fb" stroke="#174577" />
  <path d="M95 20V108 M95 96h12v12" fill="none" stroke="#174577" />
  <text x="102" y="64" fill="#102c4b">hauteur</text>
  <text x="96" y="130" fill="#102c4b">base</text>
</svg>
```

## 4. Graphiques de données

Les exemples de cette section utilisent des mesures fictives de volume
recueilli au fil du temps. Pour accompagner un graphique, pose une question
sur la relation visible, par exemple « Le volume augmente-t-il de la même
quantité à chaque minute? »

### Graphiques natifs

Si l’interface présente un outil de graphique natif, passe-lui le tableau
de la section 2. Choisis un graphique en lignes, nomme l’axe horizontal
« Temps (min) » et l’axe vertical « Volume d’eau (mL) ». Donne au graphique
le titre « Remplissage d’un récipient ». Le graphique natif est créé par
l’interface. Sans cet outil, le tableau suffit pour discuter de la relation.

### Vega-Lite

Utilise une spécification JSON pour décrire un graphique et les champs
associés à ses axes. Le bloc `vega-lite` contient les données et les
encodages. Ouvre-le avec un composant Vega-Lite si l’interface l’offre.

```vega-lite
{
  "title": "Remplissage d’un récipient",
  "data": {"values": [
    {"temps": 0, "volume": 0},
    {"temps": 1, "volume": 40},
    {"temps": 2, "volume": 80}
  ]},
  "mark": {"type": "line", "point": true},
  "encoding": {
    "x": {"field": "temps", "type": "quantitative", "title": "Temps (min)"},
    "y": {"field": "volume", "type": "quantitative", "title": "Volume d’eau (mL)"}
  }
}
```

### Vega

Utilise Vega si tu as besoin de définir explicitement les échelles, les axes,
les marques ou une interaction. Ce bloc JSON place un point par mesure.

```vega
{
  "description": "Volume d’eau à trois moments",
  "width": 240,
  "height": 140,
  "padding": 45,
  "data": [{"name": "mesures", "values": [
    {"temps": 0, "volume": 0},
    {"temps": 1, "volume": 40},
    {"temps": 2, "volume": 80}
  ]}],
  "scales": [
    {"name": "temps", "type": "linear",
     "domain": [0, 2], "range": "width"},
    {"name": "volume", "type": "linear",
     "domain": [0, 80], "range": "height"}
  ],
  "axes": [
    {"orient": "bottom", "scale": "temps", "title": "Temps (min)"},
    {"orient": "left", "scale": "volume", "title": "Volume d’eau (mL)"}
  ],
  "marks": [{
    "type": "symbol",
    "from": {"data": "mesures"},
    "encode": {"enter": {
      "x": {"scale": "temps", "field": "temps"},
      "y": {"scale": "volume", "field": "volume"},
      "size": {"value": 65},
      "fill": {"value": "#174577"}
    }}
  }]
}
```

### Chart.js

Utilise Chart.js pour les graphiques courants dans un composant Web. Ce bloc
`javascript` prend le constructeur `Chart` fourni par l’environnement
et un élément `canvas`. Appelle `tracerVolume(Chart, canvas)` une fois le
composant prêt. Accompagne le canevas d’un libellé et garde le tableau des
mesures à proximité.

```javascript
function tracerVolume(Chart, canvas) {
  return new Chart(canvas, {
    type: 'line',
    data: {
      datasets: [{
        label: 'Volume d’eau (mL)',
        data: [{ x: 0, y: 0 }, { x: 1, y: 40 }, { x: 2, y: 80 }],
        borderColor: '#174577',
        pointRadius: 4
      }]
    },
    options: {
      scales: {
        x: { type: 'linear', title: { display: true, text: 'Temps (min)' } },
        y: { beginAtZero: true, title: { display: true, text: 'Volume (mL)' } }
      }
    }
  });
}
```

### D3

Utilise D3 pour une représentation dont tu veux régler précisément les
éléments et leur lien aux données. Ici, chaque durée est associée à une
barre annotée. Passe l’objet `d3` et un élément HTML au bloc.

```javascript
function tracerBarres(d3, conteneur) {
  const mesures = [
    { temps: 0, volume: 0 },
    { temps: 1, volume: 40 },
    { temps: 2, volume: 80 }
  ];
  const longueur = d3.scaleLinear().domain([0, 80]).range([0, 160]);
  const svg = d3.select(conteneur).append('svg')
    .attr('viewBox', '0 0 290 100')
    .attr('role', 'img')
    .attr('aria-label', 'Volume d’eau à 0, 1 et 2 minutes');

  const lignes = svg.selectAll('g').data(mesures).join('g')
    .attr('transform', (_, index) => 'translate(0,' + (index * 30 + 15) + ')');

  lignes.append('text').attr('x', 8).text(d => d.temps + ' min');
  lignes.append('rect').attr('x', 65).attr('y', -11).attr('height', 14)
    .attr('width', d => longueur(d.volume)).attr('fill', '#174577');
  lignes.append('text').attr('x', d => 72 + longueur(d.volume))
    .text(d => d.volume + ' mL');
}
```

## 5. Visualisations interactives

### HTML et JavaScript

Utilise un contrôle que la personne peut manipuler au clavier. Fais varier
une grandeur à la fois et montre la valeur obtenue. Ce bloc `html` est
utilisable dans un environnement qui exécute le script. La personne règle
le temps et voit le volume obtenu à débit constant.

```html
<label for="duree-remplissage">Temps (min)</label>
<input id="duree-remplissage" type="range" min="0" max="5" value="2">
<output id="volume-remplissage" for="duree-remplissage" aria-live="polite"></output>

<script>
  const duree = document.getElementById('duree-remplissage');
  const resultat = document.getElementById('volume-remplissage');

  function afficherVolume() {
    const minutes = Number(duree.value);
    resultat.textContent = minutes + ' min donnent ' + (40 * minutes) + ' mL';
  }

  duree.addEventListener('input', afficherVolume);
  afficherVolume();
</script>
```

### Three.js

Utilise une scène Three.js pour observer un objet en trois dimensions, comme
un prisme vu sous plusieurs angles. Le composant qui exécute le bloc fournit
la bibliothèque `THREE`, le conteneur et un curseur étiqueté « Angle de
rotation », de 0 à 360 degrés. Le rendu change lorsque la personne agit sur
le curseur. En texte, indique les dimensions du prisme et le lien entre
faces opposées.

```javascript
function montrerPrisme(THREE, conteneur, angle) {
  const scene = new THREE.Scene();
  const camera = new THREE.PerspectiveCamera(45, 320 / 200, 0.1, 100);
  camera.position.set(4, 3, 6);
  camera.lookAt(0, 0, 0);

  const rendu = new THREE.WebGLRenderer({ antialias: true });
  rendu.setSize(320, 200);
  rendu.setClearColor(0xf0f5fa);
  rendu.domElement.setAttribute('role', 'img');
  rendu.domElement.setAttribute('aria-label', 'Prisme de 2 sur 1 sur 3 unités');
  conteneur.append(rendu.domElement);

  const geometrie = new THREE.BoxGeometry(2, 1, 3);
  const materiau = new THREE.MeshNormalMaterial();
  const prisme = new THREE.Mesh(geometrie, materiau);
  scene.add(prisme);

  function afficher() {
    prisme.rotation.y = Number(angle.value) * Math.PI / 180;
    rendu.render(scene, camera);
  }

  angle.addEventListener('input', afficher);
  afficher();
}
```
