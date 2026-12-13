# Mission 04 · Requêtes HTTP dans DVWA

Intermédiaire · 24 min · 4 pts · TP4

[Mission précédente](../mission-03/README.md) · [Accueil](../README.md) ·
[Mission suivante](../mission-05/README.md)

## Prérequis

DVWA doit être démarré sur `http://127.0.0.1:8088/`. Connecte-toi avec le
compte local `admin` / `password`. Ouvre les outils de développement du
navigateur et sélectionne l'onglet *Réseau*.

Depuis la racine du dépôt, prépare le fichier où tu conserveras tes
observations et preuves :

```bash
cd mission-04
mkdir -p traces
touch traces/04-observations.md
```

La collecte se fait dans le navigateur ; aucun script ne soumet les valeurs
à ta place. Dans l'onglet *Réseau*, sélectionne la requête de formulaire et
relève sa méthode, son chemin, son statut et l'emplacement du champ `id`.

## Objectif

Comparer les requêtes et les résultats de la page *SQL Injection* selon le
niveau de sécurité de DVWA.

## Travail demandé

1. Dans *DVWA Security*, choisis *Low*. Dans *SQL Injection*, soumets l'ID
   ordinaire `1`. Note la méthode HTTP, le chemin, l'emplacement du champ `id`
   et le statut de la réponse.
2. Passe au niveau *Medium*, soumets de nouveau `1` et relève les mêmes
   informations.
3. Passe au niveau *Impossible*. Avec le formulaire normal, teste `1`, puis
   `abc`. Note si une fiche s'affiche pour chaque valeur.
4. Dans le code de la version de DVWA utilisée, trouve les lignes qui
   valident l'entrée et préparent la requête. Joins-les comme preuve.

## Indice

Compare l'endroit où se trouve `id` dans la requête (URL ou corps) et le
traitement appliqué aux deux valeurs du niveau *Impossible*. Le fichier source
à examiner est
`vulnerabilities/sqli/source/impossible.php`.

Pour retrouver les lignes pertinentes dans la copie locale de DVWA, complète
le motif de recherche :

```bash
grep -nE "MOTIF_VALIDATION_ET_REQUETE_A_COMPLETER" \
  "$HOME/DVWA/vulnerabilities/sqli/source/impossible.php"
```

## Rapport à remettre

### Observations HTTP

| Niveau | Méthode | Chemin | Emplacement du champ `id` | Statut |
|---|---|---|---|---|
| Low | | | | |
| Medium | | | | |

### Résultats au niveau Impossible

| Valeur testée | Une fiche s'affiche ? | Preuve |
|---|---|---|
| `1` | | |
| `abc` | | |

Reporte les observations et les lignes du code source dans
`traces/04-observations.md`. `validation.html` sert uniquement à
l'entraînement autonome ; pour une remise notée, joins ce fichier de rapport.

**Question de validation :** quelle méthode HTTP vois-tu à la soumission au
niveau *Medium* ?

**Barème :** flag 1 pt ; traces Low et Medium 2 pts ; deux résultats
*Impossible* avec une preuve 1 pt.
