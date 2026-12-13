# Mission 02 · Inventaire de services

Facile · 18 min · 3 pts · TP2

[Mission précédente](../mission-01/README.md) · [Accueil](../README.md) ·
[Mission suivante](../mission-03/README.md)

## Objectif

Lire un extrait Nmap et distinguer un port ouvert d'un port filtré.

## Travail demandé

À partir de `preuves_fourni/inventaire.nmap` :

1. Dresse le tableau des cinq ports TCP ouverts : IP, port/protocole, service,
   produit ou version.
2. Ajoute une ligne `filtered` avec l'IP, le port et l'état tels qu'ils
   apparaissent dans le fichier.
3. Indique sur quel port l'inventaire identifie nginx.

## Prérequis — préparer les traces

Depuis la racine du dépôt, exécute :

```bash
cd mission-02
mkdir -p traces
touch traces/02-ports.tsv traces/02-filtered.txt traces/02-rapport.md
```

## Commandes modèles

Remplace les motifs en majuscules par les expressions qui reconnaissent les
en-têtes d'hôte et les lignes demandées. Chaque en-tête Nmap indique l'hôte
des lignes qui suivent. Les résultats restent à analyser et à reporter dans
le tableau.

```bash
awk '
BEGIN { print "IP\tPort/protocole\tService\tProduit/version" }
/MOTIF_ENTETE_HOTE_A_COMPLETER/ { hote=$NF }
/MOTIF_PORT_TCP_A_COMPLETER/ {
  printf "%s\t%s\t%s\t", hote, $1, $3
  for (i=4; i<=NF; i++) printf "%s%s", (i>4 ? " " : ""), $i
  print ""
}' preuves_fourni/inventaire.nmap | tee traces/02-ports.tsv
awk '
/MOTIF_ENTETE_HOTE_A_COMPLETER/ { hote=$NF }
/MOTIF_ETAT_A_COMPLETER/ {
  printf "%s\t%s\t%s\n", hote, $1, $2
}' preuves_fourni/inventaire.nmap | tee traces/02-filtered.txt
```

## Rapport à remettre

| IP | Port/protocole | Service | Produit/version |
|---|---|---|---|
| | | | |

Ajoute la ligne filtrée avec son IP et son port, puis complète le tableau dans
`traces/02-rapport.md`. Pour t'entraîner, colle tes preuves dans
`validation.html` ; pour une remise notée, joins le rapport et les fichiers de
traces.

**Question de validation :** sur quel port TCP ouvert l'inventaire identifie-t-il
nginx ? Saisis le numéro seul.

**Barème :** flag 1 pt ; tableau TCP 1 pt ; ligne filtrée correctement
rattachée à son hôte 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
