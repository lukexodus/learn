## Linux Networking Stack and Tools


### Overview

The **Linux networking stack** is the kernel subsystem that implements network protocols (Ethernet, IP, TCP, UDP, and others), manages network interfaces, and exposes networking to applications through the **socket API**. Around it sits a set of user-space tools (`ip`, `ss`, `tc`, `nftables`, `tcpdump`, `NetworkManager`, `systemd-networkd`, and others) used to configure, observe, and troubleshoot connectivity.

For robotics and automation systems, networking carries control commands, sensor streams, fleet telemetry, remote teleoperation, and middleware traffic (ROS 2/DDS, MQTT, gRPC, OPC UA, EtherCAT, CAN over network bridges, PTP time synchronization). Latency, jitter, packet loss, bandwidth contention, multicast behavior, and wireless roaming directly affect robot behavior and safety.

**Key Points**

- Packets traverse well-defined layers: socket, transport (TCP/UDP), network (IP), link (device queues/drivers), and the NIC hardware.
- Interfaces, addresses, routes, and neighbors are configured with `iproute2` (`ip`); legacy `ifconfig`, `route`, and `netstat` are deprecated.
- `nftables` (successor to `iptables`), `tc` (traffic control), and network namespaces provide filtering, shaping, and isolation.
- DDS-based middleware (ROS 2) relies on UDP multicast discovery, which commonly requires explicit configuration on Wi-Fi, VPNs, and containers.
- Determinism requires tuning: IRQ affinity, socket buffers, queue disciplines, time synchronization, and often dedicated wired networks (TSN, VLANs).
- Behavior varies by kernel version, distribution, driver, and hardware; validate on the target platform.

---

### The Network Stack Architecture

```mermaid
flowchart TB
    APP["Application: socket(), send(), recv(), epoll"] --> SOCK["Socket layer (BSD sockets, AF_INET, AF_INET6, AF_PACKET, AF_CAN)"]
    SOCK --> TRANS["Transport: TCP, UDP, SCTP, QUIC (user space)"]
    TRANS --> NET["Network: IPv4/IPv6, routing, netfilter hooks, ICMP"]
    NET --> QDISC["Queueing discipline (tc): fq_codel, pfifo_fast, mqprio, etc."]
    QDISC --> DRV["Device driver: NAPI, DMA rings"]
    DRV --> NIC["NIC hardware: offloads, RSS queues, timestamping"]
    NIC --> WIRE["Medium: Ethernet, Wi-Fi, cellular, CAN, fibre"]
```

| Layer | Responsibility | Common Tools |
| --- | --- | --- |
| **Socket** | API between applications and kernel; buffers and options | `ss`, `strace`, `lsof -i` |
| **Transport** | Ports, reliability (TCP), datagrams (UDP), congestion control | `ss -ti`, `sysctl net.ipv4.tcp_*`, `iperf3` |
| **Network** | Addressing, routing, fragmentation, filtering | `ip route`, `ip addr`, `nft`, `traceroute`, `ping` |
| **Queueing** | Packet scheduling and shaping | `tc qdisc`, `tc class`, `tc filter` |
| **Driver / NIC** | DMA rings, interrupts, offloads, hardware timestamps | `ethtool`, `/proc/interrupts`, `ip -s link` |
| **Link / Physical** | Framing, MAC, PHY negotiation, Wi-Fi association | `ethtool`, `iw`, `mii-tool` |

#### Receive Path (Simplified)

1. The NIC receives a frame and DMA-transfers it into a ring buffer, then raises an interrupt.
2. The driver schedules **NAPI** polling, which switches from interrupts to polling under load to reduce overhead.
3. The kernel builds an `sk_buff` (socket buffer) and runs netfilter hooks (`PREROUTING`, `INPUT`/`FORWARD`).
4. The IP layer routes the packet (local delivery or forwarding), then the transport layer looks up the matching socket.
5. Data is queued in the socket receive buffer; the application wakes through `epoll`/`poll`/`read`.

#### Transmit Path (Simplified)

1. The application calls `send`/`write`; data is copied into the socket send buffer.
2. TCP/UDP build segments/datagrams; IP adds headers and picks a route.
3. Netfilter hooks (`OUTPUT`, `POSTROUTING`) run.
4. The packet enters the **qdisc**, then the driver's transmit ring, and finally the NIC.

---

### Network Interfaces

| Interface Type | Example Names | Description |
| --- | --- | --- |
| Ethernet | `eth0`, `enp3s0`, `eno1` | Wired NICs (predictable names by systemd/udev) |
| Wireless | `wlan0`, `wlp2s0` | Wi-Fi adapters |
| Loopback | `lo` | Local-only interface (127.0.0.1, ::1) |
| Virtual Ethernet pair | `veth0`/`veth1` | Connects network namespaces and containers |
| Bridge | `br0`, `docker0` | Software Layer-2 switch |
| Bond/Team | `bond0` | Link aggregation and failover |
| VLAN | `eth0.100` | 802.1Q tagged sub-interface |
| Tunnel/VPN | `tun0`, `wg0`, `gre1` | Layer-3 tunnels (OpenVPN, WireGuard, GRE) |
| CAN | `can0`, `vcan0` | SocketCAN interface (Layer-2 style, not IP) |
| USB Ethernet / cellular | `usb0`, `wwan0`, `enx...` | Dongles and modems |
| Macvlan/ipvlan | `macvlan0` | Multiple MAC/IP identities on one NIC |

```bash
# List interfaces with state and addresses
ip -br link
ip -br addr

# Detailed statistics (errors, drops, overruns)
ip -s -s link show eth0

# Driver, speed, duplex, link detection, offloads
sudo ethtool eth0
sudo ethtool -i eth0          # driver and firmware
sudo ethtool -S eth0          # NIC-specific counters
sudo ethtool -k eth0          # offload features
```

---

### Addressing, Routing, and Neighbors with `iproute2`

#### IP Addresses

```bash
# Add and remove a static address
sudo ip addr add 192.168.10.5/24 dev eth0
sudo ip addr del 192.168.10.5/24 dev eth0

# Bring interface up/down
sudo ip link set eth0 up
sudo ip link set eth0 down

# Change MTU
sudo ip link set eth0 mtu 9000
```

IPv4 addresses use CIDR notation. The number of usable host addresses in a subnet with prefix length $p$ is:

$$N_{hosts} = 2^{32-p} - 2$$

For example, a `/24` gives $2^{8} - 2 = 254$ usable hosts.

#### Routing

