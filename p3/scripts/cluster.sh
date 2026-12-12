clusters=$(k3d cluster list)

if grep -q '^iot[[:space:]]' <<< "$clusters"; then
    echo "Cluster iot already exists."
else
    k3d cluster create iot --agents 1 -p "8888:8888@loadbalancer"
fi

kubectl config use-context k3d-iot

DIR="$(cd "$(dirname "$0")" && pwd)"
kubectl apply -f "$DIR/../confs/namespaces.yaml"