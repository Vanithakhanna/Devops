cat << 'EOF' > build.sh
#!/bin/bash
set -e

DOCKER_USER="vanitha24011"
BRANCH=$(echo "$GIT_BRANCH" | sed 's|origin/||')

echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin

if [ "$BRANCH" == "dev" ]; then
    echo "Building and pushing to dev repo..."
    docker build -t $DOCKER_USER/dev:latest .
    docker push $DOCKER_USER/dev:latest
elif [ "$BRANCH" == "master" ]; then
    echo "Building and pushing to prod repo..."
    docker build -t $DOCKER_USER/prod:latest .
    docker push $DOCKER_USER/prod:latest
else
    echo "Branch $BRANCH is not configured for Docker Hub push."
    exit 1
fi
EOF

