## Container Networking for Robotics Workloads


### Overview

**Container networking** is the set of mechanisms that give a container its network identity (interfaces, addresses, routes, DNS, firewall rules) and connect it to other containers, the host, and external networks. A **container** is an isolated Linux process tree. Its network view is isolated by a **network namespace** (`CLONE_NEWNET`), a kernel feature that gives a process its own interfaces, routing tables, and netfilter rules. Container engines (Docker, Podman) and orchestrators (Kubernetes with CNI plugins) differ mainly in how they populate and wire these namespaces.

Robotics workloads stress container networking in ways typical web services do not:

| Robotics characteristic | Networking consequence |
| --- | --- |
| Middleware such as **ROS 2** uses **DDS** with UDP multicast discovery | Default bridge networks do not forward multicast, so nodes in separate containers may not find each other |
| High-rate sensor topics (camera, LiDAR, point clouds) | Throughput, fragmentation, and buffer sizing matter; NAT and bridge hops add overhead |
| Control loops with latency and jitter budgets | Extra network hops, NAT, and user-space proxies can add jitter |
| Shared-memory transports between co-located processes | Require shared IPC namespaces or a common `/dev/shm`, not only a network path |
| Time-critical protocols (EtherCAT, PTP, CAN, industrial fieldbus) | Need layer-2 access or raw sockets that a NAT-ed bridge cannot provide |
| Fleets of robots on shared LANs, Wi-Fi, or cellular links | Discovery traffic scaling, address planning, and intermittent connectivity |
| Mixed trust zones (control network, IT network, cloud) | Segmentation and firewalling between containers and networks |

Latency across a path is the sum of its parts:

$$L_{total} = L_{app} + L_{stack} + \sum_{h=1}^{H} \left( L_{hop,h} + L_{nat,h} \right) + L_{link}$$

where $H$ is the number of virtual hops (veth pair, bridge, overlay). Host networking minimizes $H$ and removes $L_{nat}$, which is why it is common for real-time and discovery-heavy robotics containers. Magnitudes depend on kernel, hardware, and load, so measure on the target.

### Linux Networking Primitives

| Primitive | Role in container networking |
| --- | --- |
| **Network namespace** | Isolated network stack per container (or shared by a pod) |
| **veth pair** | Virtual Ethernet cable; one end in the container namespace, the other on the host (usually attached to a bridge) |
| **Linux bridge** | Software layer-2 switch connecting veth ends and the host |
| **netfilter (iptables / nftables)** | NAT (masquerade, DNAT for published ports), filtering, connection tracking |
| **macvlan / ipvlan** | Sub-interfaces of a physical NIC that give containers their own presence on the LAN |
| **VXLAN / WireGuard** | Encapsulation and tunnels used by overlay networks |
| **tc / qdisc** | Traffic shaping, priorities, and latency emulation |
| **conntrack** | Connection tracking table used by NAT and stateful firewall rules |

**Example** (inspect and create a network namespace by hand)

```bash
# Create a namespace and a veth pair, then connect it to the host
sudo ip netns add robotns
sudo ip link add veth-host type veth peer name veth-ctr
sudo ip link set veth-ctr netns robotns

sudo ip addr add 10.200.0.1/24 dev veth-host
sudo ip link set veth-host up
sudo ip netns exec robotns ip addr add 10.200.0.2/24 dev veth-ctr
sudo ip netns exec robotns ip link set veth-ctr up
sudo ip netns exec robotns ip link set lo up

sudo ip netns exec robotns ping -c1 10.200.0.1
```

**Output** (illustrative)



```
64 bytes from 10.200.0.1: icmp_seq=1 ttl=64 time=0.058 ms
```

Container engines automate exactly this sequence, plus bridge attachment, address assignment, DNS configuration, and NAT rules.

### Network Modes

| Mode | Namespace | Multicast | NAT | Isolation | Typical robotics use |
| --- | --- | --- | --- | --- | --- |
| `bridge` (default) | Own namespace, veth to `docker0` or `podman` bridge | Generally not forwarded between containers or to LAN | Outbound masquerade; inbound via port publishing | Moderate | Web UIs, databases, REST gateways |
| User-defined bridge | Own namespace, custom bridge with embedded DNS | Not forwarded by default | Same as bridge | Moderate, per-network | Multi-container apps that use name resolution |
| `host` | Shares the host namespace | Works as on the host | None | None for networking | DDS discovery, low latency, raw device access |
| `none` | Loopback only | n/a | n/a | Maximum | Offline processing, sandboxed analysis |
| `container:<name>` | Shares another container's namespace | Follows that container | Follows that container | Shared | Sidecars, debugging tools, shared localhost |
| `macvlan` | Own namespace, own MAC on the physical NIC | Works on the LAN segment | None | Layer-2 presence | Containers that must appear as distinct LAN devices |
| `ipvlan` (L2/L3) | Own namespace, shares parent MAC | L2 mode works on segment | None | Similar to macvlan | Switches that limit MAC addresses per port |
| Overlay | Own namespace, VXLAN across hosts | Not forwarded by default | Varies | Per-network | Multi-host Swarm or similar clusters |