```bash
ip route show
ip route get 8.8.8.8                       # shows chosen route and source address
sudo ip route add 10.20.0.0/16 via 192.168.10.1 dev eth0
sudo ip route add default via 192.168.10.1
sudo ip route del 10.20.0.0/16

# Policy routing: multiple tables (e.g., separate Wi-Fi and cellular uplinks)
sudo ip route add default via 10.0.0.1 dev wlan0 table 100
sudo ip rule add from 10.0.0.50 lookup 100
ip rule show
```

Route selection uses **longest-prefix match**, then metric. Robots with multiple uplinks (Wi-Fi, LTE, Ethernet) use metrics, policy rules, or tools like `ModemManager` with `NetworkManager` to prioritize connections.

```bash
# Prefer Ethernet over Wi-Fi via lower metric
sudo ip route add default via 192.168.10.1 dev eth0 metric 100
sudo ip route add default via 192.168.20.1 dev wlan0 metric 600
```

#### Neighbors (ARP / NDP)

```bash
ip neigh show
sudo ip neigh flush dev eth0
sudo ip neigh add 192.168.10.20 lladdr aa:bb:cc:dd:ee:ff dev eth0 nud permanent
```

#### Enabling Forwarding (Robot as a Gateway)

```bash
sudo sysctl -w net.ipv4.ip_forward=1
sudo sysctl -w net.ipv6.conf.all.forwarding=1
```

---

### Configuration Management

Persistent configuration is provided by one of several managers, and mixing them on the same interface causes conflicts.

| Tool | Typical Use | Notes |
| --- | --- | --- |
| **NetworkManager** (`nmcli`, `nmtui`) | Desktop, laptops, Wi-Fi-heavy robots | Rich Wi-Fi, VPN, and modem support |
| **systemd-networkd** (`networkctl`) | Servers and embedded images | Declarative `.network`/`.netdev`/`.link` files |
| **Netplan** | Ubuntu front-end that renders to NetworkManager or networkd | YAML |
| **ifupdown** (`/etc/network/interfaces`) | Debian legacy | Simple, script-based |
| **ConnMan** | Some embedded distributions | Lightweight |

**Example**: Static IP with systemd-networkd

```ini
# /etc/systemd/network/10-eth0.network
[Match]
Name=eth0

[Network]
Address=192.168.10.5/24
Gateway=192.168.10.1
DNS=192.168.10.1
```

```bash
sudo systemctl enable --now systemd-networkd
networkctl status eth0
```

**Example**: Netplan YAML

```yaml
# /etc/netplan/01-robot.yaml
network:
  version: 2
  renderer: networkd
  ethernets:
    enp3s0:
      addresses: [192.168.10.5/24]
      routes:
        - to: default
          via: 192.168.10.1
      nameservers:
        addresses: [192.168.10.1]
```

```bash
sudo netplan try      # applies with automatic rollback if unconfirmed
sudo netplan apply
```

**Example**: NetworkManager with `nmcli`

```bash
nmcli device status
nmcli connection add type ethernet ifname eth0 con-name robot-lan \
    ipv4.method manual ipv4.addresses 192.168.10.5/24 ipv4.gateway 192.168.10.1
nmcli connection up robot-lan
nmcli device wifi connect "PlantWiFi" password "secret"
```

Prefer **stable interface names** (predictable names or `.link` files) so configuration does not break when hardware enumeration changes.

---

### Sockets and Transport Protocols

#### Socket Types

| Type | Family/Protocol | Behavior | Robotics Use |
| --- | --- | --- | --- |
| `SOCK_STREAM` | TCP | Reliable, ordered byte stream, congestion control | gRPC, REST, SSH, ROS 1 topics, file transfer |
| `SOCK_DGRAM` | UDP | Unreliable datagrams, low overhead, multicast | DDS/RTPS, video streaming, real-time telemetry |
| `SOCK_RAW` | IP/ICMP | Raw IP packets | Custom protocols, ping |
| `AF_PACKET` | Layer 2 | Raw Ethernet frames | EtherCAT masters, PTP, packet capture |
| `AF_UNIX` | Local | Local IPC via filesystem path or abstract name | Same-host IPC, ROS 2 with some transports |
| `AF_CAN` | CAN | SocketCAN frames | Motor controllers, vehicle networks |
| `AF_NETLINK` | Kernel | Kernel/user-space configuration channel | `ip`, udev events, custom monitors |

#### TCP vs UDP

| Aspect | TCP | UDP |
| --- | --- | --- |
| Delivery | Reliable, ordered | Best effort, unordered |
| Latency behavior | Head-of-line blocking after loss; retransmission delays | No retransmission; application handles loss |
| Congestion control | Built in (CUBIC default; BBR available) | None (application responsibility) |
| Multicast | No | Yes |
| Typical use | Commands requiring reliability, bulk transfer | Streaming sensors, discovery, real-time control messages |

**Example**: UDP sender and receiver in Python

```python
# receiver.py
import socket

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
sock.bind(("0.0.0.0", 5005))
while True:
    data, addr = sock.recvfrom(2048)
    print(addr, data)
```

```python
# sender.py
import socket, struct, time

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
while True:
    payload = struct.pack("<dfff", time.time(), 0.1, 0.2, 0.3)   # timestamp + 3 floats
    sock.sendto(payload, ("192.168.10.20", 5005))
    time.sleep(0.01)                                              # 100 Hz
```

**Example**: TCP server with `epoll` in C (skeleton)

```c
#include <arpa/inet.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <stdio.h>
#include <string.h>
#include <sys/epoll.h>
#include <sys/socket.h>
#include <unistd.h>

int main(void) {
    int srv = socket(AF_INET, SOCK_STREAM | SOCK_NONBLOCK, 0);
    int one = 1;
    setsockopt(srv, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);

    struct sockaddr_in a = { .sin_family = AF_INET,
                             .sin_port = htons(9000),
                             .sin_addr.s_addr = htonl(INADDR_ANY) };
    bind(srv, (struct sockaddr *)&a, sizeof a);
    listen(srv, 16);

    int ep = epoll_create1(0);
    struct epoll_event ev = { .events = EPOLLIN, .data.fd = srv };
    epoll_ctl(ep, EPOLL_CTL_ADD, srv, &ev);

    for (;;) {
        struct epoll_event evs[16];
        int n = epoll_wait(ep, evs, 16, -1);
        for (int i = 0; i < n; i++) {
            if (evs[i].data.fd == srv) {
                int c = accept4(srv, NULL, NULL, SOCK_NONBLOCK);
                setsockopt(c, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one); // disable Nagle
                struct epoll_event cev = { .events = EPOLLIN, .data.fd = c };
                epoll_ctl(ep, EPOLL_CTL_ADD, c, &cev);
            } else {
                char buf[1024];
                ssize_t r = read(evs[i].data.fd, buf, sizeof buf);
                if (r <= 0) { close(evs[i].data.fd); }
                else        { write(evs[i].data.fd, buf, r); }  // echo
            }
        }
    }
}
```

