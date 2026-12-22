## Plug and Play and Device Discovery


### Overview

**Plug and Play (PnP)** is the capability of a system to detect, identify, configure, and integrate a newly attached module with minimal or no manual engineering effort. **Device discovery** is the set of mechanisms by which a system finds which devices are present, what they are, and what they can do.

In robotics and automation, PnP extends beyond the consumer-computing notion of "attach a USB device and it works." Industrial variants are often called **plug-and-produce**: a module (gripper, sensor, tool, conveyor segment, mobile robot) is attached to a running cell, discovered, authenticated, configured, and made available to the control system and to production tasks without reprogramming the whole cell.

PnP depends on **interface standardization** across layers:

| Layer | What must be standardized | Example mechanisms |
| --- | --- | --- |
| Mechanical | Mounting, alignment, tool flange | ISO 9409-1 flange, standardized quick-changers |
| Electrical | Connectors, power, signaling levels | M8/M12 connectors, IO-Link ports |
| Link / transport | Frame formats, addressing | Ethernet, CAN, USB, EtherCAT |
| Discovery | Announcing presence and identity | LLDP, mDNS/DNS-SD, DDS discovery, EtherCAT topology scan |
| Description | Machine-readable capabilities | IODD, ESI, EDS, GSDML, URDF, OPC UA information model, AAS |
| Semantics | Meaning of data and functions | OPC UA companion specifications, skill models |
| Configuration / commissioning | Parameter assignment, activation | IO-Link parameter server, OPC UA methods |
| Trust | Identity and authorization | X.509 certificates, secure onboarding |

**Key Points**

- PnP is an end-to-end pipeline (detect, identify, describe, authorize, configure, activate), not a single protocol feature.
- Discovery answers "what is there?"; description answers "what can it do?"; commissioning answers "how do I use it here?"
- Full plug-and-produce remains an active area of research and standardization; many deployments are only partially automatic. [Inference] Real-world "zero-touch" claims should be validated per system.

### The Plug-and-Produce Lifecycle

```mermaid
flowchart TD
    A["Physical Attach
(mechanical + electrical)"] --> B["Presence Detection
(link up / hot-plug event)"]
    B --> C["Identification
(vendor, model, serial, version)"]
    C --> D["Description Retrieval
(descriptor file or information model)"]
    D --> E{"Compatible and
trusted?"}
    E -- "No" --> F["Reject / Quarantine
(log, alert operator)"]
    E -- "Yes" --> G["Configuration
(addresses, parameters, mapping)"]
    G --> H["Registration
(device registry / digital twin)"]
    H --> I["Capability Exposure
(skills, services, topics)"]
    I --> J["Operational Use"]
    J --> K["Monitoring and Health"]
    K --> L["Detach / Failure Detection"]
    L --> M["Deregistration and Cleanup"]
```

### Discovery Mechanisms

#### Classification of Discovery Approaches

| Approach | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Static configuration** | Devices listed in an engineering file | Deterministic, simple to validate | No PnP; manual effort |
| **Scan-based (active)** | Master polls the bus or network for responders | Works on simple buses | Scan traffic; latency; may disturb real-time traffic |
| **Announcement-based (passive)** | Devices broadcast presence periodically or at boot | Fast reaction to new devices | Broadcast overhead; spoofing risk |
| **Registry / directory-based** | Devices register with a central service | Central visibility; queryable | Single point of failure unless replicated |
| **Peer-to-peer distributed** | Participants discover each other directly (e.g., DDS) | No central server | Multicast dependence; scaling considerations |
| **Topology-derived** | Physical position determines identity | Position-based addressing | Requires ordered wiring |

#### Common Protocols and Their Discovery Roles

- **USB**: Enumeration on attach; the host reads device descriptors, assigns an address, and loads a driver by class/vendor/product identifiers.
- **EtherCAT**: The master scans the ring topology at startup, reads each slave's identity (vendor ID, product code, revision), and compares against the configured or ESI-described network. Hot Connect groups allow designated segments to be attached or detached during operation.
- **PROFINET**: The DCP (Discovery and Configuration Protocol) finds devices by name and assigns IP parameters; GSDML files describe device capabilities.
- **EtherNet/IP**: Devices are described by EDS files; identity objects expose vendor and product information; ListIdentity supports network discovery.
- **IO-Link**: A master port detects a connected device, reads its identification data, and can compare it against an expected configuration; the IODD file describes parameters and process data. Device replacement can be supported through parameter server functionality.
- **OPC UA**: Servers can register with a Local Discovery Server (LDS), and clients query it for endpoints; mDNS-based discovery is defined for local networks. Devices expose an address space describing their structure.
- **DDS / ROS 2**: Participants use the Simple Discovery Protocol by default (participant discovery followed by endpoint discovery), typically over multicast; unicast peers or a Discovery Server can be configured where multicast is unsuitable.
- **mDNS / DNS-SD (Zeroconf)**: Services advertise themselves on the local link under service types; clients browse for them.
- **LLDP**: Link-layer neighbor advertisement, used to infer physical topology and identify attached devices.
- **CANopen**: Node identity via the identity object (index 0x1018), boot-up messages, and heartbeat/node guarding; EDS files describe object dictionaries.

