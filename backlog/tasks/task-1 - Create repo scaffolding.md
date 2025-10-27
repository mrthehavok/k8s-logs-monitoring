id: task-1
title: "Create repo scaffolding for observability stack"
status: "Done"
depends_on: []
created: 2025-08-21
updated: 2025-08-21

## Description

Create the repository structure for Local-Minimal profile to organize Helm values, Grafana dashboards, alert rules, docs, and helper scripts.

## Acceptance Criteria

- [x] Directory helm-values/ exists (with placeholder README.md)
- [x] Directory dashboards/ exists (with placeholder README.md)
- [x] Directory alerts/ exists (with placeholder README.md)
- [x] Directory docs/ exists (with placeholder README.md)
- [x] Directory scripts/ exists (with placeholder README.md)
- [x] Conform to naming standards in AGENTS.md (NS-01)

## Session History

- Created scaffolding directories with README placeholders for alerts, dashboards, docs, helm values, and scripts.
- Added placeholder chart values structure to support downstream tasks.
- Introduced an idempotent namespace helper script within the scripts directory.

## Decisions Made

- Adopt Local-Minimal delivery profile (Minikube, Helm, no Ingress).
- Use lower_snake_case for directories (NS-01).

## Files Modified

- alerts/README.md (new file)
- dashboards/README.md (new file)
- docs/README.md (new file)
- helm-values/README.md (new file)
- helm-values/loki/values-local-minimal.yaml (new file)
- helm-values/promtail/values-local-minimal.yaml (new file)
- helm-values/kube_prometheus_stack/values-local-minimal.yaml (new file)
- scripts/README.md (new file)
- scripts/ensure_observability_namespace.sh (new file)

## Blockers

- None identified.

## Next Steps

- Proceed with task-2 to document the Quickstart workflow.
- Reference this scaffolding when adding values, dashboards, and alerts in follow-up tickets.

## Notes

- Keep tickets one-per-PR as per PR-01.
