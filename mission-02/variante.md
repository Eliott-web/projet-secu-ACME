# Variante · Inventaire local · TP2 · 10 min

[Retour à la mission](README.md) · [Variante suivante](../mission-03/variante.md)

Si tu commences cette variante, [démarre le serveur](../lab-local/README.md). Place-toi dans `lab-local/` pour lancer les commandes.

## Prérequis — préparer les traces

```bash
mkdir -p traces
touch traces/01-ecoute.txt traces/01-http.txt
```

## Commandes modèles

Dans un deuxième terminal, complète le port à vérifier et l'adresse du
serveur local. Repère ensuite dans les sorties l'adresse d'écoute, le statut
HTTP et la valeur de l'en-tête `Server`.

```bash
ss -ltn "sport = :PORT_A_COMPLETER" | tee traces/01-ecoute.txt
curl --noproxy '*' -sS -D - -o /dev/null "URL_LOCALE_A_COMPLETER" \
  | tee traces/01-http.txt
```

