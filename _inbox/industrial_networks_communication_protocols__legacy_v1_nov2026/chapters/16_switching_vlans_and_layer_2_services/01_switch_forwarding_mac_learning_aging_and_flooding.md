## Switch Forwarding: MAC Learning, Aging, and Flooding

### Overview

An Ethernet **switch** (an IEEE 802.1D / 802.1Q **MAC bridge**) forwards frames between ports based on the **destination MAC address**. It does not need to be configured with the location of each device. Instead, it builds a table of MAC address-to-port associations by observing the **source MAC address** of received frames. This self-building table is the **Filtering Database (FDB)**, commonly called the **MAC address table**, **CAM table**, or **forwarding table**.

Three behaviors define transparent bridging:

- **Learning**: associating a source MAC address (and VLAN) with the port on which it was seen.
- **Aging**: removing entries that have not been refreshed for a configured time, so the table follows physical changes and does not grow without bound.
- **Flooding**: sending a frame out of all eligible ports when the destination is unknown, broadcast, or multicast without a more specific rule.

In industrial networks, these behaviors determine how deterministic and robust cell-level and line-level traffic is. Examples include:

- **Unknown-unicast flooding** from a PLC to an I/O device after a topology change or a table flush.
- **Broadcast and multicast load** from protocols such as PROFINET DCP, EtherNet/IP implicit I/O multicast, and ARP.
- **Recovery time** after a ring reconfiguration (for example RSTP, MRP, or DLR), where stale MAC entries cause traffic to be sent toward a dead path.
- **Table capacity** on compact industrial switches, which may hold only a few thousand entries.

**Key Points**

- Learning uses the **source** MAC address. Forwarding uses the **destination** MAC address.
- The table is keyed by **(VLAN ID, MAC address)** in a VLAN-aware bridge (Independent VLAN Learning, IVL), or by MAC address alone in a Shared VLAN Learning (SVL) configuration.
- A frame is **never sent back out of the port it arrived on** (the ingress port is excluded when flooding or forwarding).
- Behavior details such as table size, default aging time, and hash handling are **implementation-specific** and vary by vendor and model.

### Terminology

| Term | Definition |
| --- | --- |
| FDB (Filtering Database) | The data structure holding MAC-to-port forwarding information |
| Dynamic entry | An entry learned automatically and subject to aging |
| Static entry | An administratively configured entry that is not aged |
| CAM | Content Addressable Memory, hardware used for fast lookups in many switch ASICs |
| IVL | Independent VLAN Learning: each VLAN has its own FDB |
| SVL | Shared VLAN Learning: several VLANs share one FDB |
| Unknown unicast | A unicast frame whose destination MAC is not in the FDB |
| BUM traffic | Broadcast, Unknown-unicast, and Multicast traffic |
| Ingress port | The port on which a frame is received |
| Egress port | A port out of which a frame is transmitted |
| Station move | A known MAC address appearing on a different port |
| MAC flapping | Rapid, repeated station moves of the same MAC between ports, usually indicating a loop |
| Topology Change Notification (TCN) | A signal in spanning tree indicating a topology change, which triggers FDB flushing or fast aging |

### Frame Format Fields Used for Forwarding

The switch examines the Ethernet header fields shown below. For a VLAN-tagged frame, the 802.1Q tag follows the source MAC address.

| Field | Size | Use in forwarding |
| --- | --- | --- |
| Destination MAC | 6 bytes | Lookup key for forwarding decision |
| Source MAC | 6 bytes | Learning key |
| 802.1Q tag (optional) | 4 bytes | Supplies the VLAN ID for the FDB key |
| EtherType / Length | 2 bytes | Not used for basic forwarding |

#### Address Types

| Type | How identified | Default handling |
| --- | --- | --- |
| Unicast | Least-significant bit of the first octet is 0 | Forward by FDB lookup, flood if unknown |
| Multicast | Least-significant bit of the first octet is 1 | Flood within the VLAN, unless snooping or static entries restrict it |
| Broadcast | `FF:FF:FF:FF:FF:FF` | Flood within the VLAN |
| Link-local reserved | `01:80:C2:00:00:00` to `01:80:C2:00:00:0F` | Not forwarded by a compliant bridge (consumed or handled locally) |

