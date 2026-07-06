#!/usr/bin/env bash
# Shared variables for the [[ .ProviderName ]] integration test harness.
#
# Source this file from integration scripts / kuttl setup steps:
#     source "$(dirname "$0")/vars.sh"
#
# Override any value via the environment before sourcing.

set -euo pipefail

# Provider identity (must match common.ProviderName and the Provider CR name).
export PROVIDER_NAME="${PROVIDER_NAME:-[[ .ProviderName ]]}"

# Local k3d dev cluster name. NOTE: k3d limits cluster names to 33 chars.
export K3D_CLUSTER="${K3D_CLUSTER:-[[ .ProviderName ]]-test}"

# Namespace the provider + operator are installed into for tests.
export TEST_NAMESPACE="${TEST_NAMESPACE:-[[ .ProviderName ]]-system}"

# Dev image coordinates (matches charts/[[ .ProviderName ]]/values.yaml image.*).
export IMAGE_REPO="${IMAGE_REPO:-ghcr.io/openeverest/[[ .ProviderName ]]-dev}"
export IMAGE_TAG="${IMAGE_TAG:-latest}"

# HTTP server port the provider runtime listens on (matches service.port and the
# containerPort; probes hit /healthz and /readyz on this port).
export PROVIDER_HTTP_PORT="${PROVIDER_HTTP_PORT:-8082}"
