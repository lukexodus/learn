## Full Duplex Operation and Auto Negotiation

### Overview

**Full-duplex operation** allows a point-to-point Ethernet link to transmit and receive simultaneously. Each station has a dedicated transmit path and a dedicated receive path, so no shared medium exists and no contention occurs. The Carrier Sense Multiple Access with Collision Detection (CSMA/CD) access method, which governs half-duplex Ethernet, is disabled in this mode. CSMA/CD is the IEEE 802.3 contention method in which a station senses the carrier, transmits, detects collisions, and retries after a random backoff.

**Auto-negotiation** is the IEEE 802.3 mechanism that lets two directly connected link partners exchange their capabilities (speed, duplex, flow control, and for some PHYs other features) and automatically select the best common operating mode. It is defined in IEEE 802.3 Clause 28 for twisted-pair PHYs (10BASE-T, 100BASE-TX, 1000BASE-T, and multigigabit BASE-T), in Clause 37 for 1000BASE-X (fiber and backplane-style links), and in Clause 73 for backplane and some copper PHYs. Single-pair Ethernet PHYs (such as 100BASE-T1 and 1000BASE-T1) use their own link-establishment procedures, and 10BASE-T1L may use Clause 98 auto-negotiation as an option.

These two topics are closely linked in industrial networks:

- Almost all current industrial Ethernet deployments (PROFINET, EtherNet/IP, Modbus TCP, EtherCAT, POWERLINK, CC-Link IE, TSN) rely on full-duplex switched links.
- Duplex mismatch, caused by incorrect or inconsistent auto-negotiation settings, is among the most common causes of degraded performance on plant floors.
- Several industrial protocols have specific requirements for link speed and duplex (for example, PROFINET IO requires full-duplex 100 Mb/s or faster for RT Class 1/IRT communication).
- Fast link establishment matters for redundancy and fast startup, and negotiation time can affect it.

### Half Duplex vs. Full Duplex

| Property | Half-Duplex | Full-Duplex |
| --- | --- | --- |
| Transmit and receive simultaneously | No | Yes |
| Medium | Shared (hub, coax bus) | Dedicated point-to-point |
| Access method | CSMA/CD | None (transmit when the Inter-Packet Gap has elapsed) |
| Collisions | Normal under load | Not possible |
| Maximum throughput | Up to the line rate, shared in one direction at a time | Up to the line rate in each direction (aggregate of $2 \times$ line rate) |
| Link length limit | Limited by slot time and collision domain diameter | Limited only by signal attenuation of the PHY |
| Typical devices | Hubs, legacy coax, legacy devices | Switches, modern NICs, field devices |

**Key Points**

- A 100 Mb/s full-duplex link provides up to 100 Mb/s in each direction, so an aggregate of 200 Mb/s. Throughput in each direction is independent.
- Because there is no round-trip timing constraint, full-duplex fiber links can span many kilometers, depending on the optical PHY.
- Full-duplex requires exactly two stations on the link (for example, NIC to switch port, or switch port to switch port).
- Standards for 10 Gb/s and above define only full-duplex operation, and half-duplex operation at 1 Gb/s was defined but is virtually unimplemented.

### How Full-Duplex Operation Works

In half-duplex mode the MAC performs carrier sense and collision detection. In full-duplex mode the MAC changes its behavior as follows:

1. **Carrier sense is ignored for transmission.** The MAC does not defer to incoming frames, because the receive path is independent of the transmit path.
2. **Collision detection is disabled.** Simultaneous activity on the transmit and receive paths is normal and is not an error.
3. **Inter-Packet Gap (IPG) is still observed.** The transmitter waits at least 96 bit times between frames.
4. **Frame format is unchanged.** Frame structure, minimum size (64 bytes), and maximum size are identical, so software and protocols do not change.
5. **Flow control becomes available.** The IEEE 802.3x PAUSE mechanism can stop a link partner temporarily, because collision-based back-pressure no longer exists.

