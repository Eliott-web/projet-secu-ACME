# Mission 03 · Analyse ARP et DNS

Intermédiaire · 24 min · 4 pts · TP3

[Mission précédente](../mission-02/README.md) · [Accueil du parcours](../README.md) · [Mission suivante](../mission-04/README.md)

## Manipulation

1. Lis `acme-lan.pcap`. Pour chaque réponse DNS, relève le numéro de trame, le nom demandé et l’adresse IPv4 renvoyée.
2. Pour la réponse ARP, relève le numéro de trame et associe l’IPv4 source à l’adresse MAC source.
3. Dans Wireshark, filtre les requêtes DNS et les réponses DNS séparément. Rends le numéro de la requête et celui de la réponse correspondant à `portail.acme.test`.

## Commandes

Depuis la racine du dépôt du cours, place-toi dans `mission-03/`.

```bash
cd mission-03
mkdir -p traces
```

```bash
tshark -r preuves_fourni/acme-lan.pcap -Y 'dns.flags.response == 1' \
  -T fields -e frame.number -e dns.qry.name -e dns.a | tee traces/03-dns.txt
tshark -r preuves_fourni/acme-lan.pcap -Y 'arp.opcode == 2' \
  -T fields -e frame.number -e arp.src.proto_ipv4 -e arp.src.hw_mac \
  | tee traces/03-arp.txt
tshark -r preuves_fourni/acme-lan.pcap -Y 'dns.qry.name == "portail.acme.test"' \
  -T fields -e frame.number -e dns.flags.response -e dns.id
```

## Résultat à rendre

Quelle adresse IPv4 la capture renvoie-t-elle pour portail.acme.test ?

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Deux réponses DNS 1 pt. Réponse ARP 1 pt. Paire requête/réponse 1 pt.

## Variante pratique

[Générer tes propres traces](variante.md)
