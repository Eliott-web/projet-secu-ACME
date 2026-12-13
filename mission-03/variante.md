# Variante · Capture locale · TP3 · 15 min

[Retour à la mission](README.md) · [Variante suivante](../mission-06/variante.md)

Après la [variante 02](../mission-02/variante.md), garde le même serveur en cours. Place-toi dans `lab-local/` pour lancer les commandes.

## Prérequis — préparer les traces

```bash
mkdir -p traces
touch traces/acme.pcapng traces/02-http.tsv
```

Dans le deuxième terminal, démarre la capture. Une fois qu’elle a démarré,
tu as 30 secondes pour lancer les trois requêtes dans un troisième terminal.
Complète l'interface et le port correspondant au serveur local :

```bash
sudo tshark -i INTERFACE_A_COMPLETER -f 'tcp port PORT_A_COMPLETER' \
  -a duration:30 -w - > traces/acme.pcapng
```

```bash
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/etat.txt
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/rapport-inexistant.txt
```

Après la fin de la capture, extrais les requêtes et les réponses HTTP.
Complète le filtre et les champs qui permettent de relier chaque requête à
sa réponse.

```bash
tshark -r traces/acme.pcapng -d tcp.port==PORT_A_COMPLETER,http \
  -Y "FILTRE_HTTP_A_COMPLETER" -T fields -E header=y \
  -e frame.number -e tcp.stream -e CHAMP_URI -e CHAMP_STATUT_HTTP \
  | tee traces/02-http.tsv
```

Avec Wireshark, ouvre la capture et applique le filtre `http`. Si le port
8088 n’apparaît pas comme HTTP, utilise **Décoder comme…** et choisis HTTP.

Dans le rapport, associe à chaque requête sa réponse, en utilisant le même
numéro de flux TCP. Relève les numéros de trame et les statuts.

