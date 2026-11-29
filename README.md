# Kubernetes Cluster on AWS EC2 using Kind

A hands-on setup of a 4-node Kubernetes cluster (1 control plane, 3 workers) on an Ubuntu EC2 instance with [Kind](https://kind.sigs.k8s.io/) (Kubernetes IN Docker).

Theory: [Kubernetes basics](docs/kubernetes-basics.md)

## Stack
| Tool | Version |
| --- | --- |
| Cloud | AWS EC2, `t2.medium` or larger |
| OS | Ubuntu (screenshots show 24.04) |
| Kubernetes node image | `kindest/node:v1.28.0` |
| Kind | v0.23.0 |
| kubectl | v1.28.0 recommended |

## Repository structure
```
.
├── config.yml              # Kind cluster definition
├── scripts/
│   ├── install.sh          # Docker, kubectl, Kind
│   └── create-cluster.sh   # Create and verify
├── docs/kubernetes-basics.md
└── screenshots/
```

## Quick start
Launch an Ubuntu EC2 instance (allow SSH 22; HTTP 80 and HTTPS 443 optional), connect with SSH, then:

```bash
git clone https://github.com/<your-username>/kubernetes-kind-ec2.git
cd kubernetes-kind-ec2
bash scripts/install.sh
newgrp docker
bash scripts/create-cluster.sh
```

## Walkthrough

### 1. Update the system
```bash
sudo apt update && sudo apt upgrade -y
```
![System update](screenshots/02-system-update.png)

### 2. Install Docker
```bash
sudo apt install -y docker.io
```
![Docker install](screenshots/03-docker-install.png)

```bash
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
```
![Docker service](screenshots/04-docker-service.png)

### 3. Install kubectl
![kubectl install](screenshots/09-kubectl-install.png)

> The screenshot shows the latest client (v1.37.3). kubectl is supported only within one minor version of the cluster, so `install.sh` pins v1.28.0.

### 4. Install Kind
![Kind install](screenshots/05-kind-install.png)

### 5. Configure the cluster
[`config.yml`](config.yml) labels the control plane `ingress-ready=true` and maps ports 80 and 443.

![Cluster config](screenshots/06-cluster-config.png)

### 6. Create the cluster
```bash
kind create cluster --name devops-cluster --config=config.yml
```
![Cluster creation](screenshots/07-cluster-create.png)

### 7. Recreate and verify
```bash
kind delete cluster --name devops-cluster
kind create cluster --name devops-cluster --config=config.yml
kubectl get nodes
```
![Cluster verification](screenshots/08-cluster-verification.png)

> In this capture the workers are `NotReady` because they had joined only seconds earlier. Run `kubectl get nodes` again to confirm they become `Ready`.

## Cleanup
```bash
kind delete cluster --name devops-cluster
```

## Next steps
- Install an ingress controller
- Deploy a sample application

## Acknowledgements
Special thanks to [Miseacademy](https://www.linkedin.com/company/miseacademy/) and [Hafiz Muhammad Umair Munir](https://www.linkedin.com/in/hafiz-muhammad-umair-munir/) for their continued guidance and practical, industry-focused training.

## Author
Shahid Latif
