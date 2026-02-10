# USER_DOC

## Aperçu des services
La stack déploie un site WordPress, une base de données MariaDB et un serveur Nginx. Nginx sert le site, WordPress gère le contenu, MariaDB stocke les données.

## Démarrage et arrêt
- **Démarrer** : `make && make up`
- **Arrêter** : `make down`

## Accès au site et au panneau d’administration
- **Site web** : http://localhost
- **Admin WordPress** : http://localhost/wp-admin

## Identifiants
Les identifiants WordPress et MariaDB se trouvent dans le fichier `.env` créé lors de l’installation. Ils doivent être conservés en sécurité.

## Vérification du fonctionnement
- `docker ps` pour confirmer que les conteneurs sont actifs.
- Accéder à https://tgastelu.42.fr pour vérifier le site.
- Accéder à `/wp-admin` pour vérifier l’administration.

