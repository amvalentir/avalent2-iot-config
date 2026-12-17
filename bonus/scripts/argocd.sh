#!/biin/bash

set -e
set -o pipefail

echo "This could take some moments"

ARGOCD_VERSION="v3.6.4"

kubectl apply -n argocd --server-side