#!/bin/bash
set -e

ACCOUNT_ID="570823560193"
REGION="us-east-2"
REPO="dev-portfolio"
CLUSTER="default"
SERVICE="dev-portfolio-web"
TARGET_GROUP_ARN="arn:aws:elasticloadbalancing:us-east-2:570823560193:targetgroup/dev-portfolio-tg/26d13f612ecbc086"
CONTAINER_NAME="dev-portfolio"
CONTAINER_PORT="3000"
IMAGE_URI="$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$REPO"

aws ecr get-login-password --region "$REGION" --profile admin \
  | docker login --username AWS --password-stdin "$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com"

docker build --platform linux/amd64 -t "$IMAGE_URI:latest" .
docker push "$IMAGE_URI:latest"

TASK_DEF=$(aws ecs register-task-definition \
  --cli-input-json file://ecs/task-definition.json \
  --region "$REGION" --profile admin \
  | jq -r '.taskDefinition.taskDefinitionArn')

aws ecs update-service \
  --cluster "$CLUSTER" \
  --service "$SERVICE" \
  --task-definition "$TASK_DEF" \
  --load-balancers "targetGroupArn=$TARGET_GROUP_ARN,containerName=$CONTAINER_NAME,containerPort=$CONTAINER_PORT" \
  --force-new-deployment \
  --region "$REGION" --profile admin

echo "Deployed: $TASK_DEF"
