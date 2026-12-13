# Mission 06 · Chronologie d'incident

Difficile · 20 min · 4 pts · TP6

[Mission précédente](../mission-05/README.md) · [Accueil](../README.md)

## Objectif

Reconstituer une séquence d'événements à partir d'un journal, distinguer deux
traces proches et appuyer chaque conclusion sur des lignes précises.

## Données

Le fichier `preuves_fourni/incident.tsv` est un tableau séparé par des
tabulations. Ses colonnes sont : heure, source, identifiant de trace, action,
ressource.

## Travail demandé

1. Isole les événements de la trace `web-42` et classe-les par heure.
2. Vérifie si une décision `ALLOW` appartient à cette trace. Si ce n'est pas
   le cas, identifie la trace à laquelle appartient réellement la ligne
   `ALLOW`.
3. Repère les lignes qui documentent la lecture du panier et la décision du
   pare-feu. Cite-les avec leur heure.
4. Formule la décision du pare-feu pour `web-42` et explique brièvement
   pourquoi une ligne `ALLOW` d'une autre trace ne change pas cette conclusion.

Tu peux utiliser un éditeur de texte, un tableur ou des outils en ligne de
commande. Aucune commande complète n'est fournie pour cette mission.

## Rapport à remettre

### Chronologie de `web-42`

| Heure | Source | Action | Ressource |
|---|---|---|---|
| | | | |

### Vérification des décisions

| Décision citée | Identifiant de trace | Heure | Ligne source |
|---|---|---|---|
| Lecture du panier | | | |
| Pare-feu | | | |
| Ligne `ALLOW` | | | |

Ajoute tes preuves dans `validation.html`.

**Question de validation :** quelle décision du pare-feu figure sur la ligne de
la trace `web-42` ?

**Barème :** flag 1 pt ; chronologie complète 1 pt ; vérification de
l'identifiant réel de la ligne `ALLOW` 1 pt ; deux lignes probantes avec
leurs heures 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
