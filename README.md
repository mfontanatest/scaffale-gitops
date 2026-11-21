# scaffale-gitops

Lo stato voluto degli ambienti di Scaffale: lo staging e la produzione. Per ora contiene i chart e i
valori di ogni ambiente. Il modulo «GitOps e Argo CD» aggiunge Argo CD, che applica questo repository
al cluster.

## Che cosa c'è

| Cartella | Che cosa contiene |
|---|---|
| `charts/scaffale/` | il chart Helm dei 3 componenti: `api`, `catalogo` e `avvisi` |
| `charts/database/` | il chart del database: un `Cluster` di CloudNativePG e il Secret con la password |
| `envs/staging/`, `envs/production/` | i valori di ogni ambiente: i digest delle immagini e la password del database |

## Prima di usarlo

Sostituisci il segnaposto `UTENTE` in `charts/scaffale/values.yaml` con il tuo nome utente su GitHub o
su GitLab, in minuscolo. Su GitLab cambia anche l'indirizzo: il commento accanto al valore dice quale.

Il Secret `registro`, con le credenziali per scaricare le immagini, non è in questo repository. Crealo
a mano in ogni namespace con `kubectl create secret docker-registry`.

## Installare un ambiente

Controlla prima che cosa crea Helm:

```sh
helm template scaffale charts/scaffale -f envs/staging/values.yaml
```

Se nel namespace ci sono ancora gli oggetti dei manifest scritti a mano, toglili prima. Helm non
installa un oggetto che non ha creato lui, e si ferma con `invalid ownership metadata`:

```sh
git show cd-kubernetes:manifest/database.yaml | kubectl delete -n scaffale-staging -f -
for c in api catalogo avvisi; do git show cd-kubernetes:manifest/$c.yaml | kubectl delete -n scaffale-staging -f -; done
```

Poi installa il database e Scaffale nello staging:

```sh
helm upgrade --install database charts/database -n scaffale-staging -f envs/staging/values.yaml
helm upgrade --install scaffale charts/scaffale -n scaffale-staging -f envs/staging/values.yaml
```
