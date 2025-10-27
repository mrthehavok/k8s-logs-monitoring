id: task-2
title: "Write Quickstart and prerequisites"
status: "Done"
depends_on: ["task-1"]
created: 2025-08-21
updated: 2025-08-21

## Description

Write a concise Quickstart section in top-level README.md covering prerequisites and minimal steps to bring up the Local-Minimal stack on Minikube.

## Acceptance Criteria

- [x] Prerequisites list includes: kubectl, helm, minikube; versions pinned in docs
- [x] Minikube start example with recommended resources (CPUs, memory) for this stack
- [x] Helm repo add and update commands for grafana and prometheus-community
- [x] Port-forward command to access Grafana locally
- [x] Section "Tear down" with helm uninstall commands and namespace delete
- [x] Commands are copy-paste-ready and verified for Local-Minimal profile
- [x] Links to values files under helm-values/ for Loki, Promtail, kube-prometheus-stack

## Session History

- Authored README Quickstart covering prerequisites, Minikube start guidance, namespace creation, repository setup, and tear down.
- Documented Helm deployment commands that reference the new values file placeholders.
- Added Grafana port-forward instructions and values file links for Loki, Promtail, and kube-prometheus-stack.

## Decisions Made

- Document Local-Minimal only; EKS path deferred to separate doc (task-19).
- Use port-forward method for Grafana (no Ingress).

## Files Modified

- README.md (new file)

## Blockers

- None identified.

## Next Steps

- Proceed with task-3 to create namespace and task-5 to add Helm repos.

## Notes

- Follow style and structure rules in AGENTS.md.
- Keep commands minimal and annotate optional flags.
