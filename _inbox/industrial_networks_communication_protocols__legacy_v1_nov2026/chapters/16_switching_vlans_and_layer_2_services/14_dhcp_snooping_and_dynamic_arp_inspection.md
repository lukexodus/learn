## DHCP Snooping and Dynamic ARP Inspection

### Introduction and Scope

DHCP Snooping and Dynamic ARP Inspection (DAI) are Layer 2 security features implemented on managed Ethernet switches. Together they stop endpoints from impersonating DHCP servers or other hosts' IP-to-MAC identities.

- **DHCP Snooping** classifies switch ports as *trusted* or *untrusted*, filters DHCP messages that arrive on untrusted ports, and builds a **binding table** of (MAC, IP, VLAN, port, lease) entries.
- **Dynamic ARP Inspection** validates ARP requests and replies on untrusted ports against that binding table, or against administrator-defined ARP ACLs, and drops packets that carry forged IP-to-MAC mappings.

The two features are normally deployed together. DHCP Snooping is the source of truth, and DAI is a consumer of it.

Commands in this document use Cisco IOS / IOS-XE syntax, which Cisco Industrial Ethernet and Rockwell Stratix switches commonly use. Behavior, defaults, and syntax vary by vendor, platform, and software release, so verify against the documentation for the specific switch model.

### Industrial Context: Why Layer 2 Trust Matters on the Plant Floor

Industrial protocols such as Modbus/TCP, EtherNet/IP (CIP), PROFINET, and S7comm were largely designed without authentication, and many assume a trusted local network. Any host that can redirect traffic at Layer 2 can therefore read or modify process data.

| Industrial concern | Relevance to DHCP Snooping / DAI |
| --- | --- |
| Unauthenticated control protocols | An ARP-spoofing man-in-the-middle between an HMI and a PLC can read or alter register and tag values with no protocol-level detection. |
| Mixed static and dynamic addressing | PLCs, drives, and I/O blocks are usually statically addressed. HMIs, engineering laptops, cameras, and wireless clients are often DHCP clients. |
| Long-lived assets, weak endpoint security | Legacy controllers cannot run host-based defenses, so the network must enforce identity. |
| Availability over confidentiality | A mistaken enforcement action (an err-disabled PLC port) can halt a process. Rate limits and trust boundaries must be designed with care. |
| Zone and conduit models (IEC 62443) | Layer 2 inspection is a compensating control inside a zone, where firewalls do not see east-west traffic. |

### Protocol Refresher

**DHCP (Dynamic Host Configuration Protocol)** assigns IP configuration to clients through a four-message exchange known as DORA:

1. **DISCOVER** (client broadcast, UDP 68 to 67)
2. **OFFER** (server to client)
3. **REQUEST** (client selects an offer)
4. **ACK** (server confirms the lease)

Clients renew at $T_1 = 0.5 \times L$ (unicast to the server) and rebind at $T_2 = 0.875 \times L$ (broadcast), where $L$ is the lease duration (RFC 2131).

**ARP (Address Resolution Protocol)** maps an IPv4 address to a MAC address on a broadcast domain. A host broadcasts an ARP request ("who has IP X?") and the owner replies with its MAC. ARP has no authentication, and hosts accept unsolicited (gratuitous) replies and overwrite their cache. That behavior makes ARP poisoning possible.

### Threat Model

| Attack | Mechanism | Impact in OT | Mitigating control |
| --- | --- | --- | --- |
| Rogue DHCP server | A device answers DISCOVER with a malicious OFFER (wrong gateway or DNS) | Traffic from HMIs and historians is redirected through the attacker. Devices lose connectivity. | DHCP Snooping drops server messages on untrusted ports |
| DHCP starvation | Flood of DISCOVERs with spoofed chaddr/source MACs exhausts the pool | New or replaced devices cannot get addresses, and a rogue server can then take over | Snooping rate limit, `verify mac-address`, port security |
| DHCP release/decline spoofing | Forged RELEASE for a victim's lease | The victim's address is reassigned or its binding is removed | Snooping validates RELEASE/DECLINE against the binding and port |
| ARP spoofing / cache poisoning | Forged ARP replies map a victim IP to the attacker's MAC | MITM between HMI and PLC, or denial of service to a controller | DAI |
| Gratuitous ARP hijack of the gateway | Attacker claims the default gateway IP | Interception of cross-zone traffic | DAI |
| ARP flood | Excessive ARP traffic drives up switch CPU or host ARP processing | Control-plane degradation | DAI rate limiting |
| Option 82 spoofing | Client inserts a forged relay-agent option to impersonate a port | Address-assignment policy bypass | Drop Option 82 from untrusted ports |