#### Useful Socket Options

| Option | Effect |
| --- | --- |
| `TCP_NODELAY` | Disable Nagle's algorithm to reduce small-message latency |
| `TCP_QUICKACK` | Send ACKs immediately |
| `SO_REUSEADDR` / `SO_REUSEPORT` | Rebinding and load distribution |
| `SO_RCVBUF` / `SO_SNDBUF` | Buffer sizes (capped by `net.core.rmem_max` / `wmem_max`) |
| `SO_PRIORITY` | Sets queueing priority (used by some qdiscs) |
| `IP_TOS` / `IPV6_TCLASS` | DSCP/ToS marking for QoS |
| `SO_TIMESTAMPING` | Kernel or hardware packet timestamps |
| `SO_BINDTODEVICE` | Bind to a specific interface (requires privileges in some kernels) |
| `IP_MULTICAST_TTL`, `IP_ADD_MEMBERSHIP` | Multicast scope and group joins |
| `TCP_USER_TIMEOUT` | Abort connection if data stays unacknowledged |
| `SO_KEEPALIVE` with `TCP_KEEPIDLE/INTVL/CNT` | Detect dead peers |

---

### Multicast and Discovery (DDS/ROS 2 Relevance)

DDS/RTPS uses UDP multicast for participant discovery by default. Multicast requires:

- The interface to have the `MULTICAST` flag and a multicast-capable route.
- Switches with **IGMP snooping** configured (and an IGMP querier) or flooding behavior; Wi-Fi access points often rate-limit or drop multicast.
- Firewalls that permit UDP multicast and the RTPS port range.

```bash
# Verify the interface and multicast memberships
ip maddr show dev eth0
ip -d link show eth0 | grep -i multicast

# Add a multicast route if the default route uses another interface
sudo ip route add 224.0.0.0/4 dev eth0

# IGMP membership table
cat /proc/net/igmp
```

**Example**: Common ROS 2 network settings

```bash
# Isolate logical robot networks
export ROS_DOMAIN_ID=42

# Restrict discovery to the local host (single-machine testing)
export ROS_LOCALHOST_ONLY=1

# Newer distributions offer ROS_AUTOMATIC_DISCOVERY_RANGE and ROS_STATIC_PEERS
export ROS_AUTOMATIC_DISCOVERY_RANGE=SUBNET
export ROS_STATIC_PEERS="192.168.10.20;192.168.10.21"

# Select an RMW implementation
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
```

Environment variable names and availability depend on the ROS 2 distribution [version-dependent].

**Example**: Cyclone DDS configuration with unicast peers and a fixed interface

```xml
<CycloneDDS xmlns="https://cdds.io/config">
  <Domain id="any">
    <General>
      <Interfaces>
        <NetworkInterface name="eth0" multicast="default"/>
      </Interfaces>
      <AllowMulticast>spdp</AllowMulticast>
    </General>
    <Discovery>
      <Peers>
        <Peer address="192.168.10.20"/>
        <Peer address="192.168.10.21"/>
      </Peers>
      <ParticipantIndex>auto</ParticipantIndex>
    </Discovery>
  </Domain>
</CycloneDDS>
```

```bash
export CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
```

Large messages (images, point clouds) exceed the MTU and are fragmented at the IP or RTPS layer. Loss of one fragment discards the whole datagram, so tune fragment sizes, increase UDP receive buffers, and reduce Wi-Fi contention:

```bash
sudo sysctl -w net.core.rmem_max=134217728
sudo sysctl -w net.core.rmem_default=134217728
sudo sysctl -w net.ipv4.ipfrag_high_thresh=134217728
sudo sysctl -w net.ipv4.ipfrag_time=3
```

---

### Firewalling and NAT: netfilter, nftables, iptables

**Netfilter** provides hooks in the packet path. `nftables` is the modern rule engine (replacing `iptables`, `ip6tables`, `arptables`, `ebtables`); many distributions ship `iptables-nft`, a compatibility layer that translates to nftables.

```mermaid
flowchart LR
    IN["Packet in"] --> PRE["prerouting"]
    PRE --> RT{"Routing decision"}
    RT -- Local --> INP["input"] --> LOCAL["Local process"]
    RT -- Forward --> FWD["forward"] --> POST["postrouting"]
    LOCAL --> OUT["output"] --> POST
    POST --> OUTIF["Packet out"]
```

**Example**: Minimal robot firewall with nftables

```plaintext
# /etc/nftables.conf
flush ruleset

table inet filter {
    chain input {
        type filter hook input priority 0; policy drop;

        ct state established,related accept
        ct state invalid drop
        iif "lo" accept

        # ICMP and ICMPv6 (needed for path MTU and IPv6 neighbor discovery)
        ip protocol icmp accept
        ip6 nexthdr icmpv6 accept

        # SSH from the maintenance subnet only
        ip saddr 192.168.10.0/24 tcp dport 22 accept

        # DDS/RTPS discovery and data ports (domain 42 example range)
        ip saddr 192.168.10.0/24 udp dport 7400-7700 accept
        ip saddr 192.168.10.0/24 udp dport 9000-9999 accept

        # Rate-limited logging of drops
        limit rate 5/minute log prefix "nft-drop: "
    }
    chain forward { type filter hook forward priority 0; policy drop; }
    chain output  { type filter hook output priority 0; policy accept; }
}
```

```bash
sudo nft -c -f /etc/nftables.conf      # syntax check
sudo nft -f /etc/nftables.conf
sudo nft list ruleset
sudo systemctl enable --now nftables
```

**Example**: NAT gateway (robot shares an uplink with an internal payload network)

```plaintext
table ip nat {
    chain postrouting {
        type nat hook postrouting priority 100;
        oifname "wwan0" masquerade
    }
}
```

**Example**: Equivalent legacy commands with `iptables`

```bash
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
sudo iptables -A INPUT -p tcp --dport 22 -s 192.168.10.0/24 -j ACCEPT
sudo iptables -P INPUT DROP
sudo iptables -t nat -A POSTROUTING -o wwan0 -j MASQUERADE
```

