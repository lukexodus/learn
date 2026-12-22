## LLDP Neighbor Discovery

### Overview

**Link Layer Discovery Protocol (LLDP)** is a vendor-neutral, Layer 2 protocol defined in **IEEE 802.1AB**. Each port of a device periodically advertises its identity and capabilities to the device at the other end of the link, and stores what it hears from that device in a local neighbor database. Management systems read that database (via SNMP, NETCONF/YANG, CIP, or a vendor CLI) to reconstruct the **physical topology** of the network.

In industrial Ethernet, LLDP is used for:

- **Topology discovery and documentation**: which switch port connects to which controller, drive, I/O block, or HMI.
- **Topology validation**: comparing the as-built topology with the engineered one (for example, PROFINET neighborhood checking).
- **Device replacement without engineering tools**: a replacement device is identified by its neighbors and assigned its name automatically.
- **Fault localization**: pinpointing which cable or port a failed device hangs from.
- **PoE and VLAN negotiation** for cameras, access points, and IP phones (LLDP-MED, IEEE 802.3 TLVs).
- **Passive OT asset discovery** and network-management integration.

**Key Points**

- LLDP is **link-local**: frames are never forwarded by a conformant bridge, so a neighbor is always the device directly attached to the port.
- It is **one-way and unacknowledged**: each side advertises independently, with no request/response and no session state.
- It is **unauthenticated** by design, so treat the information as advertisement, not proof of identity.
- It is a **Layer 2** protocol with no IP dependency, so it works before any IP addressing is configured.

### Standards and Terminology

| Item | Description |
| --- | --- |
| IEEE 802.1AB-2005 | First edition of LLDP |
| IEEE 802.1AB-2009 | Revision adding the Nearest non-TPMR and Nearest Customer Bridge addresses, fast transmission, and refined state machines |
| IEEE 802.1AB-2016 | Current revision, which also defines a YANG data model |
| LLDP agent | The per-port entity that transmits and receives LLDPDUs |
| LLDPDU | LLDP Data Unit, the payload of one LLDP Ethernet frame |
| TLV | Type-Length-Value, the encoding unit of an LLDPDU |
| MSAP | MAC Service Access Point, identified by the Chassis ID and Port ID pair, which uniquely names a neighbor's port |
| TPMR | Two-Port MAC Relay, a transparent two-port bridge type used for example in some media converters |
| LLDP-MED | LLDP Media Endpoint Discovery (ANSI/TIA-1057), an extension for endpoint devices |
| MIB | Management Information Base, the SNMP data model through which LLDP data is read |

### Protocol Operation

#### Transport and Addressing

An LLDP frame is a standard Ethernet II frame with:

- **EtherType** `0x88CC`.
- A **group destination MAC address** chosen from the three LLDP addresses below.
- A **source MAC** equal to the transmitting port's MAC address.
- Normally **untagged** transmission.

| Destination MAC | Name | Scope |
| --- | --- | --- |
| `01-80-C2-00-00-0E` | Nearest Bridge | Single link. Not relayed by any bridge. This is the address used by almost all industrial deployments. |
| `01-80-C2-00-00-03` | Nearest non-TPMR Bridge | Passes through TPMRs, but is stopped by other bridges. |
| `01-80-C2-00-00-00` | Nearest Customer Bridge | Passes through TPMRs and provider (S-VLAN) bridges, but is stopped by customer bridges. |

Because `01-80-C2-00-00-0E` falls in the IEEE reserved link-local range, a compliant bridge consumes it instead of forwarding it. Behavior of **unmanaged switches, media converters, and low-cost hubs can vary**: some forward the frame, which makes a device appear to be connected to a switch two hops away.

#### Transmission Model

1. When a port link comes up and the agent is enabled for transmit, it sends an LLDPDU (after `reinitDelay` if re-enabled).
2. It then sends a fresh LLDPDU every `msgTxInterval` seconds, or immediately when any advertised value changes (rate-limited by `txDelay`).
3. When a **new neighbor** is learned, the agent enters **fast transmit mode**, sending `txFastInit` frames at `msgFastTx` spacing, so the new neighbor learns about the local device quickly.
4. On administrative disable or shutdown, the agent sends a **shutdown LLDPDU** with TTL = 0, telling the neighbor to delete the entry immediately.

#### Reception Model

Every received LLDPDU carries a **Time To Live** value. The receiver stores the neighbor's data keyed by its MSAP and starts a timer. If a refresh does not arrive before the TTL expires, the entry **ages out**. If the neighbor's TLVs change, the entry is updated and a notification may be raised.

