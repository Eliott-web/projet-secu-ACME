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
touch traces/02-ports.txt traces/02-filtered.txt traces/02-rapport.md
```

## Commandes

Cette commande affiche les en-têtes d'hôte et toutes les lignes de ports.
Repère les cinq ports `open` et note l'adresse de l'hôte indiquée juste avant
chaque groupe. La seconde commande affiche les lignes `filtered` avec quelques
lignes de contexte pour retrouver leur hôte.

Dans `grep`, `-n` ajoute les numéros de ligne, `-E` autorise le `|` (ou) dans
le motif et `-B 4` garde quatre lignes précédant chaque correspondance.

```bash
grep -nE 'Nmap scan report for|/tcp' preuves_fourni/inventaire.nmap \
  | tee traces/02-ports.txt
grep -n -B 4 'filtered' preuves_fourni/inventaire.nmap \
  | tee traces/02-filtered.txt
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
