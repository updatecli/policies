# CHANGELOG

## 0.5.0

* Run `updatecli compose validate` before `updatecli compose diff` in the generated test workflow, so an invalid compose file or manifest fails with a clear error
* Add the `gha.test.strict` value, off by default, to run that validation with `--strict`
* Run the test workflow's `updatecli compose diff` with `--disable-changelog`, since a dry run reads no changelog

## 0.4.0

* Ship the workflow templates in the policy bundle and read them through `manifest://`, so pinning the policy also pins them. Requires Updatecli v0.126.0 or later

## 0.3.0

* When `gha.udash.enabled` is true, add a `refresh` job to the update workflow that runs `updatecli compose diff` across all pipelines once the matrix jobs finish, so Udash is notified of merged or closed pull requests

## 0.2.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.1.1

* Disable NPM caching
* Disable Golang caching

## 0.1.0

* Initial release
