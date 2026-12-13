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

## Commandes

Depuis `mission-01`, lance les commandes ci-dessous. `grep` affiche les lignes
de la page contenant les termes indiqués ; `exiftool` affiche la valeur du
champ demandé. Recopie les résultats et précise leur source dans le rapport.

```bash
grep -nEi 'contact|\.jpg' \
  preuves_fourni/vitrine.html | tee traces/01-contact.txt
exiftool -Artist -s3 \
  preuves_fourni/facade-acme.jpg | tee traces/01-auteur.txt
```

Les commandes conservent les observations brutes ; complète toi-même le
tableau du rapport et indique où se trouve chaque information.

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
