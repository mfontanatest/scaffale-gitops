{{/* L'immagine di un componente, sempre per digest. */}}
{{- define "scaffale.immagine" -}}
{{- $c := index .Values .componente -}}
{{- required (printf "%s.digest manca: la scrive la pipeline" .componente) $c.digest | printf "%s/%s@%s" .Values.registro .componente -}}
{{- end -}}

{{/* Le etichette comuni. */}}
{{- define "scaffale.etichette" -}}
app.kubernetes.io/name: {{ .componente }}
app.kubernetes.io/part-of: scaffale
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
