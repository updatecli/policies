# Changelog

## 0.13.0

* Add `pipeline.labels` to set labels on the pipeline, `ecosystem: releasepost` and `policy: releasepost` by default
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.12.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.11.1

* Use `kindIs "int"` to conditionally render `limit` in githubsearch SCM template, fixing broken behavior when `limit` is set to `0`

## 0.11.0

* Add support for labels
* Fix githubsearch scm limit


## 0.10.0

* Add githubsearch scm support

## 0.9.1

* Remove space from GitHub action label definition

## 0.9.0

! Require Updatecli 0.103.0 or later

* Add policy support for Gitea/Gitlab/Stash/Bitbucket

## 0.8.0

* Disable git submodules by default

## 0.7.0

* Update releasepost to use detailed exit code matching releasepost version 0.6.0
* Update releasepost exitcode matching releasepost version 0.5.1

## 0.6.0

* Configure Pull Request GitHub labels using `labels`.

## 0.3.0

* Allow to opt out `scm.email`

## 0.2.0

* Allow to set commit with GitHub GraphQL API using `scm.commitusingapi`

## 0.1.0

* Init policy