```mermaid
flowchart TD
    A["Frame received on port"] --> B{"EtherType 0x88CC and LLDP multicast destination?"}
    B -- No --> Z["Handle as ordinary traffic"]
    B -- Yes --> C{"adminStatus is rxOnly or txAndRx?"}
    C -- No --> D["Discard frame"]
    C -- Yes --> E{"First three TLVs are Chassis ID, Port ID, TTL?"}
    E -- No --> F["Discard and increment error counters"]
    E -- Yes --> G{"TTL equals 0?"}
    G -- Yes --> H["Delete neighbor entry and notify"]
    G -- No --> I{"Neighbor entry exists for this MSAP?"}
    I -- No --> J["Insert entry, start TTL timer, trigger fast transmit"]
    I -- Yes --> K["Refresh TTL timer and update changed TLVs"]
    J --> L["Raise remote-table-change notification"]
    K --> L
```

#### Administrative Status

Each port agent has one of four administrative states:

| adminStatus | Transmits | Receives |
| --- | --- | --- |
| `txAndRx` | Yes | Yes |
| `txOnly` | Yes | No |
| `rxOnly` | No | Yes |
| `disabled` | No | No |

A common hardening pattern is `rxOnly` or `disabled` on ports facing untrusted equipment, and `txAndRx` on infrastructure links.

### LLDPDU and TLV Structure

An LLDPDU is a sequence of TLVs. The first three must be **Chassis ID, Port ID, and TTL**, in that order. Any optional TLVs follow, and the sequence ends with an **End of LLDPDU** TLV.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="270" fill="#ffffff" />
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">LLDP Frame and TLV Layout (svg_diagram)</text>
<text x="20" y="44" fill="#111111" font-weight="bold">Ethernet frame</text>
<rect x="20" y="50" width="130" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="67" text-anchor="middle" fill="#111111">Dest MAC</text>
<text x="85" y="83" text-anchor="middle" fill="#111111" font-size="10">01-80-C2-00-00-0E</text>
<rect x="150" y="50" width="110" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="205" y="67" text-anchor="middle" fill="#111111">Source MAC</text>
<text x="205" y="83" text-anchor="middle" fill="#111111" font-size="10">6 bytes</text>
<rect x="260" y="50" width="110" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="315" y="67" text-anchor="middle" fill="#111111">EtherType</text>
<text x="315" y="83" text-anchor="middle" fill="#111111" font-size="10">0x88CC</text>
<rect x="370" y="50" width="270" height="40" fill="#e9d5ff" stroke="#6b21a8" />
<text x="505" y="67" text-anchor="middle" fill="#111111">LLDPDU</text>
<text x="505" y="83" text-anchor="middle" fill="#111111" font-size="10">46 to 1500 bytes (padded if shorter)</text>
<rect x="640" y="50" width="100" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="690" y="67" text-anchor="middle" fill="#111111">FCS</text>
<text x="690" y="83" text-anchor="middle" fill="#111111" font-size="10">4 bytes</text>
<line x1="370" y1="90" x2="20" y2="125" stroke="#6b21a8" stroke-dasharray="4 3" />
<line x1="640" y1="90" x2="740" y2="125" stroke="#6b21a8" stroke-dasharray="4 3" />
<text x="20" y="120" fill="#111111" font-weight="bold" dx="0">LLDPDU as a sequence of TLVs</text>
<rect x="20" y="128" width="130" height="40" fill="#dcfce7" stroke="#166534" />
<text x="85" y="145" text-anchor="middle" fill="#111111">Chassis ID</text>
<text x="85" y="161" text-anchor="middle" fill="#111111" font-size="10">Type 1 (mandatory)</text>
<rect x="150" y="128" width="130" height="40" fill="#dcfce7" stroke="#166534" />
<text x="215" y="145" text-anchor="middle" fill="#111111">Port ID</text>
<text x="215" y="161" text-anchor="middle" fill="#111111" font-size="10">Type 2 (mandatory)</text>
<rect x="280" y="128" width="100" height="40" fill="#dcfce7" stroke="#166534" />
<text x="330" y="145" text-anchor="middle" fill="#111111">TTL</text>
<text x="330" y="161" text-anchor="middle" fill="#111111" font-size="10">Type 3 (mandatory)</text>
<rect x="380" y="128" width="250" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="505" y="145" text-anchor="middle" fill="#111111">Optional TLVs</text>
<text x="505" y="161" text-anchor="middle" fill="#111111" font-size="10">Types 4 to 8, 127 (org-specific)</text>
<rect x="630" y="128" width="110" height="40" fill="#fee2e2" stroke="#991b1b" />
<text x="685" y="145" text-anchor="middle" fill="#111111">End of LLDPDU</text>
<text x="685" y="161" text-anchor="middle" fill="#111111" font-size="10">Type 0, Length 0</text>
<text x="20" y="200" fill="#111111" font-weight="bold">Single TLV encoding (2-byte header + value)</text>
<rect x="20" y="208" width="150" height="40" fill="#e0f2fe" stroke="#075985" />
<text x="95" y="225" text-anchor="middle" fill="#111111">TLV Type</text>
<text x="95" y="241" text-anchor="middle" fill="#111111" font-size="10">7 bits</text>
<rect x="170" y="208" width="190" height="40" fill="#e0f2fe" stroke="#075985" />
<text x="265" y="225" text-anchor="middle" fill="#111111">TLV Information String Length</text>
<text x="265" y="241" text-anchor="middle" fill="#111111" font-size="10">9 bits (0 to 511)</text>
<rect x="360" y="208" width="380" height="40" fill="#e0f2fe" stroke="#075985" />
<text x="550" y="225" text-anchor="middle" fill="#111111">TLV Information String (value)</text>
<text x="550" y="241" text-anchor="middle" fill="#111111" font-size="10">0 to 511 bytes</text>
</svg>

