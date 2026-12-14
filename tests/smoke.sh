#!/usr/bin/env bash
# Smoke test for dgcosenza/atuin.
# Verifies rootless + read-only + cap_drop ALL startup with SQLite backend,
# /healthz healthcheck, UID 1000, and CLI version output.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/atuin:latest}}"
NAME="${NAME:-atuin-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /config:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -e ATUIN_HOST=0.0.0.0 \
  -e ATUIN_PORT=8888 \
  -e ATUIN_OPEN_REGISTRATION=false \
  -e ATUIN_DB_URI=sqlite:///config/atuin.db \
  "$IMAGE"

for _ in $(seq 1 30); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1000"
docker exec "$NAME" curl -fsS http://127.0.0.1:8888/healthz
docker exec "$NAME" atuin-server --version
echo "Smoke test passed."
