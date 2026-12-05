<p align="center">
  <img src="https://www.updatecli.io/images/updatecli.png" alt="Updatecli" width="400">
</p>
<p align="center">
  <a href="https://matrix.to/#/#Updatecli_community:gitter.im"><img src="https://img.shields.io/matrix/updatecli:matrix.org" alt="Matrix chat"></a>
  <a href="./LICENSE"><img src="https://img.shields.io/github/license/updatecli/policies" alt="License"></a>
  <a href="https://github.com/updatecli/policies/actions/workflows/validate.yaml"><img src="https://img.shields.io/github/actions/workflow/status/updatecli/policies/validate.yaml?branch=main" alt="Build status"></a>
</p>

# Updatecli Policies

The official collection of reusable [Updatecli](https://github.com/updatecli/updatecli)
policies, published as OCI artifacts to `ghcr.io/updatecli/policies`.

Instead of copying the same update manifest into every repository you own, you
pull a versioned policy from a registry and point it at your project.

**→ [Browse the full policy catalogue](./POLICIES.md)**

---

## What is an Updatecli policy?

An Updatecli policy is a **bundle** — one or more Updatecli manifests plus their
values and secrets files — described by a `Policy.yaml` file and published to an
OCI registry such as `ghcr.io`, Docker Hub, or Quay. Despite the
container-shaped reference, a policy is not a container image: it is an OCI
artifact where each layer holds one of the bundled files.

If you are new to the concept, read this first:

**📖 [Updatecli Policy — share and reuse](https://www.updatecli.io/docs/core/shareandreuse/)**

That page explains the `Policy.yaml` schema, how versioning works, and how to
publish your own policies. This repository is the reference implementation of
everything described there.

### Why use a shared policy instead of a local manifest?

- **Write once, run everywhere.** Enforce the same Golang version across an
  entire GitHub organisation without duplicating a manifest per repository.
- **Versioned and upgradable.** Policies follow semantic versioning, so
  consuming projects can adopt changes at their own pace rather than being
  broken by an edit to a shared file.
- **Parameterisable.** The same policy can run with different values on
  different schedules — patch updates weekly, major updates monthly — by
  overriding values at runtime.
- **Auditable.** A policy reference is a single line in your repository. What it
  does is inspectable before you run it (see [Inspect before you
  run](#inspect-before-you-run)).

---

## Requirements

- [Updatecli](https://www.updatecli.io/docs/prologue/installation/) installed
  locally, or the
  [updatecli-action](https://github.com/updatecli/updatecli-action) in CI.
- Nothing else to pull the policies of this repository: they are public, and
  Updatecli downloads them without credentials. To pull from a private registry,
  or to publish your own policies, log in first. Updatecli reads the
  credentials from your local Docker configuration:

  ```shell
  docker login ghcr.io
  ```

---

## Quick start

The examples below write `<version>` where a policy version goes. Replace it
with the version listed for that policy in [POLICIES.md](./POLICIES.md). Always
give a version: a reference without one, or with `:latest`, fails, because the
registry publishes no `latest` tag.

> **A note on flags.** A policy reference is passed as the last positional
> argument, never with `--config`. That flag is for local manifest files and
> directories only. `updatecli compose` is separate again and takes `--file`.
>
> ```shell
> updatecli pipeline diff ghcr.io/updatecli/policies/autodiscovery/golang:<version>  # ✅
> updatecli pipeline diff --config ghcr.io/updatecli/policies/autodiscovery/golang:<version>  # ❌
> updatecli pipeline diff --config ./updatecli/updatecli.d  # ✅ local manifest
> ```

### Inspect before you run

A policy will modify files in your repository and may open pull requests. Read
it first:

```shell
updatecli manifest show ghcr.io/updatecli/policies/autodiscovery/golang:<version>
```

### See what would change

`diff` performs no writes. This is the command to reach for while evaluating a
policy:

```shell
updatecli pipeline diff ghcr.io/updatecli/policies/autodiscovery/golang:<version>
```

### Apply it

```shell
updatecli pipeline apply ghcr.io/updatecli/policies/autodiscovery/golang:<version>
```

By default, a policy edits the files in your working directory and opens no
pull request. To open one, enable its SCM settings, as shown in
[Running in GitHub Actions](#running-in-github-actions).

---

## Pinning versions

**Policy tags are mutable.** A published version can be overwritten, so the
tag `:<version>` today is not guaranteed to be byte-identical to the same tag
tomorrow.

For anything running unattended in CI, pin to a digest:

```shell
updatecli pipeline apply ghcr.io/updatecli/policies/autodiscovery/golang:<version>@sha256:<digest>
```

Resolve the digest for a tag with:

```shell
docker buildx imagetools inspect ghcr.io/updatecli/policies/autodiscovery/golang:<version>
```

Guidance by context:

| Context | Recommended reference |
| --- | --- |
| Local experimentation, everyday CI | `:<version>` (explicit semver) |
| Regulated / high-trust CI | `:<version>@sha256:<digest>` (digest) |

The [`autodiscovery/updatecli`](./updatecli/policies/autodiscovery/updatecli/README.md)
policy keeps both the version and the digest of the policies in your
`updatecli-compose.yaml` up to date.

---

## Running several policies together

`updatecli compose` runs a set of policies from a single file. Create
`updatecli-compose.yaml`:

```yaml
policies:
  - name: Keep Go toolchain and modules up to date
    policy: ghcr.io/updatecli/policies/autodiscovery/golang:<version>
  - name: Keep npm dependencies up to date
    policy: ghcr.io/updatecli/policies/autodiscovery/npm:<version>
```

Then:

```shell
# Preview
updatecli compose diff --file updatecli-compose.yaml

# Apply
updatecli compose apply --file updatecli-compose.yaml
```

Values you give in the compose file, with `values` or `valuesinline`, override
the policy defaults. See each policy's own README — linked from
[POLICIES.md](./POLICIES.md) — for the values it accepts.

Full reference: [Compose documentation](https://www.updatecli.io/docs/core/compose/).

---

## Running in GitHub Actions

To open pull requests, the policies need their SCM settings enabled. Add a
values file, `updatecli/values.d/scm.yaml`:

```yaml
scm:
  enabled: true
  branch: main
  # In GitHub Actions, owner and repository default to the current repository.
  # Set them to run the same compose file from your machine.
  # owner: <owner>
  # repository: <repository>
```

List it at the top of `updatecli-compose.yaml`, so every policy reads it:

```yaml
values:
  - updatecli/values.d/scm.yaml

policies:
  - name: Keep Go toolchain and modules up to date
    policy: ghcr.io/updatecli/policies/autodiscovery/golang:<version>
```

Then run it on a schedule:

```yaml
name: Updatecli
on:
  schedule:
    - cron: "0 6 * * 1"
  workflow_dispatch:

permissions:
  contents: write
  pull-requests: write

jobs:
  updatecli:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7.0.1
      - uses: updatecli/updatecli-action@v3.13.0
      - run: updatecli compose apply --file updatecli-compose.yaml
        env:
          UPDATECLI_GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

Grant the smallest token scope the policy actually needs. A policy that only
opens pull requests does not need push access to protected branches. To have
Updatecli write and maintain this workflow for you, use the
[`updatecli/githubaction/scaffold`](./updatecli/policies/updatecli/githubaction/scaffold/README.md)
policy.

---

## Developing a policy locally

Policies live under `updatecli/policies/<name>/`. To render one from source
without publishing it:

```shell
updatecli manifest show \
  --config ./updatecli/policies/<name>/updatecli.d \
  --values ./updatecli/policies/<name>/values.yaml
```

Render its dependency graph:

```shell
updatecli manifest show \
  --config ./updatecli/policies/<name>/updatecli.d \
  --values ./updatecli/policies/<name>/values.yaml \
  --graph --graph-flavor mermaid
```

Repository-level tasks:

```shell
make help       # list available targets
make test       # validate that every policy is publishable
make e2e-test   # run end-to-end tests
```

---

## Publishing

CI publishes a policy automatically when the `version` field in its
`Policy.yaml` changes on `main`. Versions must be semver-compliant **without** a
leading `v`.

When changing a policy:

1. Bump `version` in the policy's `Policy.yaml`.
2. Update the policy's `CHANGELOG.md` and `README.md`. `make test` fails when
   the latest `CHANGELOG.md` entry does not match the `Policy.yaml` version.
3. Make sure CI validation passes.

[`POLICIES.md`](./POLICIES.md) is regenerated by Updatecli after the merge. Run
`.ci/scripts/docgen.py` to preview it.

---

## Contributing

Contributions are welcome — a new policy is often only a `Policy.yaml` and a
manifest away. See [CONTRIBUTING.md](./CONTRIBUTING.md) for the full
guidelines.

Before opening a pull request:

- Open an issue first for anything non-trivial.
- Bump `Policy.yaml` `version` if behaviour changes.
- Update the policy README, changelog, and example values.
- Make sure CI passes.

New policy directories should follow the naming convention
`<category>/<subject>[/<action>]`, matching the existing `autodiscovery/*`
policies.

By participating you agree to the [Code of Conduct](./CODE_OF_CONDUCT.md).

---

## FAQ

**Why a monorepo?**
It keeps discovery, CI, and publishing in one place. Splitting into multiple
repositories remains an option if the catalogue outgrows it.

**Can I publish my own policies?**
Yes — to any OCI registry you control. See
[share and reuse](https://www.updatecli.io/docs/core/shareandreuse/).

**A policy proposed a change I didn't expect.**
Run `updatecli manifest show <policy>` to see exactly what it does, and open an
issue with the output. Always use `diff` before `apply` on a new policy.

---

## Getting help

- 💬 [Matrix chat](https://matrix.to/#/#Updatecli_community:gitter.im)
- 🐛 [Issues](https://github.com/updatecli/policies/issues)
- 📖 [Updatecli documentation](https://www.updatecli.io/docs/prologue/introduction/)
- 📦 [Published packages](https://github.com/orgs/updatecli/packages?repo_name=policies)

## Thanks to all the contributors ❤️

<a href="https://github.com/updatecli/policies/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=updatecli/policies" alt="Contributors">
</a>

## License

[Apache-2.0](./LICENSE)
