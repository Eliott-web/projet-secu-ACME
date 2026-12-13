# Mission 03 · Analyse ARP et DNS

Intermédiaire · 24 min · 4 pts · TP3

[Mission précédente](../mission-02/README.md) · [Accueil](../README.md) ·
[Mission suivante](../mission-04/README.md)

## Objectif

Analyser une capture fournie et relier les réponses DNS et ARP aux trames qui
les portent. Il s'agit d'analyser la capture, pas de modifier un réseau.

## Travail demandé

Ouvre `preuves_fourni/acme-lan.pcap` dans Wireshark ou utilise `tshark`.

1. Pour chaque réponse DNS, relève le numéro de trame, le nom demandé et
   l'adresse IPv4 retournée.
2. Pour la réponse ARP, relève le numéro de trame et associe l'IPv4 source à
   l'adresse MAC source.
3. Pour `portail.acme.test`, relève séparément le numéro de la requête et celui
   de la réponse correspondante.
4. Explique si cette capture suffit à prouver un empoisonnement ARP ou DNS.
   Cite une observation supplémentaire qui serait nécessaire et une défense
   adaptée.

## Indices

Dans Wireshark, examine les champs qui permettent de distinguer les réponses
DNS, les réponses ARP et les requêtes des réponses. Les noms de champs utiles
incluent `frame.number`, `dns.qry.name`, `dns.a`, `dns.flags.response`,
`arp.src.proto_ipv4` et `arp.src.hw_mac`.

### Avec Wireshark (interface graphique)

1. Ouvre `preuves_fourni/acme-lan.pcap` dans Wireshark.
2. Dans la barre de filtre, saisis `dns.flags.response == 1`, puis appuie sur
   Entrée. Sélectionne chaque résultat et lis le nom demandé et l'adresse IPv4
   dans les détails DNS.
3. Remplace le filtre par `arp.opcode == 2`. Sélectionne la réponse ARP et lis
   les adresses source dans les détails ARP.
4. Filtre enfin avec `dns.qry.name == "portail.acme.test"`. Compare les deux
   lignes avec le champ `dns.flags.response` : `0` indique une requête et `1`
   une réponse.

## Prérequis — préparer les traces

```bash
cd mission-03
mkdir -p traces
touch traces/03-dns.txt traces/03-arp.txt traces/03-portail.txt traces/03-rapport.md
```

## Commandes

Ces commandes utilisent les champs d'affichage de Wireshark. `-r` ouvre la
capture fournie, `-Y` applique un filtre et `-T fields` affiche les colonnes
demandées. Chaque option `-e` choisit une colonne et `-E header=y` ajoute les
noms des colonnes. Les résultats restent à interpréter et à reporter dans les
tableaux. Si `tshark` n'a pas été utilisé en cours, suis plutôt les étapes
graphiques ci-dessus.

```bash
tshark -r preuves_fourni/acme-lan.pcap -Y 'dns.flags.response == 1' \
  -T fields -E header=y -e frame.number -e dns.qry.name -e dns.a \
  | tee traces/03-dns.txt
tshark -r preuves_fourni/acme-lan.pcap -Y 'arp.opcode == 2' \
  -T fields -E header=y -e frame.number -e arp.src.proto_ipv4 -e arp.src.hw_mac \
  | tee traces/03-arp.txt
tshark -r preuves_fourni/acme-lan.pcap \
  -Y 'dns.qry.name == "portail.acme.test"' \
  -T fields -E header=y -e frame.number -e dns.flags.response -e dns.id \
  -e dns.qry.name -e dns.a \
  | tee traces/03-portail.txt
```

## Rapport à remettre

### Réponses DNS

| Trame | Nom demandé | IPv4 retournée |
|---|---|---|
| | | |

### Réponse ARP

| Trame | IPv4 source | MAC source |
|---|---|---|
| | | |

### Requête et réponse pour `portail.acme.test`

| Type de paquet | Numéro de trame |
|---|---|
| Requête | |
| Réponse | |

Complète les tableaux et les explications dans `traces/03-rapport.md`. Pour
t'entraîner, ajoute aussi tes preuves dans `validation.html`. Pour une remise
notée, joins le rapport et les extractions conservées dans `traces/`.

**Question de validation :** quelle adresse IPv4 la capture renvoie-t-elle
pour `portail.acme.test` ?

**Barème :** flag 1 pt ; deux réponses DNS 1 pt ; réponse ARP et limites de
la preuve 1 pt ; paire requête/réponse et défense 1 pt.
