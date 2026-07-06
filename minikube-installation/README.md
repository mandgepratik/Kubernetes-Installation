# Minikube Installation Guide

This guide shows you how to install **Docker**, **kubectl**, and **Minikube** on Ubuntu, and then create a local Kubernetes cluster using the Docker driver.

## Prerequisites

* Ubuntu Linux
* Internet connection
* User with `sudo` privileges

## What You Will Install

* Docker
* kubectl
* Minikube
* Local Kubernetes Cluster (3 Nodes)

## Installation Steps

### Step 1: Update the System

Update the package list and upgrade installed packages.

```bash
sudo apt update && sudo apt upgrade -y
```

---

### Step 2: Install Docker

Install Docker from the Ubuntu package repository.

```bash
sudo apt install -y docker.io
```

---

### Step 3: Enable and Start Docker

Enable Docker to start automatically and start the service.

```bash
sudo systemctl enable docker
sudo systemctl start docker
```

---

### Step 4: Add User to the Docker Group

Add the current user to the Docker group so you can run `docker` without `sudo`.

```bash
sudo usermod -aG docker $USER
```

> **Note:** Group membership changes don't apply to your current shell. Log out and log back in (or run `newgrp docker` in an interactive terminal) before continuing — don't put `newgrp` inside a script, since it opens a new subshell and will hang non-interactive execution.

---

### Step 5: Verify Docker Installation

Check that Docker is installed and running.

```bash
docker --version
docker ps
```

---

### Step 6: Install kubectl

Download, make it executable, and install kubectl.

```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo install kubectl /usr/local/bin/
```

Verify the installation:

```bash
kubectl version --client
```

---

### Step 7: Install Minikube

Download and install the latest Minikube binary.

```bash
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
```

---

### Step 8: Verify Minikube Installation

Check the installed Minikube version.

```bash
minikube version
```

---

### Step 9: Start the Minikube Cluster

Start a local Kubernetes cluster with 3 nodes using the Docker driver.

```bash
minikube start --driver=docker --nodes=3
```

---

### Step 10: Verify the Kubernetes Cluster

Check that all nodes are running and the cluster is healthy.

```bash
kubectl get nodes
kubectl cluster-info
```

---

# Ports Used by Minikube

| Port        | Purpose                       |
| ----------- | ----------------------------- |
| 6443        | Kubernetes API Server         |
| 10250       | Kubelet API                   |
| 30000–32767 | NodePort Services             |
| 8080        | kubectl Proxy (Optional)      |
| 8443        | Minikube Dashboard (Optional) |

---

# Useful Commands

Get all services:

```bash
kubectl get svc
```

Access a NodePort service:

```bash
curl http://localhost:30000
```

Port-forward a service:

```bash
kubectl port-forward svc/<service-name> 8080:80
```

Open the Minikube dashboard:

```bash
minikube dashboard
```

