## Port Security and MAC Filtering

### Overview

**Port security** is a Layer 2 switch feature that restricts which devices may send traffic into a switch port, based on the **source MAC address** of received frames. **MAC filtering** is the broader practice of permitting or denying frames based on MAC addresses, applied through port security, static MAC table entries, MAC access control lists (ACLs), or authentication frameworks. Both features reduce the risk of unauthorized device connection, MAC table exhaustion, and address spoofing on an Ethernet access network.

A switch learns the source MAC address of every frame it receives and stores the address and ingress port in the **MAC address table** (also called the Content Addressable Memory or CAM table, or the forwarding database, FDB). Without restrictions, any device that plugs into an enabled port can send frames, and the switch will learn its address. In an industrial network, an unauthorized laptop, a contractor tool, or an unmanaged switch plugged into a spare port can then communicate with controllers, drives, and HMIs.

**Key Points**

- Port security is an **access control** and **resource protection** mechanism. It limits who can connect and how many addresses a port may learn.
- MAC addresses are trivially spoofed, so MAC-based controls deter casual or accidental connection but are **not strong authentication**. For stronger assurance, use IEEE 802.1X.
- Port security applies to **source MAC addresses** of received frames. It does not inspect payloads or higher-layer protocols.
- Feature names, defaults, violation actions, and command syntax are vendor-specific. No IEEE standard defines port security behavior as a unified feature, although IEEE 802.1X (port-based network access control) and the IEEE 802.1Q forwarding database are related standards.

### The MAC Address Table

| Concept | Description |
| --- | --- |
| **Dynamic entry** | Learned from the source address of received frames and removed after the aging time |
| **Static entry** | Manually configured, does not age out, binds a MAC address (and VLAN) to a port |
| **Aging time** | Time after which an unused dynamic entry is removed (commonly 300 s by default) |
| **Table size** | Hardware-limited (for example 1,000 to 32,000 entries on industrial switches, and far more on core switches) |
| **MAC move** | The same MAC appears on a different port, so the switch updates the entry |
| **Unknown unicast flooding** | A frame with an unlearned destination is flooded out all ports in the VLAN |

The table is keyed by **(VLAN ID, MAC address)** on switches that perform independent VLAN learning, which is the common behavior.

#### MAC Table Exhaustion (CAM Overflow)

An attacker or a faulty device can send frames with many different random source MAC addresses. When the table fills, the switch cannot learn new addresses. Frames for addresses that no longer fit in the table are then flooded as unknown unicast, which degrades performance and lets an attacker with a capture device on another port observe traffic that would normally stay private.

If a port can generate $n$ distinct source addresses per second and the table holds $N$ entries, the time to fill it is approximately:

$$T_{fill} \approx \frac{N}{n}$$

For example, a table of $N = 8{,}192$ entries and a tool generating $n = 10{,}000$ addresses per second fills in under one second. A per-port address limit prevents one port from consuming the shared table.

### Port Security Operation

```mermaid
flowchart TD
    A[Frame arrives on secured port] --> B{Source MAC known on this port?}
    B -- Yes, secure address --> C[Forward normally]
    B -- No --> D{Address count below maximum?}
    D -- Yes --> E[Learn address as secure, per learning mode]
    E --> C
    D -- No --> F[Violation]
    F --> G{Violation mode}
    G -- Protect --> H[Drop frame, no log]
    G -- Restrict --> I[Drop frame, log and count, send trap]
    G -- Shutdown --> J[Error-disable port, log, send trap]
```

#### Secure Address Types

| Type | Description | Persistence |
| --- | --- | --- |
| **Static secure** | Administrator configures the allowed MAC address on the port | Stored in the configuration |
| **Dynamic secure** | Learned automatically up to the maximum count | Lost when the switch restarts or the link goes down (platform-dependent) |
| **Sticky secure** | Learned dynamically, then converted to a static entry and saved to the configuration | Persists across restarts if the configuration is saved |

#### Main Parameters

| Parameter | Meaning |
| --- | --- |
| **Maximum addresses** | Number of distinct MAC addresses the port may accept (commonly default 1) |
| **Violation mode** | Action taken when an unauthorized address appears or the maximum is exceeded |
| **Aging** | Whether and when secure addresses are removed (absolute timer, inactivity timer) |
| **Sticky learning** | Whether learned addresses are saved as static |
| **Per-VLAN limit** | Some platforms allow a limit per VLAN on trunk or voice/data ports |
| **Recovery** | Manual or timed recovery after shutdown |