```mermaid
flowchart TB
    subgraph HostA["Robot Host"]
        subgraph NSH["Host network namespace"]
            ETH["eth0 (physical NIC)"]
            BR["bridge: docker0 / user-defined"]
        end
        subgraph C1["Container A (bridge mode)"]
            A_ETH["eth0 (veth)"]
        end
        subgraph C2["Container B (bridge mode)"]
            B_ETH["eth0 (veth)"]
        end
        subgraph C3["Container C (host mode)"]
            C_NOTE["uses host eth0 directly"]
        end
        subgraph C4["Container D (macvlan)"]
            D_ETH["eth0 (macvlan child with own MAC/IP)"]
        end
    end
    LAN["Robot LAN / switch"]
    A_ETH --- BR
    B_ETH --- BR
    BR -->|"NAT (iptables/nftables)"| ETH
    C_NOTE --- ETH
    D_ETH --- ETH
    ETH --- LAN
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img" aria-labelledby="nm-title">
<title id="nm-title">Network Mode Selection Trade-offs (svg_diagram)</title>
<rect x="8" y="8" width="804" height="324" rx="10" fill="#f8f9fb" stroke="#444" stroke-width="1.5" />
<text x="410" y="32" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Network Mode Selection Trade-offs (svg_diagram)</text>
<text x="40" y="62" font-family="sans-serif" font-size="12" fill="#333">Higher isolation</text>
<text x="780" y="62" text-anchor="end" font-family="sans-serif" font-size="12" fill="#333">Lower latency / simpler discovery</text>
<line x1="40" y1="72" x2="780" y2="72" stroke="#444" stroke-width="2" marker-end="url(#ar)" />
<rect x="30" y="95" width="110" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="85" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">none</text>
<text x="85" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">loopback only</text>
<rect x="160" y="95" width="130" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="225" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">user bridge</text>
<text x="225" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">DNS by name, NAT</text>
<rect x="310" y="95" width="130" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="375" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">default bridge</text>
<text x="375" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">NAT, no auto DNS</text>
<rect x="460" y="95" width="150" height="70" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="535" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">macvlan / ipvlan</text>
<text x="535" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">own LAN identity</text>
<rect x="630" y="95" width="150" height="70" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="705" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">host</text>
<text x="705" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">no netns isolation</text>
<rect x="30" y="190" width="750" height="120" rx="8" fill="#ede9fe" stroke="#5b21b6" />
<text x="405" y="214" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111">Selection guidance</text>
<text x="405" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">DDS multicast discovery on one Linux host: host mode, or unicast peers / discovery server on a bridge</text>
<text x="405" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Containers that must be distinct LAN devices: macvlan (host cannot reach its own macvlan children by default)</text>
<text x="405" y="278" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Web UIs and REST services: bridge with published ports</text>
<text x="405" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333">Untrusted or offline analysis: none</text>
</svg>

### Bridge Networking

On a bridge network, each container gets a veth pair attached to a Linux bridge. Outbound traffic is masqueraded (source NAT) through the host. Inbound traffic reaches a container only through **published ports**, which the engine implements as DNAT rules (and, in some configurations, a user-space proxy).

**Default bridge versus user-defined bridge** (Docker semantics; Podman's default network behaves like a user-defined network with DNS enabled, and details vary by Podman version and network backend):

| Feature | Default bridge | User-defined bridge |
| --- | --- | --- |
| Name resolution between containers | No automatic DNS (legacy links only) | Embedded DNS resolves container and service names |
| Isolation | All containers share one network | Containers on different networks cannot talk unless attached to both |
| Attach and detach at run time | Requires restart | Supported while running |
| Configurable subnet, gateway, MTU | Limited | Fully configurable |

**Example**

```bash
docker network create \
  --driver bridge \
  --subnet 172.30.0.0/24 \
  --gateway 172.30.0.1 \
  --opt com.docker.network.driver.mtu=1500 \
  robotnet

docker run -d --name planner --network robotnet ghcr.io/example/planner:1.0.0
docker run -d --name ui --network robotnet -p 8080:80 ghcr.io/example/web-ui:1.0.0

# Name resolution works on a user-defined bridge
docker run --rm --network robotnet alpine:3.20 ping -c1 planner
```

Port publishing (`-p HOST:CONTAINER`) binds on all host interfaces by default. Restrict it to a trusted interface when the host is on an untrusted network:

```bash
docker run -d -p 127.0.0.1:8080:80 ghcr.io/example/web-ui:1.0.0
```

Docker manipulates host firewall rules directly, and published ports can bypass rules written in front-end tools such as `ufw`. Use the `DOCKER-USER` chain for custom filtering, and verify behavior for your engine and firewall backend versions.

### Host Networking

With `--network host`, the container shares the host's network namespace. There is no veth pair, no NAT, and no port mapping. A process in the container binding port 7400 binds it on the host.

```bash
docker run --rm -it --network host ros:humble-ros-base \
  bash -c "source /opt/ros/humble/setup.bash && ros2 topic list"
