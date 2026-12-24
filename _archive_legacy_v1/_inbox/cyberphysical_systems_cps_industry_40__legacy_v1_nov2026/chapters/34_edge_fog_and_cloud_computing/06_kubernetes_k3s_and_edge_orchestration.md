## Kubernetes, K3s, and Edge Orchestration


### Overview

**Container orchestration** automates the placement, networking, scaling, health management, and update of containers across one or more machines. A **container** is an isolated, resource-limited process packaged with its own filesystem and dependencies, running on a shared host kernel and distributed as an OCI-format image. **Kubernetes** (K8s) is the dominant open-source orchestrator. It maintains a *declarative desired state* (for example "three replicas of this service, on nodes labeled `tier=fog-line`") and runs continuous *reconciliation loops* (controllers) that drive the actual state toward it.

**K3s** is a CNCF-hosted, certified Kubernetes distribution originally created by Rancher (now SUSE). It is packaged as a single binary and designed for resource-constrained, remote, and unattended environments such as edge gateways, industrial PCs, and ARM single-board computers. **Edge orchestration** is the broader discipline of applying orchestration across the Edge–Fog–Cloud continuum, a layered hierarchy of devices and gateways (edge), plant or site micro data centers (fog), and hyperscale data centers (cloud). It must cope with heterogeneous hardware, intermittent WAN links, large fleets of small clusters, physical exposure, and a boundary with deterministic control systems.

In Cyber-Physical Systems (CPS) and Industry 4.0, Kubernetes-family platforms address these needs:

- **Uniform deployment substrate:** one declarative API from plant floor to cloud, with the same manifests, Helm charts, and CI/CD pipelines.
- **Self-healing:** failed containers and nodes are rescheduled automatically, supporting unattended sites.
- **Workload placement:** labels, taints, affinities, and resource requests encode where a workload may run (see the tiered fog model).
- **Fleet management:** GitOps-style reconciliation across hundreds or thousands of sites.
- **Ecosystem:** service meshes, observability stacks, device plugins, operators, and policy engines.

### Kubernetes Architecture Refresher

| Component | Plane | Function |
| --- | --- | --- |
| `kube-apiserver` | Control | REST front end; all state changes pass through it; authentication, authorization (RBAC), admission control |
| `etcd` (or a substitute datastore) | Control | Consistent key-value store holding cluster state |
| `kube-scheduler` | Control | Assigns unscheduled pods to nodes via a filter-then-score pipeline |
| `kube-controller-manager` | Control | Runs controllers (Deployment, ReplicaSet, Node, Job, and others) |
| `cloud-controller-manager` | Control | Integrates with a cloud provider (often absent on-premises) |
| `kubelet` | Node | Node agent; runs pods through the container runtime, reports status, runs probes |
| Container runtime (containerd, CRI-O) | Node | Pulls images and runs containers through the Container Runtime Interface (CRI) |
| `kube-proxy` (or eBPF replacement) | Node | Implements Service virtual IPs and load balancing |
| CNI plugin | Node | Pod networking (Flannel, Calico, Cilium, and others) |

**Core API objects relevant to edge workloads:**

- **Pod:** smallest deployable unit (one or more co-scheduled containers).
- **Deployment / StatefulSet:** replicated stateless or stateful workloads with rolling updates.
- **DaemonSet:** one pod per matching node (protocol gateways, log shippers, device agents).
- **Job / CronJob:** run-to-completion and scheduled tasks.
- **Service / Ingress / Gateway API:** stable endpoints and traffic routing.
- **ConfigMap / Secret:** configuration and credentials.
- **PersistentVolume / PersistentVolumeClaim / StorageClass:** persistent storage abstraction.
- **NetworkPolicy:** pod-level firewalling.
- **CustomResourceDefinition (CRD) and Operators:** extend the API with domain objects (for example devices, upgrade plans).

### Why Standard Kubernetes Strains at the Edge

Upstream Kubernetes assumes a data center: reliable low-latency networking, ample RAM, and operators present. Edge deployments violate these assumptions:

| Edge constraint | Effect on vanilla Kubernetes |
| --- | --- |
| Limited RAM and CPU (1–8 GB, 2–8 cores) | Control plane plus etcd plus add-ons consume a substantial share of the node |
| Slow or wear-limited storage (eMMC, SD) | etcd is fsync-intensive; heavy write load shortens flash life |
| Intermittent or high-latency WAN | Remote kubelets lose contact with the API server; node-not-ready evictions can trigger unwanted rescheduling |
| Many small sites | One control plane per site multiplies management overhead |
| Heterogeneous architectures | Multi-arch images and varied kernel features |
| Physical exposure | Larger attack surface; theft or tampering is possible |
| OT network adjacency | Needs secondary interfaces, L2 protocols, host networking, determinism |
| No on-site administrators | Updates, certificate rotation, and recovery must be automatic |

### K3s

#### Design Characteristics

- **Single binary** that bundles the API server, scheduler, controller manager, kubelet, kube-proxy, containerd, and supporting tools. Download size is on the order of tens of MB (exact size varies by release).
- **Reduced footprint:** legacy, alpha, and in-tree cloud-provider and storage code paths are removed or replaced.
- **Pluggable datastore through kine:** an etcd-API shim that lets the API server use **SQLite** (default for a single server), **embedded etcd** (HA), or an **external datastore** (PostgreSQL, MySQL/MariaDB, or etcd).
- **Batteries included, and optional:** Flannel CNI, CoreDNS, Traefik ingress, a ServiceLB (Klipper) load balancer, the local-path storage provisioner, metrics-server, and a Helm controller. Each can be disabled.
- **Server and agent roles:** servers run the control plane (and by default also run workloads); agents run only the node components.
- **Auto-deploying manifests:** YAML placed under `/var/lib/rancher/k3s/server/manifests` is applied automatically, and `HelmChart` resources are reconciled by the built-in Helm controller.
- **Air-gapped operation:** images can be preloaded from `/var/lib/rancher/k3s/agent/images/`, and registries and mirrors are configured through `/etc/rancher/k3s/registries.yaml`.
- **Multi-architecture support:** amd64, arm64, and armv7 builds.

Documented minimum requirements are modest (on the order of a couple of GB of RAM for a server node and less for agents), but real consumption depends on workload count, add-ons, and datastore. [Inference] Plan headroom through measurement on the target hardware.

#### Process Architecture