**Starvation arithmetic.** For a pool of $N$ addresses and an attack rate of $r$ requests per second, exhaustion time is approximately:

$$t = \frac{N}{r}$$

For a /24 pool (about 250 usable addresses) and $r = 50$ requests per second, $t \approx 5$ seconds. A per-port snooping limit of 15 packets per second stretches this to roughly $250 / 15 \approx 17$ seconds per attacking port, and the port is err-disabled once the threshold is exceeded.

### DHCP Snooping

#### Trusted and Untrusted Ports

| Port type | Typical connections | DHCP behavior |
| --- | --- | --- |
| **Trusted** | Uplinks toward the DHCP server, relay, or router, and inter-switch links toward enforcing switches | Server messages (OFFER, ACK, NAK) are forwarded. Bindings are learned from ACKs. |
| **Untrusted** (default) | PLCs, HMIs, drives, cameras, laptops, wireless APs | Server messages are dropped. Client messages are validated. |

#### Filtering Logic

```mermaid
flowchart TD
    A["DHCP packet arrives on snooping-enabled VLAN"] --> B{"Ingress port trusted?"}
    B -- Yes --> C["Forward, learn binding from DHCPACK"]
    B -- No --> D{"Server message: OFFER, ACK, NAK?"}
    D -- Yes --> X["Drop and log"]
    D -- No --> E{"Packet rate over limit?"}
    E -- Yes --> Y["Err-disable port"]
    E -- No --> F{"Ethernet source MAC equals client hardware address?"}
    F -- No --> X
    F -- Yes --> G{"Contains Option 82 from untrusted port?"}
    G -- Yes --> X
    G -- No --> H{"RELEASE or DECLINE?"}
    H -- No --> I["Forward toward trusted port"]
    H -- Yes --> J{"Binding exists for this MAC, IP, VLAN and port?"}
    J -- No --> X
    J -- Yes --> I
```

The order of internal checks and the exact handling of edge cases (for example BOOTP-formatted requests) may vary by platform and software version.

#### The Binding Database

For each successful lease, the switch records:

| Field | Example |
| --- | --- |
| MAC address | `00:11:22:33:44:55` |
| IP address | `192.168.10.21` |
| VLAN | `10` |
| Interface | `Gi1/0/5` |
| Lease remaining | `86217` s |
| Type | `dhcp-snooping` or `static` |

The binding table is the authoritative input for DAI and for IP Source Guard. If a device is replaced, or moved to a different port without re-leasing, its binding no longer matches the new location.

**Persistence.** Bindings live in RAM. After a reload, DHCP clients do not re-DISCOVER until their lease reaches $T_1$. Without a persisted database, DAI would drop their ARP traffic for up to $0.5 \times L$ (for an 8-hour lease, up to 4 hours). Store the database on flash or a remote server:



```
ip dhcp snooping database flash:dhcp-snooping.db
ip dhcp snooping database write-delay 300
```

#### Option 82 (Relay Agent Information)

When Option 82 insertion is active, the snooping switch tags client requests with circuit-ID (port/VLAN) and remote-ID (switch MAC) so that a server can apply per-port policy.

A common gotcha is that the switch inserts Option 82 but leaves `giaddr` at `0.0.0.0`. An upstream router acting as DHCP server or relay may then discard the packet. Either disable insertion, or configure the upstream device to accept it (on Cisco routers, `ip dhcp relay information trust-all`).

#### Configuration



```
! Global enablement
ip dhcp snooping
ip dhcp snooping vlan 10,20
no ip dhcp snooping information option

! Persist bindings across reloads
ip dhcp snooping database flash:dhcp-snooping.db
ip dhcp snooping database write-delay 300

! Uplink toward DHCP server / distribution switch
interface GigabitEthernet1/0/48
 description UPLINK-TO-DISTRIBUTION
 ip dhcp snooping trust

! Access ports (PLCs, HMIs)
interface range GigabitEthernet1/0/1 - 24
 ip dhcp snooping limit rate 15

! Optional: static binding for a non-DHCP device (privileged EXEC command)
! ip dhcp snooping binding 0011.2233.4455 vlan 10 192.168.10.11 interface Gi1/0/5 expiry 4294967295
```

`ip dhcp snooping verify mac-address` (comparing the Ethernet source MAC with the DHCP client hardware address) is typically enabled by default.

