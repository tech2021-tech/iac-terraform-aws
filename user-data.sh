#!/usr/bin/env bash
# Bootstrap : installe Docker et lance une application conteneurisée de démo.
set -euo pipefail

apt-get update -y
apt-get install -y docker.io
systemctl enable --now docker

docker run -d --restart unless-stopped -p 80:80 nginxdemos/hello
