set -e

NAME="kubernetes-demo-api"
USERNAME="shashankpoojari"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing image to Docker hub..."
docker push $IMAGE

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting Pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching the main services..."
kubectl get services $NAME-service

echo "Running the Main Service..."
minikube service $NAME-service

