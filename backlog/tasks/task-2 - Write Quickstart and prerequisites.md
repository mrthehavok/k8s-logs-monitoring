id: task-2
title: "Write Quickstart and prerequisites"
status: "To Do"
depends_on: ["task-1"]
created: 2025-08-21
updated: 2025-08-21

## Description

Write a concise Quickstart section in top-level README.md covering prerequisites and minimal steps to bring up the Local-Minimal stack on Minikube.

## Acceptance Criteria

- [ ] Prerequisites list includes: kubectl, helm, minikube; versions pinned in docs
- [ ] Minikube start example with recommended resources (CPUs, memory) for this stack
- [ ] Helm repo add and update commands for grafana and prometheus-community
- [ ] Port-forward command to access Grafana locally
- [ ] Section "Tear down" with helm uninstall commands and namespace delete
- [ ] Commands are copy-paste-ready and verified for Local-Minimal profile
- [ ] Links to values files under helm-values/ for Loki, Promtail, kube-prometheus-stack

## Session History

<!-- Update as work progresses -->

## Decisions Made

- Document Local-Minimal only; EKS path deferred to separate doc (task-19).
- Use port-forward method for Grafana (no Ingress).

## Files Modified

- README.md (add Quickstart and prerequisites sections)

## Blockers

- None identified.

## Next Steps

- After README is in place, proceed with task-3 to create namespace and task-5 to add Helm repos.

## Notes

- Follow style and structure rules in AGENTS.md.
- Keep commands minimal and annotate optional flags.