```mermaid
flowchart TD
    subgraph SERVER["K3s server process"]
        SUP[Supervisor and tunnel proxy]
        API[kube-apiserver]
        SCH[kube-scheduler]
        CM[kube-controller-manager]
        KINE[kine datastore shim]
        DS[(SQLite or embedded etcd or external SQL)]
        HELM[Helm controller and manifest auto-deploy]
        SUP --> API
        API --> KINE --> DS
        API --> SCH
        API --> CM
        API --> HELM
    end
    subgraph AGENT["K3s agent or server node components"]
        KL[kubelet]
        KP[kube-proxy]
        CD[containerd]
        FL[Flannel CNI]
        KL --> CD
        KP --> FL
    end
    SERVER -- "6443 API and tunnel" --- AGENT
    CD --> PODS[Application pods]
    REG[(Registry or air-gapped image tarballs)] --> CD
```

#### Installation and Configuration

**Example: Single-node K3s with pinned version (representative)**

```bash
# Pin the version for reproducibility; replace the placeholder with a tested release
curl -sfL https://get.k3s.io | INSTALL_K3S_VERSION="<pinned-version>" sh -s - server

sudo k3s kubectl get nodes -o wide
sudo cat /etc/rancher/k3s/k3s.yaml          # kubeconfig
sudo cat /var/lib/rancher/k3s/server/node-token   # join token
```

**Example: HA site cluster with embedded etcd (three servers)**

```yaml
# /etc/rancher/k3s/config.yaml on the first server
cluster-init: true
token: "<shared-secret>"
tls-san:
  - k3s-site1.plant.local
node-label:
  - "tier=fog-site"
  - "topology.kubernetes.io/zone=plant1"
disable:
  - traefik
  - servicelb
secrets-encryption: true
write-kubeconfig-mode: "0640"
```

```yaml
# /etc/rancher/k3s/config.yaml on servers 2 and 3
server: https://k3s-site1.plant.local:6443
token: "<shared-secret>"
tls-san:
  - k3s-site1.plant.local
node-label:
  - "tier=fog-site"
```

```yaml
# /etc/rancher/k3s/config.yaml on a line-tier agent with a GPU
server: https://k3s-site1.plant.local:6443
token: "<shared-secret>"
node-label:
  - "tier=fog-line"
  - "accelerator=gpu"
node-taint:
  - "dedicated=realtime:NoSchedule"
```

**Output (representative):**

```text
NAME          STATUS   ROLES                       AGE   VERSION
site-srv-1    Ready    control-plane,etcd,master   12d   v1.xx.x+k3s1
site-srv-2    Ready    control-plane,etcd,master   12d   v1.xx.x+k3s1
site-srv-3    Ready    control-plane,etcd,master   12d   v1.xx.x+k3s1
line-gpu-01   Ready    <none>                      12d   v1.xx.x+k3s1
```

Flag names, defaults, and bundled component versions change between K3s releases, so verify against the documentation for the pinned version.

### Alternative Lightweight and Edge-Specific Platforms

| Platform | Approach | Notes |
| --- | --- | --- |
| **K3s** | Single-binary certified distribution | Full Kubernetes API; broadest edge adoption |
| **MicroK8s** | Snap-packaged Kubernetes with add-ons | Canonical; convenient on Ubuntu; supports HA |
| **k0s** | Single-binary, minimal-dependency distribution | Control-plane isolation options |
| **Talos Linux** | Immutable, API-managed OS built for Kubernetes | No SSH or shell; reduces host attack surface |
| **MicroShift** | Red Hat's lightweight OpenShift-derived edge runtime | Targets device-edge with RHEL-based OS |
| **KubeEdge** | Cloud control plane plus lightweight edge agent (EdgeCore) | CNCF project; designed for edge autonomy and device management |
| **OpenYurt** | Non-intrusive extension adding edge autonomy to upstream Kubernetes | CNCF project; node pools, local caching proxy (YurtHub) |
| **SuperEdge** | Edge-oriented extension with edge autonomy and service-group features | Tencent-originated; check project activity before adoption [Unverified] |
| **Cloud-managed hybrid offerings** | Azure Arc-enabled Kubernetes, EKS Anywhere and Hybrid Nodes, Google Distributed Cloud | Vendor-supported; coupling to a cloud provider |
| **Eclipse ioFog** | Edge-native microservice platform with a Kubernetes-integrated control plane | Alternative to the Kubernetes data plane |

Project maturity levels, feature sets, and maintenance status change over time and should be confirmed against current CNCF and vendor documentation.

