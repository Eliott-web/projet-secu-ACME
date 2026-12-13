# Variante · Inventaire local · TP2 · 10 min

[Retour à la mission](README.md) · [Variante suivante](../mission-03/variante.md)

Si tu commences cette variante, [démarre le serveur](../lab-local/README.md). Place-toi dans `lab-local/` pour lancer les commandes.

Dans un deuxième terminal, exécute les commandes et garde les sorties.

```bash
mkdir -p traces
touch traces/01-ecoute.txt traces/01-http.txt
ss -ltn 'sport = :8088' | tee traces/01-ecoute.txt
curl --noproxy '*' -sS -D - -o /dev/null http://127.0.0.1:8088/ \
  | tee traces/01-http.txt
```

Dans le rapport, relève l’adresse d’écoute, le port, le statut HTTP
et la valeur de l’en-tête `Server`.