```mermaid
flowchart LR
    subgraph A["Station A"]
        A_TX["TX path"]
        A_RX["RX path"]
    end
    subgraph B["Station B"]
        B_TX["TX path"]
        B_RX["RX path"]
    end
    A_TX -->|"Pair or fiber 1"| B_RX
    B_TX -->|"Pair or fiber 2"| A_RX
```

#### Physical Layer Support for Full-Duplex

| PHY Type | How Simultaneous Transmit and Receive Is Achieved |
| --- | --- |
| 10BASE-T | Separate twisted pairs for transmit and receive |
| 100BASE-TX | Two pairs (one transmit, one receive) |
| 100BASE-FX / 1000BASE-X (fiber) | Two fibers (one per direction) |
| 1000BASE-T | All four pairs used in both directions simultaneously, using hybrid circuits and echo cancellation |
| 2.5GBASE-T, 5GBASE-T, 10GBASE-T | Four pairs, bidirectional, with echo and crosstalk cancellation |
| Single-pair Ethernet (100BASE-T1, 1000BASE-T1, 10BASE-T1L) | One pair, bidirectional with hybrid and echo cancellation |
| 10BASE-T1S | Shared multidrop (half-duplex style) or point-to-point full-duplex, depending on the mode |

**Key Points**

- In 1000BASE-T, both ends transmit and receive on all four pairs at once. The receiver must subtract its own transmitted signal (echo cancellation), which is why gigabit copper requires auto-negotiation to resolve clock roles.
- Shared media such as hubs and coaxial segments cannot support full-duplex operation, since a station cannot reliably receive while another station might also be transmitting on the same conductors.

### Flow Control with IEEE 802.3x PAUSE

Full-duplex links can use **PAUSE frames** to prevent receive buffer overflow in the link partner.

| Field | Value |
| --- | --- |
| Destination MAC | `01:80:C2:00:00:01` (reserved multicast, never forwarded by a bridge) |
| EtherType | `0x8808` (MAC Control) |
| Opcode | `0x0001` (PAUSE) |
| Pause time | 16-bit value in units of 512 bit times (a quanta) |

The receiver, when its buffer fills up, sends a PAUSE frame with a nonzero pause time. The transmitter stops sending data frames for that duration. A PAUSE frame with a pause time of zero cancels the pause.

The maximum pause time is

$$T_{\text{pause,max}} = 65535 \times \frac{512}{R}$$

where $R$ is the bit rate. At 100 Mb/s this is about 335.5 ms, and at 1 Gb/s it is about 33.5 ms.

Auto-negotiation advertises pause capability using two bits, interpreted as follows.

| Local PAUSE | Local ASM_DIR | Meaning |
| --- | --- | --- |
| 0 | 0 | No pause support |
| 1 | 0 | Symmetric pause (send and receive) |
| 0 | 1 | Asymmetric toward the link partner (transmit PAUSE only) |
| 1 | 1 | Symmetric, or asymmetric toward the local device (receive PAUSE only), depending on the partner |

The negotiated flow-control result depends on both ends' advertisements, as resolved by the priority table in IEEE 802.3 Annex 28B. [Unverified] The exact resolution outcome for each combination should be confirmed against the current edition of the standard.

**Key Points**

- Link-level PAUSE halts **all** traffic on the link, including high-priority real-time frames. Many industrial designs therefore disable it on ports carrying deterministic traffic.
- IEEE 802.1Qbb Priority-based Flow Control (PFC) provides per-priority pausing and is used mainly in data-center and some converged-network designs.
- Whether PAUSE is enabled, and how it is exposed, varies by device and firmware.

### Auto-Negotiation

#### Purpose

Before auto-negotiation existed, network administrators had to hand-configure speed and duplex on both ends. Mistakes were common, and installing a faster NIC could silently break a link. Auto-negotiation replaces manual setup with an automatic exchange, and it provides a standard fallback when one side does not support it.

