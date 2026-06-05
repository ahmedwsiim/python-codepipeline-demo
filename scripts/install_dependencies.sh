#!/bin/bash
apt-get update -y
apt-get install -y python3 python3-pip
cd /home/ubuntu/myapp
pip3 install -r requirements.txt --break-system-packages
