# Mission 06 · Chronologie et limites de preuve

Difficile · 20 min · 4 pts · TP6

[Mission précédente](../mission-05/README.md) · [Accueil](../README.md)

## Objectif

Reconstituer une séquence d'événements à partir d'un journal, distinguer deux
traces proches et appuyer chaque conclusion sur des lignes précises.

## Données

Le fichier `preuves_fourni/incident.tsv` est un tableau séparé par des
tabulations. Ses colonnes sont : heure, source, identifiant de trace, action,
ressource.

Depuis la racine du dépôt, prépare les fichiers de ton rapport :

```bash
cd mission-06
mkdir -p traces
touch traces/06-chronologie.tsv traces/06-allow.txt traces/06-rapport.md
```

## Commandes

La première commande sélectionne les lignes de la trace demandée et les trie
par heure : l'heure est la première colonne et son format permet le tri
alphabétique. La deuxième commande conserve la ligne `ALLOW` pour que tu
puisses vérifier à quelle trace elle appartient. `grep -F` recherche le texte
tel quel ; `sort` classe les lignes d'après leur début, ici l'heure.

```bash
grep -F 'web-42' preuves_fourni/incident.tsv | sort \
  | tee traces/06-chronologie.tsv
grep -F 'ALLOW' preuves_fourni/incident.tsv | tee traces/06-allow.txt
```

## Travail demandé

1. Isole les événements de la trace `web-42` et classe-les par heure.
2. Vérifie si une décision `ALLOW` appartient à cette trace. Si ce n'est pas
   le cas, identifie la trace à laquelle appartient réellement la ligne
   `ALLOW`.
3. Repère les lignes qui documentent la lecture du panier et la décision du
   pare-feu. Cite-les avec leur heure.
4. Formule la décision du pare-feu pour `web-42` et explique brièvement
   pourquoi une ligne `ALLOW` d'une autre trace ne change pas cette conclusion.
5. Indique si ces journaux prouvent une compromission ou un pivot vers le
   réseau interne. Si non, précise quel type de preuve manque et nomme une
   mesure de segmentation qui limiterait un tel pivot.

Tu peux aussi utiliser un éditeur de texte ou un tableur. Copie les lignes
retenues dans `traces/06-chronologie.tsv` et rédige tes conclusions dans
`traces/06-rapport.md`.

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

Reporte tes conclusions et preuves dans `traces/06-rapport.md`.
`validation.html` sert uniquement à l'entraînement autonome ; pour une remise
notée, joins le rapport et la chronologie.

**Question de validation :** quelle décision du pare-feu figure sur la ligne de
la trace `web-42` ?

**Barème :** flag 1 pt ; chronologie complète 1 pt ; vérification de
l'identifiant réel de la ligne `ALLOW` 1 pt ; décision, limites des preuves et
défense adaptées 1 pt.
