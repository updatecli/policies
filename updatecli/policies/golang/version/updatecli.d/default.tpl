name: '{{ .name }}'
pipelineid: '{{ .pipelineid }}'
version: "0.116.0"

sources:
    golang:
        name: Get latest Go version
        kind: golang

targets:
    go.mod:
        name: 'deps(golang): update Go in go.mod to {{ source "golang" }}'
        kind: golang/gomod
# {{ if .scm.enabled }}
        scmid: default
# {{ end }}
        sourceid: golang

    github-action:
        name: 'deps(golang): update Go in GitHub Actions workflows to {{ source "golang" }}'
        kind: yaml
        spec:
            engine: yamlpath    
            files:
              - '.github/workflows/*'
            key: '$.jobs.build.steps[?(@.uses =~ /^actions\/setup-go/)].with.go-version'
            searchpattern: true
# {{ if .scm.enabled }}
        scmid: default
# {{ end }}
        sourceid: golang