### The Forwarding Decision

For each frame received on an ingress port, a bridge performs the following steps.

1. **Ingress checks**: verify the frame is valid (FCS, size), the port is enabled, and the port's spanning tree state permits learning or forwarding.
2. **VLAN classification**: determine the VLAN ID from the tag, or assign the port VLAN ID (PVID) for untagged frames.
3. **Learning**: if the source MAC is a valid unicast address and the port state permits learning, create or refresh the entry (VLAN, source MAC, ingress port).
4. **Destination lookup**: search the FDB for (VLAN, destination MAC).
5. **Decision**:
   - Destination is **found** and the egress port differs from the ingress port: forward out of that port only.
   - Destination is **found** and the egress port equals the ingress port: **filter** (discard), since the destination is on the same segment as the source.
   - Destination is **not found**, or is broadcast, or is multicast without a specific entry: **flood** to all other ports that are members of the VLAN and in the forwarding state.

```mermaid
flowchart TD
    A["Frame received on ingress port"] --> B{"Port state allows learning or forwarding?"}
    B -- No --> X["Discard frame"]
    B -- Yes --> C["Determine VLAN ID (tag or PVID)"]
    C --> D{"Source MAC is valid unicast?"}
    D -- Yes --> E["Learn or refresh: VLAN, source MAC, ingress port"]
    D -- No --> F["Do not learn"]
    E --> G{"Destination is unicast?"}
    F --> G
    G -- No --> L["Flood to all other ports in VLAN"]
    G -- Yes --> H{"Destination found in FDB?"}
    H -- No --> L
    H -- Yes --> I{"Egress port equals ingress port?"}
    I -- Yes --> J["Filter: discard frame"]
    I -- No --> K{"Egress port in forwarding state?"}
    K -- Yes --> M["Forward out of egress port only"]
    K -- No --> X
```

### MAC Learning

#### Mechanism

Learning is **passive** and **source-driven**. When a frame arrives with source MAC `S` on port `P` in VLAN `V`:

- If no entry for `(V, S)` exists, one is created pointing to `P`, with its age timer started.
- If an entry exists and already points to `P`, only its age timer is reset.
- If an entry exists but points to a different port `Q`, a **station move** is recorded: the entry is updated to `P`. This is how a device that is physically relocated is found again without administrator action.

Only **unicast** source addresses are learned. A frame with a multicast or broadcast source address is invalid for learning purposes and is not entered into the table.

#### Port States and Learning

Learning is permitted or suppressed depending on the spanning tree port state.

| STP/RSTP state | Receives data frames | Learns MACs | Forwards data frames |
| --- | --- | --- | --- |
| Discarding (Blocking, Listening) | No (BPDUs only) | No | No |
| Learning | Yes (for learning) | Yes | No |
| Forwarding | Yes | Yes | Yes |

The classic 802.1D **Learning** state exists to populate the FDB before a port starts forwarding, which reduces flooding right after the port transitions to forwarding. In RSTP, the Discarding state replaces Blocking and Listening, and the Learning state is preserved. [Inference] Rapid transitions in RSTP can leave the FDB temporarily incomplete, so flooding bursts after a change are expected.

#### Worked Example: Learning and Flooding on a Four-Port Switch

Setup: a switch with ports 1 to 4, an empty FDB, a PLC on port 1 (MAC `AA`), an I/O block on port 2 (MAC `BB`), an HMI on port 3 (MAC `CC`), and port 4 unused with a link-up to a drive (MAC `DD`).