The 16-bit TLV header is encoded as:

$$header = (type \ll 9) \,|\, length$$

For example, a Chassis ID TLV with a 7-byte value has header $(1 \ll 9) \,|\, 7 = \texttt{0x0207}$.

### Mandatory TLVs

#### Chassis ID (Type 1)

Identifies the **device as a whole**. The first byte of the value is a **subtype** describing how the remaining bytes are encoded.

| Subtype | Meaning | Typical industrial use |
| --- | --- | --- |
| 1 | Chassis component (entPhysicalAlias) | Rare |
| 2 | Interface alias (ifAlias) | Rare |
| 3 | Port component | Rare |
| 4 | MAC address | Most managed switches and Linux hosts |
| 5 | Network address (address-family byte followed by the address) | Some IP-centric devices |
| 6 | Interface name (ifName) | Some devices |
| 7 | Locally assigned string | PROFINET devices (station name) |

#### Port ID (Type 2)

Identifies the **specific port** on the transmitting device.

| Subtype | Meaning |
| --- | --- |
| 1 | Interface alias (ifAlias) |
| 2 | Port component |
| 3 | MAC address |
| 4 | Network address |
| 5 | Interface name (ifName), such as `Gi1/0/3` |
| 6 | Agent circuit ID |
| 7 | Locally assigned string |

The Chassis ID plus Port ID pair forms the MSAP, which uniquely identifies the transmitting port. Different vendors choose different subtypes, so a topology tool must normalize them.

#### Time To Live (Type 3)

A 16-bit value giving the number of seconds the receiver should retain the information. The standard computes it as:

$$TTL = \min\left(65535,\; msgTxInterval \times msgTxHoldMultiplier + 1\right)$$

With the standard defaults ($30 \times 4 + 1$), TTL is 121 s. Many vendors use their own default (for example 120 s). A TTL of **0** is a shutdown advertisement that removes the neighbor entry immediately.

#### End of LLDPDU (Type 0)

A TLV with type 0 and length 0, encoded as `00 00`. It terminates the LLDPDU.

### Optional Basic TLVs

| Type | Name | Content |
| --- | --- | --- |
| 4 | Port Description | Free text for the port, such as `Ring-A` or `Uplink to Line 3` (0 to 255 bytes) |
| 5 | System Name | Administratively assigned hostname (0 to 255 bytes) |
| 6 | System Description | Vendor, model, OS or firmware string |
| 7 | System Capabilities | Two 16-bit bitmaps: supported capabilities and currently enabled capabilities |
| 8 | Management Address | Address used to reach the device's management plane, plus interface numbering information |

#### System Capabilities Bitmap

| Bit | Capability |
| --- | --- |
| 0 | Other |
| 1 | Repeater |
| 2 | Bridge |
| 3 | WLAN access point |
| 4 | Router |
| 5 | Telephone |
| 6 | DOCSIS cable device |
| 7 | Station only |
| 8 | C-VLAN component |
| 9 | S-VLAN component |
| 10 | TPMR component |

#### Management Address TLV Value Layout

| Field | Size | Notes |
| --- | --- | --- |
| Management address string length | 1 byte | Length of subtype plus address |
| Management address subtype | 1 byte | IANA address family (1 = IPv4, 2 = IPv6) |
| Management address | 1 to 31 bytes | For example `C0 A8 0A 02` for 192.168.10.2 |
| Interface numbering subtype | 1 byte | 1 = unknown, 2 = ifIndex, 3 = system port number |
| Interface number | 4 bytes | Interface the address belongs to |
| OID string length | 1 byte | Often 0 |
| OID | 0 to 128 bytes | Optional object identifier |

### Organizationally Specific TLVs (Type 127)

Type 127 is the extension mechanism. Its value begins with a **3-byte OUI** and a **1-byte subtype**, followed by 0 to 507 bytes of data. Industrial networks make use of several families.

#### IEEE 802.1 Extensions (OUI `00-80-C2`)