*Note: Protocol details evolve across versions and profiles; verify against the current specifications for the version in use.*

### Device Description and Self-Description

Discovery alone yields identity. To use a device automatically, the system needs a **machine-readable description**.

| Description format | Ecosystem | Content |
| --- | --- | --- |
| IODD (XML) | IO-Link | Parameters, process data layout, texts, icons |
| ESI (XML) | EtherCAT | Device identity, PDO mapping, mailbox and sync settings |
| GSDML (XML) | PROFINET | Modules, submodules, I/O data, parameters |
| EDS (INI-like) | CANopen, EtherNet/IP | Object dictionary or object model |
| URDF / SRDF | ROS | Robot kinematics, links, joints, semantic groups |
| OPC UA information model (NodeSet XML) | OPC UA | Typed object structure, methods, references |
| Asset Administration Shell (AAS) | Industrie 4.0 | Submodels for identification, technical data, capabilities |
| Device tree / ACPI tables | Embedded / PC platforms | Hardware topology |

**Key Points**

- A description can be **external** (a file distributed with or fetched for the device) or **embedded** (served by the device itself, as in OPC UA address spaces).
- Embedded descriptions reduce version mismatch between the device and its description; external files are simpler for constrained devices.
- Semantic standardization (shared type definitions, such as OPC UA companion specifications) is what allows software to reason about a device generically rather than merely enumerate it.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Plug-and-Produce Reference Architecture (svg_diagram)</text>
<rect x="30" y="45" width="640" height="70" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="350" y="70" text-anchor="middle" font-weight="bold">Orchestration / Task Layer</text>
<text x="350" y="92" text-anchor="middle">Skill selection, task planning, MES / cell controller</text>
<rect x="30" y="130" width="640" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="350" y="155" text-anchor="middle" font-weight="bold">Device Registry and Capability Model</text>
<text x="350" y="177" text-anchor="middle">Identity, capabilities, health state, digital twin / AAS</text>
<rect x="30" y="215" width="310" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="185" y="240" text-anchor="middle" font-weight="bold">Discovery Service</text>
<text x="185" y="262" text-anchor="middle">Scan / announce / directory query</text>
<rect x="360" y="215" width="310" height="70" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="515" y="240" text-anchor="middle" font-weight="bold">Trust and Onboarding</text>
<text x="515" y="262" text-anchor="middle">Certificates, allow-lists, policy checks</text>
<rect x="30" y="300" width="640" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="350" y="330" text-anchor="middle" font-weight="bold">Communication Fabric (EtherCAT / Ethernet / IO-Link / CAN / DDS)</text>
<rect x="30" y="365" width="150" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="105" y="390" text-anchor="middle">Gripper</text>
<rect x="200" y="365" width="150" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="275" y="390" text-anchor="middle">Sensor</text>
<rect x="370" y="365" width="150" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="445" y="390" text-anchor="middle">Mobile Robot</text>
<rect x="540" y="365" width="130" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="605" y="390" text-anchor="middle">Tool</text>
</svg>

### Implementing a Device Registry with Discovery

The following Python example models an announcement-based discovery flow with a registry that validates compatibility, applies configuration, and tracks liveness through heartbeats. It is a transport-agnostic sketch; real systems would use a concrete protocol.

