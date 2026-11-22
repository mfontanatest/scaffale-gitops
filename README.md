# scaffale-gitops

Lo stato voluto degli ambienti di Scaffale: lo staging e la produzione. Argo CD legge questo
repository e rende il cluster uguale a quello che c'è scritto qui. Nessuno esegue `kubectl apply` o
`helm upgrade` a mano.

## Che cosa c'è

| Cartella o file | Che cosa contiene |
|---|---|
| `charts/scaffale/` | il chart Helm dei 3 componenti: `api`, `catalogo` e `avvisi` |
| `charts/database/` | il chart del database: un `Cluster` di CloudNativePG e il Secret con la password |
| `envs/staging/`, `envs/production/` | i valori di ogni ambiente: i digest delle immagini e la password del database |
| `apps/` | le `Application` di Argo CD: l'operatore CloudNativePG, il database e Scaffale per ogni ambiente |
| `argocd/` | l'installazione di Argo CD, a una versione fissa |

## Prima di usarlo

Sostituisci il segnaposto `UTENTE` in `charts/scaffale/values.yaml` e in `apps/` con il tuo nome
utente su GitHub o su GitLab, in minuscolo. Su GitLab cambia anche l'indirizzo: i commenti accanto ai
valori dicono quale.

Il Secret `registro`, con le credenziali per scaricare le immagini, non è in questo repository. Crealo
a mano in ogni namespace con `kubectl create secret docker-registry`.

La password del database è in chiaro in `envs/<ambiente>/values.yaml`. Il modulo «Segreti» la porta
in un file cifrato, insieme al Secret del registro.

## I digest

Ogni componente usa un'immagine per digest, mai per tag. I digest di ogni ambiente sono in
`envs/<ambiente>/values.yaml`.
