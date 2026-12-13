# Mission 05 · Contrôle d’accès

Difficile · 20 min · 3 pts · TP5

[Mission précédente](../mission-04/README.md) · [Accueil du parcours](../README.md) · [Mission suivante](../mission-06/README.md)

## Manipulation

1. Sur DVWA local, relève le statut et l’en-tête de redirection de la page d’accueil avec `curl` sans session. Ouvre ensuite la même page dans ton navigateur déjà connecté et note le statut de la requête document.
2. Filtre le JSON de la boutique ACME. La politique réserve chaque panier à son propriétaire. Rends le cas incompatible avec cette politique, avec le statut et l’indication sur le contenu.

## Commandes

Depuis la racine du dépôt du cours, place-toi dans `mission-05/`.

```bash
cd mission-05
mkdir -p traces
```

```bash
BASE_DVWA='http://127.0.0.1:4280'
curl --noproxy '*' -sS --max-time 10 -D - -o /dev/null "$BASE_DVWA/index.php" \
  | grep -Ei '^(HTTP/|location:)'
jq -r '.[] | select(.session != null and .session != .owner and .contenu == true)
       | [.case, .session, .owner, .panier, .status, .contenu] | @tsv' \
  preuves_fourni/acces-paniers.json | tee traces/05-acces.txt
```

## Résultat à rendre

Quel identifiant de cas ACME ressort du filtre, au format A suivi d’un chiffre ?

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Comparaison des deux réponses DVWA 1 pt. Ligne ACME avec statut et preuve 1 pt.
