# CHANGELOG

## 0.4.0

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