```

| Advantage | Cost |
| --- | --- |
| Multicast discovery works as on the host | No network isolation; the container sees all host interfaces |
| No NAT or bridge hop, lowest latency and jitter | Port conflicts with host services and other containers |
| Raw sockets and network capabilities act on real interfaces (with the right capabilities) | A compromised container can reach services bound to host loopback |
| Simplest configuration for DDS | Not available inside the Docker Desktop VM in the same sense (see Platform Differences) |
| No conntrack overhead | `-p` and per-container firewalling do not apply |

Host networking is fully supported only for Linux engines. On Docker Desktop (macOS, Windows) the container shares the network of the engine's Linux VM, not the physical host, so it does not reach the host's LAN interfaces the same way. Newer Docker Desktop versions offer an optional host-networking feature, so check current documentation.

### Macvlan and Ipvlan

**macvlan** creates virtual interfaces on a parent NIC, each with its own MAC address, so containers appear as separate devices on the physical LAN. **ipvlan** shares the parent's MAC and distinguishes containers by IP, which suits switches or Wi-Fi drivers that limit MAC addresses per port.

```bash
docker network create -d macvlan \
  --subnet=192.168.10.0/24 \
  --gateway=192.168.10.1 \
  --ip-range=192.168.10.192/27 \
  -o parent=eth0 \
  lan-macvlan

docker run -d --name lidar-driver --network lan-macvlan \
  --ip 192.168.10.200 ghcr.io/example/lidar-driver:1.0.0
```

Important behaviors:

- By default the **host cannot communicate with its own macvlan children** over the parent interface, because traffic is not hairpinned. Workaround: create a macvlan sub-interface on the host (`ip link add mac0 link eth0 type macvlan mode bridge`) and route to the container range through it.
- Macvlan generally does not work over most **Wi-Fi** adapters, because access points accept only the station's own MAC. Use ipvlan L2 or L3, or a wired link.
- The `--ip-range` must not overlap with DHCP leases or other devices on the LAN.
- Switch port security that limits MAC addresses per port can block macvlan.
- VLANs: use a VLAN sub-interface as parent (`-o parent=eth0.20`) to place containers on a specific VLAN.

### Multicast, Discovery, and DDS

ROS 2 uses a **DDS** implementation (Fast DDS, Cyclone DDS, Connext, and others) selected through `RMW_IMPLEMENTATION`. DDS discovery commonly proceeds in two phases:

1. **Simple Participant Discovery (SPDP)**: participants announce themselves, by default via UDP multicast.
2. **Simple Endpoint Discovery (SEDP)**: matched participants exchange publisher and subscriber information over unicast.

If multicast cannot traverse the container network, participants never complete SPDP and nodes do not see each other even though unicast connectivity exists.

Total discovery messages in an unconstrained all-to-all graph grow quadratically with participants:

$$M_{discovery} \approx N(N-1)$$

This is a motivation for discovery servers or restricted peer lists in large fleets or Wi-Fi networks. The exact message pattern depends on the DDS vendor, version, and QoS.

| Option | How | Pros | Cons |
| --- | --- | --- | --- |
| Host networking | `--network host` on all ROS containers on a Linux host | Simplest, multicast works | No isolation; port and namespace sharing |
| Macvlan / ipvlan | Containers become LAN peers | Multicast works on the segment; isolation from the host namespace | Setup complexity; Wi-Fi limits; host reachability |
| Static unicast peers | Configure initial peers in the DDS vendor configuration | Works on bridge networks and across routed links | Must maintain peer lists |
| Discovery server | Fast DDS Discovery Server (or equivalent) centralizes discovery | Reduces discovery traffic; works without multicast | Single coordination point to run and secure |
| Zenoh bridge (`rmw_zenoh`, `zenoh-bridge-ros2dds`) | Routes ROS 2 traffic through Zenoh | Designed for constrained and routed networks | Different middleware stack to operate |
| Multicast forwarding | Mrouted/PIM or relay tools across segments | Allows multicast across routers | Operationally complex |

**Example** (Fast DDS Discovery Server across containers on a user-defined bridge)

```bash
# Start a discovery server container
docker run -d --name ds --network robotnet ros:humble-ros-base \
  bash -c "source /opt/ros/humble/setup.bash && fastdds discovery --server-id 0 --port 11811"

# Clients point at the server instead of relying on multicast
docker run -d --name talker --network robotnet \
  -e RMW_IMPLEMENTATION=rmw_fastrtps_cpp \
  -e ROS_DISCOVERY_SERVER=ds:11811 \
  ros:humble-ros-base \
  bash -c "source /opt/ros/humble/setup.bash && ros2 run demo_nodes_cpp talker"
