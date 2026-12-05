name: "deps(npm): update npm packages"
pipelineid: '{{ .pipelineid }}'
version: "0.116.0"

autodiscovery:
  groupby: {{ .groupby }}
  # {{ if .scm.enabled }}
  scmid: default
  actionid: default
  # {{ end }}

  crawlers:
    npm:
{{ .spec | toYaml | indent 6 }}