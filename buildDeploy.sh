#!/bin/bash
docker build -t https-graphql-users .
docker tag https-graphql-users rafaelpernil/https-graphql-users:latest
docker push rafaelpernil/https-graphql-users:latest

kubectl apply -f ./artifacts/deployment.yaml
kubectl apply -f ./artifacts/service.yaml

kubectl scale --replicas=0 deployment https-graphql-users -n allotr
kubectl scale --replicas=1 deployment https-graphql-users -n allotr