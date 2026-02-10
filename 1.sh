#!/bin/bash

sudo apt autoremove amdgpu-dkms -y
sudo rm -f /etc/apt/sources.list.d/amdgpu.list
sudo rm -rf /var/cache/apt/*
sudo apt clean
sudo apt update

apt-get update -y
apt-get -y install rsync
