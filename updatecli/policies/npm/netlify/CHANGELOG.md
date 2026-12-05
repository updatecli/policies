# Changelog

## 0.13.0

* Add `pipeline.labels` to set labels on the pipeline, `ecosystem: npm` and `policy: netlify` by default
* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release
* Fix the pull request title, which read "bump NodeJS" instead of "bump npm"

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

* Fix indentation

## 0.7.0

* Configure Pull Request GitHub labels using `labels`.

## 0.6.0

* Allow to opt out `scm.email`.

## 0.5.0

* Allow to set commit with GitHub GraphQL API using `scm.commitusingapi`

## 0.4.0

* Cleaning testdata
* Don't set default action title as it should already be inherited from the configuration name

## 0.3.0

* Swap default order for scm configuration to use environment variable if nothing else is defined

## 0.2.0

* Don't try to detect scm branch

## 0.1.0

Introduce a new version of the policy