| Subtype | TLV |
| --- | --- |
| 1 | Port VLAN ID (PVID) |
| 2 | Port and Protocol VLAN ID |
| 3 | VLAN Name |
| 4 | Protocol Identity |
| 5 | VID Usage Digest |
| 6 | Management VID |
| 7 | Link Aggregation |

These let engineers detect **VLAN mismatches** between trunk or access ends, a common cause of silent connectivity faults on plant-floor networks.

#### IEEE 802.3 Extensions (OUI `00-12-0F`)

| Subtype | TLV |
| --- | --- |
| 1 | MAC/PHY Configuration/Status (autonegotiation state, speed and duplex capability, operational MAU type) |
| 2 | Power via MDI (PoE class and capability) |
| 4 | Maximum Frame Size |
| 5 | Energy-Efficient Ethernet |

The MAC/PHY TLV is valuable for catching **duplex or speed mismatches**, one end forced and the other autonegotiating, on legacy industrial links.

#### LLDP-MED (OUI `00-12-BB`, ANSI/TIA-1057)

| Subtype | TLV |
| --- | --- |
| 1 | LLDP-MED Capabilities |
| 2 | Network Policy (VLAN, priority, DSCP for an application type) |
| 3 | Location Identification |
| 4 | Extended Power via MDI |
| 5 to 11 | Inventory: hardware revision, firmware, software, serial number, manufacturer, model name, asset ID |

LLDP-MED is used on endpoints such as IP phones, IP cameras, and wireless access points in plants, mostly for **PoE power negotiation** and **automatic voice or video VLAN assignment**.

#### PROFINET (OUI `00-0E-CF`, PROFIBUS and PROFINET International)

| Subtype | TLV | Purpose |
| --- | --- | --- |
| 1 | LLDP_PNIO_DELAY | Port-level signal delay values, used for isochronous real-time (IRT) delay calculation |
| 2 | LLDP_PNIO_PORTSTATUS | Port real-time class status |
| 3 | LLDP_PNIO_ALIAS | Alias in the form `port-xyz.nameofstation` |
| 4 | LLDP_PNIO_MRPPORTSTATUS | Media Redundancy Protocol (MRP) port state |
| 5 | LLDP_PNIO_CHASSIS_MAC | Chassis MAC address |
| 6 | LLDP_PNIO_PTCPSTATUS | Precision Transparent Clock Protocol (PTCP) status |

Further subtypes exist in later PROFINET specification versions. In PROFINET devices, the Chassis ID is normally the **NameOfStation** (locally assigned subtype 7) and the Port ID is a string such as `port-001`. [Inference] Typical PROFINET devices send LLDP at a short interval (about 5 s) with a short TTL (about 20 s) so topology changes are detected quickly. The exact values are defined by the PROFINET specification and the device's conformance class, so verify them against the specific device.

### Timers and Parameters

| Parameter | Default (IEEE 802.1AB) | Meaning |
| --- | --- | --- |
| `msgTxInterval` | 30 s | Regular transmit period |
| `msgTxHoldMultiplier` | 4 | Multiplier used to derive TTL |
| `reinitDelay` | 2 s | Delay before re-initializing after being disabled |
| `txDelay` | 2 s (must not exceed $0.25 \times msgTxInterval$) | Minimum gap between event-driven transmissions |
| `notificationInterval` | 5 s | Minimum spacing between change notifications (traps) |
| `txFastInit` | 4 | Number of fast frames sent when a new neighbor appears |
| `msgFastTx` | 1 s | Fast-transmit period |

#### Worst-Case Staleness

If a neighbor disappears without a shutdown LLDPDU and without a PHY link-down event (for example, a failed device behind a transparent media converter), the stale entry persists for up to:

$$t_{stale,max} \approx TTL$$

This is why industrial profiles with fast topology reaction use shorter TTLs than the 121 s default.

#### Bandwidth Overhead

For a frame of $S$ bytes transmitted every $T$ seconds, the load is:

$$B = \frac{8 \times S}{T}$$

For the 81-byte frame in the walkthrough below (77 bytes plus 4 bytes FCS), at $T = 30$ s the load is $B = 648 / 30 = 21.6$ bps. At a 5 s interval it is about 130 bps. LLDP load is negligible on 100 Mbit/s and faster links.

```mermaid
stateDiagram-v2
    [*] --> TX_LOCAL_CHANGE: Agent enabled for transmit
    TX_LOCAL_CHANGE --> TX_IDLE: First LLDPDU sent
    TX_IDLE --> TX_PERIODIC: msgTxInterval elapsed
    TX_PERIODIC --> TX_IDLE: LLDPDU sent
    TX_IDLE --> TX_LOCAL_CHANGE: Local TLV value changed
    TX_IDLE --> TX_FAST: New neighbor learned
    TX_FAST --> TX_FAST: msgFastTx elapsed and frames remain
    TX_FAST --> TX_IDLE: txFastInit frames sent
    TX_IDLE --> TX_SHUTDOWN: adminStatus set to disabled or rxOnly
    TX_SHUTDOWN --> [*]: Shutdown LLDPDU with TTL 0 sent
```

