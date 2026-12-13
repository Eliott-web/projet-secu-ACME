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

## Indices

Les filtres d'affichage Wireshark utiles sont :

```text
dns.flags.response == 1
arp.opcode == 2
dns.qry.name == "portail.acme.test"
```

Dans les détails des paquets, cherche notamment `frame.number`, `dns.qry.name`,
`dns.a`, `arp.src.proto_ipv4` et `arp.src.hw_mac`. Pour distinguer la requête
DNS de sa réponse, compare le champ `dns.flags.response`.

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

Ajoute tes preuves dans `validation.html`.

**Question de validation :** quelle adresse IPv4 la capture renvoie-t-elle
pour `portail.acme.test` ?

**Barème :** flag 1 pt ; deux réponses DNS 1 pt ; réponse ARP 1 pt ; paire
requête/réponse 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