| Step | Frame (src → dst) | Ingress | Table after learning | Action |
| --- | --- | --- | --- | --- |
| 1 | AA → BB | 1 | AA:1 | BB unknown, flood to ports 2, 3, 4 |
| 2 | BB → AA | 2 | AA:1, BB:2 | AA known on port 1, forward to port 1 only |
| 3 | CC → AA | 3 | AA:1, BB:2, CC:3 | Forward to port 1 only |
| 4 | AA → BB | 1 | unchanged (AA refreshed) | BB known, forward to port 2 only |
| 5 | DD → FF:FF:FF:FF:FF:FF | 4 | AA:1, BB:2, CC:3, DD:4 | Broadcast, flood to ports 1, 2, 3 |
| 6 | AA → DD | 1 | unchanged | Forward to port 4 only |

After step 2, the PLC-I/O conversation is **unicast-only** between ports 1 and 2, and the HMI and drive no longer see it.

```mermaid
sequenceDiagram
    participant PLC as PLC (AA, port 1)
    participant SW as Switch
    participant IO as I/O Block (BB, port 2)
    participant HMI as HMI (CC, port 3)
    PLC->>SW: Frame AA to BB
    Note over SW: Learn AA on port 1. BB unknown.
    SW-->>IO: Flood copy
    SW-->>HMI: Flood copy
    IO->>SW: Frame BB to AA
    Note over SW: Learn BB on port 2. AA known.
    SW-->>PLC: Forward to port 1 only
    PLC->>SW: Frame AA to BB
    Note over SW: Both known
    SW-->>IO: Forward to port 2 only
```

### MAC Aging

#### Purpose

Aging prevents the FDB from retaining entries for devices that have been removed, powered down, or moved. It also frees table space and ensures stale entries do not blackhole traffic.

#### Aging Process

- Each dynamic entry has an **age timer**, reset whenever a frame with that source MAC is received on the associated port in the associated VLAN.
- If the timer reaches the **aging time** without being refreshed, the entry is deleted.
- After deletion, a frame destined to that MAC is treated as unknown unicast and is **flooded** until the device transmits again and is re-learned.

#### Aging Time Parameters

IEEE 802.1D / 802.1Q define the **Ageing Time** parameter with a recommended default of **300 seconds** and a permitted range of 10 to 1,000,000 seconds. Many vendors default to 300 s, but this is not universal, and hardware implementations typically age entries in coarse steps so the actual deletion time can be between roughly one and two times the configured value. [Inference] The exact granularity depends on the ASIC and software scanning interval.

Stated generally, an entry is removed at some time $t_{remove}$ after the last frame, where:

$$T_{aging} \le t_{remove} \lesssim 2 \times T_{aging}$$

for implementations that scan the table once per aging period. This is an implementation-dependent approximation.

#### Choosing an Aging Time in Industrial Networks

| Situation | Consideration |
| --- | --- |
| Devices send traffic rarely (for example once every few minutes) | If silence exceeds the aging time, the entry expires and the next frame toward that device is flooded. Use an aging time longer than the longest quiet period. |
| Cyclic I/O with fast update rates | Entries are refreshed constantly. Aging rarely matters, but one-directional traffic can cause expiry (see below). |
| Frequent device replacement or mobile devices (AGVs, handheld terminals) | A shorter aging time reduces stale entries, but station moves already update the entry on first transmission. |
| Small-capacity switches with many devices | A shorter aging time reduces table occupancy. |

A key recurring problem is **asymmetric traffic**. Suppose device X sends frequently to device Y, but Y never replies. The switch learns X, but Y's entry is never refreshed. When Y's entry expires, every frame to Y is **flooded** to all ports in the VLAN. This is a well-known cause of unexpected load on other plant-floor devices. Typical industrial examples include a camera streaming UDP to a recorder that does not reply, or a multicast producer.

**Key Points**

- Entries age based on **source** activity only. Traffic that is merely *received by* a device does not refresh its entry.
- A device that is silent for longer than the aging time becomes unknown-unicast destination for any sender.
- Ping or periodic keepalives from silent devices can keep their entries alive.

#### Aging Control from Topology Changes

When spanning tree detects a topology change, the bridge must stop using entries that may now point in the wrong direction.

