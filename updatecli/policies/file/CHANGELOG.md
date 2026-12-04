# Changelog

## 0.5.0

* Set default pipeline labels `ecosystem: file` and `policy: file`, overridable with `pipeline.labels`
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Stop reading `scm.commitmessage.title`, which Updatecli ignores since v0.114.0
* Deprecate the `pr.automerge` value: set `pr.merge.strategy` to `auto` instead of `pr.automerge: true`. `pr.automerge: true` still enables auto-merge while `pr.merge.strategy` is empty, and will be removed in a future release
* Render `labels` only when `pipeline.labels` is set, so the manifest stays valid without it

## 0.4.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.3.4

* Use `kindIs "int"` to conditionally render `limit` in githubsearch SCM template, fixing broken behavior when `limit` is set to `0`

## 0.3.3

* Fix pr title for githubsearch scm
* Fix pr automerge for githubsearch scm

## 0.3.2

* Fix conditional githubsearch limit
* Fix target scmid

## 0.3.1

* Remove default source default from partial file

## 0.3.0

* Add githubsearch scm support

## 0.2.1

* Remove space from GitHub action label definition

## 0.2.0

* Allow to use the policy without pushing to a git repository

## 0.1.1

* Allow commit message customization

## 0.1.0

* Initial release
