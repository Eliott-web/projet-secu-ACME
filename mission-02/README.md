# Mission 02 · Inventaire de services

Facile · 18 min · 3 pts · TP2

[Mission précédente](../mission-01/README.md) · [Accueil du parcours](../README.md) · [Mission suivante](../mission-03/README.md)

## Manipulation

1. Exécute le filtre sur l’inventaire fourni. Remets le tableau *IP, port/protocole, service, produit* des cinq ports TCP ouverts.
2. Ajoute une ligne figurant comme *filtered*, avec son IP et son port. Conserve sa classification exacte.

## Commandes

Depuis la racine du dépôt du cours, place-toi dans `mission-02/`.

```bash
cd mission-02
mkdir -p traces
```

```bash
awk '/^Nmap scan report for / { hote=$NF }
     $1 ~ /\/tcp$/ && $2 == "open" {
       printf "%s\t%s\t%s", hote, $1, $3
       for (i=4; i<=NF; i++) printf " %s", $i
       print ""
     }' preuves_fourni/inventaire.nmap | tee traces/02-ports.txt
grep -nE '^Nmap scan report for |filtered' preuves_fourni/inventaire.nmap
```

## Résultat à rendre

Sur quel port TCP ouvert l’inventaire identifie-t-il nginx ? Saisis le numéro seul.

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Tableau TCP 1 pt. Ligne filtrée correctement rattachée 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
