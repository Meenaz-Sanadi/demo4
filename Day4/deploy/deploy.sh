#!/bin/bash
cd /home/ubuntu/deploy
git pull origin main
docker stop app || true
docker rm app || true
docker build -t app .
docker run -d -p 80:80 --name app app
