#!/usr/bin/env bash

echo "Creating project structure..."

# ---------------------------
# Docker directories
# ---------------------------
mkdir -p docker/{control,target}

touch docker/control/Dockerfile
touch docker/target/Dockerfile
touch docker-compose.yml


# ---------------------------
# Ansible directories
# ---------------------------
mkdir -p ansible/{inventories/dev,playbooks,roles}

touch ansible.cfg
touch ansible/inventories/dev/hosts.yml
touch ansible/playbooks/ping.yml


# ---------------------------
# Minimal Ansible role (empty)
# ---------------------------
mkdir -p ansible/roles/example/tasks
touch ansible/roles/example/tasks/main.yml


echo "Project structure created."