- In classic 802.1D, receipt of a **Topology Change Notification (TCN)** causes bridges to reduce the aging time to the **forward delay** (default 15 s) for a period, so wrong entries expire quickly.
- In RSTP (802.1D-2004 and 802.1Q), a topology change causes bridges to **flush** FDB entries learned on all ports except the port on which the change was received, and except edge ports. This makes reconvergence much faster but causes a brief burst of flooding while the table is rebuilt.
- Ring protocols such as **MRP** (Media Redundancy Protocol, IEC 62439-2) and **DLR** (Device Level Ring, an ODVA protocol) have their own mechanisms to flush or update FDB entries after a ring change. MRP uses topology change messages (MRP_TopologyChange) that instruct clients to clear their FDBs. [Inference] Implementation details such as the flush interval and whether only affected ports are flushed vary by vendor.

```mermaid
stateDiagram-v2
    [*] --> Absent
    Absent --> Learned: Frame received with new source MAC
    Learned --> Learned: Frame from same MAC on same port (timer reset)
    Learned --> Moved: Frame from same MAC on different port
    Moved --> Learned: Entry updated to new port, timer reset
    Learned --> Removed: Aging timer expires
    Learned --> Removed: Topology change flush
    Learned --> Removed: Link down on port
    Removed --> Absent
    Absent --> Static: Administrator adds static entry
    Static --> Absent: Administrator removes entry
```

#### Link-Down Flush

Most switches remove (or mark invalid) all dynamic entries associated with a port when its link goes down. Without this, frames for devices behind a failed link would be sent to a dead port until aging expired. The exact behavior (immediate removal versus mark-and-age) depends on the implementation.

### Flooding

#### What Is Flooded

| Frame class | Handling by default |
| --- | --- |
| Broadcast | Flooded to all ports in the VLAN except ingress |
| Unknown unicast | Flooded to all ports in the VLAN except ingress |
| Multicast (no snooping, no static entry) | Flooded to all ports in the VLAN except ingress, treated like broadcast |
| Known unicast | Not flooded (forwarded to the single egress port) |

#### Eligible Egress Ports

Flooding is **scoped**. A port receives a flooded copy only if:

1. It is a **member of the same VLAN** (tagged or untagged).
2. Its spanning tree state is **Forwarding**.
3. It is **not the ingress port**.
4. No port-level restriction applies, such as a **protected port**, **private VLAN** isolation, **storm control** blocking, or a port-based egress filter.

VLANs are therefore the primary tool for limiting flooding domains. A plant-wide flat network with a single VLAN means every broadcast and every unknown unicast reaches every device.

#### Flood Amplification

Because each switch floods independently, a frame entering a network of $n$ switches in a tree can be replicated on every link. In a topology that contains a **loop** with no loop prevention, a flooded frame is re-flooded indefinitely by each switch and the copy count grows without limit, producing a **broadcast storm**. A bridge frame has no TTL field, so nothing removes the frames except loop prevention (STP/RSTP/MRP/DLR or equivalent).

The aggregate offered flooding load on an edge link in a flat VLAN of $N$ sources is approximately:

$$L_{flood} \approx \sum_{i=1}^{N} (r_{b,i} + r_{u,i})$$

where $r_{b,i}$ is the broadcast/multicast rate and $r_{u,i}$ is the unknown-unicast rate of source $i$, measured in the same units (bit/s or frames/s). This is a simplified model that ignores frame size differences and egress filtering.

#### Controlling Flooding

| Mechanism | Effect |
| --- | --- |
| VLAN segmentation | Confines BUM traffic to the VLAN's ports |
| IGMP snooping | Restricts IP multicast to ports with interested receivers (plus router ports) |
| MLD snooping | The equivalent for IPv6 multicast |
| Static multicast MAC entries | Pin specific multicast groups to listed ports |
| Static unicast MAC entries | Prevents unknown-unicast flooding for known devices and prevents aging |
| Storm control | Rate-limits (or blocks) broadcast, multicast, and unknown unicast above a threshold |
| Unknown unicast flood blocking | Drops unknown unicast instead of flooding on a given port |
| Unknown multicast flood blocking | Drops multicast without a membership entry |
| Port isolation / protected ports | Prevents flooding between protected ports |
| Private VLANs | Restricts communication between host ports within a VLAN |

