<div align="center">

# minikube

**Run Kubernetes locally.**

![GitHub Release](https://img.shields.io/github/v/release/kubernetes/minikube?display_name=tag)
![GitHub License](https://img.shields.io/github/license/kubernetes/minikube)

</div>

## About

minikube runs a local Kubernetes cluster on your machine, for learning,
development and testing. It starts a single-node or multi-node cluster inside a
container or a virtual machine, supports the docker, containerd and cri-o
runtimes, and ships addons such as the dashboard, ingress, metrics-server and a
local registry.

minikube needs a driver. Install one of:

- `docker.io` (or Docker's `docker-ce`), then `minikube start --driver=docker`
- `podman`, then `minikube start --driver=podman`
- `libvirt-daemon-system` and `qemu-system` for `--driver=kvm2` (add your user
  to the `libvirt` group), or `qemu-system` alone for `--driver=qemu`

Then:

- `minikube start`, `minikube status`, `minikube stop`, `minikube delete`
- `minikube kubectl -- get pods -A` (a kubectl matching the cluster version)
- `minikube dashboard`, `minikube addons list`, `minikube service <name>`

On first start minikube downloads its base image (or VM image) and the
Kubernetes binaries into `~/.minikube`.

**Updates come through apt.** minikube still checks GitHub for new releases
and prints a notice when one exists. To hide it:

    minikube config set WantUpdateNotification false

(or set `MINIKUBE_WANTUPDATENOTIFICATION=false` in the environment).

Bash, zsh and fish completions are included.

**[Read the documentation](https://minikube.sigs.k8s.io/docs/)**