### Frame Walkthrough

**Example**

The following LLDPDU payload (bytes after the EtherType) is advertised by a managed switch. The Ethernet header is: destination `01:80:c2:00:00:0e`, source `02:00:00:aa:bb:01`, EtherType `88cc`.

| Bytes (hex) | Meaning |
| --- | --- |
| `02 07` `04` `02 00 00 aa bb 01` | Chassis ID TLV, length 7, subtype 4 (MAC), `02:00:00:aa:bb:01` |
| `04 06` `05` `50 6f 72 74 31` | Port ID TLV, length 6, subtype 5 (interface name), `Port1` |
| `06 02` `00 78` | TTL TLV, length 2, value 120 seconds |
| `08 06` `52 69 6e 67 2d 41` | Port Description TLV, `Ring-A` |
| `0a 0a` `53 57 2d 43 45 4c 4c 2d 30 31` | System Name TLV, `SW-CELL-01` |
| `0e 04` `00 04` `00 04` | System Capabilities TLV: Bridge supported, Bridge enabled |
| `10 0c` `05` `01` `c0 a8 0a 02` `02` `00 00 00 01` `00` | Management Address TLV: IPv4 192.168.10.2, interface subtype ifIndex, ifIndex 1, no OID |
| `00 00` | End of LLDPDU |

The LLDPDU is 63 bytes. With the 14-byte Ethernet header, the frame is 77 bytes (excluding FCS), above the 60-byte minimum, so no padding is needed.

### The Neighbor Database and Management Interfaces

#### LLDP MIB (SNMP)

The standard MIB is rooted at `1.0.8802.1.1.2` (`lldpMIB`):

| Group | OID suffix | Content |
| --- | --- | --- |
| `lldpConfiguration` | `.1.1` | Timers: `lldpMessageTxInterval`, `lldpMessageTxHoldMultiplier`, `lldpReinitDelay`, `lldpTxDelay`, `lldpNotificationInterval` |
| `lldpStatistics` | `.1.2` | Per-port frame, TLV, and ageout counters |
| `lldpLocalSystemData` | `.1.3` | Local chassis ID, system name, and port table |
| `lldpRemoteSystemsData` | `.1.4` | **Remote (neighbor) table**, `lldpRemTable` at `1.0.8802.1.1.2.1.4.1` |

The remote table is indexed by `lldpRemTimeMark`, `lldpRemLocalPortNum`, and `lldpRemIndex`. Several rows with the same local port number indicate **multiple neighbors on one port**, which signals a hub, a transparent forwarder, or a shared segment. Extension MIBs (`LLDP-EXT-DOT1-MIB`, `LLDP-EXT-DOT3-MIB`, `LLDP-EXT-MED-MIB`) expose the organizationally specific TLVs.

Useful statistics counters include `lldpStatsTxPortFramesTotal`, `lldpStatsRxPortFramesTotal`, `lldpStatsRxPortFramesDiscardedTotal`, `lldpStatsRxPortFramesErrors`, `lldpStatsRxPortTLVsDiscardedTotal`, `lldpStatsRxPortTLVsUnrecognizedTotal`, and `lldpStatsRxPortAgeoutsTotal`.

The `lldpRemTablesChange` notification fires when the neighbor table changes, rate-limited by `lldpNotificationInterval`.

#### Other Interfaces

- **NETCONF/RESTCONF with YANG**: the `ieee802-dot1ab-lldp` module (IEEE 802.1AB-2016) is used by TSN configuration tooling for topology discovery.
- **PROFINET**: the IO controller obtains neighbor information through the device's Port submodule data and diagnosis records.
- **EtherNet/IP**: ODVA specifies CIP objects for LLDP management and the LLDP data table (class codes `0x109` and `0x10A`). Verify them against the current ODVA CIP Networks Library, as support depends on the device.
- **CLI/Web**: vendor-specific.

### Configuration Examples

**Example** (Cisco IOS or IOS-XE style industrial switch)



```
! Enable LLDP globally
lldp run

! Optional timer tuning
lldp timer 30
lldp holdtime 120
lldp reinit 2

! Per-interface control
interface GigabitEthernet1/0/1
 description Uplink to Distribution
 lldp transmit
 lldp receive

interface GigabitEthernet1/0/10
 description Operator HMI
 no lldp transmit
 lldp receive

! Verification
show lldp
show lldp neighbors
show lldp neighbors detail
show lldp interface GigabitEthernet1/0/1
show lldp traffic
```

**Example** (Linux host with `lldpd`)



```
sudo apt install lldpd
sudo systemctl enable --now lldpd

# View neighbors
lldpcli show neighbors
lldpcli show neighbors details
lldpcli -f json show neighbors

# Tune timers
lldpcli configure lldp tx-interval 30
lldpcli configure lldp tx-hold 4

# Statistics
lldpcli show statistics
```

