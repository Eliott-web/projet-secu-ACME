# Mission 01 · OSINT et métadonnées

Facile · 14 min · 2 pts · TP1

[Accueil](../README.md) · [Accueil du parcours](../README.md) · [Mission suivante](../mission-02/README.md)

## Manipulation

1. Ouvre `vitrine.html` et relève l’adresse de contact publique.
2. Extrais le champ *Artist* du JPEG. Remets les deux résultats avec le nom du fichier et le champ associé.

## Commandes

Depuis la racine du dépôt du cours, place-toi dans `mission-01/`.

```bash
cd mission-01
mkdir -p traces
```

```bash
grep -nEi 'contact|\.jpg' preuves_fourni/vitrine.html
exiftool -Artist -s3 preuves_fourni/facade-acme.jpg | tee traces/01-auteur.txt
```

## Résultat à rendre

Quel nom complet apparaît dans le champ Artist du JPEG ?

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Adresse publique, auteur et sources 1 pt.
