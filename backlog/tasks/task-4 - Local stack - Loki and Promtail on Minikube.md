id: task-4
title: "Local stack: Loki and Promtail on Minikube"
status: "To Do"
depends_on: []
created: 2025-08-21
updated: 2025-08-21

## Description

Implement logs collection on Minikube using Loki (single-binary) and Promtail (DaemonSet). Install into the `observability` namespace, persist Loki data with a 10Gi PVC using storageClass `standard`, and configure Promtail to scrape all pods with Kubernetes labels attached.

Deliverable: working Loki+Promtail stack with PVC persistence and initial ingestion verified.

## Acceptance Criteria

- [ ] Helm values files created:
  - [&#96;helm-values/loki.values.minikube.yaml&#96;](helm-values/loki.values.minikube.yaml:1)
  - [&#96;helm-values/promtail.values.minikube.yaml&#96;](helm-values/promtail.values.minikube.yaml:1)
- [ ] Loki configured as single-binary with:
  - [ ] 10Gi PVC bound using storageClass `standard`
  - [ ] Local retention configured (e.g., 7d) and ruler disabled (no alerts in this ticket)
- [ ] Promtail runs as DaemonSet on all nodes and:
  - [ ] Scrapes pod logs from all namespaces (allow exclude list for noisy ns)
  - [ ] Adds Kubernetes metadata labels (pod, namespace, container, node)
- [ ] Helm releases installed successfully into namespace `observability`:
  - [ ] Pods in Running/Ready state
  - [ ] Loki readiness endpoint returns OK via port-forward
- [ ] Basic ingestion verified:
  - [ ] Promtail targets show active and no persistent errors in logs
  - [ ] A simple log line from a test pod appears in Loki (via curl/logcli or left for Grafana Explore in a later ticket, but ingestion must be observable)

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Use single-binary Loki for simplicity on Minikube.
- Persist data locally with a 10Gi PVC on `standard` storageClass to keep cost low.

## Files Modified

- Will create:
  - [&#96;helm-values/loki.values.minikube.yaml&#96;](helm-values/loki.values.minikube.yaml:1)
  - [&#96;helm-values/promtail.values.minikube.yaml&#96;](helm-values/promtail.values.minikube.yaml:1)

## Blockers

- None identified.

## Next Steps

- Proceed to metrics stack and Grafana provisioning in a separate ticket (kube-prometheus-stack).
- After Grafana exists, connect Loki as datasource and verify via Explore.

## Notes

- Keep commands copy-paste ready for Minikube with port-forwarding.
- No Ingress in this ticket (Local-Minimal profile).
