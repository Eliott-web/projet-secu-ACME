# ACME Cyber Lab

Parcours pratique de cybersécurité pour Kali Linux. Durée de l’examen blanc · 2 h.
Six missions, six flags et un barème sur 20.

## Préparation

Utilise la VM Kali des TP. Docker est normalement déjà installé : vérifie les
prérequis ci-dessous et n'installe que ce qui manque. Fais ces vérifications
et télécharge les images Docker avant l'examen ; l'examen se déroule sans
accès à Internet.

### Vérifier et installer les outils

Vérifie les commandes utilisées par le sujet :

```bash
for cmd in git exiftool tshark jq curl python3 ss; do
  if command -v "$cmd" >/dev/null 2>&1; then
    printf 'OK       %s\n' "$cmd"
  else
    printf 'MANQUANT %s\n' "$cmd"
  fi
done
```

Si une ou plusieurs commandes manquent, installe les paquets correspondants
dans Kali :

```bash
sudo apt update
sudo apt install -y git libimage-exiftool-perl tshark jq curl python3 iproute2
```

`ss` est fourni par `iproute2`. `grep`, `awk` et Bash sont normalement déjà
présents dans Kali.

### Vérifier Docker et Docker Compose

```bash
docker --version
docker compose version
docker image ls
```

Si Docker n'est pas installé, utilise les paquets de Kali :

```bash
sudo apt update
sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"
```

Si Docker est installé mais ne répond pas, démarre le service avec
`sudo systemctl enable --now docker`. Déconnecte-toi puis reconnecte-toi pour
que l'ajout au groupe Docker soit effectif. Vérifie ensuite que
`docker compose version` fonctionne. Si la commande Compose v2 manque,
installe le plugin Compose v2 en suivant la
[documentation officielle Docker](https://docs.docker.com/compose/install/linux/).
La commande historique `docker-compose` seule ne suffit pas pour le Compose
officiel de DVWA.

### Préparer DVWA pour les missions 04 et 05

Les missions 04 et 05 utilisent DVWA, qui est distinct de Juice Shop utilisé
dans les TP4 et TP5. Si DVWA est déjà disponible sur
[127.0.0.1:8088](http://127.0.0.1:8088/), passe directement à la vérification
ci-dessous. Sinon, réalise les étapes suivantes **avant l'examen**, pendant
que le téléchargement d'images est encore possible.

Clone le dépôt officiel et télécharge les images :

```bash
cd ~
if [ -d "$HOME/DVWA/.git" ]; then
  cd "$HOME/DVWA"
else
  git clone https://github.com/digininja/DVWA.git "$HOME/DVWA"
  cd "$HOME/DVWA"
fi
docker compose pull
```

Les images nécessaires sont `ghcr.io/digininja/dvwa:latest` et `mariadb:10`.

Dans `compose.yml`, règle le port publié sur
`127.0.0.1:8088:80` (au lieu du port par défaut `4280`) et remplace
`pull_policy: always` par `pull_policy: missing`. Cela garde DVWA accessible
uniquement depuis la VM et permet de le redémarrer sans télécharger d'images
pendant l'examen hors ligne. Le bloc du service `dvwa` doit contenir :

```yaml
pull_policy: missing
ports:
  - 127.0.0.1:8088:80
```

Démarre ensuite le labo :

```bash
docker compose up -d --pull never
docker compose ps
```

Le Compose doit publier DVWA uniquement sur la boucle locale, au port 8088.
Ouvre [http://127.0.0.1:8088/setup.php](http://127.0.0.1:8088/setup.php),
clique sur **Create / Reset Database**, puis connecte-toi avec le compte
initial `admin` / `password`. Dans **DVWA Security**, vérifie que tu peux
sélectionner les niveaux **Low**, **Medium** et **Impossible**. N'expose pas
DVWA sur le réseau de l'école ou sur Internet.

Vérifie enfin que les images sont présentes avec `docker image ls` et que la
page DVWA s'ouvre. Pendant l'examen, ne lance pas `docker compose pull`.
Pendant l'examen, aucun site Internet public n'est autorisé ; seules les
cibles locales du sujet sont utilisées. GitHub et le registre d'images
Docker servent uniquement à préparer la VM avant l'examen.

Depuis le dépôt du projet cloné, commence par le README de la mission 01, puis
utilise les liens « Mission suivante ». Chaque mission
contient ses consignes, les commandes à lancer et les preuves à rendre.

Ouvre `validation.html` **dans ton navigateur depuis le dépôt cloné** pour
le chrono, la vérification des six réponses et l’export Markdown du rapport.
Les questions courtes se trouvent aussi dans les README. Cette page sert à
l’entraînement autonome : son code contient les réponses et les flags. Ne la
distribue pas dans le dossier élève d’un examen noté ; utilise les rapports
remis pour la correction. Pour l'épreuve, complète les rapports indiqués dans
chaque mission et remets le dossier `traces/`. L'export d'entraînement produit
`rapport_examen_securite.md` ; il n'y a pas de fichier `validation.md` fourni
dans le dépôt.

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
Le serveur optionnel `lab-local` utilise lui aussi le port 8088 : arrête DVWA
avant de lancer ce serveur, et arrête-le avant de redémarrer DVWA.

Les fichiers produits dans les dossiers `traces/` sont ignorés par Git.
# projet-secu-ACME
