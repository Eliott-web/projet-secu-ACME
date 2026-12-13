# Mission 04 · Requêtes HTTP dans DVWA

Intermédiaire · 24 min · 4 pts · TP4

[Mission précédente](../mission-03/README.md) · [Accueil](../README.md) ·
[Mission suivante](../mission-05/README.md)

## Prérequis

DVWA doit être démarré sur `http://127.0.0.1:4280/`. Connecte-toi avec le
compte local `admin` / `password`. Ouvre les outils de développement du
navigateur et sélectionne l'onglet *Réseau*.

Depuis la racine du dépôt, prépare le fichier où tu conserveras tes
observations et preuves :

```bash
cd mission-04
mkdir -p traces
touch traces/04-observations.md traces/04-code.txt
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

Dans le navigateur, ouvre les outils de développement (`F12`), sélectionne
*Réseau*, soumets le formulaire, puis sélectionne la requête SQL Injection.
Les détails de la requête affichent sa méthode, son chemin, ses paramètres et
son statut. Répète après avoir changé le niveau de sécurité.

Pour repérer les lignes qui contrôlent l'entrée et préparent la requête dans
la copie locale de DVWA, utilise :

```bash
grep -n -C 2 -E 'id|is_numeric|prepare|bindParam|execute' \
  "$HOME/DVWA/vulnerabilities/sqli/source/impossible.php" \
  | tee traces/04-code.txt
```

`-n` affiche les numéros de ligne et `-C 2` ajoute deux lignes de contexte de
chaque côté. Relis le code dans son contexte avant d'expliquer ce qu'il fait.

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