**Example** (Linux host with `lldpad` / `lldptool`)



```
lldptool -L -i eth0 adminStatus=rxtx
lldptool -t -n -i eth0
lldptool -T -i eth0 -V sysName enableTx=yes
```

**Key Points**

- Some NICs have an embedded firmware LLDP agent (for example certain Intel Ethernet 700 series adapters) that consumes LLDP frames before the host OS sees them. On Linux with such drivers a private flag (for example `ethtool --set-priv-flags eth0 disable-fw-lldp on`) can hand LLDP back to the host. Availability is driver- and version-dependent.
- Linux bridges and some virtualization stacks may drop or forward link-local frames depending on configuration (for example the bridge `group_fwd_mask` setting).
- Switch-side vendor defaults differ: some industrial switches enable LLDP by default on all ports, others require explicit activation.

### Capturing and Analyzing LLDP



```
# tcpdump
sudo tcpdump -i eth0 -nn -v ether proto 0x88cc

# Wireshark display filters
lldp
eth.dst == 01:80:c2:00:00:0e
```

Checks to perform on a capture:

1. Destination MAC is one of the three LLDP addresses.
2. The first three TLVs are Chassis ID, Port ID, and TTL, in that order.
3. The End of LLDPDU TLV is present.
4. The interval between frames from one port is close to the neighbor's configured `msgTxInterval`.
5. A TTL of 0 appears in a frame sent just before a port is shut down.

### Parsing LLDP in Python

The following program decodes the frame from the walkthrough. It uses only the standard library.

**Example**

```python
import struct

TLV_END, TLV_CHASSIS, TLV_PORT, TLV_TTL = 0, 1, 2, 3
TLV_PORT_DESC, TLV_SYS_NAME, TLV_SYS_DESC = 4, 5, 6
TLV_SYS_CAP, TLV_MGMT, TLV_ORG = 7, 8, 127

CAP_NAMES = ["Other", "Repeater", "Bridge", "WLAN AP",
             "Router", "Telephone", "DOCSIS", "Station Only"]


def parse_lldpdu(payload: bytes):
    """Return a list of (type, value) tuples; stop at End of LLDPDU."""
    tlvs, offset = [], 0
    while offset + 2 <= len(payload):
        (header,) = struct.unpack_from("!H", payload, offset)
        tlv_type, length = header >> 9, header & 0x1FF
        offset += 2
        value = payload[offset:offset + length]
        if len(value) != length:
            raise ValueError("Truncated TLV")
        offset += length
        tlvs.append((tlv_type, value))
        if tlv_type == TLV_END:
            return tlvs
    raise ValueError("Missing End of LLDPDU TLV")


def validate(tlvs):
    order = [t for t, _ in tlvs[:3]]
    if order != [TLV_CHASSIS, TLV_PORT, TLV_TTL]:
        raise ValueError("First three TLVs must be Chassis ID, Port ID, TTL")


def decode_id(value: bytes) -> str:
    subtype, data = value[0], value[1:]
    if subtype in (3, 4) and len(data) == 6 or subtype == 4 and len(data) == 6:
        return ":".join(f"{b:02x}" for b in data)
    return data.decode("utf-8", errors="replace")


def caps(mask: int):
    return [n for i, n in enumerate(CAP_NAMES) if mask & (1 << i)]


def describe(lldpdu: bytes):
    tlvs = parse_lldpdu(lldpdu)
    validate(tlvs)
    for tlv_type, v in tlvs:
        if tlv_type == TLV_CHASSIS:
            print(f"Chassis ID   : {decode_id(v)} (subtype {v[0]})")
        elif tlv_type == TLV_PORT:
            print(f"Port ID      : {decode_id(v)} (subtype {v[0]})")
        elif tlv_type == TLV_TTL:
            print(f"TTL          : {struct.unpack('!H', v)[0]} s")
        elif tlv_type == TLV_PORT_DESC:
            print(f"Port Desc    : {v.decode()}")
        elif tlv_type == TLV_SYS_NAME:
            print(f"System Name  : {v.decode()}")
        elif tlv_type == TLV_SYS_CAP:
            supported, enabled = struct.unpack("!HH", v)
            print(f"Capabilities : {caps(supported)} enabled: {caps(enabled)}")
        elif tlv_type == TLV_MGMT:
            addr_len, addr_subtype = v[0], v[1]
            addr = v[2:1 + addr_len]
            if addr_subtype == 1:
                print(f"Mgmt Address : {'.'.join(str(b) for b in addr)}")


lldpdu = bytes.fromhex(
    "0207" "04" "020000aabb01"            # Chassis ID, MAC
    "0406" "05" "506f727431"              # Port ID, interface name "Port1"
    "0602" "0078"                         # TTL = 120
    "0806" "52696e672d41"                 # Port Description "Ring-A"
    "0a0a" "53572d43454c4c2d3031"         # System Name "SW-CELL-01"
    "0e04" "0004" "0004"                  # Capabilities: Bridge
    "100c" "0501c0a80a02" "02" "00000001" "00"   # Management Address
    "0000"                                # End of LLDPDU
)
describe(lldpdu)
```