```

[Unverified] The `ROS_DISCOVERY_SERVER` variable and `fastdds` CLI behavior, including whether a hostname is accepted or an IP address is required, depend on the ROS 2 distribution and Fast DDS version. Verify with your distribution's documentation, and use the server's IP address if name resolution is not honored.

**Example** (Cyclone DDS unicast peers over a bridge)

```xml
<!-- cyclonedds.xml -->
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <AllowMulticast>false</AllowMulticast>
    </General>
    <Discovery>
      <Peers>
        <Peer address="planner"/>
        <Peer address="driver"/>
      </Peers>
      <ParticipantIndex>auto</ParticipantIndex>
    </Discovery>
  </Domain>
</CycloneDDS>
```

```bash
docker run -d --network robotnet \
  -e RMW_IMPLEMENTATION=rmw_cyclonedds_cpp \
  -e CYCLONEDDS_URI=file:///etc/cyclonedds.xml \
  -v $PWD/cyclonedds.xml:/etc/cyclonedds.xml:ro \
  ghcr.io/example/planner:1.0.0
```

**Domain and visibility controls** in ROS 2:

| Variable | Effect |
| --- | --- |
| `ROS_DOMAIN_ID` | Partitions DDS participants into logical domains; also influences UDP port selection |
| `ROS_LOCALHOST_ONLY` (older distributions) / `ROS_AUTOMATIC_DISCOVERY_RANGE` and `ROS_STATIC_PEERS` (newer distributions) | Restrict discovery to localhost, subnet, or explicit peers |
| `RMW_IMPLEMENTATION` | Select the DDS or other middleware |

Variable availability depends on the ROS 2 distribution, so confirm against the documentation for the distribution you ship.

### Shared Memory, IPC, and Co-Located Transports

Some DDS implementations use **shared-memory transports** between processes on the same host (for example Fast DDS with its data-sharing or SHM transport, or Cyclone DDS with Iceoryx). These require that the processes see a common shared memory region and, often, a common IPC namespace.

| Requirement | Docker flag | Podman flag |
| --- | --- | --- |
| Share the host IPC namespace | `--ipc host` | `--ipc host` |
| Share IPC with another container | `--ipc container:<name>` | `--ipc container:<name>` |
| Share a `/dev/shm` volume | `-v /dev/shm:/dev/shm` | `-v /dev/shm:/dev/shm` |
| Enlarge `/dev/shm` | `--shm-size 1g` | `--shm-size 1g` |

Without a shared region, the transport typically falls back to UDP loopback or the network, which may change latency and CPU use. The default `/dev/shm` in Docker is small (64 MB), and large messages such as point clouds can exhaust it. Set `--shm-size` explicitly.

Different user IDs across containers can also block shared-memory file access, because the segments are files under `/dev/shm`. Run co-operating containers with the same UID and GID, or configure permissions deliberately. Behavior varies by DDS vendor and version.

`--ipc host` and `--network host` weaken isolation. Use them for trusted, co-designed robot software, and avoid them for third-party or untrusted containers.

### Compose Networking Patterns

**Example** (segmented networks: control plane on host, UI and cloud gateway on bridges)

```yaml
# compose.yaml
services:
  driver:
    image: ghcr.io/example/robot-driver:1.0.0
    network_mode: host            # DDS multicast and device latency
    ipc: host
    init: true
    environment:
      ROS_DOMAIN_ID: "42"
    devices:
      - /dev/ttyUSB0:/dev/ttyUSB0

  planner:
    image: ghcr.io/example/planner:1.0.0
    network_mode: host
    ipc: host
    environment:
      ROS_DOMAIN_ID: "42"

  rosbridge:                      # exposes ROS to browsers over WebSocket
    image: ghcr.io/example/rosbridge:1.0.0
    networks: [ui]
    ports:
      - "127.0.0.1:9090:9090"
    # Note: a bridge-mode container cannot join host-mode DDS multicast; configure
    # ROS_DISCOVERY_SERVER or static peers, or use host mode for this service as well.

  web-ui:
    image: ghcr.io/example/web-ui:1.0.0
    networks: [ui]
    ports:
      - "8080:80"

  cloud-agent:
    image: ghcr.io/example/cloud-agent:1.0.0
    networks: [uplink]

networks:
  ui:
    driver: bridge
    internal: false
  uplink:
    driver: bridge
    driver_opts:
      com.docker.network.driver.mtu: "1400"
```

Key Compose behaviors:

- `network_mode: host` and `networks:` are mutually exclusive for a service.
- Services on the same user-defined network resolve each other by service name.
- `internal: true` on a network blocks outbound access to external networks, which suits an isolated control segment.
- Multiple `networks:` entries attach a service to several segments, which supports a gateway container bridging two zones.

### Name Resolution and DNS

On user-defined networks, the engine runs an embedded DNS resolver (for Docker, at `127.0.0.11` inside the container). It resolves container names, service names, and `--network-alias` aliases, and forwards other queries to host-configured resolvers.

```bash
docker run -d --name driver --network robotnet \
  --network-alias driver.local ghcr.io/example/robot-driver:1.0.0

