# Examens publiés dans des dépôts d'enseignants de mathématique

Référence interne pour créer et évaluer des exercices originaux en calcul
différentiel (0M02) et en calcul intégral (0M03). Des enseignants publient
leurs cours complets sur GitHub, avec les énoncés et les solutions de leurs
examens, en français. Les autres banques de mathématique sont dans
[exercices-publics-mathematique.md](exercices-publics-mathematique.md) et
[exercices-publics-mathematique-saint-laurent.md](exercices-publics-mathematique-saint-laurent.md).
Vérifie toujours l'ordre des chapitres et les notations dans le plan de
cours. Liens vérifiés le 9 décembre 2026.

1. Chaque ligne correspond à une question et donne la pondération,
   l'opération demandée et une variante originale. Ne reprends jamais
   l'énoncé, les fonctions, les nombres ni les réponses : change les
   fonctions, les données et le contexte.
2. Ces examens ont réellement servi en classe. Les fichiers Word (`.docx`)
   contiennent l'énoncé complet; les PDF existent pour la plupart. Les
   solutions sont dans des fichiers séparés.
3. Pour corriger une variante, calcule la réponse toi-même et vérifie la
   démarche. Ces examens interdisent la calculatrice et exigent une
   solution complète.
4. Écris les formules en LaTeX (voir `formats-de-communication.md`).

## Cégep de Sherbrooke, calcul différentiel, 201-SN2-RE, hiver 2025