```python
from __future__ import annotations
import time
from dataclasses import dataclass, field
from enum import Enum, auto

class DeviceState(Enum):
    DISCOVERED = auto()
    REJECTED = auto()
    CONFIGURED = auto()
    ACTIVE = auto()
    LOST = auto()

@dataclass(frozen=True)
class Announcement:
    device_id: str            # unique, e.g., serial number
    vendor: str
    model: str
    interface_version: str    # semantic version of the device interface
    capabilities: frozenset[str]

@dataclass
class DeviceRecord:
    ann: Announcement
    state: DeviceState
    last_seen: float
    config: dict = field(default_factory=dict)

class DeviceRegistry:
    HEARTBEAT_TIMEOUT_S = 3.0
    SUPPORTED_MAJOR = 1
    ALLOWED_VENDORS = {"AcmeGrip", "SensCo"}   # stand-in for a trust policy

    def __init__(self) -> None:
        self._devices: dict[str, DeviceRecord] = {}

    def _compatible(self, ann: Announcement) -> tuple[bool, str]:
        if ann.vendor not in self.ALLOWED_VENDORS:
            return False, "vendor not in trust policy"
        major = int(ann.interface_version.split(".")[0])
        if major != self.SUPPORTED_MAJOR:
            return False, f"unsupported major version {major}"
        return True, "ok"

    def on_announcement(self, ann: Announcement, now: float) -> DeviceState:
        existing = self._devices.get(ann.device_id)
        if existing and existing.state in (DeviceState.ACTIVE, DeviceState.CONFIGURED):
            existing.last_seen = now          # treat repeat announcement as heartbeat
            return existing.state

        ok, reason = self._compatible(ann)
        if not ok:
            self._devices[ann.device_id] = DeviceRecord(ann, DeviceState.REJECTED, now)
            print(f"[REJECT] {ann.device_id}: {reason}")
            return DeviceState.REJECTED

        rec = DeviceRecord(ann, DeviceState.CONFIGURED, now,
                           config={"slot": len(self._devices) + 1})
        self._devices[ann.device_id] = rec
        rec.state = DeviceState.ACTIVE
        print(f"[ACTIVE] {ann.device_id} {ann.model} caps={sorted(ann.capabilities)}")
        return rec.state

    def sweep(self, now: float) -> list[str]:
        lost = []
        for dev_id, rec in self._devices.items():
            if rec.state == DeviceState.ACTIVE and now - rec.last_seen > self.HEARTBEAT_TIMEOUT_S:
                rec.state = DeviceState.LOST
                lost.append(dev_id)
                print(f"[LOST] {dev_id}")
        return lost

    def find_by_capability(self, cap: str) -> list[str]:
        return [d for d, r in self._devices.items()
                if r.state == DeviceState.ACTIVE and cap in r.ann.capabilities]

if __name__ == "__main__":
    reg = DeviceRegistry()
    t0 = time.time()
    reg.on_announcement(Announcement("G-001", "AcmeGrip", "PG-20", "1.2.0",
                                     frozenset({"grip", "force_feedback"})), t0)
    reg.on_announcement(Announcement("X-999", "UnknownCo", "Z-1", "1.0.0",
                                     frozenset({"grip"})), t0)
    reg.on_announcement(Announcement("S-010", "SensCo", "CAM-3", "2.0.0",
                                     frozenset({"vision"})), t0)
    print("Grippers:", reg.find_by_capability("grip"))
    reg.sweep(t0 + 10)
    print("Grippers after timeout:", reg.find_by_capability("grip"))
```

**Output**

```text
[ACTIVE] G-001 PG-20 caps=['force_feedback', 'grip']
[REJECT] X-999: vendor not in trust policy
[REJECT] S-010: unsupported major version 2
Grippers: ['G-001']
[LOST] G-001
Grippers after timeout: []
```

**Key Points**

- Discovery state is modeled explicitly, so rejected, lost, and active devices are distinguishable.
- Compatibility (interface version) and trust (vendor policy) are checked **before** activation.
- Liveness is tracked with heartbeats; a timeout demotes the device and removes it from capability queries.
- Behavior such as timeout values and rejection policy must be tuned per application and safety case.

### Example: ROS 2 Node and Device Discovery

ROS 2 uses DDS discovery, so nodes on the same domain find each other automatically. A minimal example publishes a device announcement on a well-known topic and lets a registry node listen.

```python
# announcer.py
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class Announcer(Node):
    def __init__(self):
        super().__init__("gripper_announcer")
        self.pub = self.create_publisher(String, "/device_announcements", 10)
        self.timer = self.create_timer(1.0, self.tick)

    def tick(self):
        msg = String()
        msg.data = "id=G-001;type=gripper;caps=grip,force_feedback"
        self.pub.publish(msg)

def main():
    rclpy.init()
    rclpy.spin(Announcer())

if __name__ == "__main__":
    main()
```

```python
# registry_listener.py
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class RegistryListener(Node):
    def __init__(self):
        super().__init__("device_registry")
        self.seen = {}
        self.create_subscription(String, "/device_announcements", self.on_msg, 10)

    def on_msg(self, msg):
        fields = dict(kv.split("=", 1) for kv in msg.data.split(";"))
        dev_id = fields["id"]
        if dev_id not in self.seen:
            self.get_logger().info(f"New device discovered: {fields}")
        self.seen[dev_id] = fields

def main():
    rclpy.init()
    rclpy.spin(RegistryListener())

if __name__ == "__main__":
    main()
```

