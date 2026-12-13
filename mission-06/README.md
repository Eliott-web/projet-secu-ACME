# Mission 06 · Chronologie d’incident

Difficile · 20 min · 4 pts · TP6

[Mission précédente](../mission-05/README.md) · [Accueil du parcours](../README.md) · [Retour à l’accueil](../README.md)

## Manipulation

1. Isole et trie tous les événements portant l’identifiant `web-42`. Rends une frise ou un tableau avec l’heure, la source, l’action et la ressource.
2. Vérifie si une ligne `ALLOW` existe pour cette même trace dans le journal fourni. Relève l’identifiant auquel la ligne `ALLOW` du fichier appartient réellement.
3. Sélectionne les deux lignes qui documentent respectivement la remise du panier et la décision du pare-feu. Remets-les avec leurs heures.

## Commandes

Depuis la racine du dépôt du cours, place-toi dans `mission-06/`.

```bash
cd mission-06
mkdir -p traces
```

```bash
awk -F '\t' '$3 == "web-42"' preuves_fourni/incident.tsv | sort -t "$(printf '\t')" -k1,1 -k2,2 \
  | tee traces/06-chronologie.tsv
awk -F '\t' '$2 == "pare-feu" && $4 == "ALLOW" { print $1, $3, $5 }' \
  preuves_fourni/incident.tsv
awk -F '\t' '$3 == "web-42" && ($2 == "http" || $2 == "pare-feu")' \
  traces/06-chronologie.tsv
```

## Résultat à rendre

Quelle décision du pare-feu figure sur la ligne de la trace web-42 ?

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Chronologie complète 1 pt. Vérification du bon identifiant 1 pt. Deux lignes probantes 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