docker exec driver cat /etc/resolv.conf
```

| Setting | Flag | Use |
| --- | --- | --- |
| Custom resolver | `--dns 10.0.0.2` | Point at a site DNS server |
| Search domain | `--dns-search robot.lan` | Short names for internal hosts |
| Static host entry | `--add-host plc:192.168.1.50` | Fixed address for a PLC or controller |
| Hostname | `--hostname` | Visible name inside the container |

Robot hosts that are offline or on isolated LANs often have no upstream DNS. Slow container start or long timeouts on name lookups may indicate that a configured resolver is unreachable. Use static `--add-host` entries or local resolvers in those environments.

mDNS (`.local` names via Avahi) is multicast-based and does not cross bridge networks by default.

### Industrial and Real-Time Networking

| Need | Container approach | Considerations |
| --- | --- | --- |
| **EtherCAT master** | Host networking plus privileged raw socket access to a dedicated NIC, or pass a dedicated interface into the container's namespace | Requires `CAP_NET_RAW` (and often `CAP_NET_ADMIN`), a real-time capable kernel, and an EtherCAT-capable driver; cycle times are sensitive to scheduling and interrupt placement |
| **CAN bus (SocketCAN)** | `--network host` to expose `can0`, or move the interface into the container namespace | A CAN interface is a network device; with `ip link set can0 netns <pid>` it can be dedicated to one container |
| **PTP / time synchronization** | Run `linuxptp` and `chrony` on the host | Containers read the host clock; running sync daemons per container risks conflicts. Hardware timestamping requires NIC support |
| **OPC UA, Modbus TCP, MQTT** | Ordinary bridge with published ports, or host mode | Standard TCP; ensure industrial gateways are reachable and firewalled |
| **TSN (Time-Sensitive Networking)** | Host-level `tc` (taprio, etf) configuration with containers using the configured interface | Queue disciplines and traffic classes are host concerns; test end to end |
| **Serial and USB devices** | `--device`, not networking | Not a network path, but frequently confused with one |

**Example** (dedicate a physical NIC to a container's namespace)

```bash
# Find the container's PID and move eth1 into its network namespace
PID=$(docker inspect -f '{{.State.Pid}}' ethercat-master)
sudo ip link set eth1 netns "$PID"
sudo nsenter -t "$PID" -n ip link set eth1 up
```

The interface returns to the host namespace when the container's namespace is destroyed, though the exact behavior of the device state afterward depends on the driver. Containers do not provide hard real-time guarantees by themselves. Real-time behavior depends on the host kernel (for example PREEMPT_RT), CPU isolation, IRQ affinity, and capabilities such as `SYS_NICE`.

**Example** (CAN via SocketCAN with host networking)

```bash
sudo ip link set can0 up type can bitrate 500000
docker run --rm --network host --cap-add NET_RAW \
  ghcr.io/example/can-tools:1.0.0 candump can0
```

### Cross-Host Networking and Fleets

| Technique | Mechanism | Use in robotics |
| --- | --- | --- |
| **Overlay network** (Docker Swarm) | VXLAN between hosts | Cluster of edge computers with a shared logical network |
| **WireGuard / VPN mesh** | Encrypted tunnels (WireGuard, Tailscale, ZeroTier) | Secure robot-to-cloud and robot-to-operator links across NAT and cellular |
| **Kubernetes CNI** (Cilium, Calico, Flannel) | Pod networking, network policy | Edge clusters (K3s, MicroK8s); multicast typically not supported by default CNIs |
| **Multus** | Attaches multiple interfaces to a pod | Pods with both a cluster network and a dedicated robot-LAN or fieldbus interface |
| **Zenoh routers** | Routed pub/sub fabric | Bridges many robots and the cloud without multicast |
| **MQTT / AMQP brokers** | Central broker | Telemetry and command channels over unreliable links |
| **DDS Router / Discovery Server** | Routes DDS across networks | Linking separate DDS domains or subnets |

Considerations for fleets:

- **MTU**: tunnels and overlays reduce effective MTU (VXLAN and WireGuard add header overhead). A mismatch can silently drop large or fragmented UDP packets, which hurts DDS. Set the container network MTU to the lowest value along the path.
- **UDP fragmentation**: large DDS samples are fragmented at the DDS layer or IP layer. Fragmented UDP over lossy Wi-Fi performs poorly, so tune message size and middleware fragmentation settings.
- **Intermittent connectivity**: design for disconnect and reconnect, using QoS profiles, store-and-forward gateways, and brokers rather than assuming a stable link.
- **Address planning**: avoid overlapping subnets between container networks and the site LAN or VPN ranges. Docker's default `172.17.0.0/16` and user-defined pools can collide with corporate ranges, and `default-address-pools` in the daemon configuration controls allocation.

```json
{
  "default-address-pools": [
    { "base": "10.210.0.0/16", "size": 24 }
  ],
  "mtu": 1400
}
```

### Kubernetes Pod Networking Notes

In Kubernetes, containers in one **pod** share a network namespace and communicate over `localhost`. Pods get cluster IPs from a CNI plugin, and Services provide stable virtual IPs and DNS names.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: robot-driver
spec:
  hostNetwork: true               # share the node's network namespace
  dnsPolicy: ClusterFirstWithHostNet
  containers:
    - name: driver
      image: ghcr.io/example/robot-driver:1.0.0
      securityContext:
        runAsNonRoot: true
        allowPrivilegeEscalation: false
        capabilities: { drop: ["ALL"] }
```

