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
    rancher/fleet:
{{ .spec | toYaml | indent 6 }}