**Output**



```
Chassis ID   : 02:00:00:aa:bb:01 (subtype 4)
Port ID      : Port1 (subtype 5)
TTL          : 120 s
Port Desc    : Ring-A
System Name  : SW-CELL-01
Capabilities : ['Bridge'] enabled: ['Bridge']
Mgmt Address : 192.168.10.2
```

#### Capturing Live LLDP Frames on Linux

```python
import socket

s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(0x88CC))
s.bind(("eth0", 0))
frame, _ = s.recvfrom(2048)
dst, src = frame[0:6], frame[6:12]
describe(frame[14:])      # requires root; NIC may need multicast or promiscuous mode
```

Delivery of group-addressed frames to a raw socket depends on NIC filtering and driver behavior and can vary.

#### Building and Verifying a Topology

```python
def build_links(records):
    """records: iterable of (local_chassis, local_port, remote_chassis, remote_port)."""
    return {tuple(sorted([(lc, lp), (rc, rp)])) for lc, lp, rc, rp in records}


def verify(records):
    seen = {(lc, lp): (rc, rp) for lc, lp, rc, rp in records}
    for (lc, lp), (rc, rp) in seen.items():
        back = seen.get((rc, rp))
        if back is None:
            print(f"WARN : {rc}/{rp} reports no reverse entry for {lc}/{lp}")
        elif back != (lc, lp):
            print(f"ERROR: {lc}/{lp} sees {rc}/{rp}, but that port sees {back}")
```

The verification step identifies **one-way links, transparent intermediate devices, and stale tables**: in a healthy network every link appears twice, once from each end.

```mermaid
flowchart LR
    PLC["PLC<br/>plc-01"]
    SWA["Cell Switch<br/>SW-CELL-01"]
    SWB["Cell Switch<br/>SW-CELL-02"]
    IO1["Remote I/O<br/>io-rack-1"]
    DRV["Drive<br/>drive-3"]
    PLC ---|"eth1 to Gi1/1"| SWA
    SWA ---|"Gi1/24 to Gi1/24"| SWB
    SWA ---|"Gi1/2 to port-001"| IO1
    SWB ---|"Gi1/3 to port-001"| DRV
```

### Industrial Use Cases

#### PROFINET Neighborhood Detection

PROFINET devices transmit LLDP on every port. An IO controller reads the peer chassis and peer port information from each device. This enables:

- **Topology engineering and checking**: the engineered peer of each port is compared with the actual peer, and a mismatch raises a diagnosis alarm.
- **Device replacement without removable media or engineering tools**: when a defective device is replaced by a factory-default one, the controller identifies the new device by the neighbor pair and assigns the correct NameOfStation using the Discovery and Configuration Protocol (DCP), the PROFINET L2 device-discovery and naming protocol.
- **Delay measurement data for IRT**: the delay TLV conveys the signal propagation delays of the port.
- **Ring awareness**: the MRP port status TLV shows redundancy-port states.

PROFINET requires that LLDP is not blocked on ring links. It is generally exchanged on ports that are blocked by a ring-redundancy protocol, because the agent transmits directly on the port instead of using the bridge relay (confirm per device).

#### EtherNet/IP

Managed switches (and devices exposing the CIP LLDP objects) provide neighbor information to the engineering workstation or network-management system, helping to place devices within a Device Level Ring (DLR) or star topology. Support level varies by vendor.

#### Time-Sensitive Networking (TSN)

Centralized TSN configuration (a Centralized Network Configuration entity) needs an accurate **physical topology** for stream reservation and scheduling. LLDP, together with the standard YANG module, provides the neighbor discovery input.

#### Passive OT Asset Discovery and Documentation

Because LLDP frames are sent periodically and unsolicited, passive monitoring tools can map devices and their connectivity **without active scanning**. This is valuable in networks with fragile legacy PLCs where active scanning could cause disturbance.

#### PoE Endpoints in Plants

IP cameras, wireless access points, and barcode readers use LLDP-MED and the 802.3 Power via MDI TLVs to negotiate power class and receive the correct VLAN and QoS policy.

### Comparison with Other Discovery Protocols

