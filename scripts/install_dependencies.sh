#!/bin/bash
dnf install -y python3 python3-pip
cd /home/ec2-user/myapp
pip3 install -r requirements.txt
