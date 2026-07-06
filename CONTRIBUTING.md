# Contributing to provider-sdk

Thanks for contributing. This repo is the `provider-sdk` CLI plus the scaffold
template (`internal/scaffold/_template/`) used to generate OpenEverest providers.
A few conventions keep changes clean and mergeable.

## Developer Certificate of Origin (DCO)

Please sign off every commit. This certifies you have the right to submit the
change under the project's license (see the
[DCO](https://developercertificate.org/)).

Sign off with:

```bash
git commit -s -m "your message"
```

This appends a `Signed-off-by: Your Name <you@example.com>` line. To sign off a
range you already committed:

```bash
git rebase --signoff <base>
```

## Local checks (SDK repo)

Before opening a PR against this repo, run:

```bash
make build   # compiles the provider-sdk CLI
make test    # runs unit tests
```

> Note: the SDK repo's root `Makefile` intentionally has only `build`, `install`,
> and `test`. The richer targets (`make generate`, `make lint`, etc.) and the
> golangci-lint version pinning live in the **scaffold template**
> (`internal/scaffold/_template/Makefile`) — i.e. they apply to a *generated
> provider*, not to this repo. Don't reference SDK-root `make generate`/`make
> lint`; they don't exist here.

## Scaffold template changes

Most user-facing behavior comes from `internal/scaffold/_template/`. If you touch
the template:

- Keep the `[[ .ProviderName ]]` (and other `[[ ... ]]`) delimiters intact —
  they are resolved at scaffold time, not by Helm.
- A generated provider's own tooling is what enforces lint/codegen/CI. In that
  generated provider, `golangci-lint` is pinned in **two** places that must agree:
  its `Makefile` (`GOLANGCI_LINT_VERSION`) and its CI workflow
  (`golangci/golangci-lint-action` `version:`). If you bump one, bump the other.
- Update `PROVIDER_DEVELOPMENT.md` when you change scaffold behavior contributors
  rely on.

## Pull requests

- Keep PRs focused; one logical change per PR where practical.
- Draft PRs are welcome for early feedback.
- Note: this repo currently runs CI on tag pushes only (`release.yml`); there is
  no pull-request CI gate, so validate locally before requesting review.