#### Verification



```
show ip dhcp snooping
show ip dhcp snooping binding
show ip dhcp snooping statistics
```

**Output**



```
Switch# show ip dhcp snooping binding
MacAddress          IpAddress        Lease(sec)  Type           VLAN  Interface
------------------  ---------------  ----------  -------------  ----  --------------------
00:11:22:33:44:55   192.168.10.21    86217       dhcp-snooping  10    GigabitEthernet1/0/5
00:AA:BB:CC:DD:EE   192.168.10.30    42011       dhcp-snooping  10    GigabitEthernet1/0/9
Total number of bindings: 2
```

Output format varies by platform and release.

### Dynamic ARP Inspection

#### Operation

DAI intercepts ARP requests and replies on inspection-enabled VLANs and applies these checks to packets arriving on **untrusted** ports:

1. **Rate limit** (default 15 pps per untrusted port, burst interval 1 second).
2. **Optional header validation** (`src-mac`, `dst-mac`, `ip`).
3. **ARP ACL match**, if an ACL is attached to the VLAN.
4. **Binding table match**: the sender IP and sender MAC in the ARP packet must match a binding for that VLAN (and ingress port).

Packets from trusted ports bypass inspection. Mismatches are dropped and logged.

```mermaid
flowchart TD
    A["ARP packet on DAI-enabled VLAN"] --> B{"Ingress port trusted?"}
    B -- Yes --> Z["Forward without inspection"]
    B -- No --> C{"ARP rate over limit?"}
    C -- Yes --> Y["Err-disable port and log"]
    C -- No --> D{"Header validation enabled and failed?"}
    D -- Yes --> X["Drop and log"]
    D -- No --> E{"ARP ACL attached and permits sender IP and MAC?"}
    E -- Yes --> Z
    E -- No --> F{"ACL is static-only?"}
    F -- Yes --> X
    F -- No --> G{"Binding table matches sender IP and MAC?"}
    G -- Yes --> Z
    G -- No --> X
```

The order of internal checks may vary by platform.

#### Optional Validation

| Option | Check |
| --- | --- |
| `src-mac` | Ethernet source MAC equals ARP sender MAC (requests and replies) |
| `dst-mac` | Ethernet destination MAC equals ARP target MAC (replies only) |
| `ip` | Rejects `0.0.0.0`, `255.255.255.255`, and multicast sender IPs, and checks target IP in replies |

Each `ip arp inspection validate` command replaces the previous one, so combine all desired options on one line.

[Inference] Devices that send RFC 5227 ARP probes (sender IP `0.0.0.0`) at power-up, such as EtherNet/IP devices implementing Address Conflict Detection, may have those probes dropped and logged when `validate ip` is enabled. Test with representative devices before enforcing.

#### ARP ACLs for Statically Addressed Devices

Static-IP devices never produce DHCP bindings, so DAI would drop their ARP replies. PLCs, drives, and remote I/O in an OT network are mostly in this category. Define an ARP ACL:



```
arp access-list OT-STATIC
 permit ip host 192.168.10.11 mac host 0011.2233.4455
 permit ip host 192.168.10.12 mac host 0011.2233.4466
 permit ip host 192.168.10.1  mac host 00aa.bbcc.dd01

ip arp inspection filter OT-STATIC vlan 10
```

- Without the `static` keyword, packets denied by the ACL fall through to the DHCP snooping binding table.
- With `ip arp inspection filter OT-STATIC vlan 10 static`, the ACL is authoritative and an implicit deny applies. Use this in VLANs with no DHCP clients.

#### Rate Limiting and Error Recovery

DAI rate limiting protects switch CPU, but an overly tight limit can err-disable a legitimate controller during start-up or ring reconvergence bursts.



```
interface range GigabitEthernet1/0/1 - 24
 ip arp inspection limit rate 100 burst interval 1

errdisable recovery cause arp-inspection
errdisable recovery interval 300
```

Trusted ports are unlimited by default.

#### Configuration Summary



```
ip arp inspection vlan 10,20
ip arp inspection validate src-mac dst-mac ip
ip arp inspection log-buffer entries 1024
ip arp inspection log-buffer logs 10 interval 10

interface GigabitEthernet1/0/48
 description UPLINK-TO-DISTRIBUTION
 ip arp inspection trust
```

#### Verification and Logging



```
show ip arp inspection
show ip arp inspection vlan 10
show ip arp inspection interfaces
show ip arp inspection statistics vlan 10
show errdisable recovery
```

