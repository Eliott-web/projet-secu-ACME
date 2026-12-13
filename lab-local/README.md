# Serveur du labo local


Depuis la racine du dépôt, lance le serveur dans un premier terminal et laisse-le tourner.

```bash
cd lab-local
bash start.sh
```

Ouvre [la page ACME](http://127.0.0.1:8088/) depuis la VM. Le serveur
écoute sur la boucle locale et sert le contenu du dossier `site/`.
DVWA utilise aussi le port 8088 dans ce projet : arrête-le avant de démarrer
ce serveur, et arrête ce serveur avant de redémarrer DVWA.

Dans les autres terminaux, place-toi aussi dans `lab-local`.
Outils utilisés · Python 3, `curl`, `ss`, `tshark` ou Wireshark.

1. [Inventaire local](../mission-02/variante.md)
2. [Capture locale](../mission-03/variante.md)
3. [Corrélation des traces](../mission-06/variante.md)

[Modèle de rapport pour les variantes](rapport.md)