**Example**

Frames to a PROFINET device using the DCP "Identify" multicast address `01:0E:CF:00:00:00` are delivered by flooding in the VLAN in a default configuration. This behavior is intentional because DCP is a discovery protocol. Per-port flood blocking of this multicast address on ports that do not need it reduces unnecessary load, but blocking it on a path between controller and devices disables discovery.

### MAC Table Capacity and Overflow

The FDB has finite size, from a few hundred entries on small devices to over 100,000 on enterprise-class platforms. [Inference] Many compact industrial switches are in the low thousands, though this varies by model.

When the table is **full**:

- New source addresses cannot be learned.
- Frames to the unlearned destinations are **flooded** as unknown unicast.
- The switch continues to forward known traffic correctly, but the flooding load increases.

Some implementations employ **hash-based** tables with buckets. A bucket can overflow (hash collision) even when the overall table is not full, so a specific MAC may fail to be learned while many entries remain free. This is implementation-specific.

#### Impact in Industrial Networks

- Virtualized hosts, container platforms, and VM-heavy edge servers can generate many MAC addresses behind a single port.
- Misbehaving devices or attack tools can generate frames with randomized source MACs (a **MAC flooding attack**), filling the FDB and forcing the switch to flood traffic, which allows eavesdropping.
- A loop produces **MAC flapping**, where the same MACs repeatedly move between ports, consuming CPU or hardware update bandwidth.

### Static and Secure MAC Entries

#### Static Entries

An administrator can create a static entry binding a MAC (and VLAN) to a port. Static entries:

- Are not aged out.
- Survive topology change flushes (typically, depending on the vendor) but are usually lost if not saved to configuration and the switch reboots.
- Prevent flooding toward known critical devices.
- Can also **drop** traffic from or to a particular MAC when configured as a discard entry (vendor-specific).

#### Port Security (Sticky and Limited MAC)

Port security features restrict the number or identity of MAC addresses allowed on an access port. Common options:

| Option | Description |
| --- | --- |
| Maximum MAC count | Limits learned addresses on a port, for example to 1 for a single PLC |
| Sticky learning | Dynamically learned MACs are converted into persistent secure entries |
| Violation action | Protect (drop), Restrict (drop and log), or Shutdown (error-disable the port) |
| Aging for secure entries | Secure entries may be configured to age based on absolute or inactivity time |

In an industrial environment, port security supports **device-swap control** and tamper detection. It may conflict with workflows where maintenance laptops are moved among ports. A shutdown violation action also needs a documented recovery process because the port goes offline until reset.

### Independent and Shared VLAN Learning

| Property | IVL | SVL |
| --- | --- | --- |
| FDB key | (VLAN ID, MAC) | MAC only (within a set of VLANs sharing an FDB) |
| Same MAC in two VLANs | Separate entries, can differ in port | One entry, points to a single port |
| Typical use | Standard enterprise and industrial designs | Special cases such as certain legacy or asymmetric VLAN designs |
| Risk | Larger table consumption | Wrong forwarding if one MAC is present on different ports in different VLANs |

Most modern industrial switches implement IVL by default. 802.1Q permits both, and a bridge may offer one or both. A device with a **shared MAC** across VLANs (for example a router or a firewall using the same MAC on subinterfaces, or a dual-homed device sharing a MAC) behaves correctly with IVL and incorrectly in some SVL arrangements.

### Related Behaviors That Affect the FDB

#### Link Aggregation (LACP)

For an aggregated link, the FDB entry points to the **aggregator (LAG)**, not a single member port. The hashing algorithm then chooses the member link per frame. The learned association therefore remains stable while members fail or recover.

#### Virtual and Duplicate MACs