#### Violation Modes

| Mode | Frame Handling | Port State | Logging / Notification | Industrial Consideration |
| --- | --- | --- | --- | --- |
| **Protect** | Drops frames from unauthorized addresses | Stays up | None | Silent. Hard to notice a problem |
| **Restrict** | Drops frames from unauthorized addresses | Stays up | Log message, counter, SNMP trap | Good balance for production ports |
| **Shutdown** | Disables the port (error-disabled) | Down | Log message and trap | Strong enforcement, but interrupts the connected device |

**Key Points**

- A violation occurs when (a) the number of secure addresses reaches the maximum and a frame arrives from a new address, or (b) a secure address configured on one port appears on another port in the same VLAN.
- **Shutdown** on a port connected to a controller or drive stops that device. Production ports often use **Restrict** with alerting, while spare and contractor ports use **Shutdown**.
- Behavior of Protect, Restrict, and Shutdown names follows Cisco-style terminology. Other vendors use terms such as "drop," "discard," "alarm," or "disable port."

### Port Security Scenarios in Industrial Networks

| Scenario | Recommended Approach |
| --- | --- |
| **Fixed device on a port** (PLC, drive, HMI, camera) | Maximum 1, sticky or static address, Restrict or Shutdown |
| **Port with a small downstream unmanaged switch** | Set maximum to the number of devices behind it, or avoid unmanaged switches |
| **Device replacement** (PLC swapped after failure) | Clear the secure address, or use a documented replacement procedure. Some PROFINET devices change MAC on replacement of the module |
| **Virtualized host or server with multiple virtual NICs** | Maximum equal to the number of virtual MACs, accounting for migration |
| **Spare or unused ports** | Disable administratively, or assign to an isolated "parking" VLAN with maximum 1 and Shutdown |
| **Engineering laptop or service port** | Maximum 1 to 2, short aging, Restrict, isolated VLAN and ACL |
| **Trunk and uplink ports** | Typically no port security (many MAC addresses), use other protections |
| **Devices with redundant MAC addresses** (dual-port devices, PRP/HSR) | Account for each interface MAC. Verify protocol behavior |
| **Device with MAC move on failover** (redundant controllers sharing a virtual MAC) | Allow the MAC on both ports, or disable port security there |

**Key Points**

- **MAC moves** caused by legitimate redundancy (for example, a controller pair with a shared virtual MAC or a gateway failover) generate violations if the MAC is secured to one port. Plan these exceptions during design.
- Redundancy protocols with **MAC address changes** or announcements, such as some PROFINET system redundancy or high-availability controller configurations, require per-vendor review. [Inference: behavior depends on the device and redundancy mode.]
- Devices that use **multiple MAC addresses on one port** (for example some drives or gateways) need a maximum that covers all of them.

### Static MAC Entries and MAC Filtering

#### Static MAC Entries

An administrator binds a MAC address and VLAN to a specific port:

- Frames **to** that MAC are always forwarded to that port, and the entry never ages out.
- Frames **from** that MAC arriving on another port can be treated as a violation on some platforms (platform-dependent).

Static entries also reduce unknown unicast flooding for devices that transmit rarely, such as passive sensors and receive-only devices, whose dynamic entries would otherwise age out after 300 s.

#### Static Multicast and Drop Entries

Some switches support:

| Entry Type | Behavior |
| --- | --- |
| **Static unicast** | Bind a MAC to an egress port |
| **Static multicast** | Bind a multicast MAC to a set of ports (for example for GOOSE or PROFINET multicast) |
| **Static drop / blackhole** | Discard frames to or from a MAC address |

#### MAC Access Control Lists

A **MAC ACL** matches frames on Layer 2 fields and permits or denies them. Common match criteria:

| Field | Example Use |
| --- | --- |
| Source MAC (with mask) | Allow only known devices, or deny a known-bad address |
| Destination MAC (with mask) | Block access to a particular device |
| EtherType | Permit only `0x8892` (PROFINET), `0x0800` (IPv4), `0x0806` (ARP) |
| VLAN ID and PCP | Restrict by VLAN or priority |

