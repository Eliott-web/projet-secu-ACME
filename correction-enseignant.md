# Corrigé enseignant — ACME Cyber Lab

> **Confidentiel — ne pas distribuer aux élèves pendant une épreuve notée.**
> Ce document et `validation.html` contiennent les réponses et les flags.
> Les valeurs ci-dessous correspondent aux fichiers de preuves fournis avec
> cette version du projet.

## Mission 01 — OSINT et métadonnées

- **Contact public :** `accueil@acme.test`, dans `mission-01/preuves_fourni/vitrine.html`.
- **Auteur du JPEG :** `Nora Vermeer`, champ EXIF `Artist` de
  `mission-01/preuves_fourni/facade-acme.jpg`.
- **Flag :** `ACME{source_exif}`.
- **Éléments attendus au rapport :** le nom du fichier, le champ ou la zone
  consulté(e), et la valeur relevée.

## Mission 02 — Inventaire de services

Les cinq ports TCP ouverts sont :

| IP | Port/protocole | Service | Produit/version |
|---|---|---|---|
| `192.0.2.10` | `80/tcp` | `http` | `Apache httpd` |
| `192.0.2.10` | `443/tcp` | `ssl/http` | `Apache httpd` |
| `192.0.2.20` | `22/tcp` | `ssh` | `OpenSSH` |
| `192.0.2.20` | `8443/tcp` | `ssl/http` | `nginx` |
| `192.0.2.30` | `53/tcp` | `domain` | `dnsmasq` |

- **Port nginx :** `8443`.
- **Ports filtrés :** `192.0.2.20`, `443/tcp`, `filtered`, service `https` ;
  et `192.0.2.30`, `443/tcp`, `filtered`, service `https`.
- **Flag :** `ACME{inventaire_tcp}`.
- **Notation :** la consigne demande une ligne `filtered`, mais le fichier en
  contient deux. Accepter une ligne correctement rattachée à son hôte ; ne
  pas pénaliser une réponse qui relève les deux.

## Mission 03 — Analyse ARP et DNS

### Réponses DNS

| Trame | Nom demandé | IPv4 retournée |
|---|---|---|
| `4` | `intranet.acme.test` | `192.0.2.20` |
| `6` | `portail.acme.test` | `192.0.2.10` |

- **Réponse ARP :** trame `2`, IPv4 source `192.0.2.1`, MAC source
  `02:00:00:00:00:01`.
- **Requête DNS pour `portail.acme.test` :** trame `5`.
- **Réponse correspondante :** trame `6` (même identifiant DNS).
- **Réponse courte / flag :** `192.0.2.10` / `ACME{reponse_dns}`.
- **Interprétation :** la capture seule ne prouve pas un empoisonnement.
  Elle montre des échanges observés, mais il faut les comparer à une référence
  fiable et examiner leur contexte (par exemple des réponses concurrentes,
  des annonces ARP répétées ou les journaux du résolveur). Défenses possibles :
  DHCP Snooping avec Dynamic ARP Inspection sur le réseau commuté, et un
  résolveur contrôlé avec validation DNSSEC lorsque c'est applicable.

## Mission 04 — Requêtes HTTP dans DVWA

- **Réponse courte / flag :** `POST` / `ACME{soumission_http}`.
- **Résultats attendus dans le navigateur :**

| Niveau | Méthode attendue | Emplacement de `id` | Statut attendu |
|---|---|---|---|
| Low | `GET` | URL, chaîne de requête | `200` |
| Medium | `POST` | corps de la requête | `200` |

- **Chemin attendu :** `/vulnerabilities/sqli/` (à confirmer dans l'onglet
  Réseau de l'image utilisée).

- **Niveau Impossible :** `1` est accepté comme identifiant numérique et
  renvoie une fiche si l'enregistrement existe ; `abc` ne renvoie pas de fiche.
  Le code de la version utilisée doit montrer la validation de l'entrée et
  l'emploi d'une requête préparée/paramétrée.
- **Correction à privilégier :** noter la méthode, le chemin et l'emplacement
  du champ observés dans les outils réseau, ainsi que des lignes de code
  réellement présentes dans la version de DVWA utilisée. Le nom exact du
  chemin ou le texte affiché peut varier selon la version.

## Mission 05 — Contrôle d'accès

- **Cas ACME :** `A2`.
- **Preuve :** session `Alice`, propriétaire `Noe`, panier `28`, statut `200`,
  contenu accessible (`true`). La session n'est pas celle du propriétaire :
  l'accès enfreint la politique d'appartenance.
- **Autres cas :** `A1` et `A4` correspondent au propriétaire ; `A3` est sans
  session et renvoie `401` sans contenu ; `A5` est une session différente,
  mais l'accès est refusé (`403`, contenu `false`).
- **Flag :** `ACME{panier_expose}`.
- **Comparaison DVWA attendue :** sans cookie, la page protégée redirige vers
  la connexion (généralement `302` avec un en-tête `Location` vers
  `login.php`) ; avec une session valide dans le navigateur, la page est
  généralement `200`. Vérifier les valeurs exactes sur l'image DVWA préparée :
  l'URL de redirection et le comportement peuvent dépendre de sa version et
  de sa configuration.

## Mission 06 — Chronologie et limites de preuve

### Chronologie de `web-42`

| Heure | Source | Action | Ressource |
|---|---|---|---|
| `10:05:10` | `application` | `SESSION_OK` | `Alice` |
| `10:05:11` | `http` | `200` | `panier-28` |
| `10:05:11` | `application` | `PANIER_LU` | `proprietaire=Noe` |
| `10:09:40` | `pare-feu` | `DENY` | `service-interne:443` |

- La ligne `ALLOW` à `10:09:46` appartient à `web-99`, pas à `web-42`.
- **Décision du pare-feu pour `web-42` :** `DENY`.
- **Réponse courte / flag :** `DENY` / `ACME{trace_correlee}`.
- **Lignes à citer dans le rapport :**

  | Événement | Trace | Heure | Preuve |
  |---|---|---|---|
  | Lecture du panier | `web-42` | `10:05:11` | `application`, `PANIER_LU`, `proprietaire=Noe` |
  | Pare-feu | `web-42` | `10:09:40` | `pare-feu`, `DENY`, `service-interne:443` |
  | `ALLOW` | `web-99` | `10:09:46` | `pare-feu`, `ALLOW`, `service-interne:443` |
- **Interprétation :** ces événements signalent une lecture de panier dont le
  propriétaire est différent de l'utilisateur de la session, puis un accès au
  service interne refusé. Ils ne prouvent ni une compromission de l'hôte ni
  un pivot réussi. Il faudrait des preuves complémentaires (télémétrie de
  l'hôte, processus, connexions réussies et journaux corrélés). Une
  segmentation limitant les flux est-ouest et les accès des serveurs web au
  réseau interne réduirait le risque de pivot.

## Vérification avant distribution

Le comportement de DVWA n'a pas été exécuté dans la VM des élèves pendant la
préparation de ce corrigé. Avant l'épreuve, vérifier les résultats HTTP des
missions 04 et 05 dans l'image DVWA réellement fournie. Ne pas distribuer ce
fichier avec le sujet.
