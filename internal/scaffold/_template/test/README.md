# Integration test harness

Shared setup for `[[ .ProviderName ]]` integration tests (kuttl / e2e scripts).

- `vars.sh` — sourceable shared variables (provider name, k3d cluster name, test
  namespace, dev image coordinates, HTTP port). Every value can be overridden via
  the environment before sourcing:

  ```bash
  source test/vars.sh
  echo "$PROVIDER_NAME / $K3D_CLUSTER / $PROVIDER_HTTP_PORT"
  ```

Keep `PROVIDER_NAME` in sync with `common.ProviderName` and the Provider CR name,
and keep `PROVIDER_HTTP_PORT` in sync with `charts/[[ .ProviderName ]]/values.yaml`
(`service.port` / `containerPort`) so the `/healthz` + `/readyz` probes resolve.