#### Capabilities That Can Be Negotiated

| Capability | Examples |
| --- | --- |
| Speed | 10, 100, 1000 Mb/s, and 2.5, 5, 10 Gb/s on multigigabit BASE-T |
| Duplex | Half or full |
| Flow control | PAUSE, asymmetric PAUSE |
| Master/Slave role (1000BASE-T and faster BASE-T) | Which end sources the link clock |
| Energy-Efficient Ethernet (EEE) | Support for Low Power Idle (IEEE 802.3az) |
| Remote fault signaling | Notification of a fault at the far end |
| Next Page | Extended exchange of additional abilities |

#### Fast Link Pulses and the Link Code Word

In twisted-pair Ethernet (Clause 28), auto-negotiation uses a burst of electrical pulses called a **Fast Link Pulse (FLP) burst**. It is derived from the Normal Link Pulse (NLP) used by 10BASE-T to indicate link integrity.

- An FLP burst consists of 17 clock pulses interleaved with up to 16 data pulse positions, which together encode a **16-bit Link Code Word (LCW)**.
- A burst repeats approximately every 16 ms (nominal, with a defined timing tolerance).
- A device that has no auto-negotiation sends only NLPs, and a device that sees an NLP instead of an FLP knows the partner does not support auto-negotiation.

The base page Link Code Word has the following layout.

| Bits | Field | Description |
| --- | --- | --- |
| D4:D0 | Selector Field | Identifies the standard (`00001` = IEEE 802.3) |
| D12:D5 | Technology Ability Field | Advertised modes (10BASE-T, 10BASE-T full duplex, 100BASE-TX, 100BASE-TX full duplex, 100BASE-T4, PAUSE, ASM_DIR) |
| D13 | Remote Fault | Indicates a fault condition at the sender |
| D14 | Acknowledge | Confirms receipt of the partner's Link Code Word |
| D15 | Next Page | Indicates that further pages follow |

The ability bits for modes beyond 100 Mb/s (1000BASE-T, 2.5G, 5G, 10GBASE-T) are carried in **Next Pages** (message and unformatted pages) rather than in the base page.

#### Negotiation Sequence

```mermaid
sequenceDiagram
    participant A as Port A
    participant B as Port B
    Note over A,B: Link established, both start negotiation
    A->>B: FLP burst, base page (abilities advertised)
    B->>A: FLP burst, base page (abilities advertised)
    A->>B: FLP burst with Acknowledge bit set
    B->>A: FLP burst with Acknowledge bit set
    opt Next Pages needed
        A->>B: Next Page (for example 1000BASE-T abilities)
        B->>A: Next Page
    end
    Note over A,B: Both ends resolve the highest common mode
    Note over A,B: Link established using the selected speed and duplex
```

The process has three broad phases:

1. **Advertise:** each side transmits FLP bursts carrying its abilities.
2. **Acknowledge:** each side detects three consecutive matching bursts from its partner, sets the Acknowledge bit, and sends additional bursts. Both sides then possess the partner's ability data.
3. **Resolve:** both sides independently apply the same **priority resolution table** and select the highest common operating mode. Both PHYs arrive at the same choice without further messages.

#### Priority Resolution

The standard ranks the technologies from highest priority (best) to lowest. The following simplified list covers common twisted-pair options and is conceptually correct. The exact table depends on the edition of the standard and which PHYs a device implements.

| Priority | Mode |
| --- | --- |
| 1 (highest) | 10GBASE-T full-duplex |
| 2 | 5GBASE-T full-duplex |
| 3 | 2.5GBASE-T full-duplex |
| 4 | 1000BASE-T full-duplex |
| 5 | 1000BASE-T half-duplex |
| 6 | 100BASE-TX full-duplex |
| 7 | 100BASE-T4 (obsolete) |
| 8 | 100BASE-TX half-duplex |
| 9 | 10BASE-T full-duplex |
| 10 (lowest) | 10BASE-T half-duplex |