| Concern | Guidance |
| --- | --- |
| Multicast discovery | Not supported by most CNIs; use `hostNetwork`, a discovery server, or static peers |
| Shared memory across pods | Requires the pods to share IPC (`hostIPC: true`) or a shared memory volume; weakens isolation |
| Multiple interfaces | Multus with macvlan or SR-IOV attachments |
| Network policy | Use `NetworkPolicy` (enforced by the CNI) to restrict ingress and egress between pods |
| Services for DDS | Service virtual IPs and DDS discovery do not mix well; prefer direct pod IPs or `hostNetwork` |

### Security

| Risk | Detail | Mitigation |
| --- | --- | --- |
| **Host networking exposure** | Container reaches host loopback services and all interfaces | Use only for trusted robot software; drop capabilities; avoid untrusted images |
| **Unintentionally published ports** | `-p 8080:80` binds on all interfaces | Bind to `127.0.0.1` or a specific interface; firewall the host |
| **Firewall bypass** | Engine NAT rules can bypass front-end firewall tools | Use `DOCKER-USER` (or equivalent) rules; test from another machine |
| **Unauthenticated middleware** | DDS participants on the same domain and network trust one another by default | Enable **SROS 2** (DDS-Security: authentication, access control, encryption); segment networks |
| **Lateral movement** | One compromised container reaches others on the same network | Per-function networks, `internal` networks, Kubernetes `NetworkPolicy` |
| **Raw socket capabilities** | `NET_RAW` and `NET_ADMIN` allow spoofing and reconfiguration | Grant only to the specific containers that need them |
| **Docker API exposure** | An unauthenticated TCP Docker socket gives remote root | Never expose the daemon on TCP without mutual TLS; prefer SSH or local socket |
| **Management and fieldbus mixing** | IT traffic reaching PLCs or drives | VLANs, dedicated NICs, and gateway containers with explicit rules |
| **Cleartext telemetry** | Sensor or command data readable on shared networks | TLS for MQTT/HTTP, VPN tunnels, DDS-Security |

**Example** (restrict an internal control network and filter with DOCKER-USER)

```bash
docker network create --internal control-net

# Example host rule: only allow the operator subnet to reach a published port
sudo iptables -I DOCKER-USER -i eth0 ! -s 192.168.50.0/24 -p tcp --dport 9090 -j DROP
```

SROS 2 secures DDS traffic at the middleware layer and is complementary to network segmentation, not a replacement for it. Keystore distribution into containers (mounted read-only, never baked into images) is part of the design.

### Observability and Debugging

| Tool | Purpose |
| --- | --- |
| `docker network ls` / `docker network inspect NAME` | List networks and see attached containers, subnets, gateways |
| `docker inspect -f '{{json .NetworkSettings}}' NAME` | Container IPs, MACs, ports |
| `docker exec NAME ip addr` / `ip route` | Interfaces and routes as the container sees them |
| `nsenter -t PID -n <cmd>` | Run host tools inside the container's network namespace |
| `ss -lunp` / `ss -tlnp` | Listening UDP/TCP sockets |
| `tcpdump -i any udp port 7400` | Capture DDS discovery traffic (ports depend on domain ID) |
| `iptables -t nat -L -n -v` / `nft list ruleset` | Inspect NAT and filter rules |
| `conntrack -L` | Connection tracking entries |
| `ros2 doctor` / `ros2 topic list` / `ros2 node list` | ROS 2 level visibility |
| `iperf3` | Throughput tests between containers and hosts |
| `ping`, `mtr`, `traceroute` | Reachability, loss, and path |
| `tc qdisc show` | Traffic control configuration |

**DDS port calculation** (default RTPS mapping, from the DDSI-RTPS specification, with domain ID $d$, participant ID $p$, and default constants $PB = 7400$, $DG = 250$, $PG = 2$, $d_0 = 0$, $d_1 = 10$, $d_2 = 1$, $d_3 = 11$):

$$\text{multicast discovery port} = PB + DG \cdot d + d_0$$



$$\text{unicast discovery port} = PB + DG \cdot d + d_1 + PG \cdot p$$

For domain 42, the multicast discovery port is $7400 + 250 \cdot 42 = 17900$. Because ports scale with the domain ID, high domain IDs can collide with the operating system's ephemeral port range (commonly starting at 32768), which constrains usable IDs. Vendors may use different defaults, so verify with captures.

**Example** (capture discovery traffic inside a container namespace)

```bash
PID=$(docker inspect -f '{{.State.Pid}}' driver)
sudo nsenter -t "$PID" -n tcpdump -ni any 'udp and (port 7400 or port 17900)' -c 20
```

**Example** (measure latency and throughput between two containers)

