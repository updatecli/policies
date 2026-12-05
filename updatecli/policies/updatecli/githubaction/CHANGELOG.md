# Changelog

## 0.11.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Rename the default `pipelineid` from `updatecli_gha` to `updatecli-githubaction`, in kebab-case. Pull requests opened under the old id are not reused: close them, or set `pipelineid: updatecli_gha` to keep them
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.10.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.9.1

* Revert: "Only run target if Updatecli version is detected in a GitHub action workflow"

## 0.9.0

* Only run target if Updatecli version is detected in a GitHub action workflow

## 0.8.1

* Use `kindIs "int"` to conditionally render `limit` in githubsearch SCM template, fixing broken behavior when `limit` is set to `0`

## 0.8.0

* Specify GitHub action digest

## 0.7.0

* Add githubsearch scm support

## 0.6.0

* Update default pipelineid to avoid git branch conflict

## 0.5.0

! Require Updatecli 0.103.0 or later

* Add policy support for Gitea/Gitlab/Stash/Bitbucket

## 0.4.0

* Fix indentation

## 0.3.0

* Configure Pull Request GitHub labels using `labels`.

## 0.2.0

* Allow to opt out `scm.email`.

## 0.1.0

* Introduce a new version of the policy
