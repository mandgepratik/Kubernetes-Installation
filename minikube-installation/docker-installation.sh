#!/bin/bash
set -e

# update ubuntu packages
sudo apt update && sudo apt upgrade -y

# install docker
sudo apt install docker.io -y

# enable docker service
sudo systemctl enable docker

# start docker
sudo systemctl start docker

# add user to docker group
sudo usermod -aG docker $USER

echo ""
echo "===== Docker Installation Complete ====="
echo "👉 Group membership won't take effect in this shell session."
echo "👉 Log out and back in (or run 'newgrp docker' interactively) before using docker without sudo."

# verify docker installation
docker --version
