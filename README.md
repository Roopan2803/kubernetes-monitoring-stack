# Kubernetes Monitoring Stack on AWS EC2

A self-managed 2-node Kubernetes cluster on AWS, provisioned with Terraform, bootstrapped with kubeadm, and monitored with Prometheus + Grafana.

## Architecture

Terraform → 2x AWS EC2 (t3.small) → containerd → kubeadm cluster → Flannel (networking) → nginx (workload) → Helm → Prometheus/Grafana

## What this demonstrates
- Infrastructure as Code with **Terraform** (provisioning + safe in-place resizing)
- Manual Kubernetes cluster bootstrapping with **kubeadm** (not managed EKS)
- Real production-style troubleshooting under resource constraints
- Monitoring stack deployment via **Helm**

## Troubleshooting highlights

- Diagnosed a **kubelet crash** on `kubeadm init` caused by swap being enabled — root-caused via `journalctl`, fixed by disabling swap.
- Diagnosed a **memory exhaustion failure** during Helm install that briefly took the control plane `NodeNotReady` — confirmed via `kubectl get events` and `free -h`.
- **Resized EC2 instances in-place via Terraform** (no data loss) after validating the new instance type wouldn't hit account restrictions, using `--dry-run` first.

## Tech Stack
Terraform · AWS EC2 · containerd · kubeadm · Flannel · Helm · Prometheus · Grafana

## Full setup steps
See [SETUP.md](./SETUP.md) for the complete command-by-command build process.
