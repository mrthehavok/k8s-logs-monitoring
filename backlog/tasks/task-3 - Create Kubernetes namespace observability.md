id: task-3
title: "Create Kubernetes namespace observability"
status: "Done"
depends_on: ["task-1"]
created: 2025-08-21
updated: 2025-08-21

## Description

Create the dedicated Kubernetes namespace `observability` to host Loki, Promtail, and kube-prometheus-stack components for the Local-Minimal profile on Minikube.

## Acceptance Criteria

- [x] Namespace `observability` exists and is Active (`kubectl get ns observability`)
- [x] Operation is idempotent (no failure if namespace already present)
- [x] Namespaced installs for Helm charts will target `observability` (documented command examples)
- [x] Namespace creation step referenced in README Quickstart

## Session History

- Documented an idempotent namespace creation command (`kubectl get namespace observability || kubectl create namespace observability`).
- Added a helper script (`scripts/ensure_observability_namespace.sh`) to automate the idempotent namespace creation flow.
- Ensured all Helm deployment instructions target the `observability` namespace.
- Linked the namespace creation step directly in the README Quickstart workflow.

## Decisions Made

- Use a single namespace `observability` to keep stack isolated and easy to clean up.

## Files Modified

- README.md (namespace instructions added)
- scripts/ensure_observability_namespace.sh (new file)

## Blockers

- None identified.

## Next Steps

- After this, proceed with [task-5 - Add Helm repos and pin chart versions](backlog/tasks/task-5 - Add Helm repos and pin chart versions.md).
- Then continue with values preparation tickets ([task-7](backlog/tasks/task-7 - Prepare Loki values for Minikube.md), [task-8](backlog/tasks/task-8 - Prepare Promtail values for Minikube.md), [task-9](backlog/tasks/task-9 - Prepare kube-prometheus-stack values for Minikube.md)).

## Notes

- Namespace commands are now documented in the README Quickstart for reuse across tickets.