Firewall tools include `ufw` and `firewalld` as front-ends. Do not run multiple managers that rewrite the same rule sets. Safety-critical stop paths should not depend solely on network reachability or firewall correctness.

---

### Network Namespaces, Bridges, and Containers

**Network namespaces** give a process group an isolated view of interfaces, routes, and firewall rules. Containers use them extensively.

```bash
sudo ip netns add sim
sudo ip link add veth-host type veth peer name veth-sim
sudo ip link set veth-sim netns sim
sudo ip addr add 10.10.0.1/24 dev veth-host
sudo ip link set veth-host up
sudo ip netns exec sim ip addr add 10.10.0.2/24 dev veth-sim
sudo ip netns exec sim ip link set veth-sim up
sudo ip netns exec sim ip link set lo up
sudo ip netns exec sim ping -c 2 10.10.0.1
```

**Bridges** combine interfaces into a Layer-2 segment:

```bash
sudo ip link add br0 type bridge
sudo ip link set eth0 master br0
sudo ip link set br0 up
bridge link show
bridge fdb show
```

**Docker networking modes** and robotics implications:

| Mode | Behavior | Considerations |
| --- | --- | --- |
| `bridge` (default) | NAT to host network via `docker0` | Multicast discovery across hosts generally fails |
| `host` | Shares the host network namespace | Simplest for ROS 2/DDS; no isolation |
| `macvlan` | Container gets its own MAC and LAN address | Host cannot reach container without extra macvlan interface |
| `none` | No networking | Isolated workloads |
| Overlay | Multi-host virtual network (Swarm/Kubernetes CNI) | Extra encapsulation adds overhead and MTU reduction |

```bash
docker run --rm --network host -e ROS_DOMAIN_ID=42 ros:humble ros2 topic list
```

Encapsulation (VXLAN, WireGuard, IPsec) lowers the effective MTU. For a tunnel with overhead $O$ bytes on a link with MTU $M$:

$$MTU_{inner} = M - O$$

For example, WireGuard over IPv4 adds about 60 bytes (IPv6 outer adds about 80), so a 1500-byte link yields an inner MTU near 1440 (or 1420).

---

### Traffic Control and Quality of Service

The Linux **queueing discipline (qdisc)** layer decides which packet transmits next. Since only egress is directly shaped, shaping is applied on the interface that sends the traffic.

| Qdisc | Purpose |
| --- | --- |
| `fq_codel` | Fair queuing with active queue management to reduce bufferbloat (default on many distributions) |
| `pfifo_fast` / `pfifo` | Simple FIFO priority bands (legacy default) |
| `fq` | Fair queueing with pacing; often paired with BBR |
| `tbf` | Token bucket filter (rate limiting) |
| `htb` | Hierarchical token bucket (class-based bandwidth sharing) |
| `mqprio` / `taprio` | Multi-queue priority and time-aware shaping (802.1Qbv TSN) |
| `netem` | Network emulation: delay, jitter, loss, duplication, reordering |
| `cake` | Combined shaping, fairness, and AQM for WAN links |

```bash
tc qdisc show dev eth0
tc -s qdisc show dev eth0      # statistics including drops and backlog
```

**Example**: Rate-limit a video stream and prioritize control traffic with HTB

```bash
DEV=eth0
sudo tc qdisc replace dev $DEV root handle 1: htb default 30
sudo tc class add dev $DEV parent 1:  classid 1:1  htb rate 100mbit ceil 100mbit
sudo tc class add dev $DEV parent 1:1 classid 1:10 htb rate 20mbit  ceil 100mbit prio 0   # control
sudo tc class add dev $DEV parent 1:1 classid 1:20 htb rate 60mbit  ceil 90mbit  prio 1   # video
sudo tc class add dev $DEV parent 1:1 classid 1:30 htb rate 20mbit  ceil 100mbit prio 2   # bulk
sudo tc qdisc add dev $DEV parent 1:10 fq_codel
sudo tc qdisc add dev $DEV parent 1:20 fq_codel
sudo tc qdisc add dev $DEV parent 1:30 fq_codel
# Classify by DSCP EF (46) -> control class, AF41 (34) -> video
sudo tc filter add dev $DEV parent 1: protocol ip prio 1 u32 match ip tos 0xb8 0xfc flowid 1:10
sudo tc filter add dev $DEV parent 1: protocol ip prio 2 u32 match ip tos 0x88 0xfc flowid 1:20
```

**Example**: Emulate a poor wireless link for testing robot behavior

```bash
sudo tc qdisc add dev eth0 root netem delay 50ms 20ms distribution normal loss 2% rate 5mbit
# Remove after testing
sudo tc qdisc del dev eth0 root
```

**DSCP marking** in application code or nftables:

```plaintext
table inet mangle {
    chain output {
        type filter hook output priority -150;
        udp dport 7400-7700 ip dscp set cs6
    }
}
```

QoS marking is only effective if intermediate switches and routers honor it. Wi-Fi maps DSCP to WMM access categories at the access point and driver level [behavior depends on hardware].

#### Congestion Control

```bash
sysctl net.ipv4.tcp_congestion_control
sysctl net.ipv4.tcp_available_congestion_control
sudo sysctl -w net.ipv4.tcp_congestion_control=bbr    # requires the tcp_bbr module
sudo sysctl -w net.core.default_qdisc=fq
```

CUBIC is the common default; BBR can help on lossy or high-latency links such as cellular [Inference: gains depend on the path and should be measured].

---

### Wireless, Cellular, and Mobile Connectivity

Mobile robots depend on Wi-Fi, LTE/5G, or private radio links.

```bash
# Wi-Fi diagnostics
iw dev
iw dev wlan0 link                   # SSID, signal, bitrate
iw dev wlan0 scan | less
iw dev wlan0 station dump           # per-peer stats
sudo iw dev wlan0 set power_save off
iwconfig wlan0                      # legacy wireless-extensions view

# Regulatory domain
iw reg get
sudo iw reg set US

# wpa_supplicant control
wpa_cli -i wlan0 status

# Cellular modems
mmcli -L
mmcli -m 0
nmcli connection add type gsm ifname '*' con-name lte apn internet
```

**Practices for reliable Wi-Fi on robots**

