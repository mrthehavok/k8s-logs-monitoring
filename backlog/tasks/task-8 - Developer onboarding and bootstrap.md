id: task-8
title: "Developer onboarding and bootstrap (docs, Quickstart, versions, Helm repos)"
status: "To Do"
depends_on: []
created: 2025-08-21
updated: 2025-08-21

## Description

Deliver a single, cohesive onboarding experience for Local-Minimal:

- Quickstart in README to spin up Minikube, add Helm repos, install stacks via prepared values, and access Grafana via port-forward.
- Versions matrix for Kubernetes, Minikube, Helm, Loki, Promtail, kube-prometheus-stack.
- Pin chart versions and document them.
- Basic troubleshooting and teardown steps.
- Note: supersedes micro-tasks like repo scaffolding and namespace creation (handled implicitly within commands).

Deliverable: a new contributor can follow README and bring the stack up locally in a few minutes.

## Acceptance Criteria

- [ ] README.md contains:
  - [ ] Prerequisites with min versions (kubectl, helm, minikube)
  - [ ] Minikube start example with suggested CPUs/memory for this stack
  - [ ] Helm repo add/update for grafana and prometheus-community with pinned chart versions listed
  - [ ] Installation steps referencing values files:
    - [&#96;helm-values/loki.values.minikube.yaml&#96;](helm-values/loki.values.minikube.yaml:1)
    - [&#96;helm-values/promtail.values.minikube.yaml&#96;](helm-values/promtail.values.minikube.yaml:1)
    - [&#96;helm-values/kps.values.minikube.yaml&#96;](helm-values/kps.values.minikube.yaml:1)
  - [ ] Port-forward commands for Grafana and reference to Prometheus/Loki service names
  - [ ] Teardown commands (helm uninstall, namespace cleanup)
- [ ] docs/operations.md created with:
  - [ ] Common helm upgrade commands and verifying rollouts
  - [ ] Troubleshooting (PVC pending, Promtail scrape errors, Grafana datasource issues)
  - [ ] Links to dashboards and alerts locations
- [ ] docs/versions.md (or README section) with versions matrix and upgrade policy
- [ ] Micro-tasks consolidated: mention that namespace and scaffolding are implied within the flow (no separate ticket)

## Out of Scope

- Feature implementation of logs/metrics/dashboards/alerts (covered by tasks 4–7)
- EKS-specific configs (separate ticket)

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Provide a single Quickstart path; keep optional advanced flags minimal.
- Document chart versions to ensure reproducibility.

## Files Modified

- Will create/update:
  - [&#96;README.md&#96;](README.md:1)
  - [&#96;docs/operations.md&#96;](docs/operations.md:1)
  - [&#96;docs/versions.md&#96;](docs/versions.md:1) (or a README section)

## Notes

- This ticket consolidates prior micro-scoped items; treat [&#96;task-1&#96;](backlog/tasks/task-1 - Create repo scaffolding.md) and [&#96;task-3&#96;](backlog/tasks/task-3 - Create Kubernetes namespace observability.md) as superseded by this feature-level workflow.
