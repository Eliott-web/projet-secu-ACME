# Mission 05 · Contrôle d'accès

Difficile · 20 min · 3 pts · TP5

[Mission précédente](../mission-04/README.md) · [Accueil](../README.md) ·
[Mission suivante](../mission-06/README.md)

## Prérequis

DVWA doit être accessible sur `http://127.0.0.1:4280/`. Pour la comparaison
des réponses, garde une session connectée dans ton navigateur ; la requête
faite avec `curl` ne doit contenir aucun cookie de session.

Depuis la racine du dépôt, crée les fichiers de traces :

```bash
cd mission-05
mkdir -p traces
touch traces/05-dvwa-sans-session.txt traces/05-acces.txt traces/05-rapport.md
```

## Objectif

Comparer une réponse sans session à une réponse authentifiée, puis repérer
dans les données ACME un panier dont l'accès contredit la politique
d'appartenance.

## Travail demandé

1. Demande `index.php` à DVWA sans session. Relève le statut HTTP et l'en-tête
   de redirection, s'il y en a un.
2. Dans ton navigateur connecté à DVWA, ouvre la même page et relève le statut
   de la requête document dans l'onglet *Réseau*.
3. Examine `preuves_fourni/acces-paniers.json`. Selon la politique, chaque
   panier est réservé à son propriétaire. Repère un cas où une session
   authentifiée n'est pas celle du propriétaire alors que le contenu du panier
   est indiqué comme accessible.
4. Rapporte l'identifiant du cas, la session, le propriétaire, le statut et
   l'indication d'accès au contenu. Justifie en une phrase pourquoi ce cas
   enfreint la politique.

## Indices minimaux

- Pour la première comparaison, examine séparément la réponse HTTP et l'en-tête
  `Location`. Ne suis pas automatiquement la redirection.
- Dans le JSON, les champs utiles sont `session`, `owner`, `status` et
  `contenu`. Un résultat `401` ou `403` n'indique pas le même comportement
  qu'un `200`.

## Commandes

La première commande affiche les en-têtes HTTP et la réponse de DVWA sans
suivre une redirection ni envoyer de cookie. La seconde conserve le petit
fichier JSON tel quel ; lis les entrées et compare les champs indiqués dans
les consignes.

```bash
curl --noproxy '*' -i -sS --max-time 10 \
  http://127.0.0.1: 4280/index.php \
  | tee traces/05-dvwa-sans-session.txt
cat preuves_fourni/acces-paniers.json | tee traces/05-acces.txt
```

N'ajoute aucun cookie à la requête `curl` : elle sert à observer l'accès sans
session. `-i` inclut les en-têtes HTTP et, sans l'option `-L`, `curl` ne suit
pas la redirection. La comparaison avec une session authentifiée se fait dans
le navigateur.

## Rapport à remettre

### Comparaison DVWA

| Contexte | Statut HTTP | En-tête `Location` |
|---|---|---|
| Sans session (`curl`) | | |
| Navigateur connecté | | |

### Cas ACME

| Identifiant | Session | Propriétaire | Statut | Contenu accessible ? |
|---|---|---|---|---|
| | | | | |

Reporte tes observations dans `traces/05-rapport.md`. `validation.html` sert
uniquement à l'entraînement autonome ; pour une remise notée, joins les
fichiers de traces et ce rapport.

**Question de validation :** quel identifiant de cas ACME ressort de ton
analyse, au format A suivi d'un chiffre ?

**Barème :** flag 1 pt ; comparaison des deux réponses DVWA 1 pt ; cas ACME
avec statut et preuve 1 pt.