- Disable **power saving** (`iw dev wlan0 set power_save off`) to reduce latency spikes.
- Use 5 GHz or 6 GHz channels with adequate coverage and fast-roaming support (802.11r/k/v). Roaming delays from scanning cause packet loss during motion.
- Pin the BSSID or tune roaming thresholds (`wpa_supplicant` `bgscan`, NetworkManager `wifi.bssid`) when appropriate.
- Plan for **disconnects**: robots should stop or degrade safely when the link drops, using watchdogs and local autonomy.
- Track signal strength, retry counts, and bitrates as diagnostics.
- For cellular links, expect NAT, changing IPs, and high jitter; use VPNs or reverse tunnels (WireGuard, MQTT brokers) for fleet connectivity.

---

### DNS, Name Resolution, and Time

```bash
resolvectl status                 # systemd-resolved state
resolvectl query fleet.example.com
dig +short fleet.example.com
getent hosts robot-01
cat /etc/resolv.conf
cat /etc/nsswitch.conf | grep hosts

# Local static names
echo "192.168.10.20 arm-controller" | sudo tee -a /etc/hosts

# mDNS (.local) via Avahi
avahi-browse -art
```

Local name resolution failures (missing DNS, mDNS blocked on VLANs) cause slow startup or hangs in middleware; prefer static addressing or explicit hosts entries on isolated robot LANs.

#### Time Synchronization (NTP, PTP)

Sensor fusion, logging, and multi-robot coordination require aligned clocks.

| Protocol | Accuracy (typical) | Tool |
| --- | --- | --- |
| **NTP** | Milliseconds (LAN can reach sub-millisecond) | `chrony`, `systemd-timesyncd`, `ntpd` |
| **PTP (IEEE 1588)** | Sub-microsecond with hardware timestamping | `linuxptp` (`ptp4l`, `phc2sys`) |

```bash
# NTP status with chrony
chronyc tracking
chronyc sources -v

# Check NIC hardware timestamping capabilities
sudo ethtool -T eth0

# PTP: synchronize NIC PHC to a grandmaster, then system clock to PHC
sudo ptp4l -i eth0 -m -H            # -H: hardware timestamping
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

The offset error after synchronization is:

$$\theta = t_{slave} - t_{master}$$

and PTP estimates it from four timestamps $t_1..t_4$ of a Sync/Delay_Req exchange:

$$\theta = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad d = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

where $d$ is the estimated one-way path delay assuming a symmetric path. Asymmetric paths (such as some wireless links) introduce error into the estimate.

---

### Observability and Diagnostic Tools

| Goal | Tool | Example |
| --- | --- | --- |
| Reachability and latency | `ping`, `fping`, `mtr`, `traceroute` | `ping -c 20 -i 0.2 192.168.10.20` |
| Path and hop loss | `mtr` | `mtr -rw -c 100 server.example.com` |
| Listening/connected sockets | `ss` | `ss -tulpn`, `ss -ti dst 192.168.10.20` |
| Throughput | `iperf3` | `iperf3 -s` / `iperf3 -c host -u -b 50M -t 30` |
| Latency/jitter (UDP) | `iperf3 -u`, `netperf`, `sockperf` | `iperf3 -c host -u -b 10M --get-server-output` |
| Packet capture | `tcpdump`, `tshark`, Wireshark | `sudo tcpdump -i eth0 -nn udp port 7400` |
| Per-process bandwidth | `nethogs`, `iftop`, `bmon` | `sudo nethogs eth0` |
| Interface counters | `ip -s link`, `ethtool -S`, `nstat` | `nstat -az` |
| Protocol counters | `/proc/net/snmp`, `netstat -s` | Retransmits, UDP errors |
| Kernel tracing | `perf`, `bpftrace`, `tcpdump`, `dropwatch` | Locate drop points |
| Connection tracking | `conntrack` | `sudo conntrack -L` |
| Service exposure | `nmap`, `ss` | `nmap -sU -p 7400 192.168.10.20` |

**Example**: Inspect sockets and TCP internals

```bash
ss -s                                     # summary
ss -tnp state established '( dport = :22 )'
ss -tin dst 192.168.10.20                 # RTT, cwnd, retransmits
ss -uapn                                  # UDP sockets and owning processes
```

**Example**: Capture DDS discovery traffic to a file for offline analysis

```bash
sudo tcpdump -i eth0 -nn -s 0 -w /tmp/dds.pcap 'udp and (port 7400 or port 7401 or portrange 7410-7700)'
tshark -r /tmp/dds.pcap -Y rtps -T fields -e ip.src -e ip.dst -e rtps.sm.id | head
```

Wireshark includes an RTPS dissector. Packet captures may contain sensitive data; handle them accordingly.

**Example**: UDP loss and jitter test between a robot and a base station

```bash
# On the base station
iperf3 -s

# On the robot: 20 Mbit/s UDP for 30 s, 1200-byte datagrams, report jitter and loss
iperf3 -c base.local -u -b 20M -l 1200 -t 30
```

**Example**: Watch for drops and buffer overruns

```bash
ip -s link show eth0                      # RX/TX errors, dropped, overrun
nstat -az | egrep 'UdpRcvbufErrors|UdpInErrors|TcpRetransSegs|IpReasmFails'
watch -n1 'cat /proc/net/softnet_stat'    # per-CPU backlog drops (column 2)
sudo dropwatch -l kas                      # kernel drop locations
```

Increasing `UdpRcvbufErrors` indicates that the application or kernel socket buffer is too small or the application is reading too slowly.

**Example**: bpftrace one-liner for TCP retransmissions by process

```bash
sudo bpftrace -e 'tracepoint:tcp:tcp_retransmit_skb { @[comm] = count(); }'
```

---

### Performance Tuning

#### Kernel Parameters (`sysctl`)

| Parameter | Effect |
| --- | --- |
| `net.core.rmem_max` / `wmem_max` | Maximum socket buffer sizes |
| `net.core.netdev_max_backlog` | Input queue length per CPU before drops |
| `net.core.somaxconn` | Listen backlog cap |
| `net.ipv4.tcp_rmem` / `tcp_wmem` | TCP autotuning min/default/max |
| `net.ipv4.udp_mem` | Global UDP memory limits (pages) |
| `net.ipv4.tcp_congestion_control` | Congestion control algorithm |
| `net.ipv4.tcp_low_latency` / `tcp_slow_start_after_idle` | Latency-related TCP behavior (`tcp_slow_start_after_idle=0` avoids cwnd reset on idle) |
| `net.ipv4.conf.all.rp_filter` | Reverse-path filtering; can drop asymmetric-routed traffic on multi-homed robots |
| `net.ipv4.conf.*.arp_ignore` / `arp_announce` | ARP behavior on multi-NIC hosts |

The **bandwidth-delay product** determines the buffer size needed to fill a path:

$$BDP = B \times RTT$$

For $B = 100\ \text{Mbit/s}$ and $RTT = 40\ \text{ms}$: $BDP = 100 \times 10^{6} \times 0.04 / 8 = 500{,}000$ bytes, so socket buffers should permit at least about 0.5 MB.

```bash
# /etc/sysctl.d/90-robot-net.conf
net.core.rmem_max = 134217728
net.core.wmem_max = 134217728
net.core.netdev_max_backlog = 5000
net.ipv4.tcp_rmem = 4096 131072 67108864
net.ipv4.tcp_wmem = 4096 65536 67108864
net.ipv4.tcp_slow_start_after_idle = 0
net.ipv4.conf.all.rp_filter = 2
```

Apply with `sudo sysctl --system`. These values are starting points [Inference]; validate against your workload.

#### NIC and Driver Tuning

```bash
# Ring buffer sizes
sudo ethtool -g eth0
sudo ethtool -G eth0 rx 4096 tx 4096

