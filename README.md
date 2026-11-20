# scaffale-gitops

Lo stato voluto degli ambienti di Scaffale. Per ora contiene i manifest dello staging, scritti a mano
nel modulo «Kubernetes quanto basta». Il modulo «Helm» li sostituisce con un chart.

## Che cosa c'è

| File | Che cosa contiene |
|---|---|
| `manifest/database.yaml` | il database: un `Cluster` di CloudNativePG e il Secret con la password |
| `manifest/api.yaml`, `manifest/catalogo.yaml`, `manifest/avvisi.yaml` | il Deployment e il Service di ogni componente |

## Prima di usarli

Sostituisci `UTENTE` e i digest nelle immagini. Il Secret `registro`, con le credenziali per scaricare
le immagini, non è in questo repository. Crealo a mano con `kubectl create secret docker-registry`.

```sh
kubectl apply -n scaffale-staging -f manifest/
```
