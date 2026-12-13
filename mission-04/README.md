# Mission 04 · Requêtes HTTP dans DVWA

Intermédiaire · 24 min · 4 pts · TP4

[Mission précédente](../mission-03/README.md) · [Accueil du parcours](../README.md) · [Mission suivante](../mission-05/README.md)

## Manipulation

1. Ouvre l’onglet *Réseau* du navigateur. Dans *DVWA Security*, choisis *Low*. Ouvre *SQL Injection* et soumets l’ID ordinaire `1`.
2. Passe à *Medium*, retourne dans *SQL Injection*, sélectionne `1` et soumets le formulaire. Pour ces deux essais, relève la méthode HTTP, le chemin, l’emplacement du champ `id` et le statut.
3. Passe à *Impossible* et utilise le formulaire normal. Consigne si une fiche s’affiche pour `1` puis pour `abc`. Le `grep` ci-dessous, à lancer à la racine de ton fork DVWA, sert à retrouver les lignes de traitement à joindre.

## Commandes

Exécute cette commande depuis la racine de ton clone DVWA.

```bash
grep -nE 'is_numeric|prepare\(|bindParam' vulnerabilities/sqli/source/impossible.php
```

## Résultat à rendre

Quelle méthode HTTP vois-tu à la soumission au niveau Medium ?

Ajoute tes preuves à la mission correspondante dans `validation.html`.

**Barème.** Flag 1 pt. Traces Low et Medium 2 pts. Deux résultats Impossible avec une preuve 1 pt.
