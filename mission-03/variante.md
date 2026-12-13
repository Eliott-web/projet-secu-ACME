# Variante · Capture locale · TP3 · 15 min

[Retour à la mission](README.md) · [Variante suivante](../mission-06/variante.md)

Après la [variante 02](../mission-02/variante.md), garde le même serveur en cours. Place-toi dans `lab-local/` pour lancer les commandes.

Dans le deuxième terminal, démarre la capture. Une fois qu’elle a démarré,
tu as 30 secondes pour lancer les trois requêtes dans un troisième terminal.

```bash
mkdir -p traces
touch traces/acme.pcapng traces/02-http.tsv
sudo tshark -i lo -f 'tcp port 8088' -a duration:30 -w - > traces/acme.pcapng
```

```bash
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/etat.txt
curl --noproxy '*' -sS -o /dev/null http://127.0.0.1:8088/rapport-inexistant.txt
```

Après la fin de la capture, extrais les requêtes et les réponses HTTP.

```bash
tshark -r traces/acme.pcapng -d tcp.port==8088,http -Y http -T fields \
  -E header=y -e frame.number -e tcp.stream -e http.request.uri -e http.response.code \
  | tee traces/02-http.tsv
```

Avec Wireshark, ouvre la capture et applique le filtre `http`. Si le port
8088 n’apparaît pas comme HTTP, utilise **Décoder comme…** et choisis HTTP.

Dans le rapport, associe à chaque requête sa réponse, en utilisant le même
numéro de flux TCP. Relève les numéros de trame et les statuts.

