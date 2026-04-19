#!/bin/bash
# Unattended setup script for macOS: 
# - Homebrew, Git, Docker, nvm, and Node.js
# Usage: bash setup-dev-env.sh

set -e

# Install Homebrew if not installed
if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$($(brew --prefix)/bin/brew shellenv)"
else
  echo "Homebrew already installed."
fi

# Update Homebrew
brew update

# Install Git (if not present)
if ! command -v git >/dev/null 2>&1; then
  echo "Installing Git..."
  brew install git
else
  echo "Git already installed."
fi

# Install Docker (if not present)
if ! command -v docker >/dev/null 2>&1; then
  echo "Installing Docker..."
  brew install --cask docker
else
  echo "Docker already installed."
fi


# Check if nvm command is available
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

echo "\nInstalling Google Cloud SDK and CLI..."
if ! command -v gcloud >/dev/null 2>&1; then
  curl -O https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-456.0.0-darwin-x86_64.tar.gz
  tar -xzf google-cloud-sdk-456.0.0-darwin-x86_64.tar.gz
  ./google-cloud-sdk/install.sh --quiet
  # Add gcloud to PATH for current session
  if [ -f "./google-cloud-sdk/path.bash.inc" ]; then
    source ./google-cloud-sdk/path.bash.inc
  fi
  echo "Google Cloud SDK installation complete. Run 'gcloud init' to configure your account."
else
  echo "Google Cloud SDK already installed."
fi

echo "\nAll tools installed successfully!"