**Output**



```
Switch# show ip arp inspection statistics vlan 10

Vlan      Forwarded        Dropped     DHCP Drops      ACL Drops
----      ---------        -------     ----------      ---------
  10          48211             37             37              0

Vlan   DHCP Permits    ACL Permits  Source MAC Failures
----   ------------    -----------  -------------------
  10          48100            111                    0
```

Typical log messages (format varies by release):



```
%SW_DAI-4-DHCP_SNOOPING_DENY: 1 Invalid ARPs (Req) on Gi1/0/7, vlan 10.
%SW_DAI-4-PACKET_RATE_EXCEEDED: 101 packets received in 1000 milliseconds on Gi1/0/7.
%PM-4-ERR_DISABLE: arp-inspection error detected on Gi1/0/7, putting Gi1/0/7 in err-disable state
```

### Reference Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>DHCP Snooping and DAI Trust Boundaries (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Trust Boundaries on an Access Switch (svg_diagram)</text>
<rect x="120" y="50" width="200" height="50" rx="6" fill="#e8f1ff" stroke="#2b5cab" />
<text x="220" y="80" text-anchor="middle" font-size="13" fill="#111111">DHCP Server (Cell Services)</text>
<rect x="440" y="50" width="200" height="50" rx="6" fill="#e8f1ff" stroke="#2b5cab" />
<text x="540" y="80" text-anchor="middle" font-size="13" fill="#111111">Gateway / Distribution</text>
<line x1="220" y1="100" x2="340" y2="170" stroke="#2b5cab" stroke-width="2" />
<line x1="540" y1="100" x2="420" y2="170" stroke="#2b5cab" stroke-width="2" />
<text x="250" y="145" font-size="12" fill="#1a7a1a" font-weight="bold">TRUSTED uplink</text>
<text x="470" y="145" font-size="12" fill="#1a7a1a" font-weight="bold">TRUSTED uplink</text>
<rect x="250" y="170" width="260" height="70" rx="8" fill="#fff4d6" stroke="#a87400" stroke-width="2" />
<text x="380" y="198" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Access Switch</text>
<text x="380" y="220" text-anchor="middle" font-size="12" fill="#111111">DHCP Snooping + DAI (VLAN 10)</text>
<line x1="300" y1="240" x2="130" y2="330" stroke="#b03030" stroke-width="2" />
<line x1="380" y1="240" x2="380" y2="330" stroke="#b03030" stroke-width="2" />
<line x1="460" y1="240" x2="630" y2="330" stroke="#b03030" stroke-width="2" />
<text x="170" y="280" font-size="12" fill="#b03030" font-weight="bold">UNTRUSTED</text>
<text x="392" y="290" font-size="12" fill="#b03030" font-weight="bold">UNTRUSTED</text>
<text x="540" y="280" font-size="12" fill="#b03030" font-weight="bold">UNTRUSTED</text>
<rect x="40" y="330" width="180" height="60" rx="6" fill="#eaf7ea" stroke="#1a7a1a" />
<text x="130" y="355" text-anchor="middle" font-size="13" fill="#111111">PLC (static IP)</text>
<text x="130" y="374" text-anchor="middle" font-size="11" fill="#111111">Covered by ARP ACL entry</text>
<rect x="290" y="330" width="180" height="60" rx="6" fill="#eaf7ea" stroke="#1a7a1a" />
<text x="380" y="355" text-anchor="middle" font-size="13" fill="#111111">HMI (DHCP client)</text>
<text x="380" y="374" text-anchor="middle" font-size="11" fill="#111111">Covered by snooping binding</text>
<rect x="540" y="330" width="180" height="60" rx="6" fill="#fde8e8" stroke="#b03030" />
<text x="630" y="355" text-anchor="middle" font-size="13" fill="#111111">Rogue DHCP / ARP spoofer</text>
<text x="630" y="374" text-anchor="middle" font-size="11" fill="#111111">OFFER and forged ARP dropped</text>
</svg>

### Industrial Design Patterns

#### Where to Enable

Enable both features on the **access layer**, on the switches that connect directly to endpoints, for the VLANs that carry control traffic. Mark only links toward infrastructure you control as trusted. If inter-switch links are trusted, the downstream or peer switch must itself enforce inspection at its edge ports. Otherwise a spoofed packet entering at an unprotected switch is forwarded unchecked through the trusted link.

#### Ring and Redundant Topologies

