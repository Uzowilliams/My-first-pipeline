#!/bin/bash
set -e

curl -sfL https://get.k3s.io | sh -
until k3s kubectl get nodes; do sleep 5; done

cat <<EOF | k3s kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-page
spec:
  replicas: 2
  selector:
    matchLabels:
      app: my-page
  template:
    metadata:
      labels:
        app: my-page
    spec:
      containers:
        - name: my-page
          image: uzoonaa/my-page:latest
          imagePullPolicy: Always
          readinessProbe:
            httpGet:
              path: /
              port: 80
---
apiVersion: v1
kind: Service
metadata:
  name: my-page
spec:
  selector:
    app: my-page
  ports:
    - port: 80
---
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: my-page
spec:
  defaultBackend:
    service:
      name: my-page
      port:
        number: 80
EOF

echo "*/10 * * * * root /usr/local/bin/k3s kubectl rollout restart deployment/my-page" > /etc/cron.d/update-my-page