# Interrupt coalescing: lower usecs for lower latency, higher for throughput
sudo ethtool -c eth0
sudo ethtool -C eth0 rx-usecs 0 tx-usecs 0        # minimize latency (higher CPU use)

# Offloads (GRO/LRO/TSO/GSO) can add latency or interfere with capture
sudo ethtool -K eth0 gro off lro off

# Multi-queue and RSS
sudo ethtool -l eth0
sudo ethtool -L eth0 combined 4

# Disable Energy-Efficient Ethernet if it causes link flaps or latency
sudo ethtool --set-eee eth0 eee off

# Flow control
sudo ethtool -a eth0
```

#### IRQ and CPU Placement

```bash
grep eth0 /proc/interrupts
echo 2 | sudo tee /proc/irq/<IRQ>/smp_affinity_list      # steer NIC IRQ to CPU 2
# RPS/XPS software steering
echo f | sudo tee /sys/class/net/eth0/queues/rx-0/rps_cpus
```

Keep NIC interrupts and network threads on housekeeping cores and away from CPUs isolated for real-time control loops (`isolcpus`, `nohz_full`). `irqbalance` may undo manual placement; configure or disable it for tuned systems.

#### Kernel Bypass and Fast Paths

| Technology | Purpose | Notes |
| --- | --- | --- |
| **XDP / eBPF** | Programmable packet processing at the driver level | Filtering, load balancing, telemetry |
| **AF_XDP** | Zero-copy user-space packet I/O | Requires driver support |
| **DPDK** | Poll-mode user-space drivers | Dedicated cores and NICs, high complexity |
| **io_uring** | Asynchronous I/O including sockets | Reduces syscall overhead |
| **Zero-copy DDS transports** | Shared memory (iceoryx) for same-host traffic | Avoids network stack entirely for local nodes |

---

### Deterministic and Industrial Networking

Control traffic sometimes requires bounded latency beyond best-effort Ethernet.

| Technology | Description |
| --- | --- |
| **VLANs (802.1Q)** | Separate control, sensor, and management traffic; priority via PCP bits |
| **TSN (Time-Sensitive Networking)** | IEEE 802.1 standards (802.1AS time sync, 802.1Qbv scheduled traffic, 802.1Qbu preemption); Linux support via `taprio`, `etf`, `cbs` qdiscs and TSN-capable NICs |
| **EtherCAT** | Real-time fieldbus using `AF_PACKET` raw frames or a dedicated master (IgH EtherCAT Master, SOEM); needs a driver-supported NIC and minimal jitter |
| **PROFINET, EtherNet/IP, Modbus TCP, OPC UA** | Industrial protocols over Ethernet, with different real-time classes |
| **CAN / CAN FD (SocketCAN)** | Robust fieldbus for actuators; appears as an interface but not IP |
| **PREEMPT_RT** | Real-time kernel that reduces scheduling latency of network processing threads |

**Example**: VLAN interfaces for traffic separation

```bash
sudo ip link add link eth0 name eth0.10 type vlan id 10     # control
sudo ip link add link eth0 name eth0.20 type vlan id 20     # sensors
sudo ip addr add 10.10.10.5/24 dev eth0.10
sudo ip addr add 10.10.20.5/24 dev eth0.20
sudo ip link set eth0.10 up
sudo ip link set eth0.20 up
# Map socket priority to VLAN PCP
sudo ip link set eth0.10 type vlan egress-qos-map 0:5 1:5
```

**Example**: Time-aware shaping with `taprio` (TSN-capable NIC required)

```bash
sudo tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
    queues 1@0 1@1 2@2 \
    base-time 1000000000 \
    sched-entry S 01 300000 \
    sched-entry S 02 300000 \
    sched-entry S 04 400000 \
    clockid CLOCK_TAI
```

Availability and parameters depend on kernel version and NIC/driver capabilities.

**Example**: SocketCAN and CAN bridging

```bash
sudo ip link add dev vcan0 type vcan            # virtual CAN for testing
sudo ip link set up vcan0
candump vcan0 &
cansend vcan0 123#11223344
sudo ip link set can0 type can bitrate 1000000 dbitrate 4000000 fd on
```

---

### Network Security

| Area | Practice |
| --- | --- |
| **Attack surface** | Bind services to specific interfaces; close unused ports; audit with `ss -tulpn` |
| **Firewall** | Default-deny inbound with nftables; allow only required subnets and ports |
| **SSH hardening** | Key-based authentication, disable password login and root login, use `AllowUsers`, consider `fail2ban` |
| **Encrypted transport** | TLS (mutual TLS for fleet APIs), WireGuard or IPsec VPNs, MQTT over TLS |
| **DDS security** | SROS 2 / DDS-Security: authentication, access control, and encryption with certificates |
| **Segmentation** | Separate VLANs for control, payload, guest, and management networks |
| **Spoofing protection** | `rp_filter`, ARP inspection on managed switches, static neighbor entries on critical links |
| **Physical/port security** | 802.1X (`wpa_supplicant`), MAC filtering as a supplementary measure only |
| **Updates** | Signed OTA updates over authenticated channels |
| **Monitoring** | Log dropped packets, use IDS on gateways, track unexpected connections |

**Example**: WireGuard tunnel from a robot to a fleet server

```ini
# /etc/wireguard/wg0.conf (robot)
[Interface]
PrivateKey = <robot-private-key>
Address = 10.100.0.12/32
DNS = 10.100.0.1

