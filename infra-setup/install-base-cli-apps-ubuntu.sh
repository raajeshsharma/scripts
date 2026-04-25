#!/bin/bash
# Unattended setup script for Ubuntu Linux:
# - Git, Docker, nvm, and Node.js
# Usage: bash must-have-cli-apps-ubuntu.sh

set -e

# Update package lists
sudo apt-get update

# Install Google Cloud SDK (if not present)
if ! command -v gcloud >/dev/null 2>&1; then
  echo "Installing Google Cloud SDK..."
  sudo apt-get install -y apt-transport-https ca-certificates gnupg
  echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] http://packages.cloud.google.com/apt cloud-sdk main" | \
    sudo tee -a /etc/apt/sources.list.d/google-cloud-sdk.list
  curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | \
    sudo apt-key add -
  sudo apt-get update
  sudo apt-get install -y google-cloud-sdk
else
  echo "Google Cloud SDK already installed."
fi

# Install Git (if not present)
if ! command -v git >/dev/null 2>&1; then
  echo "Installing Git..."
  sudo apt-get install -y git
else
  echo "Git already installed."
fi

# Install Docker (if not present)
if ! command -v docker >/dev/null 2>&1; then
  echo "Installing Docker..."
  sudo apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release
  sudo mkdir -p /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  echo \ 
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
    $(lsb_release -cs) stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
else
  echo "Docker already installed."
fi

# Install nvm (if not present)
if ! command -v nvm >/dev/null 2>&1; then
  echo "nvm command not found. Installing nvm..."
  export NVM_DIR="$HOME/.nvm"
  mkdir -p "$NVM_DIR"
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
  # Source nvm for current shell session
  if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
  fi
else
  echo "nvm command detected."
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
fi

# Install latest LTS Node.js via nvm
if ! command -v node >/dev/null 2>&1; then
  echo "Installing latest LTS Node.js..."
  nvm install --lts
else
  echo "Node.js already installed."
fi