- In ring protocols such as MRP, DLR, REP, and RSTP rings, ring ports face other switches and are normally configured as trusted. This also keeps them out of ARP rate-limit enforcement.
- Ring reconfiguration flushes MAC tables and triggers bursts of ARP traffic from endpoints. Set DAI limits on access ports high enough (for example 100 pps) to tolerate reconvergence without err-disabling a controller.
- In PRP/HSR networks, endpoints transmit duplicate frames on two LANs. Validate that inspection behaves correctly with the same MAC and IP appearing on two separate network paths. Behavior may vary by implementation.

#### Static-IP Controllers

- Maintain the ARP ACL from the authoritative asset inventory, not by hand.
- Prefer `static` ACL mode in VLANs that contain no DHCP clients, so that the ACL is the sole authority.
- Treat MAC replacement as a change-controlled event: swapping a PLC or communication module changes the MAC, so the ACL entry must be updated or the replacement will be blocked.

#### Redundant Controllers and Virtual IPs

Failover pairs, virtual-IP clusters, and gateway redundancy (VRRP/HSRP) may announce a shared IP from different MACs, or send gratuitous ARPs on failover. Include every legitimate IP-to-MAC pair in the ARP ACL (including virtual MACs), or the failover announcements will be dropped. Failover testing under DAI is mandatory before production enforcement.

#### Protocol-Specific Considerations

| Protocol / feature | Consideration |
| --- | --- |
| EtherNet/IP | Devices often ship with BOOTP/DHCP enabled for commissioning. Address Conflict Detection may emit ARP probes (see the validation note). |
| PROFINET | IP and name assignment normally use Layer 2 DCP (EtherType 0x8892), which DHCP Snooping does not inspect. DHCP is an optional method. ARP is still used for IP resolution and is subject to DAI. |
| Modbus/TCP | No authentication, so ARP integrity is the primary protection against MITM on the local segment. |
| Engineering laptops | Place on a maintenance VLAN or port profile with DHCP and snooping, and do not allow arbitrary static addresses on control VLANs. |

#### Complementary Controls

| Control | Role |
| --- | --- |
| **Port security / MAC limiting** | Limits the number of MACs per port, blunting starvation floods |
| **IP Source Guard** | Uses snooping bindings to filter spoofed source IP addresses in data traffic |
| **802.1X / MAB** | Authenticates devices before they reach the VLAN |
| **Storm control** | Limits broadcast flooding that can accompany ARP/DHCP attacks |
| **DHCPv6 Guard, RA Guard, IPv6 Snooping / ND Inspection** | IPv6 counterparts. DAI does not inspect IPv6 Neighbor Discovery. |
| **Network segmentation / private VLANs** | Reduces the blast radius of a compromised device |

### Automation: Generating ARP ACLs from an Asset Inventory

```python
import csv

def build_arp_acl(csv_path: str, acl_name: str = "OT-STATIC") -> str:
    """Generate a Cisco ARP ACL from a CSV with 'ip' and 'mac' columns."""
    lines = [f"arp access-list {acl_name}"]
    with open(csv_path, newline="") as f:
        for row in csv.DictReader(f):
            ip = row["ip"].strip()
            h = row["mac"].strip().lower()
            for ch in (":", "-", "."):
                h = h.replace(ch, "")
            if len(h) != 12:
                raise ValueError(f"Invalid MAC for {ip}: {row['mac']}")
            mac_cisco = f"{h[0:4]}.{h[4:8]}.{h[8:12]}"
            lines.append(f" permit ip host {ip} mac host {mac_cisco}")
    return "\n".join(lines)

if __name__ == "__main__":
    print(build_arp_acl("plc_inventory.csv"))
```

**Output**



```
arp access-list OT-STATIC
 permit ip host 192.168.10.11 mac host 0011.2233.4455
 permit ip host 192.168.10.12 mac host 0011.2233.4466
```

### Deployment Methodology

1. **Inventory and classify.** Record every device, its IP, MAC, port, and addressing method (static or DHCP). Identify redundant pairs and virtual IPs.
2. **Choose the trust boundary.** Mark uplinks and inter-switch links toward the DHCP server or gateway as trusted. Confirm the neighbor enforces inspection at its own edge.
3. **Enable DHCP Snooping first** on one VLAN during a maintenance window. Configure the trusted ports before enabling it, since a missing trust statement on the uplink blocks all DHCP offers. Configure database persistence.
4. **Allow bindings to populate** for at least one full $T_1$ period ($0.5 \times L$) so that the binding table reflects all active clients.
5. **Build the ARP ACL** for static devices and review it with operations staff.
6. **Enable DAI** on the same VLAN with the ACL attached, and enable logging. Observe for drops, and validate failover, device replacement, and reload scenarios.
7. **Tune rate limits** based on observed ARP rates, including ring reconvergence.
8. **Enable err-disable recovery** with a defined interval and alerting, then roll out to additional VLANs and switches.