### Edge Cluster Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" width="100%" role="img" aria-label="Fleet topology for edge orchestration">
<title>Edge Orchestration Fleet Topology (svg_diagram)</title>
\<style\>
.box { stroke: #444; stroke-width: 1.4; rx: 8; }
.t { font-family: sans-serif; font-size: 13px; fill: #111; }
.s { font-family: sans-serif; font-size: 11px; fill: #333; }
.h { font-family: sans-serif; font-size: 16px; font-weight: bold; fill: #111; }
.a { stroke: #666; stroke-width: 1.5; fill: none; marker-end: url(#ak); }
.d { stroke: #888; stroke-width: 1.3; fill: none; stroke-dasharray: 5,4; marker-end: url(#ak); }
\</style\>
<text x="390" y="24" text-anchor="middle" class="h">Edge Orchestration Fleet Topology (svg_diagram)</text>
<rect class="box" x="40" y="45" width="700" height="110" fill="#dbeafe" />
<text x="55" y="68" class="t" font-weight="bold">Central / Cloud management plane</text>
<rect class="box" x="60" y="80" width="150" height="62" fill="#ffffff" />
<text x="72" y="102" class="t" font-weight="bold">Git repository</text>
<text x="72" y="120" class="s">Desired state, charts</text>
<rect class="box" x="235" y="80" width="150" height="62" fill="#ffffff" />
<text x="247" y="102" class="t" font-weight="bold">Fleet manager</text>
<text x="247" y="120" class="s">Rancher / Fleet / Argo CD</text>
<rect class="box" x="410" y="80" width="150" height="62" fill="#ffffff" />
<text x="422" y="102" class="t" font-weight="bold">Registry + CI</text>
<text x="422" y="120" class="s">Signed multi-arch images</text>
<rect class="box" x="585" y="80" width="140" height="62" fill="#ffffff" />
<text x="597" y="102" class="t" font-weight="bold">Observability</text>
<text x="597" y="120" class="s">Metrics, logs, alerts</text>
<rect class="box" x="40" y="195" width="330" height="190" fill="#dcfce7" />
<text x="55" y="218" class="t" font-weight="bold">Site A: HA K3s cluster (fog-site)</text>
<rect class="box" x="55" y="232" width="95" height="50" fill="#ffffff" />
<text x="62" y="253" class="s">Server 1 (etcd)</text>
<rect class="box" x="160" y="232" width="95" height="50" fill="#ffffff" />
<text x="167" y="253" class="s">Server 2 (etcd)</text>
<rect class="box" x="265" y="232" width="95" height="50" fill="#ffffff" />
<text x="272" y="253" class="s">Server 3 (etcd)</text>
<rect class="box" x="55" y="300" width="145" height="65" fill="#ffffff" />
<text x="62" y="320" class="s">Agent: line GPU node</text>
<text x="62" y="336" class="s">Inference, soft real-time</text>
<rect class="box" x="215" y="300" width="145" height="65" fill="#ffffff" />
<text x="222" y="320" class="s">Agent: gateway node</text>
<text x="222" y="336" class="s">OT NIC, protocol bridges</text>
<rect class="box" x="410" y="195" width="330" height="190" fill="#fef9c3" />
<text x="425" y="218" class="t" font-weight="bold">Site B and C: single-node K3s (fog-line)</text>
<rect class="box" x="425" y="232" width="145" height="65" fill="#ffffff" />
<text x="432" y="252" class="s">Industrial PC, K3s server+agent</text>
<text x="432" y="268" class="s">SQLite datastore</text>
<text x="432" y="284" class="s">Local registry mirror</text>
<rect class="box" x="585" y="232" width="140" height="65" fill="#ffffff" />
<text x="592" y="252" class="s">Autonomous when</text>
<text x="592" y="268" class="s">WAN is down</text>
<rect class="box" x="425" y="312" width="300" height="55" fill="#ffffff" />
<text x="437" y="333" class="s">Pull-based GitOps agent reconciles from central repo</text>
<text x="437" y="349" class="s">on a schedule; applies last-known state offline</text>
<rect class="box" x="40" y="420" width="700" height="80" fill="#fee2e2" />
<text x="55" y="443" class="t" font-weight="bold">OT layer: PLCs, drives, sensors, cameras (deterministic control stays here)</text>
<text x="55" y="463" class="s">OPC UA / Modbus / PROFINET / EtherCAT / CAN, with hard real-time loops outside the orchestrator</text>
<path class="d" d="M135,142 L135,195" />
<path class="d" d="M310,142 L240,195" />
<path class="d" d="M485,142 L560,195" />
<path class="a" d="M205,385 L205,420" />
<path class="a" d="M575,385 L575,420" />
<text x="145" y="175" class="s">pull / reconcile</text>
</svg>

| Topology | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| **A. Single-node cluster per site or line** | One K3s server+agent on an industrial PC, SQLite datastore | Simplest; fully autonomous; no quorum | Node is a single point of failure; no live failover | Gateways, small cells |
| **B. Small HA cluster per site** | Three K3s servers (embedded etcd) plus agents | Tolerates one server failure; rolling maintenance | Needs a reliable LAN and three capable nodes | Plant-level fog tier |
| **C. Central control plane, remote workers** | Cloud API server manages WAN-attached edge nodes | One cluster to manage | Fragile under WAN loss; heartbeat and eviction behavior must be tuned; higher latency to API | Rarely recommended for plants without edge-autonomy extensions |
| **D. Edge-autonomy extension** | KubeEdge or OpenYurt manages edge nodes from the cloud with local metadata caching | Edge nodes keep running through disconnections; cloud-managed | Extra components; divergence from stock Kubernetes behavior | Large fleets of small remote nodes |
| **E. Fleet of independent clusters + GitOps** | Many small clusters (A or B) reconciled from Git via Fleet, Argo CD, or Flux | Strong failure isolation; scalable | Needs fleet tooling, inventory, and observability | Multi-site manufacturing |

[Inference] For most Industry 4.0 plants, topology A or B combined with E (autonomous per-site clusters managed through GitOps) gives the best fit, because control and local analytics should not depend on WAN availability.

### Control-Plane Availability and Capacity Math

**etcd quorum.** A cluster of $n$ voting members requires a quorum of

$$q = \left\lfloor \frac{n}{2} \right\rfloor + 1$$

and tolerates $f = n - q = \left\lfloor \frac{n-1}{2} \right\rfloor$ failures. Three servers tolerate 1 failure, five tolerate 2, and an even number gives no gain over the next lower odd number (four servers still tolerate only 1). With two servers, either failure halts writes. Embedded etcd also expects low-latency, reliable links between members, so stretching one etcd cluster across a WAN is discouraged.

**Allocatable resources per node.** The scheduler places pods against allocatable capacity:

$$A = C_{node} - R_{kube} - R_{system} - T_{evict}$$

where $C_{node}$ is total node capacity, $R_{kube}$ and $R_{system}$ are reservations for Kubernetes daemons and the OS, and $T_{evict}$ is the hard-eviction threshold. A node admits pods while

$$\sum_{p \in \text{pods}} \text{request}_p \le A$$

For example, a node with 8 GiB RAM, 1 GiB reserved for the OS and K3s, and a 200 MiB eviction threshold has about 6.8 GiB allocatable. Pods whose memory *requests* sum beyond that are left Pending, even if their actual use is lower.

**Time to eviction after a node loses contact.** With default settings, a pod on a node that stops reporting is evicted after roughly

$$T_{evict\_pod} \approx T_{grace} + T_{tol}$$

where $T_{grace}$ is the `node-monitor-grace-period` (default 40 s) and $T_{tol}$ is the pod's `tolerationSeconds` for the `not-ready` and `unreachable` taints (default 300 s, added by the `DefaultTolerationSeconds` admission plugin). Roughly 340 s elapses before replacement pods are created elsewhere. Defaults vary by version, so confirm for the target release.

**Failure budget for rolling upgrades.** With $N$ agent nodes and a one-node-at-a-time upgrade (concurrency 1), total upgrade time is approximately

$$T_{upgrade} \approx N \cdot (T_{drain} + T_{replace} + T_{ready})$$

which motivates larger concurrency inside a site only when the workload can tolerate it (see PodDisruptionBudgets below).

### Scheduling and Placement at the Edge

Kubernetes scheduling is a **filter-then-score** pipeline: filters remove nodes that cannot host the pod (resource, taint, affinity violations), and scores rank the remainder. Edge placement policy is expressed with:

| Mechanism | Edge use |
| --- | --- |
| **Node labels and `nodeSelector`** | Tier (`tier=fog-line`), hardware (`accelerator=gpu`), site, architecture |
| **Node affinity** | Preferred and required placement rules with set operators |
| **Taints and tolerations** | Reserve nodes for specific workloads (for example real-time) and keep general pods off |
| **Pod anti-affinity / topology spread constraints** | Spread replicas across hosts or zones |
| **PriorityClass and preemption** | Ensure critical pods displace lower-priority work under pressure |
| **Resource requests and limits** | Drive QoS class (Guaranteed, Burstable, BestEffort) and eviction order |
| **DaemonSet** | Per-node agents such as protocol gateways and log collectors |
| **Extended resources and device plugins** | Expose GPUs (`nvidia.com/gpu`), NPUs, or other hardware as schedulable counts |
| **PodDisruptionBudget (PDB)** | Limit simultaneous voluntary disruptions during drains and upgrades |
| **Custom schedulers and scheduler plugins** | Latency-aware or data-locality-aware placement beyond defaults [Inference: requires development effort] |

**Example: Latency-sensitive inference pinned to GPU line nodes, with a PDB**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: defect-inference
  namespace: line-b
spec:
  replicas: 2
  selector:
    matchLabels: { app: defect-inference }
  template:
    metadata:
      labels: { app: defect-inference }
    spec:
      priorityClassName: realtime-critical
      nodeSelector:
        tier: fog-line
        accelerator: gpu
      tolerations:
        - key: dedicated
          operator: Equal
          value: realtime
          effect: NoSchedule
      topologySpreadConstraints:
        - maxSkew: 1
          topologyKey: kubernetes.io/hostname
          whenUnsatisfiable: DoNotSchedule
          labelSelector:
            matchLabels: { app: defect-inference }
      containers:
        - name: infer
          image: registry.site.local/defect-inference@sha256:<digest>
          resources:
            requests: { cpu: "2", memory: 2Gi, nvidia.com/gpu: 1 }
            limits:   { cpu: "2", memory: 2Gi, nvidia.com/gpu: 1 }
          readinessProbe:
            httpGet: { path: /healthz, port: 8080 }
            periodSeconds: 5
---
apiVersion: policy/v1
kind: PodDisruptionBudget
metadata:
  name: defect-inference-pdb
  namespace: line-b
spec:
  minAvailable: 1
  selector:
    matchLabels: { app: defect-inference }
```

Using the same value for CPU request and limit (with memory likewise) gives the pod the **Guaranteed** QoS class, which has the lowest eviction risk and is a prerequisite for exclusive CPU assignment (see the real-time section).

**Example: Per-node protocol gateway as a DaemonSet with hardware access**

```yaml
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: serial-gateway
  namespace: ot
spec:
  selector:
    matchLabels: { app: serial-gateway }
  template:
    metadata:
      labels: { app: serial-gateway }
    spec:
      nodeSelector:
        hardware/rs485: "true"
      securityContext:
        runAsNonRoot: true
        runAsUser: 10001
        supplementalGroups: [20]      # group owning the serial device (dialout on Debian-based systems)
      containers:
        - name: gw
          image: registry.site.local/rs485-gateway:1.2.0
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities: { drop: ["ALL"] }
          volumeMounts:
            - { name: tty, mountPath: /dev/ttyUSB0 }
          resources:
            requests: { cpu: 100m, memory: 64Mi }
            limits:   { cpu: 250m, memory: 128Mi }
      volumes:
        - name: tty
          hostPath:
            path: /dev/serial/by-id/usb-FTDI_FT232R_A50285BI-if00-port0
            type: CharDevice
```

Mounting a host device node through `hostPath` bypasses scheduler accounting. Device plugins, or discovery frameworks such as Akri (which exposes leaf devices such as OPC UA servers, ONVIF cameras, and udev devices as Kubernetes resources), give the scheduler awareness of hardware [Inference: maturity varies by device class].

### Networking for Industrial Environments

| Concern | Kubernetes mechanism | Notes |
| --- | --- | --- |
| Pod-to-pod networking | CNI (Flannel VXLAN or host-gw in K3s by default; Calico; Cilium) | Overlay encapsulation adds overhead and latency |
| Encrypted inter-node traffic | Flannel WireGuard backend (`--flannel-backend=wireguard-native`), Cilium or Calico WireGuard | Useful when nodes communicate across untrusted segments |
| Service exposure | ClusterIP, NodePort, LoadBalancer via MetalLB or ServiceLB, Ingress or Gateway API | Industrial protocols (MQTT, OPC UA, Modbus) are TCP/UDP services, not HTTP |
| Secondary OT interface | **Multus** CNI with macvlan, ipvlan, or host-device attachments | Gives a pod a second NIC on the OT VLAN |
| L2 discovery and multicast | `hostNetwork: true` or macvlan attachments | Pod networks do not forward broadcast or multicast to the physical LAN |
| Microsegmentation | `NetworkPolicy` (enforced by CNI or K3s's embedded policy controller) | Align with IEC 62443 zones and conduits |
| Time-critical flows | Host networking or SR-IOV; TSN configured on the host NIC | Overlays, veth pairs, and NAT add jitter [Inference: quantify per platform] |

**Example: Multus attachment to the OT VLAN**

```yaml
apiVersion: k8s.cni.cncf.io/v1
kind: NetworkAttachmentDefinition
metadata:
  name: ot-macvlan
  namespace: ot
spec:
  config: |
    {
      "cniVersion": "0.3.1",
      "type": "macvlan",
      "master": "eth1",
      "mode": "bridge",
      "ipam": {
        "type": "static"
      }
    }
---
apiVersion: v1
kind: Pod
metadata:
  name: opcua-client
  namespace: ot
  annotations:
    k8s.v1.cni.cncf.io/networks: |
      [{"name": "ot-macvlan", "ips": ["192.168.10.50/24"]}]
spec:
  containers:
    - name: client
      image: registry.site.local/opcua-client:2.0.1
```

**Example: Default-deny with an explicit allow rule**

```yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: default-deny-all
  namespace: ot
spec:
  podSelector: {}
  policyTypes: [Ingress, Egress]
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-opcua-to-broker
  namespace: ot
spec:
  podSelector:
    matchLabels: { app: opcua-collector }
  policyTypes: [Egress]
  egress:
    - to:
        - podSelector:
            matchLabels: { app: mqtt-broker }
      ports:
        - { protocol: TCP, port: 1883 }
    - to:                                   # allow DNS
        - namespaceSelector: {}
          podSelector:
            matchLabels: { k8s-app: kube-dns }
      ports:
        - { protocol: UDP, port: 53 }
```

Whether egress to the OT VLAN from a Multus-attached interface is subject to `NetworkPolicy` depends on the CNI configuration, because policies generally apply to the primary interface only. Verify enforcement for secondary interfaces.

### Storage and Data Persistence

| Option | Characteristics | Edge suitability |
| --- | --- | --- |
| **local-path provisioner** (K3s default) | Directories on the node's filesystem | Simple; no replication; data is bound to the node |
| **Local PersistentVolumes (static)** | Pre-provisioned disks with node affinity | Predictable performance for databases on dedicated disks |
| **Longhorn** | Replicated block storage across nodes | Good for 3+ node site clusters; uses CPU, RAM, and network |
| **OpenEBS (LocalPV, Mayastor)** | Local or replicated engines | Choose engine to match hardware |
| **Rook-Ceph** | Full distributed storage | Heavyweight for small edge clusters |
| **External NAS or object storage** | NFS, S3-compatible | Depends on LAN reliability |

Edge-specific guidance: place etcd and high-write workloads on durable, wear-resistant media; limit log verbosity and retention; use `emptyDir` with `medium: Memory` for churn; and put the store-and-forward queue of a local MQTT broker on a persistent volume so messages survive restarts and WAN loss. Flash-wear life can be estimated as

$$L = \frac{E_{TBW}}{W_{daily} \cdot A_w}$$

where $E_{TBW}$ is rated endurance, $W_{daily}$ is data written per day, and $A_w$ is write amplification. These are planning estimates, not guarantees.

### Resilience to Intermittent Connectivity

The behavior depends on topology:

- **Topologies A, B, E (local control plane):** the API server and kubelets share the site LAN. A WAN loss only interrupts GitOps pulls, image pulls from remote registries, and telemetry upload. Workloads keep running, and the cluster continues to schedule and heal locally. The remaining work is local registry mirrors, local buffering of telemetry, and a GitOps agent that tolerates being offline.
- **Topology C (remote workers):** if kubelets lose the API server, the node controller marks them `NotReady` and, after tolerations expire, evicts pods and recreates them elsewhere, which is usually unwanted when the node is healthy but isolated. Mitigations include longer `tolerationSeconds`, `StatefulSet`-style semantics, static pods (kubelet-managed manifests that continue running without an API server), and edge-autonomy extensions.
- **Topology D (KubeEdge, OpenYurt):** these platforms cache the desired state and metadata on the edge node so that pods can restart after a reboot even while disconnected.

**Example: Extending eviction tolerance for remote-worker nodes**

```yaml
tolerations:
  - key: node.kubernetes.io/unreachable
    operator: Exists
    effect: NoExecute
    tolerationSeconds: 3600
  - key: node.kubernetes.io/not-ready
    operator: Exists
    effect: NoExecute
    tolerationSeconds: 3600
```

**Edge-autonomy platforms:**

- **KubeEdge** splits the system into **CloudCore** (cloud side: CloudHub, EdgeController, DeviceController) and **EdgeCore** (node side: EdgeHub, MetaManager with a local SQLite cache, a lightweight kubelet-equivalent called Edged, DeviceTwin, EventBus for MQTT). Cloud and edge communicate over WebSocket or QUIC, and EdgeCore continues running local pods during disconnection. It provides `Device` and `DeviceModel` CRDs and protocol "mappers" (for example Modbus, OPC UA, Bluetooth) for IoT device management. Its sub-project Sedna targets edge-cloud collaborative AI such as incremental learning and joint inference [Unverified: confirm current sub-project status].
- **OpenYurt** keeps upstream kubelets and adds **YurtHub**, a per-node proxy that caches API responses so the node survives disconnections, together with **NodePool** abstractions for managing groups of edge nodes and workload types that deploy across pools. Components and CRD names have changed between releases, so check current docs.

### Fleet Management and GitOps

Managing many clusters through imperative `kubectl` commands does not scale. The standard approach is **pull-based GitOps**: the desired state of each cluster is stored in Git, and an in-cluster agent continuously reconciles toward it. This suits sites behind firewalls, because no inbound connectivity to the plant is required.

| Tool | Role |
| --- | --- |
| **Flux** | Source, Kustomize, and Helm controllers reconciling from Git, OCI artifacts, or buckets |
| **Argo CD** | Application-centric GitOps with UI; ApplicationSets generate apps per cluster |
| **Fleet (SUSE/Rancher)** | Designed for large cluster counts; cluster groups and targeted bundles |
| **Rancher** | Multi-cluster management UI/API; provisions K3s and RKE2 clusters |
| **Cluster API** | Declarative cluster lifecycle management |
| **Karmada, Open Cluster Management** | Multi-cluster scheduling and policy propagation |
| **Open Policy Agent Gatekeeper, Kyverno** | Admission policy enforcement, uniform across the fleet |

**Example: Flux configuration for a site cluster**

```yaml
apiVersion: source.toolkit.fluxcd.io/v1
kind: GitRepository
metadata:
  name: fleet-config
  namespace: flux-system
spec:
  interval: 5m
  url: ssh://git@git.example.com/plant/fleet-config.git
  ref:
    branch: main
  secretRef:
    name: flux-deploy-key
---
apiVersion: kustomize.toolkit.fluxcd.io/v1
kind: Kustomization
metadata:
  name: site-a
  namespace: flux-system
spec:
  interval: 10m
  path: ./sites/site-a
  prune: true
  sourceRef:
    kind: GitRepository
    name: fleet-config
  healthChecks:
    - apiVersion: apps/v1
      kind: Deployment
      name: defect-inference
      namespace: line-b
  timeout: 5m
```

**Example: Helm chart deployed through the K3s built-in Helm controller**

```yaml
apiVersion: helm.cattle.io/v1
kind: HelmChart
metadata:
  name: mosquitto
  namespace: kube-system
spec:
  repo: https://helm.example.com/charts
  chart: mosquitto
  version: 0.4.2
  targetNamespace: ot
  createNamespace: true
  valuesContent: |-
    persistence:
      enabled: true
      size: 2Gi
    resources:
      limits: { cpu: 500m, memory: 128Mi }
```

```mermaid
sequenceDiagram
    participant DEV as Engineer
    participant GIT as Git repository
    participant CI as CI pipeline
    participant REG as Registry
    participant AG as Site GitOps agent
    participant K as Site K3s API server
    participant HC as Health checks
    DEV->>GIT: Merge change (new image digest, canary ring)
    GIT->>CI: Trigger build and test
    CI->>REG: Push signed multi-arch image
    CI->>GIT: Update manifest with new digest
    AG->>GIT: Poll on interval
    AG->>K: Apply changed manifests
    K->>K: Rolling update, PDB respected
    K-->>HC: Readiness and liveness probes
    alt Healthy
        AG->>GIT: Report status for the ring
        Note over DEV,AG: Next ring becomes eligible
    else Unhealthy
        AG->>K: Halt and roll back to previous revision
        AG->>GIT: Report failure, ring is blocked
    end
```

**Rollout patterns:** ring-based deployment (lab, pilot line, one site, all sites), health-gated progression, pinned image digests, and separate Git branches or directories per environment.

### Cluster Lifecycle and Upgrades

- **K3s system-upgrade-controller:** a Kubernetes-native controller that upgrades K3s on nodes using `Plan` resources, one node group at a time, with cordon and drain handling.
- **Immutable or A/B host operating systems** (Talos, Ubuntu Core, balenaOS-style, ostree-based) pair well with orchestrators because the OS image and cluster version are updated atomically with rollback.
- **Kured** can coordinate node reboots after OS patching.
- **Version skew:** the Kubernetes version-skew policy limits how far kubelets may lag behind the API server, so sequence upgrades servers first, then agents.
- **Certificate rotation:** K3s rotates certain certificates automatically on restart when they are near expiry, but verify behavior for the pinned version and monitor expiry.
- **Backup and recovery:** K3s with embedded etcd supports scheduled snapshots (`etcd-snapshot`) with optional S3 targets, and SQLite deployments need file-level backups. Test restore procedures, because a restored control plane in an offline site must be reachable by agents.

**Example: Rolling K3s upgrade with a Plan**

```yaml
apiVersion: upgrade.cattle.io/v1
kind: Plan
metadata:
  name: k3s-server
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
  version: <target-k3s-version>
---
apiVersion: upgrade.cattle.io/v1
kind: Plan
metadata:
  name: k3s-agent
  namespace: system-upgrade
spec:
  concurrency: 1
  cordon: true
  serviceAccountName: system-upgrade
  prepare:
    image: rancher/k3s-upgrade
    args: ["prepare", "k3s-server"]     # wait for the server plan to complete first
  nodeSelector:
    matchExpressions:
      - { key: node-role.kubernetes.io/control-plane, operator: DoesNotExist }
  upgrade:
    image: rancher/k3s-upgrade
  version: <target-k3s-version>
```

### Real-Time and Deterministic Considerations

Kubernetes schedules *containers*, not deadlines. It provides no end-to-end timing guarantee, and the container shares the host kernel scheduler. Hard real-time control (for example servo loops with 100 µs to 1 ms cycles) generally remains on PLCs, drives, or dedicated real-time partitions. Kubernetes suits **soft real-time and supervisory workloads**: analytics, vision inference, data pipelines, MES connectors, and, in virtualized-PLC architectures, controllers with deterministic networking and a tuned host.

Mechanisms for reducing jitter on a Kubernetes node:

| Technique | Purpose |
| --- | --- |
| **Guaranteed QoS** (requests equal limits) | Prerequisite for exclusive CPU assignment; protects against eviction |
| **kubelet CPU Manager `static` policy** | Pins integer-CPU Guaranteed pods to exclusive cores |
| **Topology Manager** | Aligns CPU, memory, and device allocation to the same NUMA node |
| **Memory Manager and HugePages** | NUMA-aware memory and fixed pages |
| **Host tuning** | `PREEMPT_RT` kernel, `isolcpus`/`nohz_full`/`rcu_nocbs`, IRQ affinity, disabled frequency scaling on isolated cores |
| **Dedicated nodes** | Taint real-time nodes so best-effort workloads cannot interfere |
| **Host networking / SR-IOV / TSN** | Avoid overlay and NAT jitter on time-critical traffic |
| **`SCHED_FIFO` threads inside pods** | Requires suitable capabilities (`SYS_NICE`) and limits; verify it is permitted by policy |
| **Measurement** | `cyclictest`, latency histograms under load, p99 and max latency tracking |

**Example: K3s kubelet settings for exclusive CPUs (agent configuration)**

```yaml
kubelet-arg:
  - "cpu-manager-policy=static"
  - "reserved-cpus=0,1"
  - "topology-manager-policy=single-numa-node"
```

Changing the CPU manager policy on a node with existing state requires clearing the kubelet's CPU manager state file and restarting. The exact procedure is version-dependent. Safety-rated functions (for example SIL-capable) on general-purpose orchestration infrastructure require a certified platform and consideration of IEC 61508, IEC 62061, or ISO 13849.

### Security

| Layer | Controls |
| --- | --- |
| **API access** | RBAC with least privilege; short-lived credentials; OIDC integration; audit logging |
| **Secrets** | Enable secrets encryption at rest (`secrets-encryption` in K3s); external secret stores (Vault, cloud KMS) through operators; avoid secrets in Git unless encrypted (SOPS, Sealed Secrets) |
| **Pod hardening** | Pod Security Admission (`restricted` or `baseline`), non-root users, read-only root filesystem, dropped capabilities, seccomp `RuntimeDefault` |
| **Policy** | Kyverno or Gatekeeper for rules such as "no privileged pods", "images must be signed", "only approved registries" |
| **Supply chain** | Signed images (cosign) with verification at admission, pinned digests, SBOMs, vulnerability scanning |
| **Network** | Default-deny `NetworkPolicy`, namespace isolation, mutual TLS through a service mesh where justified, WireGuard between nodes |
| **Node and host** | Minimal immutable OS, secure boot, TPM-backed disk encryption, disabled SSH or restricted bastions, CIS Kubernetes benchmark hardening (K3s publishes a hardening guide) |
| **Physical exposure** | Tamper detection; assume nodes may be stolen, so protect join tokens and kubeconfigs, and make credentials revocable |
| **Segmentation** | Map clusters, namespaces, and networks to IEC 62443 zones and conduits |
| **Observability for security** | Falco or equivalent runtime detection; centralized audit logs |

**Example: Enforcing the restricted Pod Security Standard on a namespace**

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: line-b
  labels:
    pod-security.kubernetes.io/enforce: restricted
    pod-security.kubernetes.io/enforce-version: latest
```

Workloads that need device access or host networking (protocol gateways) cannot satisfy `restricted`, so isolate them in a dedicated namespace with `baseline` or a documented exception, and compensate with narrow RBAC and network policy.

### Observability

- **Metrics:** metrics-server (bundled in K3s) for `kubectl top` and HPA; Prometheus-compatible collectors (kube-state-metrics, node exporter, cAdvisor via kubelet) with a lightweight agent such as Prometheus in agent mode, Grafana Alloy, or an OpenTelemetry Collector forwarding with remote-write.
- **Logs:** node-level collectors (Fluent Bit, Vector, OpenTelemetry Collector) with disk-backed buffering and rate limits, since unbounded logs can exhaust flash on small nodes.
- **Traces:** OpenTelemetry for request tracing across microservices.
- **Fleet health signals:** node readiness, pod restart counts, OOM kills, etcd fsync latency, certificate expiry, GitOps reconciliation lag, image pull failures, and disk pressure.
- **Offline behavior:** collectors must buffer during WAN outages and drain afterward, with a sensible retention cap.

Typical **alert rules** for edge fleets are node `NotReady` for more than a threshold, etcd leader changes or slow fsync, pods in `CrashLoopBackOff`, disk usage above a threshold, GitOps drift or failed reconciliation, and expiring certificates.

### Operators, CRDs, and Industrial Extensions

The Kubernetes API is extensible, which allows OT concepts to become first-class objects:

- **Device management:** KubeEdge `Device`/`DeviceModel` CRDs; Akri `Configuration`/`Instance` resources for discovered devices.
- **Virtualized PLCs and soft controllers:** containerized IEC 61131-3 runtimes, with deterministic networking and real-time host tuning as described above.
- **Digital twins:** twin runtimes deployed per line with synchronization to higher tiers.
- **Industrial data pipelines:** MQTT brokers, OPC UA aggregators, stream processors, and time-series databases managed as Helm charts or operators.
- **ML lifecycle:** model-serving frameworks (KServe, Triton Inference Server), with model artifacts versioned and rolled out by GitOps.
- **Autoscaling:** Horizontal Pod Autoscaler on CPU, memory, or custom metrics; KEDA event-driven scaling from MQTT, Kafka, or queue depth; Vertical Pod Autoscaler for right-sizing. Autoscaling on fixed-capacity edge hardware is bounded by node capacity, so the practical benefit is workload prioritization more than elasticity.

### Practical Example: Plant Fog Tier with K3s and GitOps

**Scenario:** A plant has two production lines and a small server room. Each line needs local vision inference with an 80 ms deadline, OPC UA collection from PLCs, a local MQTT broker with store-and-forward, and rollout of new models from the cloud. Production must continue during WAN outages.

**Architecture decisions:**

| Decision | Choice | Rationale |
| --- | --- | --- |
| Cluster topology | One 3-server HA K3s cluster in the server room, with line GPU nodes as agents on the same LAN | Local control plane; tolerates one server failure; no WAN dependency |
| Control plane datastore | Embedded etcd on SSD | HA; avoids SQLite single-server limit |
| Node roles | Labels `tier=fog-site` (servers), `tier=fog-line` (line nodes), `accelerator=gpu`; taint `dedicated=realtime` on inference nodes | Explicit placement and isolation |
| OT access | Multus macvlan on the OT VLAN for the collector only; `NetworkPolicy` default deny | Limit OT exposure |
| Registry | Site-local registry mirror seeded through GitOps, with images pinned by digest | Offline-capable updates, reduced WAN usage |
| Deployment | Flux pulling from a central Git repo, with a pilot ring (Line A) before Line B | Staged rollout and rollback |
| Observability | Local Prometheus agent + Alloy/OTel Collector with disk buffer, forwarding to the central platform | Visibility without WAN dependency |
| Real-time | Hard control stays on PLCs; inference pods get Guaranteed QoS and static CPU pinning | Soft real-time analytics only in containers |
| Security | Restricted Pod Security on application namespaces; signed images verified by Kyverno; encrypted secrets | Defense in depth |

**Workload mapping:**

| Workload | Kind | Placement | Notes |
| --- | --- | --- | --- |
| `opcua-collector` | Deployment (1 replica) | `tier=fog-site`, Multus OT interface | Publishes to the local broker |
| `mqtt-broker` | StatefulSet (1–3 replicas) | `tier=fog-site` | Persistent volume for queue; bridge to cloud |
| `defect-inference` | Deployment (2 replicas) | `tier=fog-line`, `accelerator=gpu`, tolerates `dedicated=realtime` | PDB `minAvailable: 1`; anti-affinity across GPU nodes |
| `feature-prep` | CronJob | `tier=fog-site` | Nightly aggregation for retraining |
| `otel-collector` | DaemonSet | all nodes | Buffered forwarding |
| `system-upgrade-controller` | Deployment | `tier=fog-site` | Rolling K3s upgrades |

**Latency budget check** (inference path, in ms): capture and ISP 10, ROI crop and encode 5, LAN transfer 5, queue at pod 5, GPU inference 25, result to PLC 5, actuation margin 25, total 80. Because the whole path stays on the plant LAN, the budget does not depend on the WAN. The orchestrator affects the budget only through placement, CPU pinning, and the absence of overlay hops on the critical path.

**Outage behavior:**

1. The WAN fails. Flux cannot reach Git, so the last applied state stays in force and no workloads change.
2. Inference and OPC UA collection continue, because they depend only on the LAN-local control plane and registry mirror.
3. The MQTT broker queues outbound messages on its persistent volume, and the telemetry collector buffers logs and metrics up to its disk cap.
4. When the WAN returns, Flux reconciles any pending changes, the broker bridge drains queued messages, and collectors flush buffers.

**Verification commands:**

```bash
kubectl get nodes -L tier,accelerator
kubectl -n line-b get pods -o wide
kubectl -n line-b describe pod -l app=defect-inference | grep -E "QoS|Node:|Events" -A3
kubectl -n flux-system get kustomizations
kubectl get pdb -A
kubectl top nodes
```

**Output (representative):**

```text
NAME          STATUS   ROLES                       TIER        ACCELERATOR
site-srv-1    Ready    control-plane,etcd,master   fog-site
site-srv-2    Ready    control-plane,etcd,master   fog-site
site-srv-3    Ready    control-plane,etcd,master   fog-site
line-gpu-01   Ready    <none>                      fog-line    gpu
line-gpu-02   Ready    <none>                      fog-line    gpu

NAME             READY   STATUS      AGE
site-a           True    Applied revision: main@sha1:3f9c1d2
```

### Evaluation Metrics

| Metric | Description |
| --- | --- |
| Control-plane availability | Fraction of time the API server accepts writes per site |
| Pod scheduling latency | Time from creation to running; includes image pull on cold nodes |
| Recovery time | Time to restore service after a pod, node, or server failure |
| Rollout success rate and rollback frequency | Quality of the release process |
| Drift and reconciliation lag | Difference between Git and live state |
| Resource overhead | CPU, RAM, and disk used by the orchestration layer itself |
| Application tail latency (p95, p99, max) | Deadline compliance under orchestrator activity such as drains and upgrades |
| WAN independence | Behavior and error rate during induced WAN outages |
| Fleet-wide version skew | Number of sites on each Kubernetes, K3s, and image version |
| Security posture | Policy violations, unsigned images, expiring certificates |

### Challenges and Trade-offs

| Challenge | Description | Mitigation |
| --- | --- | --- |
| Control-plane overhead on small nodes | API server, datastore, and add-ons compete with workloads | K3s, disable unused add-ons, reserve resources, dedicate nodes |
| etcd sensitivity to storage and network | Slow fsync or jitter causes leader instability | SSD media, LAN-only members, monitoring of etcd latency |
| Cluster sprawl | Many small clusters are hard to inventory and secure | Fleet tooling, standard base images and policies, automated onboarding |
| Intermittent connectivity | Remote workers get evicted or detached | Local control planes, edge-autonomy extensions, tuned tolerations |
| Upgrade risk | Unattended upgrades can strand a site | Staged rings, health gates, A/B OS, tested rollback, backups |
| Real-time determinism | Shared kernel, overlay networking, and control-plane churn add jitter | RT kernel, CPU isolation, host networking, keep hard real-time outside |
| Hardware heterogeneity | ARM/x86, GPUs, varied kernels | Multi-arch images, node labels, device plugins, tested hardware matrix |
| OT protocol fit | L2 discovery and multicast do not map to pod networking | Multus, host networking, protocol gateways |
| Skills and operational complexity | Kubernetes has a steep learning curve | Opinionated platform team, golden paths, simplified distributions, or Compose for tiny nodes |
| Supply-chain and secret handling | Larger attack surface than a single appliance | Signing, admission policy, encrypted secrets, SBOMs |
| Overkill for small deployments | One or two containers on one gateway may not need Kubernetes | Docker Compose plus systemd, or a managed edge runtime |

### Design Guidelines

1. **Choose the smallest orchestration that meets the requirement:** Compose for a single gateway, K3s for multi-service or multi-node sites, edge-autonomy extensions for large remote fleets.
2. **Keep the control plane local to the site** whenever production must survive WAN loss.
3. **Use an odd number of control-plane servers** (one for simple sites, three for HA) and keep etcd members on a reliable LAN.
4. **Make everything declarative and Git-driven,** with image digests pinned and rollouts staged through rings.
5. **Encode placement with labels, taints, and affinities** reflecting tier, hardware, and criticality, and keep real-time nodes dedicated.
6. **Set requests and limits on every pod, and PDBs for replicated services,** so drains and upgrades do not break availability.
7. **Keep hard real-time and safety functions outside general-purpose orchestration** or on certified, partitioned platforms.
8. **Segment networks and namespaces to match IEC 62443 zones,** with default-deny policies and narrowly scoped OT access.
9. **Plan for offline operation:** local registry mirrors, buffered telemetry, preloaded images, and tested outage behavior.
10. **Validate on target hardware** with representative load, including upgrade, power-loss, node-failure, and WAN-outage scenarios.

**Conclusion**

Kubernetes provides a declarative, self-healing orchestration layer that unifies deployment across the Edge–Fog–Cloud continuum, and K3s and related edge platforms reduce its footprint and operational burden to fit plant-floor hardware. Effective edge orchestration combines a local control plane per site, GitOps-driven fleet management, explicit placement policy, hardened and signed workloads, OT-aware networking, and a clear boundary between orchestrated soft real-time workloads and deterministic control functions. Distribution features, defaults, and project maturity evolve across releases, and timing, resource, and availability behavior depend on hardware and configuration, so each design should be validated empirically in the target deployment.

**Next Steps**

- Edge-autonomy architectures in depth: KubeEdge CloudCore/EdgeCore and OpenYurt YurtHub internals
- Multi-cluster scheduling and policy with Karmada and Open Cluster Management
- Cilium and eBPF networking, WireGuard encryption, and Gateway API for industrial traffic
- Multus, SR-IOV, and TSN integration for deterministic pod networking
- Virtual PLC (vPLC) deployment on Kubernetes with PREEMPT_RT and CPU isolation
- Device plugins and Akri for OPC UA, camera, and serial device discovery
- Admission policy engines (Kyverno, Gatekeeper) and image signature verification with cosign
- Immutable cluster operating systems (Talos, Ubuntu Core) and A/B update strategies
- Autoscaling with HPA, VPA, and KEDA for event-driven industrial workloads
- Backup, disaster recovery, and etcd snapshot restore procedures for remote sites
- Cluster API and Rancher/Fleet for large-scale cluster lifecycle management

**Related Topics**

- Containers and Docker on Edge Devices
- Fog Computing and Hierarchical Processing
- Computation Offloading and Workload Placement
- Cloud-Edge Continuum Orchestration
- Deterministic Networking and TSN
- Zero-Trust Security for OT Networks
- Industrial Data Pipelines and Time-Series Databases