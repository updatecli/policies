# Changelog

## 0.3.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Declare Updatecli 0.116.0 as the minimum version, which `merge.strategy` needs
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.2.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.1.0

* Init policy