MAC ACLs complement port security. Port security limits **how many and which addresses** can use a port. MAC ACLs control **what traffic** is allowed from those addresses.

#### Comparison of Mechanisms

| Mechanism | Granularity | Learns Dynamically | Strength | Typical Use |
| --- | --- | --- | --- | --- |
| **Port security** | Per port | Yes (sticky/dynamic) | Moderate | Limit addresses on access ports |
| **Static MAC entry** | Per MAC and VLAN | No | Moderate | Fixed devices, deterministic forwarding |
| **MAC ACL** | Per frame match | No | Moderate | Allow-list or deny-list of addresses and EtherTypes |
| **MAC authentication bypass (MAB)** | Per device, via RADIUS | Uses central database | Moderate | Devices without 802.1X supplicant |
| **IEEE 802.1X** | Per user or device, with credentials | Authenticated | High | Network access control with certificates or credentials |
| **Private VLAN / port isolation** | Per port | N/A | Moderate | Prevent device-to-device traffic |

### Related Authentication: 802.1X and MAB

**IEEE 802.1X** provides port-based network access control using the Extensible Authentication Protocol over LAN (EAPOL). A device (supplicant) authenticates to a RADIUS server through the switch (authenticator) before the port forwards normal traffic.

| Element | Role |
| --- | --- |
| **Supplicant** | The device requesting access (may use certificates or credentials) |
| **Authenticator** | The switch port that blocks traffic until authentication succeeds |
| **Authentication server** | RADIUS server that validates the supplicant |

**MAC Authentication Bypass (MAB)** lets the switch use the device's MAC address as a credential, checking it against a RADIUS database. It suits PLCs, drives, sensors, and other devices that cannot run a supplicant. Because MAC addresses can be spoofed, MAB offers weaker assurance than 802.1X and is commonly combined with profiling, restricted VLAN assignment, and ACLs.

**Key Points**

- Many industrial end devices do not support 802.1X, so MAB, static port security, or physical access control are common compromises.
- Use 802.1X for engineering workstations, laptops, servers, and wireless infrastructure where supported.
- Combine port security with 802.1X cautiously. The two features interact, and port security limits can conflict with multi-host authentication modes. Review platform documentation.

### Spoofing and Attack Considerations

| Attack | Description | Port Security Effect | Additional Mitigation |
| --- | --- | --- | --- |
| **MAC flooding / CAM overflow** | Many random source MACs fill the table | Per-port maximum limits the damage | Storm control, VLAN segmentation |
| **MAC spoofing** | Attacker copies an authorized MAC | Limited. The spoofed MAC may be accepted if the real device is offline, and a duplicate on another port may trigger a violation | 802.1X, physical security, monitoring for MAC moves |
| **Device substitution** | Replace an approved device with an unauthorized one cloning its MAC | Not prevented | 802.1X with certificates, device profiling |
| **Rogue switch or access point** | Unmanaged device behind a port | A low maximum can detect extra MACs | BPDU Guard, limit maximum to 1 |
| **ARP spoofing / poisoning** | False IP-to-MAC bindings | Not prevented | Dynamic ARP Inspection (DAI), DHCP snooping, static ARP |
| **DHCP starvation** | Exhaust the DHCP pool with spoofed requests | A per-port MAC limit constrains it | DHCP snooping rate limits |
| **VLAN hopping** | Switch spoofing or double tagging | Not prevented | Disable DTP, fixed access ports, non-default native VLAN |

**Key Points**

- Port security detects **new or additional** MAC addresses. It cannot tell whether a frame comes from the real device or a clone.
- For high assurance in a safety or critical process zone, treat port security as one layer of defense in depth, alongside physical port locking, VLAN segmentation, 802.1X where possible, and monitoring.

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Cisco-Style CLI Illustration

```text
! Single-device access port with sticky learning and Restrict action
interface GigabitEthernet1/0/10
 description PLC-Line1
 switchport mode access
 switchport access vlan 10
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address sticky
 switchport port-security violation restrict
 spanning-tree portfast
 spanning-tree bpduguard enable

! Static secure address instead of sticky learning
interface GigabitEthernet1/0/11
 switchport mode access
 switchport access vlan 10
 switchport port-security
 switchport port-security maximum 1
 switchport port-security mac-address 0011.2233.4455
 switchport port-security violation shutdown

! Aging: remove learned secure addresses after 10 minutes of inactivity
interface GigabitEthernet1/0/12
 switchport port-security aging time 10
 switchport port-security aging type inactivity

! Automatic recovery from port-security shutdowns
errdisable recovery cause psecure-violation
errdisable recovery interval 300
```