- **Redundant controller pairs** and **VRRP/HSRP** gateways use virtual MAC addresses that move between devices on a failover. The switch adapts through relearning after the new active device sends a frame (often a gratuitous ARP or an explicit frame sent at failover).
- **Devices with duplicate MACs**, often from cloned configurations, cause MAC flapping and lost connectivity and must be removed.
- **PROFINET system redundancy and some PLC redundancy schemes** use mechanisms that explicitly send frames after switchover so the network relearns the location. [Inference] Specific behavior depends on the controller vendor.

#### Gratuitous Frames After Failover

After a topology or device failover, an end device or a ring master can transmit a **gratuitous frame** with its source MAC so every switch on the path learns the new location immediately, without waiting for the old entry's aging.

#### Ethernet Rings and Fast Flush

Ring protocols deliberately flush FDB entries on a topology change, because **learned locations are reversed** when traffic switches to the other ring direction. If entries remained, frames would flow into the broken segment until aging expired, causing seconds to minutes of loss.

### Cut-Through and Store-and-Forward Interaction

The forwarding decision happens after the destination MAC is read, which is within the first 6 bytes of the frame (the lookup can begin before the entire frame arrives).

| Mode | Behavior | Learning/FDB relevance |
| --- | --- | --- |
| Store-and-forward | Entire frame received, FCS checked, then forwarded | Corrupt frames can be discarded before learning (implementation-dependent) |
| Cut-through | Forwarding starts after reading the destination MAC | Lowest latency, but a corrupted frame may be partly forwarded before the FCS is checked |
| Fragment-free | Forwarding after the first 64 bytes | Reduces collision-fragment propagation on legacy media |

The lookup latency itself is small. For a frame at line rate, the time to receive the 6-byte destination field on a link of rate $R$ bit/s is:

$$t_{dst} = \frac{(7 + 1 + 6) \times 8}{R}$$

which includes the 7-byte preamble and 1-byte start frame delimiter. On 100 Mbit/s Ethernet this is $112 / (100 \times 10^{6}) = 1.12\,\mu s$. Deterministic cut-through behavior in industrial profiles depends on the switch design and is device-specific.

### Configuration Examples

**Example** (Cisco IOS / IOS-XE style syntax)



```
! View the MAC table
show mac address-table
show mac address-table dynamic vlan 10
show mac address-table address 0000.5e00.0101
show mac address-table interface GigabitEthernet1/0/5
show mac address-table count
show mac address-table aging-time

! Change the aging time (seconds) globally or per VLAN
mac address-table aging-time 600
mac address-table aging-time 120 vlan 20

! Static entry
mac address-table static 0000.5e00.0101 vlan 10 interface GigabitEthernet1/0/5

! Clear dynamic entries
clear mac address-table dynamic
clear mac address-table dynamic interface GigabitEthernet1/0/5
clear mac address-table dynamic vlan 10

! Port security
interface GigabitEthernet1/0/5
 switchport mode access
 switchport access vlan 10
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict

! Flood containment
interface GigabitEthernet1/0/8
 switchport block unicast
 switchport block multicast
 storm-control broadcast level 1.00
 storm-control multicast level 5.00
 storm-control action trap
```

**Example** (Linux bridge)



```
# Create a bridge and add ports
ip link add br0 type bridge
ip link set eth0 master br0
ip link set eth1 master br0
ip link set br0 up

# Show the forwarding database
bridge fdb show br br0
bridge fdb show dev eth0

# Change aging time (value in centiseconds)
ip link set br0 type bridge ageing_time 30000

# Add a static entry
bridge fdb add 02:00:00:aa:bb:01 dev eth0 master static

# Disable flooding or learning on a bridge port
bridge link set dev eth1 flood off
bridge link set dev eth1 learning off
bridge link set dev eth1 mcast_flood off
```

The Linux bridge default aging time is 300 seconds (30000 centiseconds). Option availability depends on the kernel and iproute2 version.

**Example** (SNMP, Bridge MIB)

