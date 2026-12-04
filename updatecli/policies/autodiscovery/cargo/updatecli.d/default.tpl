name: '{{ .name }}'
version: "0.116.0"
# {{ if .pipelineid }}
pipelineid: '{{ .pipelineid }}'
# {{ end }}

autodiscovery:
  groupby: {{ .groupby }}
  # {{ if .scm.enabled }}
  scmid: default
  actionid: default
  # {{ end }}

  crawlers:
    cargo:
{{ .spec | toYaml | indent 6 }}