| Property | LLDP | Cisco Discovery Protocol (CDP) | PROFINET DCP |
| --- | --- | --- | --- |
| Standard | IEEE 802.1AB (open) | Cisco proprietary | PROFINET specification (IEC 61158 / IEC 61784) |
| Purpose | Neighbor discovery | Neighbor discovery | Device identification, naming, IP assignment |
| Destination MAC | `01-80-C2-00-00-0E` (and two others) | `01-00-0C-CC-CC-CC` | `01-0E-CF-00-00-00` (Identify multicast) |
| Encapsulation | Ethernet II, EtherType `0x88CC` | LLC/SNAP | EtherType `0x8892` |
| Scope | Single link | Single link | Whole L2 domain (device search) |
| Default interval | 30 s | 60 s | On demand |
| Extensibility | Org-specific TLVs | Vendor TLVs | DCP blocks |

DCP finds devices anywhere in the broadcast domain, while LLDP tells you **which port connects to which device**. They complement each other.

### Security Considerations

- **Information disclosure**: System Description, Management Address, and inventory TLVs reveal vendor, model, firmware, and management IPs, which helps reconnaissance. Disable or restrict transmission on ports facing untrusted or external equipment.
- **Spoofing**: LLDP has no authentication, so any host can forge neighbor entries. Do not use LLDP data as the sole basis for access control.
- **Table exhaustion**: a malicious or faulty device sending many distinct MSAPs can fill neighbor tables on implementations with limited capacity. Behavior varies by implementation.
- **Malformed frames**: past LLDP parser flaws in various products have led to denial of service; keep device firmware current.
- **Hardening pattern**: `txAndRx` on infrastructure links, `rxOnly` or `disabled` on edge ports where it is not operationally required. Note that some industrial protocols, such as PROFINET topology services, need LLDP transmission on the device ports.

### Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| No neighbors on a port | LLDP disabled globally or per port; `adminStatus` is `txOnly` or `disabled`; neighbor does not support LLDP; NIC firmware consuming frames | Check configuration and counters; capture with `ether proto 0x88cc` |
| Neighbor is two hops away | Unmanaged switch or media converter forwarding LLDP | Replace with a managed or compliant device, or accept limitation |
| Multiple neighbors on one port | Hub, repeater, or transparent forwarder in between | Inspect `lldpRemIndex` rows; locate the shared segment |
| Neighbor flaps in and out | TTL shorter than the real transmit interval; intermittent link; neighbor rebooting | Compare TTL with interval; check cable and PHY errors |
| Stale neighbor persists after device removal | Link did not go down (a switch or converter in between); TTL still counting | Wait for TTL; shorten `msgTxHoldMultiplier` or interval |
| Topology tool shows duplicate devices | Chassis ID subtype inconsistency (MAC vs name) | Normalize identifiers and merge by system name or MAC |
| PROFINET topology alarms | Wrong cabling versus engineered peers; port swap | Compare engineered and actual peer chassis and port |
| VLAN mismatch discovered | PVID differs across the link | Compare the 802.1 PVID TLV on both ends |
| Duplex or speed mismatch | One side forced, other side autonegotiating | Compare the 802.3 MAC/PHY TLV on both ends |

Statistics counters (`RxPortFramesDiscardedTotal`, `RxPortFramesErrors`, `TLVsDiscardedTotal`) help distinguish "no frames arriving" from "frames arriving but rejected".

### Best Practices

- Enable LLDP on all infrastructure ports and populate **System Name** and **Port Description** with meaningful values (for example `Line3-Press2/Uplink`).
- Use the **same Chassis ID and Port ID subtypes** across the plant where configurable, so topology tools do not need heavy normalization.
- Keep **Management Address** set to a reachable, stable address.
- Use shorter TTL/interval profiles where fast topology reaction matters, and the standard defaults elsewhere.
- Periodically **cross-validate** both ends of every link with an automated reverse-entry check.
- Disable or limit LLDP transmission on ports facing the enterprise or external networks.
- Include LLDP neighbor tables in **configuration backups and commissioning documentation**.
- Test devices behind unmanaged switches and converters during commissioning, because LLDP visibility through them is device-dependent.

**Conclusion**

LLDP provides a standardized, vendor-neutral way for every port to announce who it is and who it is connected to. In industrial networks, this simple mechanism underpins automatic topology documentation, PROFINET neighborhood checking and device replacement, PoE negotiation, passive asset discovery, and TSN topology inputs. Correct use requires understanding its TLV structure, timers, link-local scope, and the security implications of unauthenticated advertisements.

**Related Topics**

- IEEE 802.1AB-2016 YANG data model and NETCONF-based topology retrieval
- LLDP-MED network policy and PoE power negotiation
- PROFINET DCP, topology engineering, and IO device replacement
- Media Redundancy Protocol (MRP) and Device Level Ring (DLR) behavior with LLDP
- SNMP LLDP-MIB polling and trap handling
- Spanning tree port states and their interaction with link-local protocols
- Passive OT network monitoring and asset inventory
- TSN centralized network configuration and topology discovery
- Port security, 802.1X, and hardening of discovery protocols
- Wireshark analysis of Layer 2 control protocols