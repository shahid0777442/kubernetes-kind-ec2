# Kubernetes Basics

## Industry use case
A startup running many containerized services (frontend, backend API, database) needs automated deployment, scaling and high availability. Managing this with Docker alone becomes complex.

## What is Kubernetes?
An open-source container orchestration platform that automates deployment, scaling and management of containerized applications. It offers self-healing, auto-scaling, service discovery, load balancing, rolling updates, rollbacks, storage orchestration and secrets management.

## Architecture
![Kubernetes architecture](../screenshots/01-architecture.png)

| Component | Location | Function |
| --- | --- | --- |
| API Server | Control plane | Entry point for REST commands |
| Scheduler | Control plane | Assigns pods to nodes |
| Controller Manager | Control plane | Maintains desired state |
| etcd | Control plane | Stores cluster configuration and state |
| Kubelet | Worker | Ensures pods are running |
| Kube-proxy | Worker | Networking and load balancing |
| Container runtime | Worker | Runs containers |

- **kubectl**: command-line tool that talks to the API server.
- **CNI**: networking layer that gives pods IP addresses and connectivity (Flannel, Calico, Weave Net, Cilium).

## Cluster types
| Type | Examples |
| --- | --- |
| Single-node | Kind, minikube |
| Multi-node | Kubeadm |
| Cloud-managed | EKS, GKE, AKS |
