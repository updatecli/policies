# Changelog

## 0.8.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release
* Fix the default pipeline name, which read "bump all policies" instead of "bump all dependencies"

## 0.7.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.6.1

* Use `kindIs "int"` to conditionally render `limit` in githubsearch SCM template, fixing broken behavior when `limit` is set to `0`

## 0.6.0

* Add support for labels
* Fix githubsearch scm limit


## 0.5.0

* Add githubsearch scm support

## 0.4.1

* Remove space from GitHub action label definition

## 0.4.0

! Require Updatecli 0.103.0

* Add policy support for gitlab, gitea, stash and bitbucket

## 0.3.0

* Configure Pull Request GitHub labels using `labels`.

## 0.2.0

* Allow to opt out `scm.email`.

## 0.1.0

* Init policy
