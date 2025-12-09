#!/usr/bin/env bash
set -e

echo "==> Updating system..."
sudo apt-get update -y
sudo apt-get upgrade -y


# Install Docker (NO START)


echo "==> Installing dependencies for Docker..."
sudo apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

echo "==> Adding Docker GPG Key..."
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo "==> Adding Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "==> Installing Docker Engine only..."
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "==> Docker installed. (NOT STARTED)"
sudo systemctl disable docker || true
sudo systemctl disable containerd || true

#######################################
# Install Jenkins 


echo "==> Adding Jenkins repo key..."
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo "==> Adding Jenkins repo..."
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/ | \
  sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

echo "==> Installing Java + Jenkins..."
sudo apt-get update -y
sudo apt-get install -y openjdk-17-jdk jenkins

echo "==> Jenkins installed. (NOT STARTED)"
sudo systemctl disable jenkins || true

#######################################
# Install SonarQube Dependencies ONLY


echo "==> Installing SonarQube dependencies (NO RUN)..."
sudo apt-get install -y unzip zip net-tools gnupg software-properties-common

echo "==> Creating placeholder SonarQube directory (optional)..."
sudo mkdir -p /opt/sonarqube
sudo chmod 755 /opt/sonarqube

echo "==> NOTE: SonarQube itself is NOT auto-installed via apt.
       You can extract ZIP manually when needed."

#######################################
# DONE


echo ""
echo "=============================================="
echo " All packages installed successfully!"
echo " - Docker installed (not started)"
echo " - Jenkins installed (not started)"
echo " - SonarQube prerequisites installed"
echo "=============================================="
echo " Nothing has been executed or launched. "
echo "=============================================="