Full duplex always outranks half duplex at the same speed, and a higher speed outranks a lower one regardless of duplex.

**Example**

| Port A advertises | Port B advertises | Result |
| --- | --- | --- |
| 10/100/1000, full and half | 10/100, full and half | 100 Mb/s full-duplex |
| 100 full, 10 full | 10 half, 100 half | 100 Mb/s half-duplex (no common full-duplex mode) |
| 1000 full only | 100 full only | No common mode, so link fails to establish |

### Parallel Detection

If a link partner does not support auto-negotiation (it sends only NLP pulses or continuous 100BASE-TX idle signaling), the auto-negotiating end uses **parallel detection**.

- The PHY listens for 10BASE-T link pulses and for 100BASE-TX signaling, and it identifies the **speed**.
- Because the non-negotiating end cannot communicate its duplex setting, the standard requires the detecting end to assume **half-duplex**.
- This is the origin of the classic duplex mismatch problem. The fixed end may be configured as full-duplex, but the auto end drops to half-duplex.

```mermaid
flowchart TD
    A["Link comes up on auto port"] --> B{"FLP bursts received?"}
    B -->|Yes| C["Complete negotiation, select highest common mode"]
    B -->|No| D{"Other signal detected?"}
    D -->|"NLP pulses"| E["Parallel detection: 10 Mb/s, half-duplex"]
    D -->|"100BASE-TX idle"| F["Parallel detection: 100 Mb/s, half-duplex"]
    D -->|None| G["No link"]
```

Parallel detection works for 10BASE-T and 100BASE-TX. It cannot be used for 1000BASE-T, because gigabit copper needs auto-negotiation for master/slave resolution. A fixed-speed gigabit setting in practice still performs a limited negotiation. [Unverified] The behavior of forced 1000 Mb/s settings varies by vendor and PHY.

### Duplex Mismatch

#### Cause

A duplex mismatch occurs when one end of a link operates at full duplex and the other end at half duplex. The usual causes are:

- One end is hard-coded to full duplex while the other end is set to auto, which falls back to half duplex by parallel detection.
- Both ends are hard-coded to different duplex values.
- A device with a faulty or non-compliant auto-negotiation implementation.
- A media converter or unmanaged switch in the path that negotiates independently on each side.

#### Behavior

The half-duplex end follows CSMA/CD, so it waits when it senses incoming traffic and treats simultaneous transmission as a collision. The full-duplex end transmits at any time without deferring. The result is as follows.

| End | Mode | What Happens | Counters |
| --- | --- | --- | --- |
| Half-duplex end | CSMA/CD | Sees incoming frames from the full-duplex end while transmitting, and treats them as collisions. It aborts, sends a jam signal, and backs off. Late collisions occur if the full-duplex end transmits after the slot time. | Collisions, late collisions, runts |
| Full-duplex end | No CSMA/CD | Receives truncated frames and jam signals from the half-duplex end. | CRC/FCS errors, alignment errors, runts, frame errors |

The link may remain "up" and pass light traffic (a ping succeeds) while throughput collapses under sustained load, and TCP connections suffer retransmissions and stalls. In industrial networks, mismatched links can cause intermittent I/O communication failures, watchdog timeouts, or diagnostic alarms.

#### Detection and Resolution

| Symptom | Where to look |
| --- | --- |
| Late collisions on a port | That port is half-duplex, and its partner is likely full-duplex |
| High CRC/FCS errors on a port with no cabling fault | That port is full-duplex, and its partner is likely half-duplex |
| Good ping, poor throughput | Compare duplex settings at both ends |

Recommended resolution:

1. Read the negotiated speed and duplex at **both** ends of the link.
2. Preferably set both ends to auto-negotiation.
3. If a device cannot auto-negotiate, hard-code it, and hard-code the partner to the **identical** speed and duplex. Document the exception.
4. Clear counters and re-check after a few minutes of traffic.