```text
show port-security
show port-security interface GigabitEthernet1/0/10
show port-security address
show mac address-table secure
show interfaces status err-disabled
```

**Output** (illustrative, abbreviated):

```text
Port Security              : Enabled
Port Status                : Secure-up
Violation Mode             : Restrict
Maximum MAC Addresses      : 1
Total MAC Addresses        : 1
Sticky MAC Addresses       : 1
Last Source Address:Vlan   : 0011.2233.4455:10
Security Violation Count   : 0
```

Example log message when a violation occurs in Shutdown mode:

```text
%PM-4-ERR_DISABLE: psecure-violation error detected on Gi1/0/11, putting Gi1/0/11 in err-disable state
%PORT_SECURITY-2-PSECURE_VIOLATION: Security violation occurred, caused by MAC address 00aa.bbcc.ddee on port Gi1/0/11.
```

#### Static MAC Entry and MAC ACL (Illustration)

```text
! Static unicast entry
mac address-table static 0011.2233.4455 vlan 10 interface GigabitEthernet1/0/10

! MAC ACL allowing only IPv4, ARP, and PROFINET EtherTypes
mac access-list extended ALLOW-OT
 permit any any 0x0800
 permit any any 0x0806
 permit any any 0x8892
 deny   any any log

interface GigabitEthernet1/0/10
 mac access-group ALLOW-OT in
```

Platforms differ in whether a MAC ACL also affects Layer 2 control traffic such as LLDP and BPDUs, so confirm that required control frames are permitted. [Unverified: behavior varies by platform and software release.]

#### Generic Industrial Managed Switch Parameters

```text
port 1/5: port security            = enabled
port 1/5: max learned addresses    = 1
port 1/5: allowed MAC (static)     = 00:11:22:33:44:55
port 1/5: violation action         = drop and send trap
port 1/6..1/8 (spare ports)        = administratively disabled
port 1/1..1/2 (uplinks)            = port security disabled
```

#### Linux Bridge with `bridge fdb` and `ebtables`/`nftables`

```bash
# Add a static forwarding entry for a device on eth2 in VLAN 10
bridge fdb add 00:11:22:33:44:55 dev eth2 master static vlan 10

# Limit the number of learned addresses on a bridge port
ip link set dev eth2 type bridge_slave locked off
bridge link set dev eth2 learning on
# Per-port learn limit is available on newer kernels (kernel version dependent)
bridge link set dev eth2 learning off      # disable learning, use static entries only

# Show the forwarding database
bridge fdb show br br0
```

```bash
# Allow only a specific source MAC on a bridge port using nftables (bridge family)
nft add table bridge secure
nft add chain bridge secure input '{ type filter hook prerouting priority -300 ; }'
nft add rule bridge secure input iifname "eth2" ether saddr != 00:11:22:33:44:55 drop

# Show counters
nft list table bridge secure
```

Linux bridge ports also support a **locked port** feature on newer kernels (`bridge link set dev eth2 locked on`), which drops frames from addresses without a static forwarding entry, giving behavior similar to a port-security allow-list. Availability depends on the kernel version.

### Verification and Testing

1. **Baseline** the connected devices and record each port's expected MAC address(es).
2. **Test enforcement** in a maintenance window by connecting an unauthorized laptop to a secured port and confirming the configured violation action and log.
3. **Test replacement procedures** by swapping a device and confirming how secure addresses are cleared or relearned.
4. **Test redundancy behavior** by failing over redundant controllers, gateways, and ring links, and checking for violations or MAC moves.
5. **Test restart behavior** by rebooting the switch with saved and unsaved configuration, and confirming whether sticky addresses persist.
6. **Check logs and alerts** to verify that SNMP traps and syslog messages reach the monitoring system.

```bash
# Generate frames with a spoofed source MAC to test a lab port (lab use only)
python3 - <<'EOF'
from scapy.all import Ether, Raw, sendp
frame = Ether(src="02:00:00:aa:bb:cc", dst="ff:ff:ff:ff:ff:ff") / Raw(load=b"\x00" * 46)
sendp(frame, iface="eth0", count=10, verbose=False)
EOF
```

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Port error-disabled after connecting a device | Violation in Shutdown mode (extra or unknown MAC, or maximum exceeded) | Check logs and `show port-security`, correct the allowed addresses, then re-enable the port |
| Device cannot communicate, port stays up | Restrict or Protect mode dropping frames from an unauthorized MAC | Review violation counters and the secure address list |
| Replaced device stays blocked | Old MAC remains as sticky or static secure address | Clear the old secure address or update the allowed entry |
| Violations after controller failover | Shared virtual MAC moves between ports | Allow the MAC on both ports, disable port security there, or use platform-specific redundancy handling |
| Sticky addresses missing after reboot | Configuration not saved | Save the configuration after learning |
| Unexpected violations on a port with a small switch | More MAC addresses behind the port than the maximum | Raise the maximum, or remove the unmanaged switch |
| Voice/camera plus PC share a port and violate | Maximum set to 1 while two devices are present | Increase the maximum or separate the devices |
| Violations on VLAN trunk | Port security enabled on a port with many MACs | Remove port security from trunk ports |
| MAC flapping log messages across ports | Loop, duplicate MAC address, or legitimate redundancy | Investigate loops, duplicate addresses, and redundancy design |
| Port security conflicts with 802.1X | Incompatible multi-host or multi-auth settings | Review the interaction in platform documentation |
| Device works only after traffic from it appears | Dynamic aging removed the entry for a rarely transmitting device | Use a static entry or longer aging |
| Table full, flooding observed | CAM overflow from a flooding device or attack | Apply per-port limits, storm control, and locate the source |

### Design Guidelines for Industrial Networks

1. **Classify ports** by role: fixed device, multi-device, service, spare, trunk. Apply a matching policy to each.
2. **Disable unused ports** or move them to an isolated parking VLAN, and apply Shutdown-mode port security there.
3. **Use a maximum of 1** on single-device ports, and size it explicitly where multiple MACs are expected.
4. **Prefer sticky or static secure addresses** on fixed device ports, and document replacement procedures.
5. **Choose violation modes by criticality.** Use Restrict with alerting on production ports and Shutdown on spare or untrusted ports.
6. **Plan for redundancy.** Identify shared or moving MAC addresses before enabling enforcement.
7. **Combine layers.** Use port security with BPDU Guard, storm control, DHCP snooping, Dynamic ARP Inspection, VLAN segmentation, and 802.1X where supported.
8. **Save configuration** after sticky learning and include port security state in configuration backups.
9. **Monitor.** Collect syslog and SNMP traps for violations, track MAC table utilization, and alert on MAC moves.
10. **Review periodically.** Audit secure addresses against the asset inventory, and remove stale entries.
11. **Balance security and availability.** A false violation that shuts down a production device may cost more than the threat it prevents, so test and tune before enforcing.

**Conclusion**

Port security and MAC filtering give industrial Layer 2 networks a practical first layer of access control. Per-port address limits, sticky or static secure addresses, defined violation actions, static MAC entries, and MAC ACLs restrict which devices may connect, limit MAC table exhaustion, and create visible alerts when something unexpected is plugged in. Their limits matter in design: MAC addresses can be spoofed, redundancy and device replacement create legitimate address changes, and enforcement actions can interrupt production. They work best combined with disabled spare ports, BPDU Guard, storm control, DHCP snooping, ARP inspection, VLAN segmentation, and IEEE 802.1X or MAC authentication bypass where devices support them. Because behavior, terminology, and defaults differ among vendors, validate enforcement, redundancy, and recovery behavior on the actual hardware during commissioning.

**Related Topics**

- IEEE 802.1X port-based network access control and RADIUS
- MAC Authentication Bypass (MAB) and device profiling
- DHCP snooping and Dynamic ARP Inspection
- BPDU Guard, Root Guard, and spanning tree protection
- Storm control and rate limiting
- Private VLANs and port isolation
- VLAN segmentation and native VLAN hardening
- MAC address table management, aging, and static entries
- Network access control (NAC) for OT environments
- Syslog and SNMP monitoring for security events