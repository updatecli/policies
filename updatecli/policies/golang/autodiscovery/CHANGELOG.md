# Changelog

## 0.14.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Rename the default `pipelineid` from `golang/autodiscovery/all` to `golang-autodiscovery`, in kebab-case. Pull requests opened under the old id are not reused: close them, or set `pipelineid: golang/autodiscovery/all` to keep them
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.13.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.12.1

* Use `kindIs "int"` to conditionally render `limit` in githubsearch SCM template, fixing broken behavior when `limit` is set to `0`

## 0.12.0

* Add support for labels
* Fix githubsearch scm limit


## 0.11.0

* Fix missing actionid
* Add Github Search scm

## 0.10.1

* Remove space from GitHub action label definition

## 0.10.0

* Add policy support Gitea, Gitlab, Stash, Bitbucket

## 0.9.0

* Configure Pull Request GitHub labels using `labels`.

## 0.8.0

* Allow to opt out `scm.email`.

## 0.7.0

* Allow to set commit with GitHub GraphQL API using `scm.commitusingapi`

## 0.6.0

* Allow to set pipeline name using `name`
* Allow to set pipelineid using `pipelineid`

## 0.5.0

* Set action title based on groupby parameter

## 0.4.0

* Swap default order for scm configuration to use environment variable if nothing else is defined

## 0.3.0

* By default don't enable scm
* Rename autodiscovery params version `.golang.gomod.spec` to `.spec`

## 0.2.0

* Don't try to detect branch automatically

## 0.1.0

* Init policy