### Forcing Speed and Duplex

| Configuration | Local Setting | Partner Setting | Outcome |
| --- | --- | --- | --- |
| Both auto | Auto | Auto | Highest common mode, full-duplex if both support it |
| Both forced identically | 100 Full | 100 Full | Works, but neither end can detect the other's setting |
| Forced vs. auto | 100 Full | Auto | Auto end detects 100 Mb/s but falls back to half duplex, which causes a mismatch |
| Forced differently | 100 Full | 100 Half | Mismatch |
| Forced vs. auto (some vendors) | 100 Full | Auto | Some vendors' ports force-advertise a single ability through auto-negotiation instead of disabling it, so the outcome depends on the implementation |

**Key Points**

- Hard-coding is occasionally necessary for legacy field devices, certain media converters, or protocols with strict requirements, but it should be the exception.
- 1000BASE-T and faster copper links generally require auto-negotiation to be enabled, even when speed is restricted by advertising fewer abilities.
- A safer alternative to forcing a mode is to restrict the **advertised** abilities (for example, advertise 100 Mb/s full-duplex only). The link still negotiates, and the partner sees the intended duplex.

### Link Establishment Time

Auto-negotiation introduces a startup delay. Typical times for 10/100 links are in the range of a few hundred milliseconds to a couple of seconds, and gigabit copper links commonly take around one to several seconds, with the master/slave resolution and training phases contributing. Exact times depend on the PHY and link partner. [Inference] This delay matters for fast-startup and device-replacement scenarios, since the controller may wait for the link before resuming communication.

Techniques used in industrial devices:

- Restricting advertised modes to speed up negotiation, because fewer next pages are needed.
- Using forced settings on both ends for **fast startup** in some PROFINET applications. PROFINET supports a **Fast Start-Up (FSU)** mode that allows rapid device startup, and it relies on a fixed-port configuration, for example with link speed and duplex set statically so that no negotiation delay is incurred. [Unverified] The exact requirements and achievable startup times depend on the device and controller implementation, so refer to the vendor documentation.

### Industrial Protocol Requirements

| Protocol | Link Requirement | Notes |
| --- | --- | --- |
| PROFINET RT | 100 Mb/s full-duplex minimum | Conformance classes require full duplex, with auto-negotiation as the default and fixed settings as an option (for example, for IRT) |
| PROFINET IRT | 100 Mb/s full-duplex | Auto-negotiation is generally disabled in favor of fixed, matching settings on IRT links, to ensure deterministic link timing |
| EtherNet/IP | 10/100/1000 Mb/s, full-duplex recommended | The ODVA specification recommends auto-negotiation, and it allows forced settings with the caveat of mismatch risk |
| Modbus TCP | Any Ethernet speed | Standard switched full-duplex practice applies |
| EtherCAT | 100 Mb/s full-duplex | Each slave device's ports operate at fixed 100 Mb/s full-duplex, with no auto-negotiation for the ESC ports in typical designs. [Unverified] Some PHY configurations differ |
| Ethernet POWERLINK | 100 Mb/s (half-duplex hub-based legacy), full-duplex in current versions | Legacy POWERLINK used hubs, so older devices may be half-duplex |
| CC-Link IE Field | 1 Gb/s full-duplex | Fixed per the specification |
| TSN (IEEE 802.1Qbv, 802.1Qbu) | Full-duplex | Time-aware shaping and frame preemption presume point-to-point full-duplex links |

Always consult the current specification for the exact auto-negotiation requirements, because they vary between conformance classes and revisions.

### Configuration and Diagnostics Examples

#### Linux with ethtool

