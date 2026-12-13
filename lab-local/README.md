# Serveur du labo local

Ce serveur est facultatif et n'est pas nécessaire pour les six missions du
sujet principal. Il sert uniquement à lancer un petit site de démonstration
sur la VM.

Depuis la racine du dépôt, lance le serveur dans un premier terminal et laisse-le tourner.

```bash
cd lab-local
bash start.sh
```

Ouvre [la page ACME](http://127.0.0.1:8088/) depuis la VM. Le serveur
écoute sur la boucle locale et sert le contenu du dossier `site/`.
DVWA utilise aussi le port 8088 dans ce projet : arrête-le avant de démarrer
ce serveur, et arrête ce serveur avant de redémarrer DVWA.

Pour arrêter le serveur, utilise **Ctrl+C** dans le terminal où il tourne.
