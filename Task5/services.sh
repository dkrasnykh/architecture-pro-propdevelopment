kubectl create namespace propdevelopment --dry-run=client -o yaml | kubectl apply -f -

kubectl run front-end-app --image=nginx --labels role=front-end --expose --port 80 -n propdevelopment
kubectl run back-end-api-app --image=nginx --labels role=back-end-api --expose --port 80 -n propdevelopment
kubectl run admin-front-end-app --image=nginx --labels role=admin-front-end --expose --port 80 -n propdevelopment
kubectl run admin-back-end-api-app --image=nginx --labels role=admin-back-end-api --expose --port 80 -n propdevelopment