## Container Orchestration (Kubernetes, K3s, KubeEdge, Nomad)


### Overview

A **container** is an isolated process (or process group) that runs from an OCI image using Linux kernel features (namespaces, cgroups). A **container orchestrator** automates running many containers across many machines: it decides where workloads run, restarts them when they fail, connects them over a network, injects configuration and secrets, and rolls out new versions safely.

Orchestrators are built on **declarative desired state** and **reconciliation**. You describe what should exist ("one navigation container on every AMR-class robot, with 2 CPUs and a serial device"), and control loops continuously compare observed state to desired state and act to close the gap.

```text
loop forever:
    desired  = read_spec_from_store()
    observed = observe_cluster()
    for each difference in diff(desired, observed):
        take_corrective_action(difference)   # start, stop, move, restart, scale
```

This chapter covers four widely used systems:

| System | Category | One-line description |
| --- | --- | --- |
| **Kubernetes** | General-purpose orchestrator | The de facto standard API and ecosystem for container orchestration |
| **K3s** | Lightweight Kubernetes distribution | A CNCF-hosted, certified Kubernetes distribution packaged as a single binary, aimed at edge and resource-constrained systems |
| **KubeEdge** | Kubernetes edge extension | Extends a Kubernetes cluster to edge nodes with offline autonomy, edge-cloud messaging, and device management |
| **Nomad** | Workload scheduler | A single-binary scheduler from HashiCorp that runs containers and non-container workloads |

**Key Points**

- Orchestrators turn a fleet of heterogeneous machines into a pool that is programmed through declarative specs, not by logging into each machine.
- Kubernetes defines the API model. K3s and KubeEdge reuse it, so skills, manifests, and tooling (kubectl, Helm, GitOps) transfer between them.
- Nomad takes a different design: a smaller scope (scheduling), a single binary, and first-class support for non-container tasks.
- Robotics adds requirements that general cloud orchestration treats as edge cases: intermittent connectivity, hardware device access, ARM64 hardware, DDS-based middleware that expects multicast, soft real-time sensitivity, physical safety, and very long deployment lifetimes.
- An orchestrator is not a real-time executive. Safety-critical control loops should keep working if the orchestrator, network, or control plane is unavailable.

### Why Orchestrate Robotics Workloads

| Need | How orchestration helps |
| --- | --- |
| Reproducible deployment across a fleet | Every robot runs the same pinned image digest from a declarative spec |
| Self-healing | A crashed perception or navigation container restarts automatically |
| Heterogeneous hardware | Labels and selectors place GPU workloads on GPU robots and arm64 images on arm64 robots |
| Safe updates | Rolling, canary, and rollback strategies limit the blast radius of a bad release |
| Configuration management | Per-robot and per-site configuration is separated from images |
| Observability | Uniform metrics, logs, and events across the fleet |
| Multi-tenancy and policy | Namespaces, RBAC, quotas, and admission policy separate teams and sites |

Not every robot needs an orchestrator. A single robot running a handful of containers may be served well by Docker Compose and systemd. Orchestration pays off as the number of machines, services, or release frequency grows.

### Core Orchestration Concepts

