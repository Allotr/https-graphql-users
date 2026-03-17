#!/bin/bash
docker tag https-graphql-users rafaelpernil/https-graphql-users
docker buildx build --push --platform linux/arm64,linux/amd64  --tag rafaelpernil/https-graphql-users .

