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

## Aide

Depuis la racine du dépôt :

```bash
cd mission-01
mkdir -p traces
grep -nEi 'contact|\.jpg' preuves_fourni/vitrine.html
exiftool -Artist -s3 preuves_fourni/facade-acme.jpg | tee traces/01-auteur.txt
```

La commande `grep` localise le contact et le nom de l'image dans la page ;
`exiftool` lit le champ demandé.

## Rapport à remettre

| Fichier source | Champ / emplacement | Résultat |
|---|---|---|
| | | |
| | | |

Ajoute tes preuves dans la mission correspondante de `validation.html`.

**Question de validation :** quel nom complet apparaît dans le champ *Artist*
du JPEG ?

**Barème :** flag 1 pt ; adresse publique, auteur et sources correctement
indiqués 1 pt.
