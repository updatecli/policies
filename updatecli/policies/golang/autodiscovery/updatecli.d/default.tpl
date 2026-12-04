name: '{{ .name }}'
pipelineid: '{{ .pipelineid }}'
version: "0.116.0"

autodiscovery:
  groupby: {{ .groupby }}
  # {{ if .scm.enabled }}
  scmid: default
  actionid: default
  # {{ end }}

  crawlers:
    golang/gomod:
{{ .spec | toYaml | indent 6 }}

