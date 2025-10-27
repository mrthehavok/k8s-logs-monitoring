# Local-Minimal Observability Stack

This repository tracks the assets required to run a lightweight observability stack (Loki, Promtail, and kube-prometheus-stack) on a single-node Minikube cluster.

## Quickstart

Follow the steps below to bootstrap the stack in the `observability` namespace.

### Prerequisites

| Tool      | Version (minimum) |
|-----------|-------------------|
| kubectl   | 1.29.0            |
| Helm      | 3.14.0            |
| Minikube  | 1.33.0            |

Verify each prerequisite with `--version` before continuing.

### 1. Start Minikube with recommended resources

```shell
minikube start \
  --cpus=4 \
  --memory=8192 \
  --addons=metrics-server
```

> The `metrics-server` addon is required for resource metrics surfaced in Grafana and alert evaluations.

### 2. Create the `observability` namespace (idempotent)

```shell
kubectl get namespace observability || kubectl create namespace observability
```

### 3. Add Helm repositories and refresh indices

```shell
helm repo add grafana https://grafana.github.io/helm-charts
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
```

### 4. Deploy the observability stack

Use the curated values files to keep configurations consistent across environments:

```shell
helm upgrade --install loki grafana/loki-stack \
  --namespace observability \
  --values helm-values/loki/values-local-minimal.yaml

helm upgrade --install promtail grafana/promtail \
  --namespace observability \
  --values helm-values/promtail/values-local-minimal.yaml

helm upgrade --install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace observability \
  --values helm-values/kube_prometheus_stack/values-local-minimal.yaml
```

Values references:

- [Loki values](helm-values/loki/values-local-minimal.yaml)
- [Promtail values](helm-values/promtail/values-local-minimal.yaml)
- [kube-prometheus-stack values](helm-values/kube_prometheus_stack/values-local-minimal.yaml)

### 5. Access Grafana locally

```shell
kubectl --namespace observability port-forward svc/kube-prometheus-stack-grafana 3000:80
```

Navigate to http://localhost:3000 to sign in (default credentials: `admin` / `prom-operator`).

### Tear down

```shell
helm uninstall loki --namespace observability
helm uninstall promtail --namespace observability
helm uninstall kube-prometheus-stack --namespace observability
kubectl delete namespace observability
minikube stop
```

This sequence removes all installed charts and deletes the dedicated namespace.

## Repository Layout

- `alerts/` — Alerting rules and configuration.
- `dashboards/` — Grafana dashboards for the stack.
- `docs/` — Supplemental documentation for workflows and operations.
- `helm-values/` — Chart overrides for Local-Minimal deployments.
- `scripts/` — Helper automation for local development.

## Next Steps

- Populate the placeholder Helm values files before deploying to Minikube.
- Author dashboards and alerting rules tailored to your workloads.