| Concept | Meaning |
| --- | --- |
| **Node** | A machine (physical, virtual, or a robot's onboard computer) that runs workloads |
| **Control plane / servers** | Components that store desired state and make scheduling decisions |
| **Scheduler** | Chooses a node for each new workload based on resources and constraints |
| **Workload unit** | Kubernetes: Pod. Nomad: allocation (a task group placed on a node) |
| **Service discovery** | A stable name and address for a set of changing workload instances |
| **Rollout** | Controlled replacement of old instances by new ones |
| **Health checks** | Probes that decide whether to restart a container or route traffic to it |
| **Desired vs. observed state** | The reconciliation pair that drives all controllers |

#### Consensus and Control Plane Sizing

Kubernetes (via etcd) and Nomad (via Raft in the server agents) store state with Raft consensus. A cluster of $n$ voting members needs a quorum of

$$q = \left\lfloor \frac{n}{2} \right\rfloor + 1$$

and can tolerate $f = n - q$ failed members while still accepting writes.

| Voting members $n$ | Quorum $q$ | Tolerated failures $f$ |
| --- | --- | --- |
| 1 | 1 | 0 |
| 2 | 2 | 0 |
| 3 | 2 | 1 |
| 4 | 3 | 1 |
| 5 | 3 | 2 |
| 7 | 4 | 3 |

Even member counts add no fault tolerance over the next smaller odd count, so production control planes use 3 or 5 members.

### Kubernetes

#### Architecture

(svg_diagram) Kubernetes Cluster Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="100%" role="img" aria-label="(svg_diagram) Kubernetes cluster architecture">
<title>(svg_diagram) Kubernetes Cluster Architecture</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Kubernetes Cluster Architecture</text>
<rect x="20" y="40" width="400" height="290" rx="10" fill="#e3f2fd" stroke="#1565c0" />
<text x="220" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Control Plane</text>
<rect x="140" y="90" width="160" height="50" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="220" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">kube-apiserver</text>
<rect x="40" y="250" width="120" height="50" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="100" y="280" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">etcd</text>
<rect x="170" y="250" width="120" height="50" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="230" y="280" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">scheduler</text>
<rect x="300" y="250" width="110" height="50" rx="8" fill="#ffffff" stroke="#1565c0" />
<text x="355" y="274" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">controller-</text>
<text x="355" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">manager</text>
<path d="M200,140 L110,250" stroke="#444" stroke-width="2" fill="none" marker-start="url(#k8sarrow)" marker-end="url(#k8sarrow)" />
<path d="M225,140 L230,250" stroke="#444" stroke-width="2" fill="none" marker-start="url(#k8sarrow)" marker-end="url(#k8sarrow)" />
<path d="M250,140 L350,250" stroke="#444" stroke-width="2" fill="none" marker-start="url(#k8sarrow)" marker-end="url(#k8sarrow)" />
<rect x="480" y="40" width="400" height="130" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="680" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Robot Node A (arm64)</text>
<rect x="500" y="80" width="100" height="45" rx="8" fill="#ffffff" stroke="#2e7d32" />
<text x="550" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">kubelet</text>
<rect x="610" y="80" width="100" height="45" rx="8" fill="#ffffff" stroke="#2e7d32" />
<text x="660" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">containerd</text>
<rect x="720" y="80" width="140" height="45" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="790" y="107" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Pods (nav, perception)</text>
<text x="680" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CNI plugin, kube-proxy, device plugins</text>
<rect x="480" y="200" width="400" height="130" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="680" y="222" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Robot Node B (amd64, GPU)</text>
<rect x="500" y="240" width="100" height="45" rx="8" fill="#ffffff" stroke="#2e7d32" />
<text x="550" y="267" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">kubelet</text>
<rect x="610" y="240" width="100" height="45" rx="8" fill="#ffffff" stroke="#2e7d32" />
<text x="660" y="267" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">containerd</text>
<rect x="720" y="240" width="140" height="45" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="790" y="267" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Pods (SLAM, vision)</text>
<text x="680" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CNI plugin, kube-proxy, device plugins</text>
<path d="M500,102 H460 V112 H300" stroke="#444" stroke-width="2" fill="none" marker-end="url(#k8sarrow)" />
<path d="M500,262 H450 V128 H300" stroke="#444" stroke-width="2" fill="none" marker-end="url(#k8sarrow)" />
<text x="680" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">kubelets watch and report to the API server over HTTPS (default port 6443)</text>
</svg>

| Component | Role |
| --- | --- |
| **kube-apiserver** | The only component that reads and writes cluster state. Exposes the REST API, performs authentication, authorization, and admission control |
| **etcd** | Consistent key-value store holding all cluster state |
| **kube-scheduler** | Assigns unscheduled Pods to nodes (filtering, then scoring) |
| **kube-controller-manager** | Runs controllers (Deployment, ReplicaSet, Node, Job, and others) that reconcile state |
| **cloud-controller-manager** | Integrates with cloud APIs (absent on bare-metal robot fleets) |
| **kubelet** | Node agent: runs Pods through the container runtime, executes probes, reports status |
| **Container runtime (CRI)** | containerd or CRI-O: pulls images and runs containers |
| **kube-proxy / CNI** | Service virtual IPs and Pod networking |

Default ports (configurable): API server 6443, etcd 2379–2380, kubelet 10250.

#### Core API Objects

| Object | Purpose |
| --- | --- |
| **Pod** | One or more co-scheduled containers sharing network and storage; the smallest deployable unit |
| **Deployment** | Declarative replicas and rolling updates for stateless workloads |
| **StatefulSet** | Stable identity and storage for stateful workloads |
| **DaemonSet** | One Pod per (matching) node, for example a telemetry agent on every robot |
| **Job / CronJob** | Run-to-completion and scheduled work, such as map backups |
| **Service** | Stable virtual IP and DNS name for a set of Pods |
| **Ingress / Gateway API** | HTTP routing into the cluster |
| **ConfigMap / Secret** | Configuration and sensitive data injected as env vars or files |
| **PersistentVolume / PersistentVolumeClaim / StorageClass** | Storage abstraction |
| **Namespace** | Scope for names, quotas, and RBAC |
| **NetworkPolicy** | Allowed traffic between Pods |
| **PriorityClass** | Relative importance for scheduling and preemption |
| **CustomResourceDefinition (CRD)** | Extends the API with new object types (the basis for operators, KubeEdge devices, and so on) |

#### A Robot Workload Manifest

**Example**

```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: cyclonedds-config
  namespace: robot
data:
  cyclonedds.xml: |
    <CycloneDDS xmlns="https://cdds.io/config">
      <Domain id="any">
        <General>
          <Interfaces>
            <NetworkInterface autodetermine="true"/>
          </Interfaces>
          <AllowMulticast>false</AllowMulticast>
        </General>
        <Discovery>
          <ParticipantIndex>auto</ParticipantIndex>
          <Peers>
            <Peer address="localhost"/>
          </Peers>
        </Discovery>
      </Domain>
    </CycloneDDS>
---
apiVersion: scheduling.k8s.io/v1
kind: PriorityClass
metadata:
  name: robot-critical
value: 1000000
globalDefault: false
description: "Safety and navigation workloads that may preempt lower-priority Pods"
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nav-stack
  namespace: robot
  labels:
    app: nav-stack
spec:
  replicas: 1
  strategy:
    type: Recreate            # only one Pod may own the hardware at a time
  selector:
    matchLabels:
      app: nav-stack
  template:
    metadata:
      labels:
        app: nav-stack
    spec:
      priorityClassName: robot-critical
      hostNetwork: true                       # simplest way to keep DDS discovery working
      dnsPolicy: ClusterFirstWithHostNet
      nodeSelector:
        robot.example.com/class: amr
        kubernetes.io/arch: arm64
      tolerations:
        - key: node.kubernetes.io/unreachable
          operator: Exists
          effect: NoExecute
          tolerationSeconds: 86400            # do not evict for a day if the control plane is unreachable
        - key: node.kubernetes.io/not-ready
          operator: Exists
          effect: NoExecute
          tolerationSeconds: 86400
      terminationGracePeriodSeconds: 20
      containers:
        - name: nav2
          image: registry.example.com/robotics/nav-stack@sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef
          env:
            - name: ROS_DOMAIN_ID
              value: "42"
            - name: RMW_IMPLEMENTATION
              value: rmw_cyclonedds_cpp
            - name: CYCLONEDDS_URI
              value: file:///etc/dds/cyclonedds.xml
          resources:
            requests:
              cpu: "2"
              memory: 2Gi
              smarter-devices/ttyUSB0: "1"    # extended resource advertised by a device plugin (name depends on plugin configuration)
            limits:
              cpu: "2"
              memory: 2Gi
              smarter-devices/ttyUSB0: "1"
          securityContext:
            runAsNonRoot: true
            runAsUser: 10001
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities:
              drop: ["ALL"]
          startupProbe:
            httpGet: { path: /healthz, port: 8080 }
            failureThreshold: 30
            periodSeconds: 5
          livenessProbe:
            httpGet: { path: /healthz, port: 8080 }
            periodSeconds: 10
            timeoutSeconds: 2
            failureThreshold: 3
          readinessProbe:
            httpGet: { path: /ready, port: 8080 }
            periodSeconds: 5
          volumeMounts:
            - name: dds-config
              mountPath: /etc/dds
              readOnly: true
            - name: tmp
              mountPath: /tmp
      volumes:
        - name: dds-config
          configMap:
            name: cyclonedds-config
        - name: tmp
          emptyDir: {}
```

Notes on this manifest:

- `Recreate` is used because a Pod holding exclusive hardware cannot overlap with its replacement. `RollingUpdate` is better for stateless, replicated services.
- The image is referenced by digest so every robot pulls identical bytes.
- Extended-resource names such as `smarter-devices/ttyUSB0` depend on how the device plugin is configured.
- Setting requests equal to limits (with integer CPU) places the Pod in the `Guaranteed` QoS class, which makes it the last candidate for eviction under memory pressure.
- The CycloneDDS option names, especially the network-interface elements, differ between releases. Check the documentation for the DDS version in your image.

#### Scheduling

The scheduler works in two phases:

1. **Filtering**: remove nodes that cannot run the Pod (insufficient resources, failed selectors, unsatisfied taints, missing devices).
2. **Scoring**: rank the remaining nodes (spreading, affinity preferences, resource balance) and bind the Pod to the best one.

A Pod fits a node only if the sum of resource **requests** of all Pods on the node (including the new one) does not exceed the node's **allocatable** resources:

$$\text{Allocatable} = \text{Capacity} - \text{kube-reserved} - \text{system-reserved} - \text{eviction threshold}$$



$$\sum_{p \in \text{Pods on node}} \text{request}_p \le \text{Allocatable}$$

**Example**

A robot computer has 4 CPUs and 8 GiB of memory. Reserved for system daemons and the kubelet: 0.4 CPU and 1 GiB. Allocatable CPU is $4 - 0.4 = 3.6$ CPUs. A perception Pod requests $500\text{m}$ (0.5 CPU), so at most $\lfloor 3.6 / 0.5 \rfloor = 7$ such Pods fit by CPU, subject to the memory constraint as well.

Placement controls:

| Mechanism | Use |
| --- | --- |
| `nodeSelector` | Simple label match, for example `robot.example.com/class: amr` |
| Node affinity | Required or preferred rules with richer operators |
| Pod affinity / anti-affinity | Co-locate or separate Pods (for example, keep a planner near its sensors) |
| Taints and tolerations | Nodes repel Pods unless tolerated (for example, reserve GPU robots for GPU workloads) |
| Topology spread constraints | Spread replicas across sites or failure domains |
| `PriorityClass` | Higher-priority Pods can preempt lower-priority ones |
| Resource requests and limits | Placement and runtime enforcement (limits are enforced through cgroups) |
| Extended resources and device plugins | Request GPUs and other hardware |

#### Rollouts and Health

**Probes**

| Probe | Question | Failure action |
| --- | --- | --- |
| `startupProbe` | Has the application finished starting? | Restart after the failure threshold; disables the other probes until it passes |
| `livenessProbe` | Is the process stuck? | Restart the container |
| `readinessProbe` | Should this Pod receive traffic? | Remove from Service endpoints |

For a Deployment with $r$ replicas, `maxSurge` $= s$, and `maxUnavailable` $= u$, a rolling update keeps the Pod count at most $r + s$ and the available count at least $r - u$ during the rollout.

**Example**

```bash
kubectl apply -f nav-stack.yaml
kubectl rollout status deployment/nav-stack -n robot
kubectl rollout history deployment/nav-stack -n robot
kubectl rollout undo deployment/nav-stack -n robot        # roll back to the previous revision
kubectl set image deployment/nav-stack nav2=registry.example.com/robotics/nav-stack@sha256:<new-digest> -n robot
```

#### Networking

| Layer | Behavior |
| --- | --- |
| **Pod network (CNI)** | Every Pod gets an IP. CNI plugins (Flannel, Calico, Cilium, and others) implement connectivity and, optionally, NetworkPolicy |
| **Service** | ClusterIP (internal), NodePort, LoadBalancer; implemented by kube-proxy or an eBPF dataplane |
| **DNS** | CoreDNS resolves `service.namespace.svc.cluster.local` |
| **Ingress / Gateway** | L7 routing for HTTP(S) |

##### ROS 2 and DDS on Pod Networks

ROS 2 communicates over DDS. The Data Distribution Service middleware uses UDP multicast for peer discovery by default. Many CNI overlay networks do not forward multicast, so nodes in different Pods can fail to discover each other. Common remedies:

| Approach | Notes |
| --- | --- |
| `hostNetwork: true` | Pods share the node's network stack; multicast works on the LAN. Weakens network isolation and risks port conflicts |
| **Unicast peer lists** | Configure the DDS implementation (for example CycloneDDS peers) to disable multicast and list peers explicitly |
| **Fast DDS Discovery Server** | Central discovery process; clients point to it via `ROS_DISCOVERY_SERVER=<host>:11811` |
| **Bridge middleware** (for example, a Zenoh-based bridge or rmw layer) | Carries ROS 2 traffic across routed or lossy networks; availability depends on the ROS 2 distribution |
| **Co-locate ROS nodes in one Pod** | Containers in a Pod share a network namespace, so loopback and shared-memory-friendly setups can work |
| Discovery-range controls (`ROS_AUTOMATIC_DISCOVERY_RANGE`, available in recent ROS 2 distributions) | Limit discovery to localhost, subnet, or off |

Shared-memory transports (such as those in some DDS implementations) additionally require containers to share `/dev/shm` or IPC namespaces, and behavior varies by DDS vendor and version.

#### Hardware Access

| Technique | Notes |
| --- | --- |
| **Device plugins** | The kubelet's device-plugin API advertises hardware (GPUs, serial ports, cameras) as extended resources that Pods request. Examples: NVIDIA device plugin, generic or "smarter" device plugins |
| **Runtime class** | A `RuntimeClass` (for example `nvidia`) selects a runtime handler that injects GPU libraries and devices |
| **`privileged: true`** | Works but removes most isolation; avoid on robots that run third-party or networked workloads |
| **`hostPath` to `/dev/...`** | Alone it often does not grant device cgroup permissions; behavior depends on runtime and configuration |
| **Dynamic Resource Allocation (DRA)** | Newer Kubernetes API for richer device claims; maturity and availability depend on the Kubernetes version |

**Example**

```yaml
spec:
  runtimeClassName: nvidia
  containers:
    - name: vision
      image: registry.example.com/robotics/vision@sha256:<digest>
      resources:
        limits:
          nvidia.com/gpu: 1
```

#### Storage

| Pattern | Use |
| --- | --- |
| `emptyDir` | Scratch space tied to the Pod's life |
| `hostPath` / `local` PV | Node-local data such as logs and recorded bags; ties the Pod to the node |
| PVC with a StorageClass | Dynamic provisioning (K3s ships a local-path provisioner for single-node and edge use) |
| CSI drivers | Plug in network or cloud storage |
| ConfigMap / Secret volumes | Read-only configuration injection |

#### Security

| Control | Purpose |
| --- | --- |
| **RBAC** | Authorize API access per user or service account; give CI and fleet agents least privilege |
| **Pod Security Admission** | Enforce `privileged`, `baseline`, or `restricted` Pod Security Standards per namespace |
| **NetworkPolicy** | Default-deny with explicit allow rules (requires a CNI that enforces it) |
| **Secrets** | Enable encryption at rest in etcd; prefer external secret managers for high-value credentials |
| **Admission policy** (Kyverno, OPA Gatekeeper, ValidatingAdmissionPolicy) | Require signed images, digests, non-root users, resource limits |
| **Node hardening** | Minimal host OS, kubelet authentication, certificate rotation, locked-down SSH |
| **Audit logging** | Record API activity for incident response |

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: robot
  labels:
    pod-security.kubernetes.io/enforce: baseline
    pod-security.kubernetes.io/warn: restricted
```

#### Day-to-Day Operations

**Example**

```bash
kubectl get nodes -o wide --show-labels
kubectl label node robot-017 robot.example.com/class=amr
kubectl taint nodes robot-017 dedicated=navigation:NoSchedule
kubectl get pods -n robot -o wide
kubectl describe pod nav-stack-6d8f7c9b5-x2k4p -n robot     # events explain scheduling and probe failures
kubectl logs deploy/nav-stack -n robot --tail=100
kubectl exec -it deploy/nav-stack -n robot -- bash
kubectl cordon robot-017          # stop new Pods landing on the node
kubectl drain robot-017 --ignore-daemonsets --delete-emptydir-data
kubectl top nodes                  # requires metrics-server
```

**Output** (illustrative)

```text
NAME        STATUS   ROLES           AGE   VERSION
cp-01       Ready    control-plane   42d   v1.xx.x
robot-017   Ready    <none>          12d   v1.xx.x
robot-018   Ready    <none>          12d   v1.xx.x
```

#### What Kubernetes Does Not Give You

- **Hard real-time guarantees.** Scheduling, probes, and network paths are best-effort. The CPU Manager `static` policy can pin exclusive cores to Guaranteed Pods with integer CPU requests, but a real-time kernel configuration and application design remain your responsibility.
- **Offline autonomy by default.** Without the control plane, a kubelet keeps running existing containers, but if the node reboots it cannot recreate regular Pods from the API (see "Intermittent Connectivity" below).
- **A fleet management layer.** Stock Kubernetes assumes a reliable, low-latency network between nodes and the control plane.

### K3s

#### What K3s Is

K3s is a Kubernetes distribution that packages the control plane, kubelet, and several dependencies into a single binary and ships with sensible defaults. It is conformant Kubernetes, so standard manifests, Helm charts, and kubectl workflows apply. Behavior and defaults described below vary by K3s version, so verify against the documentation for your release.

| Aspect | Standard Kubernetes (kubeadm) | K3s |
| --- | --- | --- |
| Packaging | Several components installed separately | Single binary and service |
| Default datastore | etcd | SQLite for a single server; embedded etcd for HA (`--cluster-init`); external SQL or etcd datastores supported |
| Container runtime | Your choice | containerd bundled |
| CNI | Your choice | Flannel bundled by default |
| Bundled add-ons | None | CoreDNS, metrics-server, local-path provisioner, a Traefik ingress, and a simple service load balancer (all can be disabled) |
| Resource footprint | Larger | Designed for smaller machines; documented minimums are on the order of 2 GB RAM for servers and 512 MB for agents (verify current requirements) |
| Upgrades | Manual or tool-driven | Replace the binary, or use the system-upgrade-controller |

K3s terminology: **server** nodes run the control plane (and can also run workloads), and **agent** nodes only run workloads.

#### Installation

**Example**

```bash
# First server (embedded etcd enabled so more servers can join later)
curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC="server --cluster-init" sh -

# Read the join token on the server
sudo cat /var/lib/rancher/k3s/server/node-token

# Additional servers (HA control plane: 3 servers total)
curl -sfL https://get.k3s.io | K3S_TOKEN=<token> sh -s - server --server https://k3s-server-1:6443

# Agent (robot) nodes
curl -sfL https://get.k3s.io | K3S_URL=https://k3s-server-1:6443 K3S_TOKEN=<token> sh -

# Verify
sudo k3s kubectl get nodes
```

The kubeconfig is written to `/etc/rancher/k3s/k3s.yaml`.

Pipe-to-shell installers should be pinned to a version (`INSTALL_K3S_VERSION=...`) and checksum-verified in production workflows, or replaced by an offline installation.

#### Declarative Configuration

K3s reads `/etc/rancher/k3s/config.yaml`, which mirrors command-line flags.

**Example**

```yaml
# /etc/rancher/k3s/config.yaml on a robot (agent)
server: https://k3s.fleet.example.com:6443
token-file: /etc/rancher/k3s/token
node-name: robot-017
node-ip: 10.20.1.17
node-label:
  - "robot.example.com/class=amr"
  - "robot.example.com/site=factory-a"
node-taint:
  - "robot.example.com/dedicated=true:NoSchedule"
kubelet-arg:
  - "node-status-update-frequency=20s"
```

```yaml
# /etc/rancher/k3s/config.yaml on a server
cluster-init: true
tls-san:
  - k3s.fleet.example.com
disable:
  - traefik
  - servicelb
flannel-backend: wireguard-native     # encrypted overlay (requires WireGuard support in the kernel)
secrets-encryption: true
write-kubeconfig-mode: "0640"
```

#### Useful Paths

| Path | Purpose |
| --- | --- |
| `/var/lib/rancher/k3s/server/manifests/` | Manifests (including Helm chart CRs) placed here are applied automatically |
| `/var/lib/rancher/k3s/agent/images/` | Image tarballs placed here are imported at startup (air-gapped installs) |
| `/etc/rancher/k3s/registries.yaml` | Registry mirrors and credentials for containerd |
| `/var/lib/rancher/k3s/agent/pod-manifests/` | Static Pod manifests that run without the API server (verify for your version) |

**Example**: mirror an upstream registry to an internal one so robots never reach the internet.

```yaml
# /etc/rancher/k3s/registries.yaml
mirrors:
  docker.io:
    endpoint:
      - "https://registry.factory.local"
configs:
  "registry.factory.local":
    auth:
      username: robot-puller
      password: <token>
    tls:
      ca_file: /etc/ssl/certs/factory-ca.pem
```

#### High Availability

| Topology | Notes |
| --- | --- |
| Single server + SQLite | Simplest; no HA; suitable for one robot or a lab |
| 3 servers + embedded etcd | Tolerates the loss of one server; odd numbers only |
| Servers + external datastore | PostgreSQL, MySQL, or etcd outside the cluster; useful when a managed database already exists |
| Fixed registration address | A DNS name or load balancer in front of the servers so agents rejoin after server changes |

#### Networking Details for Robots

- Agents open an outbound tunnel to the server, so agents behind NAT can still receive `kubectl logs` and `exec` traffic.
- Set `node-ip` and `node-external-ip` explicitly on machines with several interfaces (Ethernet, Wi-Fi, cellular), because the wrong interface choice breaks Pod networking.
- Flannel's default backend is VXLAN (UDP 8472). The `wireguard-native` backend encrypts inter-node Pod traffic. Overlays add latency and MTU overhead, which matters for high-rate sensor streams, so robots often use `hostNetwork` for those flows.

#### Upgrades

The **system-upgrade-controller** upgrades K3s with a Plan custom resource, one node at a time.

**Example**

```yaml
apiVersion: upgrade.cattle.io/v1
kind: Plan
metadata:
  name: k3s-server-upgrade
  namespace: system-upgrade
spec:
  concurrency: 1
  cordon: true
  serviceAccountName: system-upgrade
  nodeSelector:
    matchExpressions:
      - { key: node-role.kubernetes.io/control-plane, operator: Exists }
  upgrade:
    image: rancher/k3s-upgrade
  version: v1.xx.x+k3s1          # pin an explicit version in production
```

Upgrade control-plane nodes before agents, never skip Kubernetes minor versions, and take a datastore snapshot first (`k3s etcd-snapshot save` for embedded etcd).

#### Air-Gapped Deployment Outline

1. Download the K3s binary, the install script, and the airgap image archive for the target architecture.
2. Copy them to each machine, place the image archive in `/var/lib/rancher/k3s/agent/images/`, and run the installer with `INSTALL_K3S_SKIP_DOWNLOAD=true`.
3. Mirror application images into a local registry and configure `registries.yaml`.
4. Distribute upgrades by repeating the process with new artifacts.

### KubeEdge

#### What KubeEdge Is

KubeEdge is an open-source project (hosted by the CNCF) that extends a Kubernetes cluster to edge nodes. The cloud side extends the Kubernetes API server with a **CloudCore** component, and each edge machine runs **EdgeCore**, a lightweight agent that replaces the kubelet-style management path. Edge nodes appear in the Kubernetes API as Nodes, so the same manifests, kubectl commands, and GitOps flows work, while KubeEdge handles the problems of unreliable links: persistent local metadata, an outbound-only connection model, and device integration.

Component names, module names, and CRD API versions below reflect the project's general design and vary by release. Verify against the documentation for the version you deploy.

```mermaid
flowchart LR
    subgraph CLOUD["Cloud side"]
        API["Kubernetes API server and etcd"]
        CC["CloudCore (CloudHub, EdgeController, DeviceController)"]
        API <--> CC
    end
    subgraph EDGE["Robot (edge node)"]
        EH["EdgeHub"]
        MM["MetaManager"]
        DB[("Local metadata store (SQLite)")]
        ED["Edged (Pod lifecycle)"]
        EB["EventBus (MQTT)"]
        DT["DeviceTwin"]
        RT["Container runtime"]
        MP["Device mapper (Modbus, OPC UA, MQTT, ...)"]
        DEV["Sensors and actuators"]
        EH <--> MM
        MM <--> DB
        MM <--> ED
        ED --> RT
        EH <--> DT
        DT <--> EB
        MP <--> DEV
        MP <--> EB
    end
    CC <-->|"WebSocket, initiated by the edge"| EH
```

#### Components

| Component | Location | Role |
| --- | --- | --- |
| **CloudCore** | Cloud | Bridges the Kubernetes API server and edge nodes; sends Pod and ConfigMap/Secret data to the edge and receives status |
| **CloudHub** | CloudCore | Accepts edge connections (WebSocket by default, port 10000) and relays messages |
| **EdgeController** | CloudCore | Synchronizes Kubernetes objects relevant to each edge node |
| **DeviceController** | CloudCore | Syncs device custom resources to the edge |
| **EdgeCore** | Edge | Agent running on each edge node |
| **EdgeHub** | EdgeCore | Maintains the connection to CloudHub |
| **MetaManager** | EdgeCore | Persists metadata to a local database so the edge can operate offline |
| **Edged** | EdgeCore | Manages Pods and containers through the container runtime |
| **EventBus** | EdgeCore | Bridges MQTT topics and the edge message bus |
| **DeviceTwin** | EdgeCore | Stores device status and synchronizes desired and reported state |
| **Mappers** | Edge | Protocol-specific adapters (Modbus, OPC UA, BLE, and others) that read and write physical devices |
| **CloudStream / EdgeStream** | Both | Tunnel for `kubectl logs`, `exec`, and metrics to edge nodes |

Supporting projects often used alongside KubeEdge include **EdgeMesh** (service discovery and traffic proxying across edge nodes) and **Sedna** (edge-cloud collaborative AI). Check each project's compatibility matrix.

#### Offline Autonomy

The central robotics benefit is that robots keep their workloads when the network drops:

1. EdgeCore stores the metadata needed to run its Pods (Pod specs, ConfigMaps, Secrets) in a local database.
2. If the cloud link is lost, running containers continue and EdgeCore restarts failed containers locally.
3. If the robot **reboots** while offline, EdgeCore reads its local metadata and starts the Pods again, which a plain kubelet cannot do without the API server.
4. When the link returns, EdgeCore resynchronizes state with the cloud.

KubeEdge also decouples the node's perceived health from the stock Kubernetes eviction behavior, so a robot in a dead zone is not necessarily treated like a failed data-center machine. Review the node-lifecycle and eviction settings for your version and workload.

#### Installation Outline

**Example**

```bash
# Cloud side: a working Kubernetes cluster is a prerequisite.
keadm init --advertise-address=203.0.113.10        # installs CloudCore; flags vary by keadm version
keadm gettoken                                      # token for edge nodes

# Edge side: container runtime (for example containerd) must already be installed.
keadm join --cloudcore-ipport=203.0.113.10:10000 --token=<token> --edgenode-name=robot-017

# Verify from the cloud
kubectl get nodes
```

Deploy workloads to edge nodes with a selector, since edge nodes are typically labeled (and sometimes tainted) as edge nodes by the join process:

```yaml
spec:
  nodeSelector:
    node-role.kubernetes.io/edge: ""
  tolerations:
    - key: node-role.kubernetes.io/edge
      operator: Exists
      effect: NoSchedule
```

Verify the exact label and taint applied by your KubeEdge version before relying on these keys.

#### Device Management

KubeEdge models physical devices as custom resources and uses mappers to talk to hardware.

| Resource | Purpose |
| --- | --- |
| **DeviceModel** | Template describing a device type (properties, data types, access mode) |
| **Device** | An instance bound to a node, with protocol settings and desired property values |

**Example** (shape only; the API version and fields differ between KubeEdge releases)

```yaml
apiVersion: devices.kubeedge.io/v1beta1
kind: DeviceModel
metadata:
  name: lidar-model
  namespace: robot
spec:
  protocol: custom
  properties:
    - name: scan-rate-hz
      type: INT
      accessMode: ReadWrite
---
apiVersion: devices.kubeedge.io/v1beta1
kind: Device
metadata:
  name: lidar-017
  namespace: robot
spec:
  deviceModelRef:
    name: lidar-model
  nodeName: robot-017
```

Robots with ROS 2 sensor drivers often keep high-rate data on the local DDS network and use KubeEdge's device and messaging path for low-rate telemetry, configuration, and state, rather than routing sensor streams through the cloud link.

#### Considerations

- The cloud side needs a Kubernetes cluster, which K3s can provide in many setups. Confirm version compatibility between KubeEdge and the Kubernetes distribution.
- Edge connections are initiated from the robot, so robots behind NAT or cellular carriers need no inbound ports. CloudCore's addresses must be reachable from the edge.
- Plan certificate and token lifecycle for a long-lived fleet.
- The edge footprint is smaller than a full kubelet-based node, but you still need a container runtime on each robot.

### Nomad

#### What Nomad Is

Nomad is a workload scheduler distributed as a single binary that runs in **server** or **client** mode. It schedules containers (Docker, Podman), plain executables (`exec`, `raw_exec`), Java applications, and VMs (`qemu`) through pluggable **task drivers**. Its scope is deliberately narrow: it schedules and supervises workloads, and relies on companion tools for service mesh, secrets, and configuration (Consul and Vault in the HashiCorp ecosystem, with native alternatives for simpler cases). Nomad is licensed under the Business Source License (since 2023), which affects some commercial redistribution and competing-service scenarios, so review the license terms for your use.

| Concept | Description |
| --- | --- |
| **Job** | Top-level declarative specification (one file) |
| **Group** | Set of tasks scheduled together on one node; the unit of placement |
| **Task** | A single process or container run by a driver |
| **Allocation** | A group instance placed on a specific client node |
| **Evaluation** | A scheduling decision cycle triggered by changes |
| **Region / datacenter** | Federation hierarchy; a region is a cluster, datacenters are logical groupings inside it |
| **Servers** | Run Raft consensus and schedulers (3 or 5 for production) |
| **Clients** | Run allocations (the robots) |

Default ports: HTTP API 4646, RPC 4647, Serf gossip 4648.

Job types:

| Type | Behavior |
| --- | --- |
| `service` | Long-running, kept alive and restarted |
| `batch` | Runs to completion |
| `system` | One allocation on every eligible client (like a Kubernetes DaemonSet) |
| `sysbatch` | Run-to-completion on every eligible client |

#### Cluster Configuration

**Example**

```hcl
# /etc/nomad.d/server.hcl
data_dir  = "/opt/nomad/data"
bind_addr = "0.0.0.0"

server {
  enabled          = true
  bootstrap_expect = 3
}
```

```hcl
# /etc/nomad.d/client.hcl (on a robot)
data_dir = "/opt/nomad/data"

client {
  enabled = true
  servers = ["nomad-1.fleet.example.com:4647"]

  meta {
    robot_class = "amr"
    site        = "factory-a"
  }
}

plugin "docker" {
  config {
    allow_privileged = false
    volumes {
      enabled = true
    }
  }
}
```

Production clusters should enable TLS and ACLs for all agents.

#### A Robot Job Specification

**Example**

```hcl
job "nav-stack" {
  datacenters = ["factory-a"]
  type        = "service"

  constraint {
    attribute = "${attr.cpu.arch}"
    value     = "arm64"
  }

  constraint {
    attribute = "${meta.robot_class}"
    value     = "amr"
  }

  group "navigation" {
    count = 1

    restart {
      attempts = 3
      interval = "5m"
      delay    = "10s"
      mode     = "delay"
    }

    update {
      max_parallel     = 1
      min_healthy_time = "30s"
      healthy_deadline = "5m"
      auto_revert      = true
    }

    network {
      mode = "host"
      port "health" {
        static = 8080
      }
    }

    service {
      name     = "nav-health"
      provider = "nomad"
      port     = "health"

      check {
        type     = "http"
        path     = "/healthz"
        interval = "10s"
        timeout  = "2s"
      }
    }

    task "nav2" {
      driver = "docker"

      config {
        image = "registry.example.com/robotics/nav-stack@sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef"

        devices = [
          {
            host_path          = "/dev/ttyUSB0"
            container_path     = "/dev/ttyUSB0"
            cgroup_permissions = "rw"
          },
        ]
      }

      env {
        ROS_DOMAIN_ID      = "42"
        RMW_IMPLEMENTATION = "rmw_cyclonedds_cpp"
      }

      template {
        destination = "local/cyclonedds.xml"
        data        = <<-EOT
          <CycloneDDS xmlns="https://cdds.io/config">
            <Domain id="any">
              <General><AllowMulticast>false</AllowMulticast></General>
            </Domain>
          </CycloneDDS>
        EOT
      }

      resources {
        cores  = 2          # reserve two dedicated CPU cores
        memory = 2048       # MB
      }
    }
  }
}
```

Notes on this job:

- `constraint` blocks are hard requirements, and `affinity` and `spread` blocks express soft preferences.
- `update` with `auto_revert` rolls back automatically when new allocations fail health checks.
- `resources { cores = N }` reserves whole cores for the task, which suits latency-sensitive robot workloads better than shared CPU shares (MHz).
- Script-type health checks generally require Consul-registered services, whereas Nomad-native service registration supports HTTP and TCP checks. Check the documentation for your version.
- Docker driver options such as `devices` are available when the driver configuration permits them.

A per-robot telemetry agent uses the `system` type:

```hcl
job "telemetry-agent" {
  type        = "system"
  datacenters = ["factory-a"]

  group "agent" {
    task "agent" {
      driver = "docker"
      config {
        image = "registry.example.com/robotics/telemetry@sha256:<digest>"
      }
    }
  }
}
```

#### Operations

**Example**

```bash
nomad job plan nav-stack.nomad.hcl      # dry-run: shows placements and changes
nomad job run nav-stack.nomad.hcl
nomad job status nav-stack
nomad alloc status <alloc-id>
nomad alloc logs -f <alloc-id> nav2
nomad alloc exec -task nav2 <alloc-id> /bin/bash
nomad job revert nav-stack <version>    # roll back to a previous version
nomad node status
nomad node drain -enable -yes <node-id>
```

**Output** (illustrative)

```text
ID            = nav-stack
Type          = service
Status        = running

Allocations
ID        Node ID   Task Group  Version  Desired  Status   Created
a1b2c3d4  e5f6a7b8  navigation  3        run      running  5m ago
```

#### Strengths and Constraints

| Strengths | Constraints |
| --- | --- |
| Single binary and a smaller operational surface | Smaller ecosystem than Kubernetes; fewer off-the-shelf operators and charts |
| Mixed workloads (containers, raw executables, VMs) on one scheduler | No Kubernetes API: kubectl, Helm, and Kubernetes GitOps tooling do not apply directly |
| Simple job specification language (HCL) | Service mesh, secrets, and DNS typically need Consul and Vault, adding components |
| Core reservation and device plugins for hardware | Fewer managed offerings and community integrations for robotics specifically |
| Scales to large clusters and supports multi-region federation | Business Source License terms |

How much operational effort each system needs depends on team experience and the add-ons you adopt [Inference].

### Comparison

| Dimension | Kubernetes | K3s | KubeEdge | Nomad |
| --- | --- | --- | --- | --- |
| API | Kubernetes API | Kubernetes API (conformant) | Kubernetes API plus edge CRDs | Nomad HTTP API, HCL jobs |
| Target | Data center, cloud, large on-prem | Edge, single board, small clusters | Cloud-managed edge fleets | General clusters and edge, mixed workloads |
| Packaging | Multiple components | Single binary | CloudCore plus EdgeCore on top of a Kubernetes cluster | Single binary |
| Control plane datastore | etcd | SQLite, embedded etcd, or external | Kubernetes etcd (cloud side) plus local edge store | Raft in server agents |
| Offline behavior of workers | Existing containers continue; reboot cannot restore regular Pods | Same as Kubernetes, with static Pod options | Built for offline autonomy, restarts from local metadata | Clients keep running allocations; behavior on lost server contact depends on job settings such as `disconnect` handling |
| Device support | Device plugins, DRA | Same as Kubernetes | Device CRDs and mappers, plus Kubernetes device plugins | Driver `devices` options and device plugins |
| Non-container workloads | Via KubeVirt or similar add-ons | Same | Containers | Native (`exec`, `raw_exec`, `qemu`, `java`) |
| Ecosystem | Very large | Same as Kubernetes | Smaller, CNCF project | Moderate, HashiCorp-centered |

```mermaid
flowchart TD
    A{"Need Kubernetes API compatibility and ecosystem?"}
    A -- "Yes" --> B{"Robots often offline or reachable only outbound?"}
    A -- "No" --> N["Consider Nomad: mixed workloads, small team, simple operations"]
    B -- "Yes" --> KE["KubeEdge: cloud control plane with autonomous edge nodes"]
    B -- "No" --> C{"Small or resource-constrained machines?"}
    C -- "Yes" --> K3["K3s: one cluster per robot or per site"]
    C -- "No" --> K8["Kubernetes: kubeadm or managed service"]
```

### Fleet Topology Patterns

| Pattern | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Cluster per robot** | Single-node K3s (or Nomad server+client) on each robot, managed through GitOps | Full autonomy; robot is isolated from fleet-wide control-plane failures | Many clusters to observe and upgrade; per-robot control-plane overhead |
| **Cluster per site** | A small HA control plane on-site; robots join as nodes over the site network | Shared services (registry mirror, telemetry, mission management) live on-site; moderate overhead | Wi-Fi roaming and dropped links cause node flapping; need tolerant eviction settings |
| **Central cluster, robots as nodes** | One control plane for the fleet | Single pane of glass | Stock Kubernetes assumes reliable links; poor fit for remote or mobile robots without edge extensions |
| **Central cloud plus edge extension (KubeEdge)** | Cloud Kubernetes with edge-autonomous robot nodes | Central management with offline-tolerant robots | Added components and version coupling |
| **Nomad federation** | Regional Nomad clusters federated for global visibility | Simple, uniform, works for non-container tasks | Different tooling from the Kubernetes ecosystem |

#### GitOps for Fleets

A **GitOps** controller (Flux, Argo CD, or Rancher Fleet for multi-cluster) pulls desired state from a Git repository and applies it, so the repository becomes the source of truth and rollback is a Git revert. Pull-based delivery suits robots because the robot initiates every connection and no inbound access is required.

```text
fleet-config/
  base/                  # nav-stack, perception, telemetry (common manifests)
  overlays/
    site-factory-a/      # site-level configuration (DDS peers, maps)
    robot-017/           # per-robot overrides (calibration, device paths)
```

Kustomize overlays express per-site and per-robot differences without duplicating manifests.

### Intermittent Connectivity and Robot Reality

**Control-plane timeouts.** By default, the Kubernetes node controller marks a node unreachable after about 40 seconds without heartbeat (`node-monitor-grace-period`), and the injected default tolerations evict Pods about 300 seconds later. A robot in an elevator, a Wi-Fi dead zone, or a tunnel can trigger rescheduling of Pods that were working correctly. Mitigate with:

- Large `tolerationSeconds` on `node.kubernetes.io/unreachable` and `not-ready` (as in the manifest above).
- A single replica pinned to the robot, so there is nothing to reschedule to.
- Tuned kubelet heartbeat settings (node leases and `node-status-update-frequency`).

**Reboot while offline.** A stock kubelet does not persist regular Pod specs for restart without the API server. Options are static Pod manifests, KubeEdge's local metadata store, or a supervisor (systemd units, or Nomad clients which retain allocation state locally) for the safety-critical core.

**Layered autonomy design.**

| Layer | Depends on orchestrator? | Example |
| --- | --- | --- |
| Safety and motion control | No (host-level service or firmware) | Emergency stop, motor control loop |
| Core robot stack | Optionally (static Pods, local metadata) | Localization, navigation, drivers |
| Fleet services | Yes | Telemetry upload, mission dispatch, analytics |

### Security Summary for Robot Fleets

1. Give each robot unique, revocable credentials (node certificates, tokens). Compromise of one robot must not expose the control plane or other robots.
2. Restrict what nodes can read (the Node authorizer and `NodeRestriction` admission plugin in Kubernetes limit a kubelet to its own Pods and Secrets).
3. Verify image signatures at admission and pull by digest.
4. Avoid `privileged` containers, use device plugins or narrow device mounts, drop capabilities, and run as non-root.
5. Encrypt overlay traffic or use TLS between components, and enable Secret encryption at rest.
6. Keep the host OS minimal and update it on a schedule, because the orchestrator cannot patch the kernel.
7. Audit control-plane access and ship logs off the robot.

### Observability

| Signal | Typical tooling |
| --- | --- |
| Metrics | Prometheus (or a lightweight agent forwarding to remote storage), node exporter, kube-state-metrics, ROS 2 metrics exporters |
| Logs | Fluent Bit or Vector as a DaemonSet or system job, buffered locally for offline periods |
| Traces | OpenTelemetry |
| Events | `kubectl get events`, `nomad alloc status` |

Edge logging agents should buffer to disk with size limits, since uplinks are intermittent and robots have finite storage.

### Common Pitfalls

1. Assuming multicast works on the Pod network, then wondering why ROS 2 nodes in different Pods do not discover each other.
2. Using `RollingUpdate` for a workload that owns exclusive hardware, causing the new Pod to fail while the old one still holds the device.
3. Leaving default eviction tolerations in place on robots that roam through poor connectivity.
4. Using `latest` tags or mutable tags instead of image digests.
5. Running everything `privileged` to avoid device-permission work.
6. Omitting resource requests and limits, so a perception Pod starves the navigation Pod.
7. Expecting the orchestrator to meet hard real-time deadlines.
8. Running an even number of control-plane members, or placing all members in one failure domain.
9. Upgrading the control plane and agents out of order, or skipping Kubernetes minor versions.
10. Forgetting etcd or datastore backups, and never testing a restore.
11. Letting overlay MTU mismatches silently drop large sensor messages.
12. Treating a single-node K3s on a robot as free: it still consumes CPU, memory, and disk I/O that the robot's real-time tasks may need.

### Hands-On Lab

Goal: deploy a ROS 2 talker and listener on a two-node K3s cluster, observe scheduling, then simulate a network loss.

1. Provision two Linux machines or VMs. Install a K3s server on the first and join the second as an agent (see the installation commands above).
2. Label the agent: `kubectl label node <agent> robot.example.com/class=amr`.
3. Deploy a talker pinned to the labeled node:

```yaml
   apiVersion: apps/v1
   kind: Deployment
   metadata:
     name: talker
   spec:
     replicas: 1
     selector:
       matchLabels: { app: talker }
     template:
       metadata:
         labels: { app: talker }
       spec:
         hostNetwork: true
         nodeSelector:
           robot.example.com/class: amr
         containers:
           - name: talker
             image: ros:humble
             command: ["bash", "-c", "source /opt/ros/humble/setup.bash && ros2 run demo_nodes_cpp talker"]
             resources:
               requests: { cpu: 100m, memory: 128Mi }
```

4. Deploy a listener the same way (`demo_nodes_cpp listener`) on the server node without the selector. Confirm with `kubectl logs` that messages arrive (this works because `hostNetwork` keeps DDS discovery on the LAN). Then remove `hostNetwork` from both and observe whether discovery fails on your CNI.
5. Kill the talker container's process and watch the restart in `kubectl get pods -w`.
6. Add the unreachable/not-ready tolerations from the manifest above. Block traffic between the agent and server (for example, with a firewall rule), then watch `kubectl get nodes` and the Pod's state over several minutes. Compare with a Pod that has no custom tolerations.
7. Restore connectivity and confirm the node returns to `Ready`.
8. Write the same talker as a Nomad job (`driver = "docker"`, `network { mode = "host" }`), run it with `nomad job run`, and compare the workflow, rollback commands, and resource model with Kubernetes.

**Conclusion**

Container orchestration replaces per-machine administration with declarative, self-healing fleet management. Kubernetes supplies the API and ecosystem standard, K3s brings that API to small robot computers with minimal overhead, KubeEdge adds offline autonomy and device integration for cloud-managed edge fleets, and Nomad offers a simpler single-binary scheduler for mixed workloads. The right choice depends on connectivity, hardware constraints, team skills, and how much of the Kubernetes ecosystem you need. In every case, robotics demands deliberate handling of DDS discovery, device access, eviction behavior, update strategy, and the boundary between orchestrated software and safety-critical control that must keep working when the orchestrator does not.

**Related Topics**

- Kubernetes operators and custom controllers for robot fleet management
- Helm and Kustomize for packaging robot applications
- GitOps with Flux, Argo CD, and Rancher Fleet
- Service meshes and eBPF networking (Cilium) for edge clusters
- Dynamic Resource Allocation and GPU sharing (time-slicing, MIG)
- EdgeMesh and Sedna for edge service discovery and edge AI
- Nomad with Consul and Vault integration
- Alternative lightweight distributions (MicroK8s, k0s, Talos Linux) and OpenYurt
- Real-time Linux (PREEMPT_RT) and CPU isolation for containerized control loops
- ROS 2 middleware options for containers (Fast DDS, CycloneDDS, Zenoh)
- OTA update frameworks and A/B partition updates for robot host operating systems
- Fleet observability with Prometheus, OpenTelemetry, and offline-tolerant log shipping