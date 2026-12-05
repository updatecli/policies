# CHANGELOG

## 0.5.0

* Run `updatecli compose validate` before `updatecli compose diff` in the generated test workflow, so an invalid compose file or manifest fails with a clear error
* Add the `gha.test.strict` value, off by default, to run that validation with `--strict`
* Run the test workflow's `updatecli compose diff` with `--disable-changelog`, since a dry run reads no changelog
* Rename the default `pipelineid` from `scaffold_updatecli` to `updatecli-scaffold`, in kebab-case. Pull requests opened under the old id are not reused: close them, or set `pipelineid: scaffold_updatecli` to keep them
* Deprecate the `automerge` value: set `merge.strategy` to `auto` instead of `automerge: true`. `automerge: true` still enables auto-merge while `merge.strategy` is empty, and will be removed in a future release
* Set the SCM `token` only when `scm.token` or the variable named by `scm.env_token` holds one, and drop the `GITHUB_TOKEN` default of `scm.env_token`. Updatecli then reads `UPDATECLI_GITHUB_TOKEN`, a GitHub App or `GITHUB_TOKEN` by itself, and a Gitea SCM no longer picks up `GITHUB_TOKEN` over `UPDATECLI_GITEA_TOKEN`
* Remove the literal token example from `values.yaml`
* Read `GITHUB_ACTOR` instead of an empty `env ""` lookup for the default `user` of the GitHub SCM
* Name the pipeline and title pull requests `ci(updatecli): …`, following conventional commits
* Set `url`, `owner` and `repository` on the Gitea pull request action, so `updatecli manifest validate` and `updatecli compose validate` pass with `scm.kind: gitea`
* Generated workflows: run apply and update one at a time with a shared `concurrency` group, run the apply workflow once per published release, and add the `gha.update.branch` value for the branch whose pushes refresh pull requests
* README: use `updatecli pipeline diff|apply` and pin the policy by tag and digest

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
