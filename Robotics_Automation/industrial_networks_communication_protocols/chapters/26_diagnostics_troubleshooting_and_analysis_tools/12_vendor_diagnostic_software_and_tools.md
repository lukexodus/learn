## Vendor Diagnostic Software and Tools


### Overview

Vendor diagnostic software and tools are the engineering suites, configuration utilities, network managers, embedded device pages, and hardware analyzers that manufacturers of industrial automation and networking equipment supply for inspecting their own products. They expose information that generic network tools cannot see. Examples are controller diagnostic buffers, module and channel error flags, connection status inside a proprietary session, EtherCAT slave state registers, and optical power readings from a managed switch.

A generic protocol analyzer shows what crossed the wire. A vendor tool shows what the device concluded about it, such as "module removed," "keying mismatch," "watchdog expired," or "sync manager error." Effective troubleshooting needs both views.

This reference covers:

- The categories of vendor tools and the vendor-neutral tools that complement them.
- The main vendor ecosystems and what each exposes.
- Device description files and version compatibility.
- Discovery, SNMP monitoring, and analyzer techniques with working examples.
- Diagnostic code references and a layered troubleshooting method.
- Worked scenarios, operational safety, and security.

Product names, menu paths, and firmware behavior change between releases. Treat tool names here as representative, not exhaustive, and confirm details in current vendor documentation.

### Vendor Tools Versus Generic Tools

| Aspect | Vendor tool | Generic tool |
| --- | --- | --- |
| Visibility | Internal device state, buffers, parameters, proprietary objects | Frames on the wire only |
| Protocol coverage | Deep for the vendor's own stack | Broad, but shallow for proprietary extensions |
| Impact | May be active (reads, writes, discovery) | Usually passive (capture) |
| Access needs | Credentials, licenses, matching software versions | Mirror port or tap |
| Cost model | Often bundled with engineering licenses | Often free (Wireshark) or hardware-priced |
| Failure mode | Incompatible versions, protection levels block access | Capture loss, missed events, no device context |

**Key Points**

- Use vendor tools to learn *why a device believes something is wrong*.
- Use packet capture to learn *what actually happened on the wire*.
- When the two disagree, suspect timestamps, capture placement, device firmware faults, or a stale diagnostic view.

### Tool Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 400" width="740" height="400" font-family="sans-serif" font-size="13" fill="currentColor">
<text x="370" y="24" text-anchor="middle" font-weight="bold">Vendor Diagnostic Tool Landscape (svg_diagram)</text>
<rect x="40" y="44" width="600" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="68" text-anchor="middle" font-weight="bold">1. Engineering and Configuration Suites</text>
<text x="340" y="88" text-anchor="middle">Online diagnostics, diagnostic buffers, trace, topology views</text>
<rect x="40" y="112" width="600" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="136" text-anchor="middle" font-weight="bold">2. Network Management Systems</text>
<text x="340" y="156" text-anchor="middle">SNMP polling, topology maps, alarms, switch and ring state</text>
<rect x="40" y="180" width="600" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="204" text-anchor="middle" font-weight="bold">3. Protocol and Bus Analyzers</text>
<text x="340" y="224" text-anchor="middle">Taps, hardware-timestamped capture, vendor dissectors, bus testers</text>
<rect x="40" y="248" width="600" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="272" text-anchor="middle" font-weight="bold">4. Physical Layer Testers</text>
<text x="340" y="292" text-anchor="middle">Cable certifiers, optical meters, signal quality and termination tests</text>
<rect x="40" y="316" width="600" height="56" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="340" y="340" text-anchor="middle" font-weight="bold">5. Embedded Device Diagnostics</text>
<text x="340" y="360" text-anchor="middle">LEDs, web servers, SNMP agents, syslog, SFP digital diagnostics</text>
<line x1="690" y1="50" x2="690" y2="366" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="712" y="210" text-anchor="middle" transform="rotate(90 712 210)">closer to the device and wire</text>
</svg>

### Vendor Ecosystem Survey

The table lists representative tools by vendor family. It is a starting map, not a product catalog.