```bash
docker run -d --name iperf-server --network robotnet networkstatic/iperf3 -s
docker run --rm --network robotnet networkstatic/iperf3 -c iperf-server -u -b 200M -t 10
```

UDP mode reports loss and jitter, which are more informative than TCP throughput for robotics streams.

### Traffic Shaping and Fault Injection

`tc netem` emulates latency, jitter, loss, and bandwidth limits, which is valuable for testing how a robot stack behaves on weak Wi-Fi or cellular links.

```bash
# Add 50 ms delay, 10 ms jitter, 2% loss on the container's eth0
docker exec --privileged driver tc qdisc add dev eth0 root netem \
  delay 50ms 10ms loss 2%

# Remove the impairment
docker exec --privileged driver tc qdisc del dev eth0 root
```

Using `--privileged` here is for a disposable test container only. The `NET_ADMIN` capability is the minimum requirement for `tc`. For repeatable tests, run the impairment from a sidecar sharing the target's namespace (`--network container:<name>`) so the application image stays unchanged.

### Platform Differences

| Platform | Behavior |
| --- | --- |
| **Native Linux (Docker Engine, Podman)** | Full support for host, macvlan, ipvlan, raw sockets, and multicast on the host |
| **Docker Desktop (macOS, Windows)** | Engine runs in a Linux VM; `--network host` refers to the VM, published ports are forwarded to the host, and macvlan is not useful against the physical LAN; LAN-wide DDS discovery from containers is difficult, so use published ports, unicast peers, a discovery server, or run natively on Linux |
| **WSL 2** | Containers share the WSL VM network; reaching the Windows LAN or devices needs port forwarding or mirrored networking mode, depending on Windows version |
| **Rootless Podman or rootless Docker** | Networking uses user-space helpers (`pasta` or `slirp4netns`, `rootlesskit`) rather than kernel bridge setup; lower throughput, limited raw socket and multicast support, and host networking exposes the host namespace only within the user's permissions |
| **Podman networks** | Backend is Netavark (newer versions) or CNI (older); defaults and DNS behavior vary by version |
| **Jetson and embedded Linux** | Often a native Linux kernel with Docker; confirm that required kernel modules (bridge, overlay, netfilter, macvlan) are enabled in the vendor kernel |

### Decision Guide

| Situation | Recommended approach |
| --- | --- |
| Single Linux robot computer, trusted ROS 2 containers | `--network host` plus `--ipc host`, matching `ROS_DOMAIN_ID`, with other hardening applied |
| Several containers must be isolated but still use ROS 2 | User-defined bridge with a discovery server or static peers |
| Container must be a distinct device on the LAN | macvlan or ipvlan on a wired NIC |
| Browser-based operator UI | Bridge network, publish the port on a specific interface, authenticate and encrypt |
| Robot-to-cloud telemetry | Bridge network with outbound-only rules, MQTT or HTTPS over TLS, optional VPN |
| Multiple robots on a large Wi-Fi network | Discovery server, Zenoh, or restricted discovery range to limit multicast load |
| Fieldbus master (EtherCAT, CAN) | Dedicated interface in the container namespace, or host networking, on an RT-tuned kernel |
| Developer laptop on macOS or Windows | Unicast discovery and published ports, or run the stack in a Linux VM with bridged networking |
| Multi-node edge cluster | Kubernetes with a suitable CNI, `hostNetwork` for DDS pods, Multus for secondary interfaces |
| Untrusted analysis of robot data | `--network none` |

### Troubleshooting

