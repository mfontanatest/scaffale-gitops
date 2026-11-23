# scaffale-gitops

Lo stato voluto degli ambienti di Scaffale: lo staging e la produzione. Argo CD legge questo
repository e rende il cluster uguale a quello che c'è scritto qui. Nessuno esegue `kubectl apply` o
`helm upgrade` a mano.

## Che cosa c'è

| Cartella o file | Che cosa contiene |
|---|---|
| `charts/scaffale/` | il chart Helm dei 3 componenti: `api`, `catalogo` e `avvisi` |
| `charts/database/` | il chart del database: un `Cluster` di CloudNativePG e il Secret con la password |
| `envs/staging/`, `envs/production/` | i valori di ogni ambiente: i digest delle immagini in `values.yaml`, i segreti cifrati in `values-secrets.yaml` |
| `apps/` | le `Application` di Argo CD: l'operatore CloudNativePG, il database e Scaffale per ogni ambiente |
| `argocd/` | l'installazione di Argo CD, a una versione fissa, con helm-secrets |
| `.sops.yaml` | le regole di SOPS: una chiave age per ambiente |

## Prima di usarlo

Il repository contiene 3 segnaposto. Sostituiscili con i tuoi valori:

- `UTENTE` in `charts/scaffale/values.yaml` e in `apps/`: il tuo nome utente su GitHub o su GitLab, in
  minuscolo. Su GitLab cambia anche l'indirizzo: i commenti accanto ai valori dicono quale.
- `CHIAVE_PUBBLICA_STAGING` e `CHIAVE_PUBBLICA_PRODUCTION` in `.sops.yaml`: le chiavi pubbliche age
  dei 2 ambienti.

Poi crea e cifra i segreti di ogni ambiente, `envs/<ambiente>/values-secrets.yaml`:

```yaml
segreti:
  registro:
    utente: il nome utente del token del registro
    token: il token per scaricare le immagini
  passwordDatabase: la password del database
```

```sh
sops encrypt --in-place envs/staging/values-secrets.yaml
```

La chiave privata age resta fuori da Git. Argo CD la legge dal Secret `helm-secrets-chiave` del
namespace `argocd`.

## I digest

Ogni componente usa un'immagine per digest, mai per tag. La pipeline di Scaffale scrive i digest nuovi
in `envs/staging/values.yaml` dopo ogni pubblicazione. Per la produzione apre una pull request (su
GitLab una merge request) che copia i digest dello staging in `envs/production/values.yaml`. Il merge è
il rilascio.
