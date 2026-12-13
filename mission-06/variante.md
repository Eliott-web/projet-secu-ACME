# Variante · Corrélation des traces · TP6 · 15 min

[Retour à la mission](README.md) · [Retour à l’accueil](../README.md)

Après la [variante 03](../mission-03/variante.md), garde le même serveur en cours. Place-toi dans `lab-local/` pour lancer les commandes.

## Prérequis — préparer les traces

```bash
mkdir -p traces
touch traces/03-journal.txt
```

Retrouve les entrées du serveur correspondant aux chemins testés. Complète le
motif de recherche et vérifie que tu conserves une entrée pour chaque requête.

```bash
grep -E "MOTIF_CHEMINS_ET_STATUTS_A_COMPLETER" \
  traces/serveur.log | tee traces/03-journal.txt
```

Recoupe le chemin et le statut du journal avec les trames de la capture.
Identifie la requête qui n’a pas trouvé de fichier. Donne comme preuve la
ligne du journal et le numéro de la trame HTTP correspondante.

Utilise [le modèle de rapport](../lab-local/rapport.md) comme modèle. Le dossier `traces/` est
ignoré par Git. Quand tu as terminé, arrête le serveur avec **Ctrl+C**.