```bash
# Show current settings, supported modes, and link partner abilities
ethtool eth0

# Enable auto-negotiation
sudo ethtool -s eth0 autoneg on

# Restrict advertised modes to 100 Mb/s full-duplex only (hex bitmask 0x008)
sudo ethtool -s eth0 advertise 0x008

# Force 100 Mb/s full-duplex (disable auto-negotiation)
sudo ethtool -s eth0 speed 100 duplex full autoneg off

# Restart auto-negotiation
sudo ethtool -r eth0

# Show and configure pause parameters
ethtool -a eth0
sudo ethtool -A eth0 autoneg on rx on tx on
```

Representative output (fields and values depend on NIC, driver, and ethtool version):

```plaintext
Settings for eth0:
        Supported link modes:   10baseT/Half 10baseT/Full
                                100baseT/Half 100baseT/Full
                                1000baseT/Full
        Supported pause frame use: Symmetric
        Supports auto-negotiation: Yes
        Advertised link modes:  10baseT/Half 10baseT/Full
                                100baseT/Half 100baseT/Full
                                1000baseT/Full
        Advertised auto-negotiation: Yes
        Link partner advertised link modes:  10baseT/Half 10baseT/Full
                                             100baseT/Half 100baseT/Full
                                             1000baseT/Full
        Link partner advertised auto-negotiation: Yes
        Speed: 1000Mb/s
        Duplex: Full
        Auto-negotiation: on
        Link detected: yes
```

The `Link partner advertised` lines are the quickest way to confirm what the other end offers, and a link partner that shows `Link partner advertised auto-negotiation: No` indicates a fixed-setting partner.

#### Windows

```plaintext
# List adapters and link speed
Get-NetAdapter | Format-Table Name, Status, LinkSpeed, FullDuplex

# View advanced settings for the speed and duplex property
Get-NetAdapterAdvancedProperty -Name "Ethernet" -RegistryKeyword "*SpeedDuplex"
```

The valid values of `*SpeedDuplex` differ by driver. The standard mapping is `0` for auto-negotiation, `1` for 10 Mb/s half, `2` for 10 Mb/s full, `3` for 100 Mb/s half, `4` for 100 Mb/s full, and `6` for 1 Gb/s full on many drivers. [Unverified] Confirm the mapping with the NIC driver documentation.

#### Cisco IOS

Syntax and output vary by platform and release.

```plaintext
! Inspect status, speed, and duplex for all ports
show interfaces status

! Inspect counters on one port
show interfaces GigabitEthernet1/0/5

! Recommended default: auto-negotiate
interface GigabitEthernet1/0/5
 speed auto
 duplex auto

! Restrict to 100 Mb/s while keeping negotiation active
interface GigabitEthernet1/0/6
 speed 100
 duplex auto

! Hard-code both parameters (partner must match exactly)
interface GigabitEthernet1/0/7
 speed 100
 duplex full

! Enable receive-only PAUSE handling
interface GigabitEthernet1/0/8
 flowcontrol receive on
```

On many platforms, setting `speed` to a fixed value while leaving `duplex auto` still negotiates duplex, whereas setting both parameters disables auto-negotiation. [Unverified] This behavior differs by hardware model and software release.

The `show interfaces status` output uses an `a-` prefix to mark values obtained through auto-negotiation, for example `a-full` and `a-100`. A value without the prefix means the setting was configured manually.

```plaintext
Port      Name   Status       Vlan   Duplex  Speed  Type
Gi1/0/5          connected    10     a-full  a-100  10/100/1000BaseTX
Gi1/0/7          connected    10     full    100    10/100/1000BaseTX
```

### Troubleshooting Workflow

```mermaid
flowchart TD
    A["Link is down or degraded"] --> B{"Link LED on?"}
    B -->|No| C["Check cable, connectors, SFP or media converter, and port power or admin state"]
    B -->|Yes| D["Read speed and duplex at BOTH ends"]
    D --> E{"Speed and duplex match?"}
    E -->|No| F["Correct settings: auto on both ends, or identical fixed values"]
    E -->|Yes| G{"Late collisions or CRC errors rising?"}
    G -->|Yes| H["Test cable, check length and category, inspect for EMI and bad terminations"]
    G -->|No| I{"Speed lower than expected?"}
    I -->|Yes| J["Cable too long or damaged, wrong category, one pair failed, or abilities restricted"]
    I -->|No| K["Check PAUSE frames, congestion, QoS, and higher-layer issues"]
```