The `dot1dTpFdbTable` (`1.3.6.1.2.1.17.4.3`) and the VLAN-aware `dot1qTpFdbTable` (`1.3.6.1.2.1.17.7.1.2.2`) expose the FDB. Entries carry a status value: `learned`, `self`, `mgmt` (static), `invalid`, or `other`. The object `dot1dTpAgingTime` (`1.3.6.1.2.1.17.4.2`) holds the aging time in seconds. Polling the FDB table of a large switch is expensive and should be rate-limited.

### Python Simulation of a Learning Switch

The following program implements the learning, aging, and flooding logic described above using only the standard library.

**Example**

```python
from dataclasses import dataclass

BROADCAST = "ff:ff:ff:ff:ff:ff"


def is_multicast(mac: str) -> bool:
    return int(mac.split(":")[0], 16) & 1 == 1


@dataclass
class Entry:
    port: int
    last_seen: float
    static: bool = False


class LearningSwitch:
    def __init__(self, ports, aging=300.0, capacity=8):
        self.ports = set(ports)
        self.aging = aging
        self.capacity = capacity
        self.fdb = {}          # key: (vlan, mac) -> Entry

    def expire(self, now):
        stale = [k for k, e in self.fdb.items()
                 if not e.static and now - e.last_seen >= self.aging]
        for k in stale:
            del self.fdb[k]
        return stale

    def learn(self, vlan, src, port, now):
        if is_multicast(src):
            return                       # never learn group addresses
        key = (vlan, src)
        entry = self.fdb.get(key)
        if entry is None:
            if len(self.fdb) >= self.capacity:
                return                   # table full: cannot learn
            self.fdb[key] = Entry(port, now)
        elif entry.static:
            return
        else:
            if entry.port != port:
                print(f"  station move: {src} port {entry.port} -> {port}")
            entry.port, entry.last_seen = port, now

    def receive(self, vlan, src, dst, in_port, now):
        self.expire(now)
        self.learn(vlan, src, in_port, now)
        entry = self.fdb.get((vlan, dst))
        if is_multicast(dst) or entry is None:
            out = sorted(self.ports - {in_port})
            return "flood", out
        if entry.port == in_port:
            return "filter", []
        return "forward", [entry.port]


sw = LearningSwitch(ports=[1, 2, 3, 4], aging=300.0)
AA, BB, CC, DD = ("02:00:00:00:00:aa", "02:00:00:00:00:bb",
                  "02:00:00:00:00:cc", "02:00:00:00:00:dd")

steps = [
    (0,   AA, BB, 1),
    (1,   BB, AA, 2),
    (2,   CC, AA, 3),
    (3,   AA, BB, 1),
    (4,   DD, BROADCAST, 4),
    (5,   AA, DD, 1),
    (6,   BB, CC, 3),     # BB now appears on port 3 (a station move)
    (400, AA, BB, 1),     # all dynamic entries older than 300 s have aged out
]

for t, src, dst, port in steps:
    action, out = sw.receive(1, src, dst, port, t)
    print(f"t={t:>3}s  {src[-2:]}->{dst[-2:]} in={port}  {action:<7} out={out}")
```

**Output**



```
t=  0s  aa->bb in=1  flood   out=[2, 3, 4]
t=  1s  bb->aa in=2  forward out=[1]
t=  2s  cc->aa in=3  forward out=[1]
t=  3s  aa->bb in=1  forward out=[2]
t=  4s  dd->ff in=4  flood   out=[1, 2, 3]
t=  5s  aa->dd in=1  forward out=[4]
  station move: 02:00:00:00:00:bb port 2 -> 3
t=  6s  bb->cc in=3  filter  out=[]
t=400s  aa->bb in=1  flood   out=[2, 3, 4]
```

The sixth line shows a **station move**: BB is now seen on port 3, the same port as CC, so a frame from BB to CC is **filtered** because both are on the same segment. At t = 400 s, every dynamic entry has aged out, so AA to BB is flooded again.

### Observing Learning and Flooding on a Real Network



```
# Observe frames reaching an end-host that should NOT be receiving them
sudo tcpdump -i eth0 -e -nn 'not broadcast and not multicast and not ether dst <own-MAC>'
```

