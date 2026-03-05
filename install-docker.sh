#!/bin/bash 

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}[*] Install  Docker for  Kali Linux (Debian Bookworm)...${NC}"

sudo apt update
sudo apt install -y ca-certificates curl gnupg lsb-release

# add keyring 
echo -e "${BLUE}[*] repo  Docker...${NC}"
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg --yes
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian \
  bookworm stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# installing  Docker Engine
echo -e "${BLUE}[*] install Docker...${NC}"
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

#  set docker-compose default command
echo -e "${BLUE}[*] adding docker-compose alias...${NC}"
sudo ln -sf /usr/libexec/docker/cli-plugins/docker-compose /usr/local/bin/docker-compose

# set group
echo -e "${BLUE}[*] add $USER in to docker group ...${NC}"
sudo usermod -aG docker $USER

# 
echo -e "${GREEN}--- check  ---${NC}"
docker_ver=$(docker --version)
compose_ver=$(docker-compose version)

echo -e "${GREEN}Docker:${NC} $docker_ver"
echo -e "${GREEN}Docker Compose:${NC} $compose_ver"
echo -e "${BLUE}[!] worning! do it 'newgrp docker'.${NC}"