| Symptom | Probable Cause | Action |
| --- | --- | --- |
| Link falls back to 10 or 100 Mb/s on a gigabit-capable link | Damaged or poorly terminated pair, Cat5 cable with errors, or a long run | Replace or retest the cable, and verify all four pairs |
| Link flaps repeatedly | Marginal cable, noise, failing PHY, or incompatible auto-negotiation | Inspect the cable, and compare behavior with a forced configuration for testing |
| Link at 100 Mb/s half-duplex when full is expected | Forced-versus-auto mismatch | Set auto at both ends or force identical values |
| Late collisions on a switch port | Duplex mismatch with a hub, media converter, or device with fixed half duplex | Replace the hub or fix the settings |
| PAUSE counters climbing | A receiver is overloaded, and it is signaling the sender | Check traffic load, buffer sizing, and whether PAUSE is wanted on this link |
| Controller reports a link-up delay after device replacement | Negotiation time or fixed-versus-auto differences | Align the settings with the vendor's recommended start-up configuration |

### Best Practices for Industrial Networks

- Use full-duplex switched links everywhere. Avoid hubs, and treat any half-duplex port as an exception to be documented.
- Enable auto-negotiation on both ends by default. It is the standard-recommended configuration.
- When fixed settings are needed (for example, for IRT, fast startup, or a non-compliant legacy device), set **both** ends to identical values and record this in the network documentation.
- Prefer restricting advertised abilities over disabling auto-negotiation where the platform supports it.
- Never hard-code only one end of a link.
- Monitor late collision, CRC/FCS, alignment, and runt counters. Treat any late collision on a switched network as a defect.
- Evaluate PAUSE frames carefully. Disable link-level PAUSE on ports carrying real-time or deterministic traffic unless the design explicitly depends on it.
- After replacing a device, media converter, or SFP, verify negotiated speed and duplex at both ends.
- Check the vendor's guidance for each protocol and device family, because requirements such as fast startup and conformance classes can override general recommendations.
- Use proper network TAPs or switch mirror ports for monitoring. Inserting a hub into a full-duplex link forces half-duplex behavior.
- Test cable plant to the correct category (Cat5e or better for gigabit), since marginal cabling often shows up first as a failed negotiation to a lower speed.

**Conclusion**

Full-duplex operation gives every industrial Ethernet link dedicated bidirectional capacity, removes collisions, and eliminates the CSMA/CD timing constraints that limited early Ethernet. Auto-negotiation (IEEE 802.3 Clause 28 and Clause 37) automates the selection of speed, duplex, and flow-control settings by exchanging abilities in Fast Link Pulses and applying a common priority table. The main risk is the duplex mismatch produced when only one end is hard-coded, because parallel detection falls back to half duplex. Sound practice is to use auto-negotiation by default, to force settings only when required and always at both ends, to monitor error counters, and to follow the specific link requirements of the industrial protocol in use.

**Related Topics**

- IEEE 802.3x PAUSE and IEEE 802.1Qbb Priority-based Flow Control
- Energy-Efficient Ethernet (IEEE 802.3az) and Low Power Idle
- 1000BASE-T master/slave clock resolution and echo cancellation
- Multigigabit Ethernet (2.5G, 5G, 10GBASE-T)
- Single Pair Ethernet (100BASE-T1, 1000BASE-T1, 10BASE-T1L) link establishment
- Media converters, SFP transceivers, and fiber link negotiation (Clause 37)
- PROFINET Fast Start-Up and IRT port configuration
- Ethernet cabling categories, shielding, and link testing
- Interface error counters and Ethernet troubleshooting methodology
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS)