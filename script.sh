#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install -y git
sudo apt install -y docker.io 
sudo apt install -y docker-compose

git clone https://github.com/Morse-Code-over-IP/chatserver-mopp-udp

cd chatserver-mopp-udp

sed -zi 's/image/#image/' docker-compose.yml
sed -zi 's/#build/build/' docker-compose.yml

docker compose up