A host that receives unicast frames addressed to other MACs is receiving **unknown-unicast flooding** (or is connected to a hub or mirror port). Wireshark display filters useful for diagnosis:



```
eth.dst != <own-mac> && !eth.dst.ig
eth.addr == 02:00:00:00:00:aa
```

The `eth.dst.ig` field is the individual/group bit of the destination address, which is set for multicast and broadcast.

### Troubleshooting

| Symptom | Likely cause | Diagnostic action |
| --- | --- | --- |
| Devices receive traffic that is not for them | Unknown-unicast flooding from expired entries or a full table | Check `show mac address-table count`, aging time, and one-way traffic patterns |
| Intermittent connectivity after a link or ring change | Stale FDB entries pointing to the old path | Verify that the ring or STP protocol flushes the table, check TCN counters |
| MAC address constantly moves between ports (flapping) | Layer 2 loop, duplicate MAC, or misconfigured redundant link | Check logs for flap messages, enable loop protection, locate the duplicate |
| Device unreachable after relocation | Old entry persists on upstream switches | Clear the entry, or have the device send a gratuitous frame |
| New devices not learned | Table full, hash bucket overflow, or port security limit reached | Check table utilization and port security status |
| Very high CPU on a switch | Software-processed learning from rapid moves or a MAC flood | Check for loops or flooding attacks, apply storm control |
| Redundant controller failover is slow | FDB retains the old location until aging | Ensure the new primary sends a frame immediately, or shorten aging in that VLAN |
| Critical traffic floods periodically | Periodic quiet intervals longer than the aging time | Increase aging time, add static entries, or add keepalive traffic |
| Multicast reaches all ports | No IGMP snooping or unknown-multicast blocking | Enable snooping with a querier, or add static multicast entries |

### Industrial Design Guidelines

- **Segment with VLANs**: separate control, safety, supervisory, and office traffic so flooding domains remain small.
- **Size the FDB** for the maximum expected MAC count, including virtual machines, containers, and test equipment. Leave headroom.
- **Set aging time deliberately**. The default of 300 s may be shorter than the quiet period of some devices, and longer than acceptable for failover-sensitive redundancy schemes. Use the ring protocol's flush mechanism for fast recovery instead of relying on aging alone.
- **Use IGMP snooping and a querier** wherever multicast I/O (such as EtherNet/IP implicit messaging) is used.
- **Apply storm control** on edge ports as a safety net against loops and misbehaving devices.
- **Apply port security** where appropriate, keeping a documented procedure for device replacement.
- **Monitor FDB statistics**: table utilization, flap events, and topology change counters.
- **Verify behavior after power-up**: all FDBs are empty after a switch reboot, so initial traffic floods until learning completes. Stagger switch and device power-up or accept the temporary flooding.
- **Test failover scenarios** by measuring actual traffic interruption, not just protocol convergence time, since FDB relearning can add to the total outage time.

**Conclusion**

MAC learning, aging, and flooding are the foundation of transparent Layer 2 switching. A switch learns locations from source addresses, forwards by destination address, and falls back to flooding when it lacks information. Aging and topology-change flushing keep the table accurate, while VLANs, snooping, storm control, and static entries bound the cost of flooding. In industrial networks, understanding these mechanisms explains behaviors such as unexpected unicast flooding, failover delays, and table exhaustion, and guides settings that keep control traffic predictable.

**Related Topics**

- Spanning Tree Protocol (STP) and Rapid Spanning Tree Protocol (RSTP) topology change handling
- Media Redundancy Protocol (MRP) and Device Level Ring (DLR) FDB flush behavior
- IGMP snooping, querier, and multicast filtering for industrial I/O
- Storm control and broadcast domain design
- Port security, 802.1X, and MAC-based access control
- VLAN tagging (IEEE 802.1Q), PVID, and independent versus shared VLAN learning
- Link aggregation (IEEE 802.1AX) and hashing
- Cut-through versus store-and-forward switching latency
- Layer 2 loop detection and MAC flapping analysis
- Bridge MIB and Q-BRIDGE MIB polling for FDB monitoring