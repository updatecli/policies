# CHANGELOG

## 0.4.0

* Ship the workflow templates in the policy bundle and read them through `manifest://`, so pinning the policy also pins them. Requires Updatecli v0.126.0 or later
* Set `UPDATECLI_GITHUB_USERNAME` instead of `UPDATECLI_GITHUB_ACTOR` in the generated workflows, which Updatecli never read
* Replace an empty `env ""` lookup in the GitHub SCM partial with `GITHUB_ACTOR`, as in the githubsearch partial
* Remove the literal token example from `values.yaml`
* README: document the `refresh` job, use `updatecli pipeline diff|apply`, and show a policy pinned by tag and digest

## 0.3.0

* When `gha.udash.enabled` is true, add a `refresh` job to the update workflow that runs `updatecli compose diff` across all pipelines once the matrix jobs finish, so Udash is notified of merged or closed pull requests

## 0.2.0

* Add the `merge.strategy` and `merge.after` values, replacing the deprecated `automerge` field

## 0.1.1

* Disable NPM caching
* Disable Golang caching

## 0.1.0

* Initial release
