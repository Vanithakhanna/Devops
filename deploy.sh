cat << 'EOF' > deploy.sh
#!/bin/bash
set -e

DOCKER_USER="<vanitha24011>"
BRANCH=$(echo "$GIT_BRANCH" | sed 's|origin/||')

echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin

if [ "$BRANCH" == "dev" ]; then
    export IMAGE_REPO="dev"
elif [ "$BRANCH" == "master" ]; then
    export IMAGE_REPO="prod"
else
    echo "Unsupported branch: $BRANCH"
    exit 1
fi

docker compose down || true
docker compose pull
docker compose up -d
EOF

