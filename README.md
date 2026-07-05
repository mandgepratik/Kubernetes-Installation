# Kubernetes Installation

This project provides two different ways to install and set up Kubernetes. Each folder contains its own installation guide and scripts.

---

# 1. Minikube Installation (`minikube-installation`)

## Purpose

Set up a local Kubernetes cluster using **Minikube** with the Docker driver.

## Best For

- Learning Kubernetes
- Local development
- DevOps practice

## Contents

- **README.md** – Step-by-step installation guide.
- **install.sh** – Script containing the same commands as the README.

## Why Use Minikube?

- Easy to install and configure.
- Runs Kubernetes locally using Docker.
- Supports single-node and multi-node clusters.

---

# 2. kubeadm Installation (`kubeadm-installation`)

## Purpose

Set up a Kubernetes cluster using **kubeadm** on AWS EC2 or virtual machines.

## Best For

- Learning Kubernetes cluster setup
- AWS EC2 deployments
- Multi-node Kubernetes environments

## Contents

- **README.md** – Complete installation and configuration guide.
- **docker-install.sh** – Installs Docker and required container runtime.
- **master-node-setup.sh** – Configures the Kubernetes control plane (Master Node).
- **worker-node-setup.sh** – Configures Worker Nodes and joins them to the cluster.

## Why Use kubeadm?

- Creates a production-like Kubernetes cluster.
- Supports multiple worker nodes.
- Helps you understand real-world Kubernetes administration.

> **Important:** Make sure port **6443** is open between the Master and Worker nodes for cluster communication.

---

# Which Installation Should You Choose?

- **Minikube** – Best for local learning, development, and testing.
- **kubeadm** – Best for creating a real multi-node Kubernetes cluster on AWS EC2 or virtual machines.
