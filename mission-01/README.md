# Mission 01 · OSINT et métadonnées

Facile · 14 min · 2 pts · TP1

[Accueil](../README.md) · [Mission suivante](../mission-02/README.md)

## Objectif

Extraire une information publique de la vitrine ACME et une information
présente dans les métadonnées d'une image.

## Travail demandé

1. Ouvre `preuves_fourni/vitrine.html` et relève l'adresse de contact publique.
2. Relève le champ *Artist* de `preuves_fourni/facade-acme.jpg`.
3. Pour chaque résultat, note le fichier source et le champ ou la zone qui
   contient l'information.

## Prérequis — préparer les traces

Depuis la racine du dépôt :

```bash
cd mission-01
mkdir -p traces
touch traces/01-contact.txt traces/01-auteur.txt traces/01-rapport.md
```

## Commandes modèles

Complète les éléments en majuscules avant d'exécuter les commandes. Choisis
toi-même les termes de recherche et le champ de métadonnées correspondant à
la consigne.

```bash
grep -nEi "MOTIF_DE_RECHERCHE_A_COMPLETER" \
  preuves_fourni/vitrine.html | tee traces/01-contact.txt
exiftool -CHAMP_A_COMPLETER -s3 \
  preuves_fourni/facade-acme.jpg | tee traces/01-auteur.txt
```

Le rapport doit contenir les résultats et indiquer précisément leur source ;
les commandes ne remplissent pas le rapport à ta place.

## Rapport à remettre

| Fichier source | Champ / emplacement | Résultat |
|---|---|---|
| | | |
| | | |

Complète ce tableau dans `traces/01-rapport.md`.

Pour t'entraîner, ajoute tes preuves dans `validation.html`. Pour une remise
notée, joins le tableau rempli et les fichiers de traces.

**Question de validation :** quel nom complet apparaît dans le champ *Artist*
du JPEG ?

**Barème :** flag 1 pt ; adresse publique, auteur et sources correctement
indiqués 1 pt.
