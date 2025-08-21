id: task-3
title: "Create Kubernetes namespace observability"
status: "To Do"
depends_on: ["task-1"]
created: 2025-08-21
updated: 2025-08-21

## Description

Create the dedicated Kubernetes namespace `observability` to host Loki, Promtail, and kube-prometheus-stack components for the Local-Minimal profile on Minikube.

## Acceptance Criteria

- [ ] Namespace `observability` exists and is Active (`kubectl get ns observability`)
- [ ] Operation is idempotent (no failure if namespace already present)
- [ ] Namespaced installs for Helm charts will target `observability` (documented command examples)
- [ ] Namespace creation step referenced in README Quickstart

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Use a single namespace `observability` to keep stack isolated and easy to clean up.

## Files Modified

- None (ticket creation only)

## Blockers

- None identified.

## Next Steps

- After this, proceed with [task-5 - Add Helm repos and pin chart versions](backlog/tasks/task-5 - Add Helm repos and pin chart versions.md).
- Then continue with values preparation tickets ([task-7](backlog/tasks/task-7 - Prepare Loki values for Minikube.md), [task-8](backlog/tasks/task-8 - Prepare Promtail values for Minikube.md), [task-9](backlog/tasks/task-9 - Prepare kube-prometheus-stack values for Minikube.md)).

## Notes

Example commands to be added in README Quickstart:

```shell
kubectl create namespace observability  # or: kubectl get ns observability || kubectl create ns observability
kubectl get ns observability
```
