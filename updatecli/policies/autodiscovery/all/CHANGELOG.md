# Changelog 

## 0.8.0

* Add `pipeline.labels` to set labels on the pipeline, `ecosystem: all` and `policy: autodiscovery` by default
* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Render `scms` only when an SCM is configured, so the manifest stays valid outside GitHub Actions with `scm.enabled` false

## 0.7.0

* Allow to opt out `scm.email`.

## 0.6.0

* Allow to set commit with GitHub GraphQL API using `scm.commitusingapi`

## 0.5.0

* By default undefined pipelineid

## 0.4.0

* Allow to override pipeline name

## 0.3.0

* Swap default order for scm configuration to use environment variable if nothing else is defined

## 0.2.0

## 0.1.0

* Init policy