**Output**

```text
[INFO] [device_registry]: New device discovered: {'id': 'G-001', 'type': 'gripper', 'caps': 'grip,force_feedback'}
```

**Key Points**

- DDS discovery finds the *participants and topics*; the application-level announcement adds *device identity and capability semantics*.
- In production, a typed custom message or an interface definition would replace the string encoding shown here.
- Multicast-restricted networks (some Wi-Fi and managed-switch environments) may require unicast peer lists or a Discovery Server configuration. Behavior varies by DDS implementation and network configuration.

### Example: Service Discovery with mDNS / DNS-SD

A device advertising a service on the local link can be found by browsing for the service type. The record layout below is illustrative.

```text
Service instance : gripper-G001._robot-device._tcp.local.
Host             : gripper-g001.local.
Port             : 4840
TXT records      : vendor=AcmeGrip  model=PG-20  ifver=1.2.0  caps=grip,force
```

A client browsing `_robot-device._tcp` receives the instance, resolves the host and port, and reads the TXT records to decide whether the device is relevant before opening a connection.

### Commissioning and Configuration Strategies

| Strategy | Description | Suitable when |
| --- | --- | --- |
| **Descriptor-driven** | Load the device's description file and auto-generate mappings | Standardized description formats exist (IODD, ESI, GSDML) |
| **Model-driven** | Browse the device's information model and bind to typed nodes | Devices expose OPC UA or similar models |
| **Profile-based** | Device conforms to a known device profile; defaults apply | Common device classes (drives, I/O modules) |
| **Template-based** | Match device type to a stored configuration template | Product lines with a fixed set of variants |
| **Parameter server / cloning** | Master stores parameters and restores them to a replacement device | Fast device replacement (e.g., IO-Link parameter server) |
| **Manual with assistance** | Engineer confirms an auto-proposed configuration | Safety-relevant or ambiguous cases |

**Address assignment** must also be handled: DHCP, DCP-assigned addresses, position-derived addresses, or link-local addressing are common options, and conflicts must be detected and resolved.

### Trust, Security, and Safety

Automatic discovery expands the attack surface, because a system that accepts new devices automatically may also accept malicious ones.

- **Authentication**: Devices present identity credentials (e.g., X.509 certificates); the registry validates them against a trust anchor. OPC UA includes certificate-based application authentication.
- **Authorization**: Discovery should not imply permission. Newly discovered devices should be placed in a **quarantine** state with restricted access until policy checks pass.
- **Secure onboarding**: Mechanisms such as pre-provisioned device identities, manufacturer certificates, or operator-confirmed pairing bind a device to a specific installation.
- **Integrity of descriptions**: Signed descriptor files reduce the risk of tampered capability declarations.
- **Network segmentation**: Discovery traffic (especially multicast) should be confined to appropriate zones; IEC 62443 provides zone-and-conduit guidance.
- **Functional safety**: A device that affects a safety function cannot simply be discovered and activated. Safety configurations typically require verified identity, signature or CRC checks, and validation against the safety case (relevant standards include IEC 61508 and ISO 13849). Safety protocols (FSoE, PROFIsafe, CIP Safety) use configuration signatures so a swapped device is detected. [Inference] Fully automatic activation of safety-rated modules generally requires additional engineering controls beyond discovery.
- **Spoofing and rogue devices**: Duplicate identifiers, forged announcements, and replay must be handled with authentication and sequence or timestamp checks.

### Timing, Determinism, and Performance

- **Real-time impact**: Active scanning on a deterministic network can consume bandwidth or disturb cyclic traffic. Scans are usually confined to startup, maintenance windows, or dedicated channels.
- **Discovery latency**: Time from attach to availability includes link negotiation, identification, description retrieval, configuration, and validation. Each stage should have a budget.
- **Hot-plug versus cold-start**: Some networks support attaching devices only at startup; others define hot-connect mechanisms.
- **Liveness detection**: Heartbeat period $T_h$ and tolerated missed count $k$ set the worst-case detection latency:

$$t_{\text{detect}} \le k \cdot T_h$$

For $T_h = 100\,\text{ms}$ and $k = 3$, worst-case detection is roughly 300 ms. [Inference] Actual detection time also includes network jitter and processing delay.

- **Discovery traffic scaling**: In fully meshed peer-to-peer discovery, the number of participant pairs grows quadratically:

$$N_{\text{pairs}} = \frac{n(n-1)}{2}$$

This is a reason large DDS deployments use discovery servers or partitioned domains.

### Architectural Patterns

#### Device Abstraction Layer

