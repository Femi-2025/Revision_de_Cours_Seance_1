---
  title: "Exercice 1 Application sur les Fondations en Statistique"
author: "A.Moudjidath"
date: "2025-09-22"
output: pdf_document
---
  
  ```{r setup, include=FALSE}
knitr::opts_chunk$set(echo = TRUE)
```

## Chapitre 1 : Petit résumé sur la distribution normale

La distribution normale est une courbe en forme de cloche qui est parfaitement symétrique autour de sa moyenne (μ). Sa dispersion est mesurée par l'écart-type (σ), et elle est notée N(μ,σ).

Un score Z vous dit combien d'écarts-types une donnée se trouve au-dessus ou en dessous de la moyenne. Ils permettent de standardiser les données pour identifier les valeurs inhabituelles.

Comme nous ne pouvons pas simplement comparer deux scores bruts, nous comparons plutôt le nombre d’écarts types au-delà de la moyenne de chaque observation.
La formule Z=(obs−mean)/SD sert à calculer un score Z, qui indique le nombre d'écarts-types une observation se trouve au-dessus ou en dessous de la moyenne.

Un score Z représente la valeur d'une observation en unités d'écart-type par rapport à la moyenne. Si la moyenne d'une distribution normale est 2 et la variance est 9, la valeur 0 se situe à Z=−2/3 écart-type en dessous de la moyenne. Le score Z de la valeur x = 10, est : Z = 8/3.


### Petit exo

Un démographe étudie la population d'un village isolé. En supposant une distribution normale N(82,7) 𝑁 ( 82 , 7 ) pour la répartition par âge, quel pourcentage des villageois a moins de 70 ans ? 

```{r}
pnorm(70, mean = 82, sd = 7)
```

D'après le résultat, la probabilité qu'un villageois ait moins de 70 ans est de 4,32 %.

Inversons maintenant la proposition : nous connaissons le quantile en pourcentage et nous aimerions connaître la valeur absolue correspondante. Par exemple, quel est le seuil pour les 5 % les plus bas de la distribution des salaires dans une entreprise ? Nous savons que le salaire moyen est de 105 000 et que l'écart type est de 25 000.

Tout d'abord, quel est le score Z correspondant ?

```{r}
qnorm(0.05)

```
Le score Z correspondant est de -1.644854.

Alors, quel est le salaire seuil pour le 5e quantile le plus bas ?

```{r}
(qnorm(0.05)*25)+105

```
Pour le 5e quantile le plus bas : le salaire est d'environ 64 000.

## Chapitre 2 : Théorème central limite

Il est difficile de collecter des données sur des populations complètes, c'est pourquoi nous utilisons des statistiques d'échantillons comme estimations ponctuelles pour les paramètres de population inconnus qui nous intéressent.

- Erreur dans l'estimation = différence entre le paramètre de population et la statistique de l'échantillon
- Le biais est une tendance systématique à surestimer ou sous-estimer le véritable paramètre de la population
- L'erreur d'échantillonnage décrit dans quelle mesure une estimation aura tendance à varier d'un échantillon à l'autre

Pour que le théorème central limite s’applique, nous avons besoin que la loi des grands nombres fonctionne. La loi des grands nombres stipule que la distribution de la moyenne de l'échantillon tend à être plus concentrée à mesure que la taille de l'échantillon augmente.

À propos des écarts types et des erreurs types :
  - L'erreur standard est l'écart type de la distribution d'échantillonnage
- La différence entre l'erreur standard et l'écart type s'explique par les erreurs d'échantillonnage inhérentes (la magie noire des données)
- Les statisticiens ont remarqué que lorsque nous divisons par la racine carrée de la taille de l'échantillon, notée n, nous approchons l'écart type de la population.

Quelles leçons pouvons-nous tirer des scores Z ?

- Les scores Z sont au cœur du théorème central limite.
- Les scores Z d'un échantillon doivent être recalculés en divisant par l'écart-type de l'échantillon.

Les statisticiens ont développé au fil du temps de bonnes pratiques lorsqu’ils créent une distribution d’échantillonnage, telles que :
  
  - Les observations échantillonnées doivent être indépendantes
- Un échantillonnage aléatoire est utilisé
- Échantillonnage sans remise, la taille de chaque échantillon doit être inférieure à 10 % de la population
- Il devrait y avoir au moins 10 succès attendus et 10 échecs attendus dans l'échantillon observé


## Chapitre 3 : Théorème central limite
























