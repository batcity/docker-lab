#!/usr/bin/env bash
set -e

echo "🐳 Docker Lab Setup"

# 1️⃣ Check Docker CLI
if ! command -v docker >/dev/null 2>&1; then
echo "❌ Docker not found."
echo "👉 Install Docker: https://docs.docker.com/get-docker/"
exit 1
else
echo "🐳 Docker CLI found!"
fi
# 2️⃣ Check Docker daemon
if ! docker info >/dev/null 2>&1; then
echo "❌ Docker daemon is not running."
echo "👉 Start Docker Desktop or the Docker service."
exit 1
else
echo "✅ Docker daemon is running!"
fi
# 3️⃣ Pull baseline image
BASE_IMAGE="nginx:latest"
if docker image inspect "$BASE_IMAGE" >/dev/null 2>&1; then
echo "ℹ️ Base image '$BASE_IMAGE' already present."
else
echo "📥 Pulling base image '$BASE_IMAGE'..."
docker pull "$BASE_IMAGE"
fi

# 4️⃣ Smoke test
TEST_CONTAINER="docker-lab-smoke-test"
if docker ps -a --format '{{.Names}}' | grep -q "^${TEST_CONTAINER}$"; then
docker rm -f "$TEST_CONTAINER" >/dev/null
fi

echo "🚀 Running smoke test container..."
docker run -d --name "$TEST_CONTAINER" -p 8080:80 nginx:latest >/dev/null

sleep 2

if docker ps --format '{{.Names}}' | grep -q "^${TEST_CONTAINER}$"; then
echo "✅ Smoke test successful!"
else
echo "❌ Smoke test failed."
exit 1
fi

docker rm -f "$TEST_CONTAINER" >/dev/null

echo ""
echo "🎉 Docker Lab setup complete!"
echo "👉 You're ready to start the lab."