Application code binds to **capabilities** (e.g., `grip`, `measure_distance`) rather than specific devices, so discovery can substitute compatible devices without changing task logic.

#### Capability-Based Resolution

```python
class CapabilityResolver:
    def __init__(self, registry):
        self.registry = registry

    def resolve(self, capability: str, prefer: str | None = None) -> str:
        candidates = self.registry.find_by_capability(capability)
        if not candidates:
            raise LookupError(f"No active device provides '{capability}'")
        return prefer if prefer in candidates else sorted(candidates)[0]
```

#### Digital Twin and Asset Administration Shell

Each discovered device is mirrored by a structured digital representation holding identity, technical data, current state, and capabilities. Higher-level software queries the twin rather than the device, which supports validation and simulation before real activation. [Inference] Adoption maturity of AAS-based automation varies across vendors and sectors.

#### Skill-Based Engineering

A **skill** abstracts a device function (e.g., "pick," "screw," "inspect") with a defined interface, preconditions, and result semantics. Discovery yields the set of available skills; the orchestrator composes tasks from them. This shifts integration effort from device-specific programming to skill-level composition.

#### Graceful Degradation

When a device is lost, the system should transition to a defined state: pause the affected task, continue unaffected work, or fall back to an alternative capable device. Recovery on re-attachment should re-run the validation pipeline rather than trusting prior state.

### Product Line Design Implications

- **Interface uniformity across variants** allows a single discovery-and-configuration pipeline to serve many product configurations.
- **Feature modeling**: Discovered capabilities map onto a variability model, so a variant is defined by the set of capabilities present rather than a hard-coded configuration.
- **Reduced variant validation**: If interfaces are conformant, validation focuses on interface compliance rather than every module combination. [Inference] Combinatorial interactions still need risk-based testing.
- **Version management**: Interface versioning and compatibility rules determine which module generations may join a given installation.
- **Replacement and service**: Parameter cloning and identity checks enable fast field replacement with limited engineering skill.

### Common Pitfalls

- **Treating discovery as authorization**: Any device that announces itself is granted access.
- **Discovery without description**: Devices are enumerated but cannot be used generically because no capability model exists.
- **Multicast assumptions**: Discovery silently fails across routers, VLANs, or Wi-Fi segments that block multicast.
- **Identifier instability**: Using IP addresses or bus positions as identity breaks when devices move; stable identifiers (serial numbers, certificates) are safer.
- **No timeout or liveness logic**: Failed devices remain "available" indefinitely.
- **Ignoring version drift**: Firmware updates change behavior while the cached description remains stale.
- **Unbounded scan traffic**: Aggressive polling degrades real-time performance.
- **Skipping safety revalidation**: Hot-swapped modules bypass safety verification.
- **Race conditions at startup**: Consumers request a device before discovery completes; consumers should wait on registry events or use retry with backoff.

### Evaluation Checklist

1. What is the required time from physical attach to operational availability?
2. Which discovery mechanism fits the network (bus scan, multicast, directory)?
3. Is there a machine-readable, versioned device description?
4. How are identity and trust established, and what happens to unknown devices?
5. Which devices are safety-relevant, and what revalidation do they require?
6. How is liveness detected, and what is the degradation policy?
7. How are addresses assigned and conflicts resolved?
8. Can the discovery traffic coexist with real-time traffic?
9. How are device replacement and parameter restoration handled?
10. How are interface versions negotiated and deprecated?

### Conclusion

Plug and Play and device discovery convert interface standardization into operational flexibility. Effective designs treat the process as a pipeline: detect, identify, describe, authorize, configure, activate, and monitor, with each stage explicit and testable. Discovery mechanisms (bus scans, announcements, registries, peer-to-peer protocols) supply presence and identity; machine-readable descriptions and shared semantics supply meaning; trust and safety controls determine whether a device is permitted to participate. Systems that combine standardized interfaces, capability-based abstraction, and disciplined lifecycle handling can add, replace, and reconfigure modules with far less engineering effort, while retaining the security and safety guarantees that industrial automation demands.

**Related Topics**

- OPC UA information modeling, Local Discovery Server, and companion specifications
- Asset Administration Shell (AAS) submodels and digital twin integration
- Skill-based engineering and capability ontologies
- ROS 2 Discovery Server and DDS discovery tuning
- IO-Link device replacement and parameter server operation
- EtherCAT Hot Connect and topology management
- Secure device onboarding (X.509 provisioning, zero-touch enrollment)
- IEC 62443 zones and conduits for discovery traffic
- Functional safety revalidation for hot-swapped modules
- Feature modeling and variability management in product lines
- Conformance testing for interface compliance