[Peer]
PublicKey = <server-public-key>
Endpoint = fleet.example.com:51820
AllowedIPs = 10.100.0.0/24
PersistentKeepalive = 25
```

```bash
sudo wg-quick up wg0
sudo wg show
sudo systemctl enable wg-quick@wg0
```

`PersistentKeepalive` maintains NAT mappings on cellular or NATed uplinks.

**Example**: SROS 2 keystore setup (ROS 2)

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /robot/motor_driver
export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce
```

Command syntax and variables can differ between ROS 2 distributions [version-dependent].

Do not expose control ports (motor drivers, PLC protocols, unauthenticated Modbus/OPC UA endpoints) to untrusted networks. Many industrial protocols lack authentication by default.

---

### Application-Level Messaging Patterns

| Pattern / Protocol | Transport | Strength | Robotics Use |
| --- | --- | --- | --- |
| **ROS 2 / DDS** | UDP (RTPS), optional shared memory | Discovery, QoS profiles, typed messages | Intra-robot and multi-robot communication |
| **MQTT** | TCP | Lightweight publish/subscribe via broker, retained messages, last-will | Fleet telemetry, IoT integration |
| **gRPC / Protobuf** | HTTP/2 over TCP | Strongly typed RPC, streaming | Service APIs, cloud connections |
| **REST / WebSocket** | HTTP/TCP | Ubiquitous tooling | Dashboards, teleoperation UIs |
| **ZeroMQ / nanomsg** | TCP, IPC, UDP multicast | Brokerless messaging patterns | Custom pipelines |
| **WebRTC / RTP / RTSP** | UDP (SRTP) | Low-latency video with congestion control | Teleoperation video |
| **OPC UA** | TCP | Industrial interoperability, information models | Factory integration |
| **rosbridge / Foxglove bridge** | WebSocket | Browser access to ROS data | Visualization and remote monitoring |

DDS QoS reliability (`RELIABLE` vs `BEST_EFFORT`) interacts with the transport. Reliable delivery over lossy Wi-Fi may produce bursts of retransmission and latency spikes, so sensor streams typically use `BEST_EFFORT` with depth-limited queues, while commands use `RELIABLE`.

**Example**: ROS 2 QoS profile for sensor data (Python)

```python
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy, DurabilityPolicy

sensor_qos = QoSProfile(
    reliability=ReliabilityPolicy.BEST_EFFORT,
    history=HistoryPolicy.KEEP_LAST,
    depth=5,
    durability=DurabilityPolicy.VOLATILE,
)
```

**Example**: MQTT publish and subscribe with a last-will status message

```bash
mosquitto_sub -h broker.local -t 'fleet/+/status' -v
mosquitto_pub -h broker.local -t 'fleet/robot42/battery' -m '{"pct":87}' -q 1
```

---

### Failure Handling and Resilience

```mermaid
flowchart TB
    U["Uplink/peer healthy"] --> M{"Heartbeat received within timeout?"}
    M -- Yes --> U
    M -- No --> D["Declare link degraded"]
    D --> S["Enter safe behavior: stop, hold, or return-to-base"]
    S --> R["Attempt reconnect with backoff and jitter"]
    R --> V{"Peer identity and state verified?"}
    V -- No --> R
    V -- Yes --> C["Resume with fresh commands only"]
    C --> U
```

**Design practices**

- Use **heartbeats and watchdogs** at the application layer; TCP keepalive or link-state events alone may be too slow to detect failures.
- Set `TCP_USER_TIMEOUT` and appropriate keepalive intervals to detect dead peers in seconds.
- Use **exponential backoff with jitter** for reconnects to avoid synchronized reconnection storms across a fleet.
- Reject stale commands after reconnect by including sequence numbers or timestamps.
- Design **store-and-forward** telemetry: buffer locally, upload when connectivity returns.
- Monitor link quality (RTT, loss, signal strength) and adapt bitrate or QoS.
- Keep safety-critical functions (emergency stop, collision avoidance) local to the robot; do not require network round-trips for them.

**Example**: Link monitor with systemd and `networkd-dispatcher` or a simple watchdog loop

```bash
#!/bin/bash
# /usr/local/bin/link-watchdog.sh
TARGET=192.168.10.1
FAILS=0
while true; do
    if ping -c1 -W1 "$TARGET" >/dev/null 2>&1; then
        FAILS=0
    else
        FAILS=$((FAILS+1))
        logger -p user.warning "link-watchdog: $TARGET unreachable ($FAILS)"
        if [ "$FAILS" -ge 3 ]; then
            systemctl start robot-safe-hold.target
        fi
    fi
    sleep 1
done
```

**Example**: Python reconnect loop with exponential backoff and jitter

```python
import random
import socket
import time

def connect_with_backoff(host, port, base=0.5, cap=30.0):
    attempt = 0
    while True:
        try:
            s = socket.create_connection((host, port), timeout=3)
            s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
            return s
        except OSError:
            delay = min(cap, base * (2 ** attempt))
            time.sleep(delay * random.uniform(0.5, 1.0))
            attempt += 1
```

---

### Boot-Time and Service Ordering

- Services that require a configured network should depend on `network-online.target` (`After=network-online.target` and `Wants=network-online.target`), and the matching wait service must be enabled (`systemd-networkd-wait-online.service` or `NetworkManager-wait-online.service`).
- `network.target` alone only indicates that network management started, not that addresses are ready.
- For isolated robot LANs without a gateway, `wait-online` may time out. Configure `RequiredForOnline=no` on optional interfaces or use `--any` / `--interface` options.
- Middleware should tolerate late interface arrival and re-scan interfaces, or bind to `0.0.0.0` with explicit peer lists.

```ini
# /etc/systemd/system/robot-bringup.service
[Unit]
Description=Robot bringup
After=network-online.target
Wants=network-online.target

[Service]
User=robot
ExecStart=/opt/robot/bin/bringup
Restart=on-failure
RestartSec=2

[Install]
WantedBy=multi-user.target
```

```ini
# /etc/systemd/network/20-usb0.network (optional link should not block boot)
[Match]
Name=usb0

[Link]
RequiredForOnline=no
```

---

### Troubleshooting Guide