| Symptom | Likely cause | Check or fix |
| --- | --- | --- |
| ROS 2 nodes in different containers do not see each other | Multicast blocked on bridge; different `ROS_DOMAIN_ID`; different `RMW_IMPLEMENTATION` | Use host networking, discovery server, or unicast peers; align domain and RMW |
| Nodes discover each other but no data flows | Shared-memory transport selected without shared IPC; firewall blocks unicast data ports | Add `--ipc host` or disable SHM transport; allow the DDS port range |
| `ros2 topic list` shows topics but `echo` is empty | Mismatched QoS, MTU drop of large samples, or blocked data ports | Compare QoS (`ros2 topic info -v`); lower MTU or message size; capture with `tcpdump` |
| Large point clouds drop on VPN or Wi-Fi | MTU and UDP fragmentation loss | Lower MTU, enable middleware fragmentation tuning, reduce message size |
| `bind: address already in use` | Host networking port conflict | Change the application port or stop the competing service |
| Published port reachable from the internet unexpectedly | Binding on `0.0.0.0` and firewall bypass | Bind to a specific address; add `DOCKER-USER` rules |
| Container cannot reach the host's macvlan child | macvlan host isolation | Create a host macvlan sub-interface in bridge mode |
| Macvlan containers unreachable over Wi-Fi | Access point rejects extra MACs | Use ipvlan or a wired connection |
| Name resolution fails between containers | Using the default bridge | Use a user-defined network |
| Slow DNS lookups at startup | Unreachable upstream resolver on an isolated LAN | Configure `--dns` or `--add-host`; use local resolver |
| Subnet conflict with VPN or corporate LAN | Docker's default pools overlap site ranges | Set `default-address-pools` and recreate networks |
| `/dev/shm` exhaustion with large messages | Default 64 MB shared memory | Increase `--shm-size` or mount a larger tmpfs |
| Firewall rules ignored | Engine inserts NAT rules ahead of front-end tool | Use `DOCKER-USER` chain or engine-aware firewall configuration |
| High jitter on control traffic | Bridge and NAT path, CPU contention, no priority | Use host networking, pin CPUs, apply `tc` priorities, test with `iperf3` UDP |
| Rootless networking is slow or lacks multicast | User-space network helper | Use rootful engine or host networking where permitted |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming bridge networking forwards multicast | Silent discovery failure | Choose a discovery strategy explicitly |
| Using host networking everywhere for convenience | No isolation; port clashes | Use it only where discovery or latency requires it |
| Publishing ports on all interfaces | Services exposed to the whole network | Bind to loopback or a trusted address |
| Ignoring MTU on tunnels and overlays | Dropped or stalled large UDP data | Set MTU deliberately and test with large payloads |
| Relying on the default bridge for service discovery | No DNS by name | Create user-defined networks |
| Leaving DDS unauthenticated on shared networks | Any participant can publish commands | SROS 2 plus segmentation |
| Mixing IT and fieldbus traffic on one interface | Latency spikes and security exposure | Dedicated NICs or VLANs |
| Not accounting for default subnet collisions | Unreachable hosts after VPN connect | Configure address pools |
| Running time sync daemons inside every container | Conflicting clock adjustments | Synchronize on the host |
| Testing only on a developer laptop | Failures on the robot network | Test on target network conditions, including with `netem` |
| Treating containers as real-time capable by default | Missed deadlines | Tune the host kernel and validate on hardware |

### Verification Checklist

1. Each container's network mode is a documented choice (host, bridge, macvlan, none), with the reason recorded.
2. Discovery strategy (host networking, discovery server, static peers, or router) is configured and tested across container restarts.
3. `ROS_DOMAIN_ID` and `RMW_IMPLEMENTATION` are consistent across cooperating containers.
4. Shared-memory transports are either supported with shared IPC and adequate `--shm-size` or explicitly disabled.
5. Published ports are bound to intended interfaces, and external reachability is tested from another machine.
6. Container subnets do not overlap with site LAN, VPN, or cloud ranges, and MTU matches the path.
7. DDS-Security (SROS 2) or equivalent protection is enabled where untrusted networks are involved.
8. Latency, jitter, and loss are measured (`iperf3` UDP, `ros2` tooling) under realistic load and with injected impairments.
9. Raw-socket and network capabilities are granted only to containers that require them.
10. Behavior is validated on the actual target hardware and network, not only on a development host.

### Key Points

- A container's network is a **network namespace** wired by the engine: bridge (veth plus NAT), host (shared namespace), macvlan or ipvlan (LAN presence), none, or a namespace shared with another container.
- **DDS multicast discovery** is the most common cause of ROS 2 container networking failures. Resolve it deliberately with host networking, macvlan, unicast peers, a discovery server, or a router such as Zenoh.
- **Shared-memory transports** need shared IPC and sufficient `/dev/shm`, so network configuration alone is not enough for co-located nodes.
- Host networking gives the simplest and lowest-latency behavior on Linux but removes isolation. Combine it with dropped capabilities, trusted images, and middleware security.
- Fieldbus, CAN, EtherCAT, PTP, and TSN needs are host-level and kernel-level concerns that containers consume, not provide. Real-time behavior requires a tuned host.
- Fleets need attention to **MTU, fragmentation, address planning, intermittent links, and discovery scaling**, using VPNs, brokers, or routed pub/sub fabrics.
- Security is layered: bind published ports narrowly, segment networks, filter with the engine-aware chain, enable SROS 2, and never expose the engine API without mutual TLS.
- Docker Desktop, WSL 2, rootless engines, and different Podman backends change networking behavior substantially, so verify on the platform you deploy.
- Defaults, flags, and variable names vary by engine, ROS 2 distribution, and DDS vendor version, so verify against the documentation for the versions you use.

### Related Topics

**Related Topics**

- SROS 2 and DDS-Security: keystores, governance, and permissions
- Fast DDS, Cyclone DDS, and Zenoh configuration and tuning
- Linux network internals: veth, bridges, netfilter, nftables, and eBPF
- CNI plugins, Multus, and Kubernetes networking for edge robotics
- Time synchronization with PTP and chrony in containerized systems
- Real-time Linux (PREEMPT_RT), CPU isolation, and IRQ affinity for control loops
- EtherCAT and CAN in containers: device passthrough and RT tuning
- TSN and traffic control (`tc`, taprio) for deterministic networking
- WireGuard, Tailscale, and VPN meshes for robot fleets
- Network fault injection and chaos testing for robotics (netem, Toxiproxy)
- Service meshes and API gateways for robot-to-cloud communication
- Rootless container networking (pasta, slirp4netns, Netavark)