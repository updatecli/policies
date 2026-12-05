# CHANGELOG

## 0.4.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Rename the default `pipelineid` from `gha_typos` to `typos-githubaction`, in kebab-case. Pull requests opened under the old id are not reused: close them, or set `pipelineid: gha_typos` to keep them
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.3.0

* Ship the workflow template in the policy bundle and read it through `manifest://`, so pinning the policy also pins it. Requires Updatecli v0.126.0 or later

## 0.2.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.1.2

* Don't override default configuration file path

## 0.1.1

* Fix asset URL

## 0.1.0

* Initial release