| Vendor family | Engineering and online diagnostics | Network and discovery utilities | Notable embedded diagnostics |
| --- | --- | --- | --- |
| Siemens | TIA Portal (Online & Diagnostics), STEP 7 Classic | PRONETA, SINEC PNI, SIMATIC Automation Tool, SINEC NMS | CPU web server, diagnostic buffer, display |
| Rockwell Automation | Studio 5000 Logix Designer, FactoryTalk Linx, RSLinx Classic, FactoryTalk Diagnostics | BOOTP/DHCP utility, FactoryTalk Network Manager | Module diagnostic web pages, Stratix switch Device Manager |
| Beckhoff | TwinCAT 3 (XAE), TwinCAT Scope | ADS router discovery | EtherCAT slave registers, CoE objects |
| Schneider Electric | EcoStruxure Control Expert, Machine Expert, Automation Device Maintenance | Device discovery utilities | Modicon web diagnostics |
| Mitsubishi Electric | GX Works3, MELSOFT Navigator | Network diagnostics within the engineering tool | Module LED and error code history |
| Omron | Sysmac Studio, CX-Integrator, Network Configurator | Device discovery within suite | EtherCAT and EtherNet/IP status in controller |
| Phoenix Contact | PLCnext Engineer | IP assignment utilities | Device web based management |
| Moxa | MXconfig, MXview | Device Search Utility | Switch web and CLI diagnostics |
| Hirschmann (Belden) | Industrial HiVision | HiDiscovery | Switch diagnostics, ring status |
| Cisco | Industrial Network Director, Cyber Vision | Network discovery | Switch CLI, DOM data |
| Field device vendors | FieldCare, FieldMate, AMS Device Manager, PACTware | HART and fieldbus modems | Device status bytes, device alarms |
| Bus analyzer vendors | Procentec ProfiTrace, Indu-Sol inspektor products, Hilscher netANALYZER, Softing bus testers | Taps and test cables | Statistics and signal quality |

### Siemens Diagnostics

#### Online and Diagnostics in TIA Portal

When the engineering station goes online with a controller, the Online & diagnostics area exposes:

- **Diagnostic buffer:** a time-ordered ring buffer of events (mode changes, module faults, connection losses, program errors). Capacity varies by CPU. Export it before power cycling or clearing, because the evidence may be lost.
- **Module and device status:** per-module and per-channel fault flags.
- **PROFINET interface statistics and topology:** port states, neighbor information, and counters.
- **Cycle time and memory:** useful when a communication fault is caused by CPU overload, not by the network.
- **Watch tables and trace:** live variable observation and high-resolution recording for correlating network symptoms with logic.

#### Accessible Devices and Discovery

TIA Portal can list "accessible devices" on a network interface. Under the hood this relies on **PROFINET DCP** (Discovery and Configuration Protocol), a Layer 2 protocol using EtherType `0x8892` that identifies stations and reads or sets their names and IP settings. A DCP Identify request is sent to the multicast MAC `01:0E:CF:00:00:00`, and responses return the station name, device role, vendor and device IDs, and IP parameters.

Because DCP is Layer 2, discovery works only within a broadcast domain. A device that is invisible to DCP discovery may be on another VLAN, behind a router, or disconnected.

#### PROFINET Name and Topology Diagnostics

Frequent PROFINET root causes that vendor tools expose quickly:

- The configured **station name** does not match the name stored in the device.
- The device's IP address was lost or was never assigned.
- The topology view (built from **LLDP**, the Link Layer Discovery Protocol that announces a port's neighbor information) shows a neighbor that differs from the engineered topology.
- A device was replaced and a DCP "reset to factory" or name assignment is still required.

PROFINET uses LLDP (EtherType `0x88CC`, multicast `01:80:C2:00:00:0E`) with organization-specific TLVs carrying the PROFINET OUI `00:0E:CF`.

#### PROFINET Timing Terms

A PROFINET **Application Relationship (AR)** is the logical connection between controller and device. Within it, cyclic data flows over **Communication Relationships (CRs)**. The update time is derived as

$$T_{update} = SCF \times 31.25\ \mu s \times RR$$

where $SCF$ is the send clock factor and $RR$ is the reduction ratio. The device declares a station failure when no valid frame arrives within

$$T_{wd} = DHF \times T_{update}$$

with $DHF$ the data hold factor. For example, $SCF = 32$ gives a 1 ms send clock. With $RR = 8$, $T_{update} = 8\ \text{ms}$, and $DHF = 3$ gives $T_{wd} = 24\ \text{ms}$. A fault buffer entry for station failure after about 24 ms of silence is therefore consistent with that configuration.

**Key Points**

- Read and export the diagnostic buffer first. It often names the exact module, slot, and event.
- Compare the engineered topology with the LLDP-derived topology to spot swapped cables.
- Compute the watchdog interval from the configuration before blaming the network for a single dropped frame.

### Rockwell Automation Diagnostics

#### Controller and Module Views

In Studio 5000 Logix Designer, the Module Properties dialog has Connection and Module Info tabs that report the connection status, the requested packet interval (RPI), and any fault code or keying information. The controller properties include a Faults tab with major and minor fault records. FactoryTalk Linx (and legacy RSLinx Classic) browse the network and show the devices that respond.

#### EtherNet/IP Fundamentals Needed for Diagnosis

**EtherNet/IP** carries the **Common Industrial Protocol (CIP)** over standard Ethernet. Explicit (request/response) messaging and device discovery use TCP and UDP port 44818. Implicit (cyclic I/O) messaging uses UDP port 2222, often via multicast. Every device implements the **Identity object** (class `0x01`) with attributes such as vendor ID, device type, product code, revision, status, serial number, and product name. This is the data behind electronic keying checks.

#### Connection Timeouts

A CIP connection times out when no packet arrives within

$$T_{timeout} = RPI \times M$$

where $M$ is a multiplier derived from the connection timeout multiplier code (codes 0 through 7 correspond to multipliers of 4, 8, 16, 32, 64, 128, 256, and 512). Default multiplier choices vary by product and tool.

Per-connection bandwidth is approximately

$$B = \frac{8 \times S_{wire}}{RPI}$$

where $S_{wire}$ is the on-wire frame size in bytes and $RPI$ is in seconds. As an estimate, a connection with about 110 bytes on the wire per packet (32 bytes of data plus headers, preamble, and interframe gap) at a 10 ms RPI uses

$$B = \frac{8 \times 110}{0.010} = 88{,}000\ \text{bit/s}$$

in each direction. [Inference] 200 such connections would use about 17.6 Mbit/s per direction, which is modest on a 100 Mbit/s uplink but can overwhelm a switch that floods multicast to every port when IGMP snooping is not enabled.

#### Embedded Web Pages

Many Rockwell communication modules and Stratix switches host diagnostic web pages (HTTP port 80 by default; HTTPS where supported). They show Ethernet statistics, TCP/IP configuration, CIP connection counts, and port counters. They are available without any engineering software, which makes them useful when a laptop with a licensed suite is not on hand.

### Beckhoff TwinCAT and EtherCAT Diagnostics

**EtherCAT** is a fieldbus in which one frame (EtherType `0x88A4`) passes through every slave, each of which reads and writes its data on the fly. A slave progresses through the states Init, Pre-Operational, Safe-Operational, and Operational. TwinCAT's System Manager shows the state of each slave and provides online views of:

- **AL Status** (register `0x0130`) and **AL Status Code** (register `0x0134`), which report the current state and the reason for a refused or failed state change.
- **Error counters** such as the invalid frame and RX error counters (starting at `0x0300`) and the lost link counter (`0x0310`), per port.
- **Distributed Clocks (DC)** diagnostics, including the system time difference register `0x092C`, which should converge toward zero when synchronization is healthy.
- **CoE Online** (CANopen over EtherCAT) object dictionary access for reading device-specific diagnostic objects.

#### Working Counter

Each EtherCAT datagram carries a **working counter (WKC)** that slaves increment when they successfully process it. For a logical read/write datagram, a slave that both reads and writes typically adds 3. The master compares the returned WKC against the expected value.

$$WKC_{exp} = \sum_{i=1}^{N} w_i$$

where $w_i$ is the increment contributed by slave $i$ for that datagram type. A persistently low WKC indicates a slave that did not process the datagram. Exact increment rules depend on the command type, so confirm them against the EtherCAT specification and your master documentation.

#### ADS

TwinCAT uses **ADS** (Automation Device Specification) for tool and inter-process communication. ADS over TCP uses port 48898 by default, with UDP port 48899 used for route discovery, and secured ADS commonly uses TLS on 8016 [verify per TwinCAT version]. Diagnosis from a remote engineering station requires an ADS route on both ends, and a missing or stale route is a common reason a target cannot be reached.

### Other Vendor Ecosystems

Key diagnostic idioms from other families:

- **Schneider Electric:** Control Expert and Machine Expert show device and bus diagnostics. Modicon controllers host web diagnostic pages for communication status.
- **Mitsubishi Electric:** GX Works3 includes network diagnostics views for CC-Link IE and Ethernet modules, with module error code history.
- **Omron:** Sysmac Studio shows EtherCAT and EtherNet/IP status and logs events in the controller's event log. Network Configurator supports EtherNet/IP tag and connection setup and monitoring.
- **Field device vendors:** FDT/DTM-based hosts such as PACTware and FieldCare, and asset managers such as AMS Device Manager, read device status bytes and extended diagnostics from HART, PROFIBUS PA, and FOUNDATION Fieldbus devices.

### Device Description Files and Compatibility

Vendor tools depend on description files that tell them how to interpret each device. A missing or mismatched file causes vague errors such as unknown device, missing modules, or keying failures.

| Technology | Description file | Purpose |
| --- | --- | --- |
| PROFINET | GSDML | Device capabilities, modules, submodules, parameters |
| PROFIBUS | GSD | Slave parameters and I/O configuration |
| EtherNet/IP and DeviceNet | EDS | Identity, connection parameters, assemblies |
| EtherCAT | ESI (XML) | PDO mappings, DC and mailbox settings |
| IO-Link | IODD | Process data, parameters, event definitions |
| FDT/DTM and FDI | DTM or FDI package | Device-specific configuration and diagnostics UI |
| OPC UA | Information model (NodeSet) | Semantic meaning of nodes |

Compatibility practices:

- Match engineering software version, controller firmware, and device firmware against the vendor's compatibility matrix.
- Archive the exact tool installers, description files, and license information for each plant. Old projects often need old tool versions.
- Keep a documented offline installation path for isolated networks.
- Record the firmware version of each module in the diagnostic snapshot, since behavior changes between firmware releases.

### Embedded Device Diagnostics

#### LEDs

Most devices show link, activity, run, error, and bus status LEDs. Their meaning is vendor-specific, so always consult the device manual. A common pattern is a steady link LED with a blinking error LED indicating a configuration or connection fault, but the exact pattern differs by vendor.

#### Embedded Web Servers

Many controllers, communication modules, and switches host HTTP or HTTPS pages for read-only status. Enable them deliberately and protect them with credentials and network segmentation, because they widen the device's attack surface.

#### SNMP

SNMP agents expose standard and vendor-specific MIBs. Standard IF-MIB (RFC 2863) objects relevant to network health include:

| Object | OID | Meaning |
| --- | --- | --- |
| `ifOperStatus` | `1.3.6.1.2.1.2.2.1.8` | Operational state of the interface |
| `ifInDiscards` | `1.3.6.1.2.1.2.2.1.13` | Inbound packets dropped without errors |
| `ifInErrors` | `1.3.6.1.2.1.2.2.1.14` | Inbound packets with errors |
| `ifOutErrors` | `1.3.6.1.2.1.2.2.1.20` | Outbound packets that could not be sent |

The LLDP-MIB exposes neighbor information. Prefer SNMPv3 with authentication and encryption over v1 or v2c community strings.

#### Optical Digital Diagnostics

Many SFP transceivers support digital optical monitoring (DOM or DDM) reporting temperature, supply voltage, transmit power, and receive power. Switch CLI and web pages usually display it. The optical link margin is

$$M = P_{tx} - L_{total} - P_{rx,min}, \qquad L_{total} = \alpha \cdot d + N_c \cdot \alpha_c + N_s \cdot \alpha_s$$

where $\alpha$ is fiber attenuation per km, $d$ is length, $N_c$ and $\alpha_c$ are connector count and loss, and $N_s$ and $\alpha_s$ are splice count and loss.

**Example**

Assume $P_{tx} = -19\ \text{dBm}$, receiver sensitivity $P_{rx,min} = -31\ \text{dBm}$, a 2 km link at 1.0 dB/km, and four connectors at 0.5 dB each.

- $L_{total} = 2 + 2 = 4\ \text{dB}$
- Expected receive power: $-19 - 4 = -23\ \text{dBm}$
- Design margin: $M = -19 - 4 + 31 = 8\ \text{dB}$

If the switch reports a receive power of $-27\ \text{dBm}$, the link still works with 4 dB of margin, but it has about 4 dB of unexplained loss. A dirty or damaged connector is a typical cause. The link is likely to fail intermittently as conditions change. Values here are illustrative.

### Network Infrastructure Tools

Managed industrial switches provide the most useful evidence for link-level problems:

- Per-port error and discard counters, link up/down history, speed and duplex negotiation results.
- LLDP neighbor tables and spanning tree or ring state (for example RSTP, MRP, HSR, or PRP, depending on the design).
- Storm control, MAC table, VLAN, and multicast group (IGMP snooping) tables.
- Event logs and syslog output.

**Example** (generic CLI shape, command names vary by vendor)

```text
show interfaces status
show interfaces counters errors
show lldp neighbors
show spanning-tree
show ip igmp snooping groups
show logging
```

#### Counter Delta Script

Counters are cumulative, so the useful signal is the change over an interval. This script polls inbound errors over SNMPv3 twice and prints only interfaces that incremented.

```bash
#!/usr/bin/env bash
# Usage: ./ifdelta.sh <host> [interval_seconds]
# Requires SNMP_USER, SNMP_AUTH, SNMP_PRIV in the environment (SNMPv3 authPriv, SHA/AES).
set -euo pipefail
HOST=${1:?host required}
INTERVAL=${2:-60}
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

snap() {
  snmpwalk -v3 -l authPriv -u "$SNMP_USER" -a SHA -A "$SNMP_AUTH" \
    -x AES -X "$SNMP_PRIV" -Oqn "$HOST" "$1" | sed 's/^\.//' | sort
}

delta() {
  local name=$1 oid=$2
  snap "$oid" > "$TMP/a"
  sleep "$INTERVAL"
  snap "$oid" > "$TMP/b"
  join "$TMP/a" "$TMP/b" | awk -v n="$name" -v t="$INTERVAL" \
    '{ d = $3 - $2; if (d > 0) printf "%s  %s  +%d in %ss\n", n, $1, d, t }'
}

delta ifInErrors   1.3.6.1.2.1.2.2.1.14
delta ifInDiscards 1.3.6.1.2.1.2.2.1.13
```

**Output** (illustrative)

```text
ifInErrors  1.3.6.1.2.1.2.2.1.14.7  +42 in 60s
```

The suffix `.7` is the interface index. Map it to a port name by walking `ifDescr` (`1.3.6.1.2.1.2.2.1.2`). The script ignores 32-bit counter wraparound, which is rare over short intervals. A non-zero error delta on a link that should be clean points to cabling, connectors, EMC, or a duplex mismatch.

### Discovery and Identification

#### CIP ListIdentity Scanner

The EtherNet/IP **ListIdentity** command (`0x0063`) asks devices to describe themselves. It is a read-only request defined by the EtherNet/IP encapsulation protocol. This script broadcasts it and prints the responses.

```python
#!/usr/bin/env python3
"""Broadcast an EtherNet/IP ListIdentity request and print responders.
Use only on networks you are authorized to test. Behavior varies by device."""
import socket
import struct
import sys
import time

ENIP_PORT = 44818
LIST_IDENTITY = 0x0063

def build_request():
    # command, length, session handle, status, sender context(8), options
    return struct.pack("<HHII8sI", LIST_IDENTITY, 0, 0, 0, b"\x00" * 8, 0)

def parse_reply(data):
    if len(data) < 26:
        return []
    cmd, _length, _session, status = struct.unpack_from("<HHII", data, 0)
    if cmd != LIST_IDENTITY or status != 0:
        return []
    count = struct.unpack_from("<H", data, 24)[0]
    off, results = 26, []
    for _ in range(count):
        if off + 4 > len(data):
            break
        item_type, item_len = struct.unpack_from("<HH", data, off)
        off += 4
        body = data[off:off + item_len]
        off += item_len
        if item_type != 0x000C or len(body) < 34:
            continue
        # Socket address fields are big-endian; the rest are little-endian.
        ip = socket.inet_ntoa(body[6:10])
        vendor, devtype, prod, major, minor, st, serial = struct.unpack_from(
            "<HHHBBHI", body, 18)
        nlen = body[32]
        name = body[33:33 + nlen].decode("ascii", "replace")
        results.append((ip, vendor, devtype, prod, f"{major}.{minor}",
                        f"0x{st:04X}", f"{serial:08X}", name))
    return results

def main(bcast, wait=3.0):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
    s.settimeout(0.5)
    s.sendto(build_request(), (bcast, ENIP_PORT))
    deadline = time.time() + wait
    seen = set()
    while time.time() < deadline:
        try:
            data, _addr = s.recvfrom(2048)
        except socket.timeout:
            continue
        for row in parse_reply(data):
            if row not in seen:
                seen.add(row)
                print("ip={} vendor={} type={} product={} rev={} status={} "
                      "serial={} name={!r}".format(*row))

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "255.255.255.255")
```

**Output** (illustrative)

```text
ip=192.168.10.21 vendor=1 type=12 product=185 rev=3.2 status=0x0030 serial=00A1B2C3 name='Example Adapter'
```

Vendor ID values are assigned by ODVA. Vendor ID 1 identifies Rockwell Automation/Allen-Bradley. Compare the vendor, device type, product code, and revision against what the controller's module configuration expects when investigating an electronic keying fault.

#### Discovery Utilities by Layer

| Layer or mechanism | Typical vendor tool | Notes |
| --- | --- | --- |
| Layer 2 (PROFINET DCP) | PRONETA, TIA Portal accessible devices, SINEC PNI | Same broadcast domain only |
| UDP/TCP (EtherNet/IP) | FactoryTalk Linx, vendor browsers | Needs routing for other subnets |
| BOOTP/DHCP | Vendor BOOTP/DHCP utilities | For devices that boot without an address |
| ADS | TwinCAT route discovery | Requires an ADS route on both sides |
| Vendor proprietary broadcast | Device search utilities | May be disabled on hardened devices |

### Protocol Analyzers and Vendor Dissectors

Wireshark includes dissectors for many industrial protocols. Typical display filters:

| Protocol | Filter |
| --- | --- |
| PROFINET DCP | `pn_dcp` |
| PROFINET cyclic and acyclic | `pn_rt`, `pn_io` |
| LLDP | `lldp` |
| EtherNet/IP and CIP | `enip`, `cip` |
| EtherCAT | `ecat` |
| Modbus TCP | `mbtcp` |
| S7comm | `s7comm` |
| OPC UA | `opcua` |

Confirm filter and field names against the display filter reference for your Wireshark version.

**Example**

```bash
# Capture on a mirror port or tap interface
sudo tcpdump -i eth1 -s 0 -w plant.pcapng

# Count cyclic EtherNet/IP I/O per second
tshark -r plant.pcapng -q -z io,stat,1,"udp.port==2222"

# Ethernet conversation summary
tshark -r plant.pcapng -q -z conv,eth

# Find TCP trouble in S7comm, Modbus TCP, or ADS sessions
tshark -r plant.pcapng -Y "tcp.analysis.retransmission || tcp.analysis.zero_window"
```

Practical guidance:

- Capture at the **point of the symptom**: at the controller port for a connection fault, or at a tap on the affected segment.
- Prefer a **hardware tap** or a dedicated hardware-timestamping analyzer for timing-sensitive questions. A switch mirror port may drop or reorder frames under load. Behavior varies by switch.
- For cyclic traffic, check inter-arrival times against the configured interval. Bursts followed by gaps indicate queuing or a stalled sender.
- Distinguish a **missing frame** (device or path problem) from a **frame the device rejected** (parameter, keying, or state problem). Only the vendor tool shows the second case.

### Fieldbus and Physical Layer Analyzers

#### PROFIBUS DP

PROFIBUS runs on RS-485 with the following typical Type A cable segment limits:

| Baud rate | Max segment length |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 to 12 Mbit/s | 100 m |

Bus analyzers such as Procentec ProfiTrace and Indu-Sol PROFIBUS inspektor products measure signal quality (amplitude, reflections, termination), telegram statistics, and repeated or missing telegrams. Typical findings are missing or doubled bus termination, reversed A and B wires, overlong stubs, and poor shield grounding.

The six-byte **standard diagnostic** returned by a DP slave includes:

| Byte | Bit | Flag |
| --- | --- | --- |
| Station_Status_1 | 0 | Diag.Station_Non_Existent |
|  | 1 | Diag.Station_Not_Ready |
|  | 2 | Diag.Cfg_Fault |
|  | 3 | Diag.Ext_Diag |
|  | 4 | Diag.Not_Supported |
|  | 5 | Diag.Invalid_Slave_Response |
|  | 6 | Diag.Prm_Fault |
|  | 7 | Diag.Master_Lock |
| Station_Status_2 | 0 | Diag.Prm_Req |
|  | 1 | Diag.Stat_Diag |
|  | 3 | Diag.WD_On |
|  | 4 | Diag.Freeze_Mode |
|  | 5 | Diag.Sync_Mode |
|  | 7 | Diag.Deactivated |
| Station_Status_3 | 7 | Diag.Ext_Diag_Overflow |

The remaining bytes carry the master address and the 16-bit ident number. A set `Cfg_Fault` bit usually means the configured I/O structure differs from the real one. A set `Prm_Fault` bit means the slave rejected its parameter telegram.

#### Copper and Fiber Testing

Cable certifiers and optical power meters verify wiremap, length, attenuation, crosstalk, return loss, and fiber loss against the cabling standard. Intermittent industrial faults often trace to damaged cable (flexing, vibration), unsuitable connectors, or EMC coupling. Treat cable test results as a snapshot, since an intermittent fault may pass at the moment of testing.

### Diagnostic Code Reference

Selected status codes useful as a first lookup. Confirm against the current specification or vendor documentation for your product.

#### CIP Connection Manager Extended Status (selected)

| Code | Meaning |
| --- | --- |
| `0x0100` | Connection in use or duplicate forward open |
| `0x0106` | Ownership conflict |
| `0x0111` | Requested RPI not supported |
| `0x0113` | Out of connections |
| `0x0114` | Vendor ID or product code mismatch (electronic keying) |
| `0x0115` | Device type mismatch |
| `0x0116` | Revision mismatch |
| `0x0203` | Connection timed out |
| `0x0204` | Unconnected request timed out |
| `0x0302` | Network bandwidth not available |
| `0x0311` | Port not available |

#### EtherCAT AL Status Codes (selected)

| Code | Meaning |
| --- | --- |
| `0x0001` | Unspecified error |
| `0x0011` | Invalid requested state change |
| `0x0012` | Unknown requested state |
| `0x0016` | Invalid mailbox configuration |
| `0x0017` | Invalid sync manager configuration |
| `0x001A` | Synchronization error |
| `0x001B` | Sync manager watchdog |

#### PROFINET Channel Error Types (selected)

| Code | Meaning |
| --- | --- |
| `0x0001` | Short circuit |
| `0x0002` | Undervoltage |
| `0x0003` | Overvoltage |
| `0x0004` | Overload |
| `0x0005` | Overtemperature |
| `0x0006` | Wire break |
| `0x0007` | Upper limit value exceeded |
| `0x0008` | Lower limit value exceeded |
| `0x0009` | Error |

#### Modbus Exception Codes

| Code | Meaning |
| --- | --- |
| `0x01` | Illegal function |
| `0x02` | Illegal data address |
| `0x03` | Illegal data value |
| `0x04` | Server device failure |
| `0x06` | Server device busy |
| `0x0A` | Gateway path unavailable |
| `0x0B` | Gateway target device failed to respond |

### Layered Troubleshooting Method

```mermaid
flowchart TD
    A["Symptom reported"] --> B["Read device status: LEDs, diagnostic buffer, web page"]
    B --> C{"Link up and counters clean?"}
    C -->|"No"| D["Physical layer: cable test, SFP optical levels, connectors, EMC"]
    C -->|"Yes"| E{"Device discoverable and addressed correctly?"}
    E -->|"No"| F["Identity layer: DCP, BOOTP, ADS route, name, IP, VLAN"]
    E -->|"Yes"| G{"Cyclic connection established?"}
    G -->|"No"| H["Protocol layer: keying, description file, RPI, multicast, watchdog"]
    G -->|"Yes"| I{"Intermittent or load related?"}
    I -->|"Yes"| J["Capture with tap and analyzer, compare against baseline"]
    I -->|"No"| K["Application layer: program logic, parameters, process"]
```

Map each layer to the tool most likely to answer the question:

| Layer | Question | First tool |
| --- | --- | --- |
| Physical | Is the medium sound? | Switch port counters, DOM data, cable tester |
| Identity | Can the device be found and is it addressed correctly? | DCP or CIP discovery, BOOTP/DHCP tool, switch MAC and ARP tables |
| Protocol | Why does the session not start or stay up? | Vendor engineering suite, module diagnostics, description files |
| Timing and load | Is it load or timing related? | Hardware-timestamped capture, statistics, trace |
| Application | Is the logic or process causing the fault? | Watch tables, trace, event logs |

### Worked Scenarios

#### Scenario 1: PROFINET Device Drops Intermittently

1. Export the controller's diagnostic buffer and note the timestamps and "station failure" entries for the affected device.
2. Compare each failure timestamp to switch logs. A link-down event at the same moment points to cabling or a power issue.
3. Compute the watchdog from the configuration. With $T_{update} = 8\ \text{ms}$ and $DHF = 3$, a gap of about 24 ms triggers the fault.
4. Check port counters on both ends of the link for CRC errors and read optical levels if the link is fiber.
5. Capture cyclic frames at the device port to check whether the device is still sending when the controller reports silence.

#### Scenario 2: EtherNet/IP Connection Times Out (Extended Status `0x0203`)

1. Confirm the module's RPI and timeout multiplier in the controller project.
2. Check whether multicast I/O is flooding the network because IGMP snooping or a querier is missing, using the switch multicast group table.
3. Estimate bandwidth with $B = 8 \times S_{wire} / RPI$ across all connections on the uplink.
4. Capture UDP port 2222 and verify the packet rate matches the RPI.
5. Look for a periodic stall (for example every few seconds), which can indicate spanning tree reconvergence or a CPU-bound device.

#### Scenario 3: EtherCAT Slave Falls Back to Safe-Operational

1. In the engineering tool, read the AL Status Code of the slave. For example, `0x001B` (sync manager watchdog) points to missing process data, while `0x001A` points to a DC problem.
2. Read the per-port error counters. A rising RX error counter on one port indicates a cable or connector problem on that segment.
3. Check that the working counter matches the expected value. A short WKC means one or more slaves did not process the datagram.
4. For DC faults, check the system time difference register and the DC configuration. Verify that the reference clock slave is healthy.

#### Scenario 4: PROFIBUS Slave Reports Parameter Fault

1. Read the slave's standard diagnostic and confirm the `Diag.Prm_Fault` bit.
2. Verify the GSD file version matches the device firmware and that the parameter bytes were not changed.
3. Use a bus analyzer to check that the telegram exchange completes and that signal quality, termination, and reflections are within limits.

### Operational Safety and Security

#### Safe Practice with Vendor Tools

- **Prefer read-only access.** Going online with an engineering suite can allow writes, forces, stop commands, and firmware operations. Know which actions each tool is capable of before connecting to a running process.
- **Beware of write-capable discovery commands.** DCP Set operations can change a device's name or IP address, and factory reset functions can erase configuration. Many devices accept these without authentication, so restrict who can reach the segment.
- **Prefer passive observation** (taps, mirror ports) for production networks. Active scans and polling can stress fragile devices.
- **Follow change management.** Record who connected, when, and what actions were taken.
- **Preserve evidence first.** Export diagnostic buffers and logs before power cycling, clearing faults, or reloading programs.

#### Security of the Tools Themselves

- Use authenticated and encrypted access where supported: SNMPv3, HTTPS, secure ADS, OPC UA with security enabled, and CIP Security on devices that implement it.
- Restrict engineering workstations to dedicated, patched, and monitored hosts. Vendor tools and their drivers have had security vulnerabilities, so apply vendor advisories.
- Keep passwords and access levels configured on controllers. Behavior and available protection levels vary by product.
- Control remote access through a VPN or a vendor-supported remote access solution with logging. Check whether tools contact cloud licensing or telemetry services, since this may conflict with plant policy.
- Disable unused embedded web servers and discovery services where the device allows it.

### Evidence Collection and Toolkit

#### Diagnostic Snapshot Checklist

- Device identity: vendor, model, serial number, firmware, hardware revision, description file version.
- Controller mode, fault records, and exported diagnostic buffer or event log.
- Network settings: IP, subnet, gateway, station name, VLAN, and multicast configuration.
- Switch data: port counters, link history, LLDP neighbors, ring or spanning tree state, optical levels.
- Time of the fault, plus the clock source and offset of each device so timestamps can be correlated.
- Packet capture with the capture point documented.
- A baseline snapshot taken while the system was healthy, for comparison.

#### Field Toolkit

A prepared engineering laptop with tested versions of the plant's vendor suites, offline installers and description files, and the licenses or dongles required. Also carry a network tap or mirror-capable switch, spare patch cables and SFPs, a cable tester, an optical power meter with cleaning supplies, USB-to-Ethernet and USB-to-RS-485 adapters with verified drivers, and a printed IP address and station name list.

### Common Pitfalls

- Using a tool version that does not match the controller or device firmware, producing misleading or empty diagnostics.
- Clearing the diagnostic buffer or power cycling before exporting evidence.
- Assuming a clean capture means a healthy device, when the device may have rejected valid frames for configuration reasons.
- Capturing at the wrong point, or on a mirror port that drops frames under load.
- Reading cumulative counters without comparing against a baseline or an interval.
- Missing or stale description files causing "unknown device" or keying errors.
- Running active discovery on a production network without checking device tolerance.
- Overlooking that Layer 2 discovery does not cross routers or VLANs.
- Relying on a single reading of optical or signal levels for an intermittent fault.
- Leaving write-capable tools online with excessive privileges after the work is done.

Behavior of commands, menus, registers, and status codes varies by product, firmware, and tool version. Validate against current vendor documentation before relying on any specific value.

**Key Points**

- Vendor tools explain the device's view of a fault. Packet analyzers explain the wire's view. Use both and reconcile differences.
- Work layer by layer: physical, identity, protocol, timing and load, application.
- Export diagnostic buffers and logs before any reset, and keep a healthy baseline for comparison.
- Keep tool versions, firmware, and description files consistent, and archive them per plant.
- Treat vendor tools as powerful and potentially dangerous: use read-only access where possible, authenticate and encrypt, and follow change control.

**Conclusion**

Vendor diagnostic software gives access to internal device state that no generic tool can see, including diagnostic buffers, connection status codes, slave state registers, and optical readings. Those results are most useful when combined with independent evidence from taps, port counters, and physical layer tests, and when collected with a consistent method and safe operating practice. A maintained toolkit, archived software versions, and baseline snapshots make this evidence available when a fault occurs.

**Related Topics**

- Wireshark dissectors and capture filters for PROFINET, EtherNet/IP, EtherCAT, and Modbus TCP
- Network tap placement, mirror port limitations, and hardware-timestamped capture
- SNMP MIBs, LLDP-MIB, and network management system design
- Industrial switch features: ring protocols, IGMP snooping, QoS, and storm control
- FDT/DTM and FDI device integration for field device diagnostics
- Passive network monitoring and industrial intrusion detection tools
- Configuration backup and asset management systems
- Cable certification standards and fiber inspection and cleaning practice