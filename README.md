# ACME Cyber Lab

Parcours pratique de cybersécurité pour Kali Linux. Durée de l’examen blanc · 2 h.
Six missions, six flags et un barème sur 20.

## Préparation

Clone le dépôt dans Kali. Commence par le README de la mission 01, puis
utilise les liens « Mission suivante ». Chaque mission contient ses consignes,
les commandes à lancer et les preuves à rendre.

Pour les missions 04 et 05, démarre ton DVWA dans un clone séparé et
connecte-toi sur [127.0.0.1:4280](http://127.0.0.1:4280/). Si ton
instance utilise un autre port local, adapte la commande de la mission 05.
Les autres missions utilisent les fichiers fournis dans leurs dossiers.

Ouvre `validation.html` **dans ton navigateur depuis le dépôt cloné** pour
le chrono, la validation des six flags et l’export Markdown du rapport.
Les questions courtes se trouvent aussi dans les README. La validation
dans le navigateur est conçue pour l’entraînement autonome.

## Missions

| Dossier | Niveau, temps et barème |
|---|---|
| [01 · OSINT et métadonnées](mission-01/README.md) | Facile · 14 min · 2 pts · TP1 |
| [02 · Inventaire de services](mission-02/README.md) | Facile · 18 min · 3 pts · TP2 |
| [03 · Analyse ARP et DNS](mission-03/README.md) | Intermédiaire · 24 min · 4 pts · TP3 |
| [04 · Requêtes HTTP dans DVWA](mission-04/README.md) | Intermédiaire · 24 min · 4 pts · TP4 |
| [05 · Contrôle d’accès](mission-05/README.md) | Difficile · 20 min · 3 pts · TP5 |
| [06 · Chronologie d’incident](mission-06/README.md) | Difficile · 20 min · 4 pts · TP6 |

## Variantes locales

Les variantes des missions [02](mission-02/variante.md),
[03](mission-03/variante.md) et [06](mission-06/variante.md) utilisent
un [serveur de test local](lab-local/README.md) et s’enchaînent dans cet ordre.
Elles servent à générer ta propre capture et ton journal HTTP.
Prévois 40 minutes supplémentaires si tu les fais en plus du sujet principal.

Les fichiers produits dans les dossiers `traces/` sont ignorés par Git.
# projet-secu-ACME
