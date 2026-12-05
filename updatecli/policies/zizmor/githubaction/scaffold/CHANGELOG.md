# CHANGELOG

## 0.11.0

* Reword the pipeline name and pull request title: "update ... to" instead of "bump", with a lowercase conventional-commit scope
* Rename the default `pipelineid` from `scaffold_zizmor` to `zizmor-scaffold`, in kebab-case. Pull requests opened under the old id are not reused: close them, or set `pipelineid: scaffold_zizmor` to keep them
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release

## 0.10.0

* Ship the workflow template in the policy bundle and read it through `manifest://`, so pinning the policy also pins it. Requires Updatecli v0.126.0 or later

## 0.9.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.8.0

* Optionally remediate zizmor findings within the same pull request via `autofix.enabled`

## 0.7.0

* Allow to set zizmor configuration via `config` parameter

## 0.6.0

* Add pipeline labels support via `pipeline.labels` and `_labels.yaml`
* Fix comment spacing in `_scm.github.yaml` (`#{{` → `# {{`)

## 0.5.3

* Use correct asset file

## 0.5.2

* Fix boolean in template

## 0.5.1

* Fix advanced security template variable

## 0.5.0

* Update pullrequest title
* Only scan .github directory
* Parameterize the advanced security option

## 0.4.0

* Allow to use shallow clone with the parameter depth
* Allow to customize the commit message
* Allow to target parent repository

## 0.3.2

* Fix space between comment and gha action version

## 0.3.1

* Fix dependson

## 0.3.0

* Remove broken conditions

## 0.2.2

* Use kindIs to check githubsearch limit

## 0.2.1

* Fix limit param

## 0.2.0

* Update workflow template URL

## 0.1.0

* Initial release