DAI generally has no pure "monitor-only" mode, so staged rollout and thorough pre-validation take its place. Capabilities vary by platform.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| No client gets an IP after enabling snooping | Uplink toward the DHCP server not trusted | Add `ip dhcp snooping trust` on the uplink |
| DHCP works for local clients but not through a router | Option 82 inserted with `giaddr` of 0 | Disable insertion or configure the upstream device to trust it |
| DHCP clients lose connectivity after switch reload | Binding database not persisted, and the client has not yet renewed | Configure the database agent. Clients recover at $T_1$ or on link bounce. |
| Static PLC unreachable after enabling DAI | No ARP ACL entry or no binding | Add a `permit ip host ... mac host ...` entry |
| Port repeatedly err-disabled | ARP or DHCP rate limit exceeded by a legitimate burst or a real attack | Inspect logs and traffic. Raise the limit only if the traffic is legitimate. |
| Legitimate ARP dropped after a failover | Virtual MAC or new MAC not in ACL | Add the virtual or standby pair to the ARP ACL |
| Moved or replaced device blocked | Binding or ACL entry tied to the old port or MAC | Clear the binding or update the ACL |
| `validate ip` drops at device boot | Devices send ARP probes with sender `0.0.0.0` | [Inference] Remove the `ip` option or accept the log noise. Test first. |

### Limitations

- Both features protect only the Layer 2 domain where they are enabled. They do not stop attacks that originate on trusted ports or from a compromised switch.
- DAI depends on binding or ACL accuracy. Stale entries cause outages, and overly permissive entries weaken protection.
- Binding table size, ACL size, and ARP inspection throughput are platform-limited. Check the data sheet for the model in use.
- DAI covers IPv4 ARP only.
- Feature availability on a given industrial switch model or firmware is not guaranteed. [Unverified] for any model not checked against its documentation.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Connect a second DHCP server on an untrusted port and confirm it never provides leases (check the snooping statistics for dropped OFFERs).
2. Send a burst of DISCOVERs with randomized MACs from one port and confirm the rate limit or err-disable action triggers.
3. Send a forged ARP reply claiming the PLC's IP from another port and confirm DAI drops it and logs the event.
4. Reload the switch with and without a persisted database and measure the time to recovery for DHCP clients.
5. Fail over a redundant controller pair and confirm ARP announcements are permitted.
6. Replace a PLC with a different MAC and confirm the documented change procedure restores connectivity.

**Key Points**

- DHCP Snooping defines who may *serve* addresses (trusted ports) and records who *holds* them (the binding table).
- DAI uses that binding table, plus ARP ACLs for static devices, to ensure that ARP replies carry the real IP-to-MAC mapping of the sender.
- In OT networks most critical devices are statically addressed, so ARP ACL accuracy and change control matter more than the DHCP binding table.
- Persist the binding database. A reload without it causes DAI to drop traffic from DHCP clients until they renew.
- Tune rate limits with ring reconvergence and device start-up bursts in mind, and never err-disable a controller port without a recovery plan.
- Trust only links toward switches that also enforce inspection at their edges.

**Conclusion**

DHCP Snooping and Dynamic ARP Inspection give OT engineers a low-cost way to stop address-assignment hijacking and ARP-based man-in-the-middle attacks inside a control zone. Their effectiveness in industrial environments depends on sound operational practice: an accurate asset inventory, persisted binding data, tested failover behavior, and staged enforcement. With those in place, the features raise the cost of lateral movement without compromising availability.

**Related Topics**

- IP Source Guard and Port Security
- 802.1X and MAC Authentication Bypass for Industrial Endpoints
- Private VLANs and Protected Ports
- Storm Control and Broadcast Containment
- DHCPv6 Guard, RA Guard, and IPv6 ND Inspection
- Ring Redundancy Protocols (MRP, DLR, REP, RSTP) and Their Interaction with Layer 2 Security
- PRP and HSR Seamless Redundancy
- IEC 62443 Zones, Conduits, and Layer 2 Compensating Controls
- Network Access Control and Asset Inventory Automation for OT