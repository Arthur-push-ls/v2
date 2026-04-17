# Mini App IAM pour TP Keycloak

Mini application **Node/Express** volontairement simple pour un TP IAM.  
Le projet démarre immédiatement en **mode mock** avec `make up`, puis peut être basculé vers **Keycloak / OIDC** via des variables d'environnement.

## Objectif pédagogique

Cette application permet aux élèves de :

- lancer un projet Dockerisé sans installation locale Node
- comprendre la différence entre un faux login local et un vrai login OIDC
- brancher ensuite leur propre Keycloak
- observer les claims utilisateur sur une page profil minimaliste

## Démarrage rapide

Le projet privilégie `make` et Docker.

```bash
cp .env.example .env
make build
make up
```

Application disponible sur [http://localhost:3000](http://localhost:3000).

## Commandes disponibles

```bash
make build
make up
make down
make logs
make test
```

## Mode mock

Le mode par défaut est :

```env
AUTH_MODE=mock
```

Dans ce mode :

- `/login` crée une session locale
- `/profile` affiche des claims simulés
- aucune dépendance externe n'est requise

## Passage à Keycloak

1. Créer un client OIDC confidentiel dans Keycloak.
2. Configurer comme URI de redirection :

```text
http://localhost:3000/callback
```

3. Mettre à jour `.env` :

```env
AUTH_MODE=oidc
APP_BASE_URL=http://localhost:3000
SESSION_SECRET=change-me
OIDC_ISSUER_URL=http://localhost:8080/realms/my-realm
OIDC_CLIENT_ID=my-client
OIDC_CLIENT_SECRET=my-client-secret
```

4. Redémarrer l'application :

```bash
make down
make up
```

## Routes utiles

- `GET /` page d'accueil
- `GET /login` connexion mock ou redirection OIDC
- `GET /callback` retour OIDC
- `GET /profile` page protégée affichant les claims
- `GET|POST /logout` déconnexion locale
- `GET /health` endpoint simple de vérification

## Notes

- La session est stockée en mémoire, ce qui est suffisant pour un TP.
- La déconnexion est locale à l'application et ne ferme pas la session SSO côté Keycloak.
- Si `AUTH_MODE=oidc` est activé sans configuration complète, l'application affiche une erreur explicite au lieu d'échouer silencieusement.