[Dépôt du cours](https://github.com/sylvainberube/cours_cegep_sn_calcul-differentiel),
licence MIT, dossier [Évaluation](https://github.com/sylvainberube/cours_cegep_sn_calcul-differentiel/tree/main/%C3%89valuation).
Trois examens de 110 minutes (100 points, 20 % de la note pour l'examen 1),
une reprise de l'examen 1, huit minitests et des exercices préparatoires
avec solutions. Le fichier « Examen 1 : erreurs communes » décrit les
erreurs fréquentes des étudiants : utile pour la rétroaction.

### Examen 1 et sa reprise : limites et continuité

La reprise suit le même plan, avec d'autres fonctions et un autre contexte
à la question 3.

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 16 pts | Lire sur une courbe l'ordonnée à l'origine, les zéros, le domaine, huit limites et les asymptotes; expliquer une discontinuité. | Trace une autre courbe avec un trou, un saut et une asymptote. Critère : limite et valeur distinguées, notation de l'inexistence. |
| Q2, 24 pts | Quatre limites avec formes indéterminées : racines, conjugué, factorisation. | Change les fonctions. Critère : solution complète, forme indéterminée nommée. |
| Q3, 8 pts | Limite à l'infini d'un modèle (concentration ou croissance) et interprétation. | Prends un autre modèle rationnel. Critère : phrase qui donne le sens en contexte. |
| Q4, 14 pts | Continuité d'une fonction par parties en un point (trois conditions); points de discontinuité. | Change les morceaux, ou demande le paramètre qui rend continue. Critère : trois conditions vérifiées. |
| Q5, 20 pts | Domaine, asymptotes verticales et horizontales d'une fonction rationnelle. | Change les facteurs, avec un facteur commun. Critère : trou distingué d'une asymptote. |
| Q6, 18 pts | Trouver trois constantes avec des conditions; traduire deux phrases en notation de limite; contre-exemple à une affirmation. | Change les conditions et les phrases. Critère : contre-exemple précis. |

### Examen 2 : dérivées

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 22 pts | Quatre dérivées : polynômes, produit avec exponentielle, racine composée, logarithme et fonctions trigonométriques inverses. | Change les fonctions. Critère : aucun exposant négatif dans la réponse. |
| Q2, 6 pts | Valeur de la dérivée en 0 d'une composée trigonométrique. | Change la fonction. Critère : évaluer sans simplifier. |
| Q3, 16 pts | Dérivée d'une racine par la définition; tangente en un point. | Change la fonction. Critère : conjugué. |
| Q4, 10 pts | Vérifier une dérivée implicite donnée; taux de variation en un point. | Change la courbe. Critère : retrouver la forme donnée. |
| Q5, 12 pts | Position d'un objet : position initiale, vitesse, accélération, sens du mouvement, intervalles. | Change la position. Critère : unités et interprétation du signe. |
| Q6, 18 pts | Croissance logistique d'une plante : temps pour une hauteur, limite, dérivée à démontrer, taux initial, croissance. | Prends une population. Critère : réponse exacte avec logarithme. |
| Q7, 16 pts | Dérivées successives d'une fonction trigonométrique; deux limites par L'Hospital ou identités; esquisse de la dérivée. | Change les fonctions et le graphe. Critère : forme indéterminée vérifiée. |

### Examen 3 (synthèse) : applications de la dérivée

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 8 pts | Conclure sur la croissance, la concavité et les extremums à partir de bornes sur $f'$ et $f''$. | Change les bornes. Critère : seuls les énoncés certains. |
| Q2, 10 pts | Approximation linéaire d'une puissance. | Change le nombre. Critère : point de référence proche. |
| Q3, 8 pts | Sur une courbe : points de tangente horizontale, signes de $f'$ et $f''$, asymptotes. | Trace une autre courbe. Critère : lecture aux points demandés. |
| Q4, 14 pts | Croissance et extremums absolus d'un polynôme sur un intervalle fermé. | Change le polynôme et l'intervalle. Critère : valeurs aux bornes. |
| Q5, 12 pts | Points d'inflexion d'une courbe en cloche. | Change l'exposant. Critère : $f''$ factorisée. |
| Q6, 16 pts | Enclos divisé en parties égales : longueur minimale de clôture pour une aire donnée. | Change le nombre de parties. Critère : contrainte et test de la dérivée. |
| Q7, 16 pts | Taux liés avec un angle : cycliste éclairé par un projecteur. | Prends une voiture vue d'une tour. Critère : relation trigonométrique dérivée. |
| Q8, 16 pts | Étude complète d'une fonction rationnelle, dérivées fournies, en six étapes. | Change la fonction. Critère : esquisse avec tous les éléments. |

### Minitests

| Minitest | Opération | Variante originale et critère |
| --- | --- | --- |
| M1 | Valeur absolue, exposants et radicaux, équation polynomiale, division de polynômes, parabole. | Change les expressions. Critère : moins d'exposants possible. |
| M2 | Lecture d'une courbe (domaine, image, limites, asymptotes); limites algébriques. | Change la courbe. Critère : notation des limites. |
| M3 | Taux de variation moyen et instantané par la définition; tangente; dérivées. | Change la fonction. Critère : limite écrite à chaque ligne. |
| M4 | Dérivée factorisée; dérivée d'une racine; dérivée implicite et tangente. | Change les fonctions. Critère : factorisation complète. |
| M5 | Dérivées de logarithmes et de fonctions trigonométriques; démontrer la dérivée de l'arc tangente; croissance logistique. | Démontre la dérivée de l'arc sinus. Critère : dérivation implicite. |
| M6 | Taux liés avec une montgolfière; approximation linéaire d'une racine. | Prends un cerf-volant. Critère : unités du taux. |
| M7 | Extremums sur un intervalle, dérivée fournie; prisme à base carrée d'aire minimale. | Prends un cylindre. Critère : contrainte de volume. |
| M8 | Étude complète d'une fonction rationnelle, dérivées fournies. | Change la fonction. Critère : six étapes. |

## Cégep de Sherbrooke, calcul intégral, 201-702-RE, hiver 2024

[Dépôt du cours](https://github.com/sylvainberube/cours_cegep_sla_calcul-integral),
licence MIT, dossier [Évaluations](https://github.com/sylvainberube/cours_cegep_sla_calcul-integral/tree/main/%C3%89valuations).
Cours de Sciences, lettres et arts. Deux examens et un examen final, chacun
en deux versions de groupe identiques, avec une préparation; un minitest en
deux versions et huit devoirs. L'ordre suit les séries d'abord, puis
l'intégrale et les équations différentielles : compare avec le plan de cours.

### Examen 1 : suites et séries

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 14 pts | Série géométrique : premiers termes, convergence, somme. | Change la raison. Critère : raison en valeur absolue plus petite que 1. |
| Q2, 24 pts | Convergence de trois séries par divers critères. | Change les séries. Critère : critère nommé et justifié. |
| Q3, 12 pts | Série alternée : convergence et somme par une série de MacLaurin connue. | Change la série. Critère : reconnaître la série. |
| Q4, 10 pts | Juger deux affirmations sur le terme général et la convergence; contre-exemple. | Change les affirmations. Critère : série harmonique ou autre contre-exemple. |
| Q5, 30 pts | Série de Taylor d'une puissance négative autour de 1, intervalle de convergence, estimation par un polynôme d'ordre 2. | Change la fonction et le point. Critère : bornes testées. |
| Q6, 10 pts | Limite par les séries de MacLaurin. | Change les fonctions. Critère : termes du même ordre. |

### Examen 2 : intégrale et applications

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 20 pts | Somme de Riemann à droite avec trois rectangles; vérifier une primitive; valeur exacte. | Change la fonction. Critère : largeur et points choisis. |
| Q2, 8 pts | Propriétés de l'intégrale définie à partir de valeurs données. | Change les valeurs. Critère : additivité et linéarité. |
| Q3, 8 pts | Fonction dont la dérivée et une valeur sont données. | Change les données. Critère : constante déterminée. |
| Q4, 24 pts | Quatre intégrales : immédiates, substitution, puissances trigonométriques, définie. | Change les fonctions. Critère : bornes changées avec la substitution. |
| Q5, 14 pts | Aire entre deux paraboles. | Change les courbes. Critère : intersections. |
| Q6, 14 pts | Volume de révolution autour d'une droite horizontale. | Change l'axe. Critère : rayon mesuré depuis l'axe. |
| Q7, 12 pts | Valeur moyenne d'une fonction trigonométrique. | Change la fonction. Critère : diviser par la longueur. |

### Examen final : techniques, applications et équations différentielles

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 24 pts | Intégrales par parties, puissances trigonométriques et impropre. | Change les fonctions. Critère : limite pour l'impropre. |
| Q2, 12 pts | Longueur d'arc d'une puissance fractionnaire. | Change la courbe. Critère : racine simplifiée. |
| Q3, 6 pts | Loi du refroidissement : température d'une boisson. | Prends un objet qui se réchauffe. Critère : constante trouvée avec une donnée. |
| Q4, 20 pts | Méthode d'Euler; vérifier une solution générale; solution particulière; surestimation ou sous-estimation. | Change l'équation. Critère : concavité pour juger l'estimation. |
| Q5, 20 pts | Mélange dans un réservoir : modèle, solution, quantité après un temps et à long terme. | Change les débits. Critère : équation établie avec les unités. |
| Q6, 10 pts | Trouver l'erreur d'une intégrale calculée à travers une discontinuité; démarche correcte. | Change la fonction. Critère : intégrale impropre divergente. |
| Q7, 8 pts | Aire entre une courbe exponentielle et une parabole. | Change les courbes. Critère : courbe du dessus. |

### Minitest 1

| Question | Opération | Variante originale et critère |
| --- | --- | --- |
| Q1, 15 pts | Écrire une somme en notation sigma. | Change les termes. Critère : alternance et terme général. |
| Q2, 15 pts | Somme de multiples en notation sigma, puis sa valeur. | Change les multiples. Critère : formule de sommation. |
| Q3, 10 pts | Convergence d'une suite donnée par ses termes. | Prends une autre suite cyclique. Critère : limite unique. |
| Q4, 60 pts | Convergence de cinq séries. | Change les séries. Critère : critère justifié. |

## SympyCegep, calcul différentiel avec Python

[Banque de problèmes intégrateurs](https://github.com/marcelie8/SympyCegep/blob/main/Banque_probl%C3%A8mes_int%C3%A9grateurs_SN2.ipynb),
carnet Jupyter sous licence GPL 3.0, mis à jour en décembre 2024. Cinq
problèmes en contexte pour le cours de calcul différentiel en Sciences de
la nature, classés « satisfaisant » ou « excellent », à résoudre avec
SymPy. Le dépôt contient aussi une introduction à SymPy et des exemples.

| Problème | Opération | Variante originale et critère |
| --- | --- | --- |
| Médicament, satisfaisant | Concentration selon le temps : valeur initiale, limite, maximum, graphe, seuil. | Prends un polluant dans un lac. Critère : maximum justifié par la dérivée. |
| Écologie, satisfaisant | Population logistique : taille initiale, limite, graphe, vitesse de croissance, vitesse maximale. | Prends la diffusion d'une rumeur. Critère : inflexion pour la vitesse maximale. |
| Déforestation, excellent | Superficie forestière : constante initiale, limite, taux, inflexion, paramètre, lien avec le CO2. | Prends la fonte d'un glacier. Critère : interprétation de chaque résultat. |
| Marée, excellent | Niveau de l'eau trigonométrique : paramètre, graphe, heures des marées basses, vitesse, descente la plus rapide. | Prends la température d'une journée. Critère : solutions dans l'intervalle de 24 h. |
| Désintégration, excellent | Masse radioactive : constante par la demi-vie, masse après un temps, temps pour une masse, limite, taux. | Prends un autre isotope. Critère : taux proportionnel à la masse. |
