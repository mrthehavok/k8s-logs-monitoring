id: task-6
title: "Grafana provisioning: datasources and dashboards (Local-Minimal)"
status: "To Do"
depends_on: ["task-5"]
created: 2025-08-21
updated: 2025-08-21

## Description

Provision Grafana with Prometheus and Loki datasources and ship a minimal set of ready-to-use dashboards suitable for Local-Minimal on Minikube. Use kube-prometheus-stack Grafana sidecar to auto-discover ConfigMaps/Secrets for datasources and dashboards.

Deliverable: Grafana shows Prometheus and Loki as provisioned datasources, and key dashboards are available and functional.

## Acceptance Criteria

- [ ] Datasource manifests exist and are labeled for Grafana sidecar discovery:
  - [&#96;dashboards/datasource-prometheus.yaml&#96;](dashboards/datasource-prometheus.yaml:1) (points to in-cluster Prometheus service)
  - [&#96;dashboards/datasource-loki.yaml&#96;](dashboards/datasource-loki.yaml:1) (points to in-cluster Loki service)
- [ ] kube-prometheus-stack values enable Grafana sidecar for datasources and dashboards (via labels/selectors) in:
  - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1)
- [ ] Base dashboards packaged as ConfigMaps and labeled for sidecar pickup:
  - [&#96;dashboards/kubernetes-overview.yaml&#96;](dashboards/kubernetes-overview.yaml:1)
  - [&#96;dashboards/node-and-pod-metrics.yaml&#96;](dashboards/node-and-pod-metrics.yaml:1)
  - [&#96;dashboards/logs-explore-helper.yaml&#96;](dashboards/logs-explore-helper.yaml:1)
- [ ] After helm upgrade of kube-prometheus-stack:
  - [ ] Grafana UI shows both datasources (Prometheus/Loki) as “Provisioned”
  - [ ] Dashboards appear and render without errors (no missing datasource errors)
- [ ] Documentation updated with port-forward and verification steps in README or docs:
  - [&#96;docs/operations.md&#96;](docs/operations.md:1) with Grafana verification checklist

## Out of Scope

- Creating alert rules (handled in task-7).
- EKS overlays (handled later task).

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Use Grafana sidecar approach (ConfigMap discovery) to avoid manual UI setup.
- Keep dashboards minimal for fast local usage.

## Files Modified

- Will create/update:
  - [&#96;dashboards/datasource-prometheus.yaml&#96;](dashboards/datasource-prometheus.yaml:1)
  - [&#96;dashboards/datasource-loki.yaml&#96;](dashboards/datasource-loki.yaml:1)
  - [&#96;dashboards/kubernetes-overview.yaml&#96;](dashboards/kubernetes-overview.yaml:1)
  - [&#96;dashboards/node-and-pod-metrics.yaml&#96;](dashboards/node-and-pod-metrics.yaml:1)
  - [&#96;dashboards/logs-explore-helper.yaml&#96;](dashboards/logs-explore-helper.yaml:1)
  - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1)
  - [&#96;docs/operations.md&#96;](docs/operations.md:1)

## Next Steps

- Implement basic alerts in [task-7 - Basic alerts - pod restarts and high CPU](backlog/tasks/task-7 - Basic alerts - pod restarts and high CPU.md).

## Notes

- Ensure datasource UIDs are stable to avoid dashboard import churn.
- Keep dashboard panels lightweight to fit Minikube resource constraints.