| Symptom | Likely Causes | Diagnostics |
| --- | --- | --- |
| ROS 2 nodes on two machines cannot see each other | Different `ROS_DOMAIN_ID`, multicast blocked, firewall, wrong interface, different RMW | `ros2 doctor`, `tcpdump -i eth0 udp port 7400`, `ip maddr`, check `RMW_IMPLEMENTATION` |
| Discovery works but data does not flow | Firewall blocks dynamic UDP ports, MTU/fragmentation issues, asymmetric routing | `tcpdump`, `nft list ruleset`, `ping -M do -s 1472 host` |
| High latency spikes over Wi-Fi | Power save, roaming scans, channel congestion, retransmissions | `iw dev wlan0 link`, `iw ... station dump`, disable power save |
| Periodic packet loss at high message rates | Small UDP buffers, CPU saturation, ring overflow | `nstat -az | grep -i rcvbuf`, `ip -s link`, increase `rmem_max` |
| Large messages never arrive | Fragment loss, MTU mismatch, blocked ICMP fragmentation-needed | `tracepath host`, `ping -M do -s N`, adjust MTU or DDS fragment size |
| Two NICs on same subnet behave erratically | ARP flux, `rp_filter`, wrong source routing | `arp_ignore=1`, `arp_announce=2`, `rp_filter=2`, policy routing |
| Works on Ethernet, fails in Docker bridge | Multicast not forwarded through NAT bridge | Use `--network host`, macvlan, or unicast peers |
| Service starts before network ready | Missing `network-online.target` dependency | `systemd-analyze critical-chain`, add dependencies |
| Name resolution delays (5+ s) | Unreachable DNS server, IPv6 AAAA timeouts, mDNS issues | `resolvectl`, `dig`, reduce DNS list, add hosts entries |
| Time offsets between machines | NTP unreachable, no PTP, clock drift | `chronyc tracking`, `ptp4l -m` logs |
| Interface names change after hardware swap | Predictable naming based on MAC/path | `.link` files or udev rules for stable names |
| `Address already in use` | Port bound by another process or lingering `TIME_WAIT` | `ss -lntp`, `SO_REUSEADDR`, correct shutdown sequence |
| Link flaps | Cable, connector, EEE, autonegotiation mismatch | `ethtool eth0`, `dmesg`, replace cable, disable EEE |

```bash
# Compact network diagnostic bundle
uname -r
ip -br addr; ip route; ip -6 route
ip -s link
ss -s; ss -tulpn
nft list ruleset | head -50
resolvectl status | head -30
chronyc tracking 2>/dev/null
journalctl -u NetworkManager -u systemd-networkd -b --no-pager | tail -50
dmesg --ctime | egrep -i 'eth|link|wlan|firmware|nf_conntrack' | tail -50
```

**Path MTU check**: The largest payload that fits without fragmentation over a 1500-byte MTU path is $1500 - 20 - 8 = 1472$ bytes of ICMP data (20-byte IP header and 8-byte ICMP header):

```bash
ping -M do -s 1472 -c 3 192.168.10.20
```

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Separate traffic classes**: Use VLANs, dedicated NICs, or QoS to isolate real-time control, high-bandwidth sensors, and management traffic.
2. **Prefer wired links for control**: Reserve wireless for non-critical or degradation-tolerant flows, and design safe behavior for link loss.
3. **Configure discovery explicitly**: Use static peers, fixed interfaces, and unique domain IDs rather than relying on broadcast/multicast in complex networks.
4. **Match transport to data**: Best-effort UDP for streams where the latest sample matters, reliable transports for commands and configuration, and shared memory for same-host large messages.
5. **Size buffers and MTU deliberately**: Increase UDP buffers for high-rate sensors, avoid fragmentation, and account for tunnel overhead.
6. **Keep safety local**: Emergency stop, collision avoidance, and watchdogs must not depend on remote network availability.
7. **Synchronize time**: Use `chrony` for general alignment and PTP with hardware timestamping where sub-microsecond accuracy is required.
8. **Secure by default**: Default-deny firewall, authenticated and encrypted channels, segmented networks, minimal exposed services.
9. **Make network configuration reproducible**: Manage interface, firewall, and middleware configuration declaratively (systemd-networkd, Netplan, nftables files) and ship it with the robot image.
10. **Measure continuously**: Publish latency, loss, RSSI, retransmission, and queue-drop metrics as diagnostics, and test under emulated adverse conditions with `tc netem`.
11. **Test failure modes**: Unplug cables, roam between access points, throttle bandwidth, and restart brokers as part of hardware-in-the-loop and field trials.

**Example**: Network health diagnostic publisher (Python sketch for ROS 2 or MQTT integration)

```python
import subprocess
import time

def sample():
    # Round-trip time to gateway
    out = subprocess.run(["ping", "-c", "3", "-W", "1", "192.168.10.1"],
                         capture_output=True, text=True).stdout
    rtt = None
    for line in out.splitlines():
        if "min/avg/max" in line:
            rtt = float(line.split("=")[1].split("/")[1])   # avg in ms
    # Interface counters
    with open("/sys/class/net/eth0/statistics/rx_dropped") as f:
        rx_drop = int(f.read())
    return {"rtt_ms": rtt, "rx_dropped": rx_drop, "t": time.time()}

while True:
    print(sample())          # publish to a diagnostics topic in a real system
    time.sleep(5)
```

**Conclusion**

The Linux networking stack provides a layered, configurable path from application sockets through transport and IP layers, queueing disciplines, drivers, and NIC hardware. Robotics systems benefit from understanding this path because latency, jitter, loss, and discovery behavior are determined by settings at every layer: interface and route configuration with `iproute2`, firewalling with nftables, shaping with `tc`, buffers and offloads with `sysctl` and `ethtool`, and time synchronization with chrony or PTP. Reliable robots isolate traffic classes, configure DDS or other middleware explicitly, secure and segment networks, monitor link health, and enter safe states when connectivity degrades. Behavior differs across kernel versions, drivers, wireless hardware, and middleware releases, so validate configurations on the target hardware with realistic load and fault-injection testing.

---

**Related Topics**

- Real-time Linux (PREEMPT_RT) and IRQ/CPU isolation for network processing
- ROS 2 middleware internals: DDS, RMW layers, QoS, and discovery
- Time-Sensitive Networking (TSN) and industrial Ethernet (EtherCAT, PROFINET)
- eBPF, XDP, and advanced kernel network observability
- Wireless networking for mobile robots: roaming, mesh, and private 5G
- VPNs and secure fleet connectivity (WireGuard, IPsec, mTLS)
- Containers and Kubernetes networking for robotics workloads
- SocketCAN and fieldbus integration
- Network time synchronization with chrony and linuxptp
- Telemetry, MQTT, and cloud connectivity for fleets