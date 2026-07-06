# Contributing to provider-sdk

Thanks for contributing. This repo is the scaffolding + reusable chassis used to
build OpenEverest providers. A few conventions keep changes clean and mergeable.

## Developer Certificate of Origin (DCO)

Every commit must be signed off. This certifies you have the right to submit the
change under the project's license (see the [DCO](https://developercertificate.org/)).

Sign off with:

```bash
git commit -s -m "your message"
```

This appends a `Signed-off-by: Your Name <you@example.com>` line. Commits without
it will be blocked by the DCO check. To sign off a range you already committed:

```bash
git rebase --signoff <base>
```

## Local checks (mirror CI 1:1)

Run these before opening a PR:

```bash
make generate   # RBAC manifests, provider spec, Helm chart files — must be clean
make build      # compiles the CLI
make lint       # golangci-lint (same version as CI — do not let it drift)
make test       # unit tests
```

If `make generate` produces a diff, commit it — CI verifies generated files are
up to date.

## golangci-lint version

The lint version is pinned in **two** places that must always agree:

- `Makefile` → `GOLANGCI_LINT_VERSION`
- the CI workflow → `golangci/golangci-lint-action` `version:`

If you bump one, bump the other in the same PR.

## Pull requests

- Keep PRs focused; one logical change per PR where practical.
- Update `PROVIDER_DEVELOPMENT.md` if you change scaffold behavior contributors
  rely on.
- Draft PRs are welcome for early feedback.
