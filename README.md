# Kubernetes Monitoring Stack on AWS EC2

A self-managed 2-node Kubernetes cluster on AWS, provisioned with Terraform, bootstrapped with kubeadm, running a full CI/CD pipeline via Jenkins, and monitored with Prometheus + Grafana.

## Architecture

Terraform → 2x AWS EC2 (m7i-flex.large) → containerd → kubeadm cluster → Flannel (networking) → Jenkins (in-cluster CI/CD) → Helm → Prometheus/Grafana

## What this demonstrates
- Infrastructure as Code with **Terraform** (provisioning + safe in-place resizing, twice)
- Manual Kubernetes cluster bootstrapping with **kubeadm** (not managed EKS)
- In-cluster CI/CD with **Jenkins**, using Kaniko to build images without a Docker daemon
- Real production-style troubleshooting under resource constraints
- Monitoring stack deployment via **Helm**

## Troubleshooting highlights

- Diagnosed a **kubelet crash** on `kubeadm init` caused by swap being enabled — root-caused via `journalctl`, fixed by disabling swap.
- Diagnosed a **memory exhaustion failure** during Helm install that briefly took the control plane `NodeNotReady` — confirmed via `kubectl get events` and `free -h`.
- **Resized EC2 instances in-place via Terraform** twice (no data loss each time) — `t3.micro` → `t3.small` → `m7i-flex.large` — validating each new instance type wouldn't hit account free-tier restrictions using `--dry-run` first.
- **Jenkins-in-Kubernetes build issues**: `docker build` fails inside a Jenkins pod (no Docker daemon available) — solved with Kaniko; the deploy stage needed its own `kubectl`-capable container with a real shell; and `kubectl` defaults to the pod's own namespace, requiring an explicit `-n default` flag to target the right namespace.
- **No default StorageClass** on a self-managed kubeadm cluster — Jenkins' PersistentVolumeClaim was stuck `Pending` until `local-path-provisioner` was installed and set as default.

## Tech Stack
Terraform · AWS EC2 · containerd · kubeadm · Flannel · Helm · Jenkins · Kaniko · Prometheus · Grafana

## Related project
[docker-webapp](https://github.com/Roopan2803/docker-webapp) — the application deployed to this cluster via the Jenkins pipeline defined in its `Jenkinsfile`.

## Full setup steps
See [SETUP.md](./SETUP.md) for the complete command-by-command build process.
