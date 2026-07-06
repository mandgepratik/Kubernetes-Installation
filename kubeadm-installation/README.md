# Kubernetes Cluster Setup on AWS EC2 (1 Master + N Workers)

This guide explains how to create a Kubernetes cluster on AWS EC2 using **kubeadm**.

It is useful for:
- Learning Kubernetes
- DevOps practice
- Demo projects

---

# Architecture

- 1 Master Node (Control Plane)
- Multiple Worker Nodes

---

# AWS EC2 Configuration

## Master Node

- Instance Type: `t3.small`
- RAM: 2 GB
- CPU: 2 vCPU
- Storage: 30 GB (gp3)
- OS: Ubuntu 22.04

---

## Worker Nodes

- Instance Type: `t3.micro`
- RAM: 1 GB
- CPU: 2 vCPU
- Storage: 20 GB (gp3)
- OS: Ubuntu 22.04

---

# Security Group Configuration

## Master Node

| Protocol | Port | Source | Purpose |
|----------|------|--------|---------|
| TCP | 22 | 0.0.0.0/0 | SSH Access |
| TCP | 6443 | Worker Nodes | Kubernetes API Server |
| TCP | 2379-2380 | Master Nodes | etcd |
| TCP | 10250 | Master & Worker Nodes | Kubelet API |
| TCP | 10251 | Master Nodes | kube-scheduler |
| TCP | 10252 | Master Nodes | kube-controller-manager |

---

## Worker Nodes

| Protocol | Port | Source | Purpose |
|----------|------|--------|---------|
| TCP | 22 | 0.0.0.0/0 | SSH Access |
| TCP | 10250 | Master Node | Kubelet API |
| TCP | 30000-32767 | 0.0.0.0/0 | NodePort Services |

---

## Optional Rules

| Protocol | Port | Purpose |
|----------|------|---------|
| ICMP | All | Ping / Diagnostics |
| TCP | 10255 | Kubelet Read-only API |

### Important

- Allow **Port 6443** for worker-to-master communication.
- For lab environments, allow all traffic between instances in the same Security Group.

Example AWS Security Group Rules:

```text
Type: All TCP            Source: Same Security Group
Type: SSH (22)           Source: 0.0.0.0/0
Type: Custom TCP (6443)  Source: Same Security Group
Type: Custom TCP (30000-32767) Source: 0.0.0.0/0
```

---

# Master Node Setup

## Step 1: Clone the Repository

```bash
git clone https://github.com/mandgepratik/Kubernetes-Installation.git
cd Kubernetes-Installation/kubeadm-installation
```

---

## Step 2: Install Docker and Runtime Dependencies

Run the following script on **every node** before running the master or worker setup.

```bash
chmod +x docker-installation.sh
./docker-installation.sh
```

---

## Step 3: Run the Master Setup Script

```bash
chmod +x master-node.sh
./master-node.sh
```

---

## What This Script Does

- Sets the hostname to `master`
- Disables swap
- Configures kernel networking
- Installs Containerd
- Enables SystemdCgroup
- Installs kubeadm, kubelet, and kubectl
- Initializes the Kubernetes cluster
- Configures kubectl
- Installs the Calico network plugin

---

## Output

After successful execution, you will get a command similar to:

```bash
kubeadm join <MASTER-IP>:6443 --token ... --discovery-token-ca-cert-hash sha256:...
```

Copy this command. It will be used to join the worker nodes.

---

# Worker Node Setup

## Step 1: Clone the Repository

```bash
git clone https://github.com/mandgepratik/Kubernetes-Installation.git
cd Kubernetes-Installation/kubeadm-installation
```

---

## Step 2: Run the Worker Setup Script

```bash
chmod +x *.sh
./worker-node.sh
```

---

## Step 3: Join the Cluster

Run the join command generated on the master node.

```bash
sudo kubeadm join <MASTER-IP>:6443 \
--token <TOKEN> \
--discovery-token-ca-cert-hash sha256:<HASH> \
--v=5
```

---

# Verify the Cluster

Check whether all nodes have joined successfully.

```bash
kubectl get nodes
```

Expected Output:

```text
master            Ready
worker-172-31-x   Ready
worker-172-31-x   Ready
```

---

# Verify Running Pods

```bash
kubectl get pods -A
```

All pods should be in the **Running** state.

---

# Command Explanation

### `kubeadm init`

Initializes the Kubernetes control plane.

### `kubeadm join`

Adds a worker node to the Kubernetes cluster.

### `kubectl get nodes`

Displays all nodes in the cluster.

### `kubectl get pods -A`

Displays all pods across all namespaces.

---

# Important Notes

- Disable swap on all nodes.
- All EC2 instances must be in the same VPC.
- Ensure internet access is available.
- Wait 1–2 minutes after setup before verifying the cluster.

---

# Final Result

After completing all the steps, you will have:

- ✅ 1 Master Node
- ✅ Multiple Worker Nodes
- ✅ A working Kubernetes cluster on AWS EC2
