## PROFINET Commissioning and Troubleshooting


### Overview

**Commissioning** is the process of taking a designed PROFINET IO system from installed hardware to a verified, running plant: physical checks, device naming and addressing, configuration download, Application Relation (AR) establishment, I/O verification, and documentation. **Troubleshooting** is the structured diagnosis of faults at the physical, link, addressing, configuration, real-time and application layers, using engineering tool diagnostics, device diagnosis, SNMP/LLDP data, and protocol captures.

PROFINET IO uses a controller/device model. An **IO Controller** (for example a PLC) establishes an **Application Relation (AR)** with each **IO Device**. Inside the AR are **Communication Relations (CRs)**: the **IO CR** carries cyclic data, the **Alarm CR** carries alarms, and the **Record Data CR** carries acyclic reads and writes. Almost every commissioning problem is a reason why one of these relations does not come up or does not stay up.

**Key Points**

- Commissioning order matters: physical layer, then Layer 2 discovery, then names and IPs, then configuration, then AR establishment, then I/O checks.
- The **NameOfStation** is the identity the controller uses to find a device. It must match the project exactly. Most "device not found" faults are naming faults.
- The device compares the **expected configuration** sent by the controller against its **real configuration**. Mismatches produce module differences and diagnosis, not necessarily a failed AR.
- Diagnosis is layered. Start at the bottom (link, cable, port statistics) and move up (DCP, IP, AR, IO data, application).
- A protocol capture with the PROFINET dissectors (for example Wireshark) is the most reliable way to resolve unclear faults, and behavior may vary with device, firmware and dissector version.

---

### Commissioning Workflow

```mermaid
flowchart TD
    A[Pre-checks: documents, GSDML files, firmware versions, network plan] --> B[Physical installation check: cabling, power, grounding, shielding]
    B --> C[Link verification: speed, duplex, port LEDs, cable test]
    C --> D[Network scan: DCP Identify, list devices and MACs]
    D --> E[Assign NameOfStation and IP settings]
    E --> F[Download hardware configuration to IO Controller]
    F --> G[AR establishment and parameterization]
    G --> H{All ARs up, no module differences?}
    H -- No --> I[Troubleshoot using diagnosis, LEDs, captures]
    I --> D
    H -- Yes --> J[I/O check: force and observe channels, loop tests]
    J --> K[Alarm, diagnosis and failure tests: cable pull, device power cycle, redundancy switch-over]
    K --> L[Performance and load verification]
    L --> M[Backup, documentation, handover]
```

#### Phase 1: Preparation

| Task | Detail |
| --- | --- |
| Collect device files | GSDML file for every device type, with the firmware version they describe. Use the version that matches the installed firmware |
| Check tool and firmware compatibility | Engineering tool version must support the GSDML schema version and device features (RT class, MRP, shared device, and so on) |
| Prepare the addressing plan | One unique NameOfStation per device, IP subnet, address ranges, VLANs, and the mapping of names to physical locations |
| Prepare the topology plan | Port-to-port connections, so topology-based naming and LLDP checks can be verified later |
| Prepare tools | Engineering software, a laptop with a network adapter set to the automation subnet, a packet capture tool, a cable tester, and access to switch management |
| Naming convention | DNS-compatible station names, lowercase letters, digits, hyphen and dot, unique in the network. Avoid names that look like an IP address and avoid a leading or trailing hyphen |

#### Phase 2: Physical and Link Layer Checks

Verify before powering the IO system:

- **Cabling:** correct cable category and type for the environment (fixed, flexible, moving), maximum 100 m per copper segment, connector wiring (M12 D-coded or RJ45), shield connection at both ends according to the installation guideline.
- **Power:** supply voltages present and within tolerance, correct polarity, separate load and electronics supply where the device requires it.
- **Grounding and EMC:** equipotential bonding, separation between power and data cables, shield clamps applied.
- **Link status:** each active port shows link and activity LEDs. Ports run **100 Mbit/s full duplex** (or the intended speed). Autonegotiation on one side with a fixed setting on the other can cause a duplex mismatch.

**Duplex mismatch symptoms:** link is up but there are late collisions, CRC errors and severe packet loss under load. Cyclic data may appear to work at low load and fail intermittently. Fix by matching speed and duplex on both ends, or by enabling autonegotiation on both.

#### Phase 3: Network Discovery with DCP

The **Discovery and Configuration Protocol (DCP)** runs on Layer 2 (EtherType `0x8892`), using multicast for Identify and unicast for Set and Get. It works without any IP address, which makes it the first tool for bringing up a device.

DCP services used in commissioning:

| Service | Purpose |
| --- | --- |
| Identify (all or by name) | Find devices and read MAC, NameOfStation, IP suite, vendor and device ID, device role |
| Set NameOfStation | Write the station name (permanent or temporary, depending on the option used) |
| Set IP | Write the IP address, subnet mask and gateway |
| Set Signal | Make the device flash an LED for physical identification |
| Set Reset to Factory | Clear name, IP and optionally other settings (options supported vary by device) |

In an engineering tool, the *Accessible devices* or *Online scan* function performs a DCP Identify on the selected network adapter. The result lists devices by MAC address, and the **Flash LED** function confirms which physical unit corresponds to which entry.

If Security Class 1 measures are used, the device may be set to DCP read-only mode, in which Set requests are refused. Names and IPs must then be assigned before locking or through the device's authorized reset procedure [Inference, the procedure is device-specific].

#### Phase 4: Naming and Addressing

There are three approaches, and they can be combined.

| Method | Description | Use |
| --- | --- | --- |
| Manual name assignment | The engineer selects a discovered device by MAC address and writes the project name | Small systems and initial bring-up |
| Topology-based naming | The controller matches discovered devices to the planned topology using LLDP neighbor information and assigns names automatically | Larger systems and device replacement without a programming device |
| Pre-provisioning | Names written before installation using a production tool or bench setup | Series machines and prefabricated skids |

**IP addressing:** the controller normally sets the IP address of each device at startup using the values in the project, so the device needs no DHCP server. Alternatives are DHCP or a locally configured address, if the device supports them and the project selects that option. IP addresses must be unique and in the same subnet unless a router is intended (cyclic RT is Layer 2 and does not cross routers).

**Name rules and checks:**

- The name in the device flash must equal the name in the project. Comparison is case-insensitive per the standard's rules, but keep case consistent to avoid confusion.
- After a rename, a device may need to be power cycled or the controller may need to retry connecting.
- A duplicate name on the network causes conflicts: the controller cannot decide which device to address and may report the name as ambiguous.
- Duplicate IP addresses trigger address conflict handling in the devices and the controller [Inference, exact reaction varies].

#### Phase 5: Configuration Download

- Compile the project. The engineering tool checks slot rules, data length limits, update time limits and address overlaps.
- Download the hardware configuration to the controller. The GSDML file is not transferred to the device. The controller holds the expected configuration and sends it to the device during AR setup.
- Put the controller into RUN. Devices connect one by one or in parallel, depending on the controller and startup settings.

#### Phase 6: AR Establishment (What Happens on the Wire)

```mermaid
sequenceDiagram
    participant C as IO Controller
    participant D as IO Device
    C->>D: DCP Identify Request (NameOfStation)
    D-->>C: DCP Identify Response (MAC, IP suite, IDs)
    C->>D: DCP Set IP (if IP not yet assigned)
    C->>D: ARP, then RPC Connect Request (AR, IO CR, Alarm CR, expected submodules)
    D-->>C: Connect Response (module difference block, CR confirmation)
    C->>D: RPC Write (parameter records)
    D-->>C: Write Response
    C->>D: RPC Control (Parameter End)
    D-->>C: Control Response
    D->>C: RPC Control (Application Ready)
    C-->>D: Control Response
    C->>D: Cyclic RT frames (outputs, IOPS)
    D->>C: Cyclic RT frames (inputs, IOPS)
```

Failure at each step points to a specific class of problem:

| Failing step | Meaning | Typical causes |
| --- | --- | --- |
| No DCP Identify response | Device not reachable at Layer 2 or name mismatch | Cable, port, VLAN filtering, switch blocking multicast, wrong or empty name |
| Identify OK, no IP | IP not set | Controller not configured to assign IP, DCP read-only, IP conflict |
| Connect Request rejected | Controller and device disagree on capabilities | Update time below the device's minimum, data length over device limit, unsupported RT class, wrong device ID |
| Connect OK but module difference | Expected and real configuration differ | Wrong or missing module, wrong ident number, GSDML and firmware mismatch |
| Parameter write error | Device rejects a parameter record | Value out of range, wrong record length, mismatch between GSDML version and firmware |
| Application Ready never arrives | Device cannot finish startup | Internal device fault, sensor or actuator supply missing, slow startup |
| Cyclic data starts then stops | Data hold (watchdog) expiry | Network loss, congestion, overloaded device, ring recovery longer than watchdog |

#### Phase 7: I/O Verification

- Check each channel with a physical signal or simulator and compare the value in the controller's process image with the expected value.
- Verify addressing: the engineering tool's I/O addresses map to the intended variables and tags.
- Confirm IOPS/IOCS status: the "good" state of each submodule's data. In many controllers this appears as a validity bit or a device status word.
- Test output behavior on controller STOP and on communication loss: outputs should follow the configured substitute values (hold last value or set to defined values, depending on module and parameters).
- For analog modules, verify scaling and parameter settings such as range and filtering.

#### Phase 8: Failure and Robustness Tests

| Test | Expected result |
| --- | --- |
| Pull a device cable | Controller reports device failure and diagnosis, outputs go to substitute values, AR is re-established when the cable returns |
| Power cycle a device | AR re-establishes automatically without engineering intervention |
| Power cycle the controller | All ARs re-establish, startup time is acceptable |
| Remove a module from a modular device | Pull alarm and module difference. Reinsert produces plug alarm and re-parameterization |
| Break a ring (if MRP) | Ring recovers within the specified time and no AR aborts occur |
| Device replacement | A new device with factory settings gets its name automatically (topology-based naming) or through the documented procedure |
| Network load test | Cyclic communication remains stable under expected background traffic |

#### Phase 9: Documentation and Handover

Record final names, IP addresses, MAC addresses, firmware versions, GSDML versions, topology, update times, watchdog settings and test results. Take a project backup and, for critical systems, a reference network capture. Store device configurations and certificates or credentials if security features are in use.

---

### Diagnostic Sources

PROFINET provides several layers of diagnostic information. Knowing where each is visible speeds up troubleshooting.

| Source | Information | Access |
| --- | --- | --- |
| Device LEDs | Power, link/activity per port, bus fault (BF), system fault (SF), maintenance (MT), run/stop | Local, immediate |
| Engineering tool online view | Device status, module status, diagnosis texts, topology view | Programming software |
| Controller diagnostic buffer | Event log with timestamps, AR aborts, module differences | Programming software or controller web server |
| PROFINET alarms | Diagnosis, process, pull/plug, status, update, return-of-submodule alarms | Handled in the controller program (organization blocks or event handlers) |
| Channel diagnosis | Per-channel error type (short circuit, wire break, overrange, and so on) | Diagnosis records, alarms |
| I&M data | Vendor, order number, serial number, hardware and software revision, tag, location | Record read (I&M0 at index `0xAFF0`, I&M1 to I&M4 for user data) |
| SNMP | Interface counters (in/out octets, errors, discards), port status, LLDP neighbor table | Network management tools or engineering tool |
| LLDP | Neighbor identification per port | Switch and device management, topology tools |
| Switch statistics | Port utilization, CRC errors, queue drops, MAC table | Switch management interface |
| Packet capture | Complete frame-level view of DCP, RPC, cyclic RT, alarms | Mirror port and analyzer |

#### Interpreting the Typical LED Set

LED labels and colors vary by manufacturer, so consult the device manual. The following pattern is common [Unverified for any specific product].

| LED | Common meaning |
| --- | --- |
| Power (PWR) | Supply present |
| Link/Activity (L/A) per port | Link established and traffic flowing |
| Bus Fault (BF) | Off: AR established. Flashing: no data exchange or controller not connecting. On: no link or no connection to the controller |
| System Fault (SF) | Diagnosis present or device internal error |
| Maintenance (MT) | Maintenance required or demanded |
| Signal or Flash | Device is being identified by the DCP Signal service |

The **Signal** function typically flashes the link LEDs and maintenance LED at a defined rate for identification, and it is the quickest way to match a software entry to a physical unit.

---

### Alarm and Diagnosis Model

PROFINET reports events through the Alarm CR, and the controller program processes them.

| Alarm type | Trigger |
| --- | --- |
| Diagnosis alarm | An error appears or disappears on a channel or module |
| Process alarm | A process event such as a limit crossing, defined by the device |
| Pull alarm | A module or submodule was removed |
| Plug alarm | A module or submodule was inserted |
| Plug wrong submodule | A different module than expected was inserted |
| Status alarm | Module operational state changed |
| Update alarm | A parameter was changed at the device |
| Return of submodule | A submodule returned after a fault |

Diagnosis entries are classified as **appearing**, **disappearing**, or **appears and other errors remain**. Standard diagnosis levels indicate whether the fault is a *fault*, *maintenance required*, or *maintenance demanded*, which supports condition-based maintenance.

Recommended practice in the controller program: evaluate device availability and module status, log alarms with timestamps, and do not rely on outputs being valid if the device status word reports the AR as not established.

---

### Troubleshooting Method

A disciplined approach avoids random changes.

1. **Define the symptom precisely.** Which device or devices, since when, permanent or intermittent, after what change.
2. **Check the recent changes.** New firmware, new device, replaced cable, changed switch configuration, added IT traffic, modified project.
3. **Localize the fault domain.** One device, one branch, one switch, the whole controller interface.
4. **Work bottom-up through the layers.** Physical, link, discovery and naming, IP, AR and configuration, cyclic exchange, application.
5. **Change one thing at a time** and record the result.
6. **Capture evidence** before restarting devices, because restarts clear counters and diagnostics.
7. **Confirm the fix** by repeating the failing scenario, and document the cause.

```mermaid
flowchart TD
    S[Symptom: device not running] --> L{Link LED on and port up?}
    L -- No --> P[Check cable, connector, power, port setting, switch port]
    L -- Yes --> N{Visible in DCP scan with correct name?}
    N -- No name or wrong name --> A[Assign correct NameOfStation]
    N -- Not visible --> V[Check VLAN, multicast filtering, switch config, loop or storm]
    N -- Yes --> I{IP address correct and unique?}
    I -- No --> B[Fix IP assignment or conflict]
    I -- Yes --> R{AR established?}
    R -- No --> C[Check connect error: timing limits, data length, RT class, device ID, GSDML version]
    R -- Yes --> M{Module differences or diagnosis?}
    M -- Yes --> D[Compare expected and real modules, check parameters and channel diagnosis]
    M -- No --> W{Intermittent dropouts?}
    W -- Yes --> Q[Check watchdog, load, jitter, CRC errors, EMC, ring recovery]
    W -- No --> O[Check application logic and addressing]
```

---

### Fault Catalog

#### Physical and Link Layer

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| No link LED | Cable broken, wrong pinout, port disabled, device unpowered | Test the cable, try another port, check switch port state, check device supply |
| Link up but frequent AR loss | Marginal cable, connector, EMC interference | Replace cable, check shield grounding, separate from power cables, review CRC counters |
| High CRC or alignment errors on a port | Damaged cable or connector, EMC, cable too long, speed/duplex problem | Cable test, shorten, re-terminate, check duplex settings |
| Late collisions | Duplex mismatch | Set both ends to full duplex at the same speed |
| Speed negotiated lower than expected | Cable quality, autonegotiation problem | Test the cable, fix speed on both ends if devices require it |
| Devices behind a particular device fail together | The upstream device or its cable failed in a line topology | Check the first device in the affected branch and the link before it |

#### Discovery, Names and Addresses

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Device not listed in scan | Wrong network adapter, wrong VLAN, switch blocks multicast, device off | Select the correct adapter, check VLAN membership, verify device power |
| Device shows empty name | Factory state or reset | Assign the name |
| Name of station mismatch | Flash name differs from project | Rewrite the name, or align the project |
| Two devices with the same name | Cloned configuration, incorrect naming | Rename one, then restart the affected ARs |
| IP address mismatch or conflict | Static duplicate, DHCP conflict | Use an address list, let the controller assign IPs, scan for duplicates |
| Name looks valid but is not accepted | Invalid characters or format | Follow DNS-compatible naming rules |
| Replacement device not named automatically | Topology not configured or neighbor information missing, LLDP disabled | Configure topology, enable LLDP on all switches and devices |
| DCP Set refused | Device in DCP read-only mode (Security Class 1) or name locked | Use the authorized unlock or reset procedure |

#### Configuration and AR Establishment

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Connect rejected | Update time shorter than device minimum, IO data too long, unsupported RT class | Increase the reduction ratio, reduce data, review GSDML limits |
| Module difference (wrong module) | Ident numbers differ from expected | Compare project module list with installed hardware, update GSDML |
| Module difference (no module) | Physical module absent or not detected | Check seating, backplane, supply |
| Parameter record rejected | Value not permitted by firmware | Reset the parameter, use GSDML matching the firmware |
| Device works with one controller, not another | Feature differences (RT class, shared device, timing) | Check conformance and netload class declarations |
| AR stays in startup | Device slow or blocked in parameterization, missing external supply | Read the device diagnosis, check sensor and actuator supply |
| Shared device conflict | Two controllers claim the same submodule | Assign submodules to only one controller each |
| Unexpected AR abort after a project change | Configuration changed but device parameters or names not updated | Re-download and verify names |

#### Cyclic Communication and Performance

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Watchdog timeout, then reconnect | Missing frames due to load, jitter, loss, or ring recovery | Increase the data hold factor, reduce load, check counters, verify MRP recovery time is shorter than the watchdog |
| Sporadic dropouts of many devices at the same time | Broadcast storm, loop, switch restart, controller load | Check switch counters, look for loops, check STP or MRP configuration |
| Dropouts when engineering tools are used | Network scan or large downloads disturbing weak devices | Segment engineering traffic, limit scanning, consider netload class of devices |
| Jitter in cycle counters | Large non-real-time frames delaying RT on egress queues | Check VLAN priority settings and queue configuration |
| Cycle time not achieved | Too many fast IO CRs for the controller or interface | Increase update times, split across interfaces, check controller limits |
| Slow startup of the plant | Many devices starting at once, large parameter sets | Stagger startup, use fast start-up features where supported |

#### Ring Redundancy (MRP)

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Network storm after closing the ring | Two managers, or a ring member without MRP, forming a loop | Ensure exactly one manager and that all members support MRP |
| AR aborts on ring break | Recovery time longer than the data hold time | Choose a faster MRP profile or lengthen the watchdog |
| Manager reports ring open permanently | Broken link or a member that does not pass test frames | Locate the break using port status and LLDP neighbors |
| Slow recovery after break | Recovery profile too slow or too many nodes | Review the MRP profile and node count |

#### Security-Related

| Symptom | Likely cause | Check and remedy |
| --- | --- | --- |
| Unexpected rename or IP change of a device | Rogue or misconfigured tool sending DCP Set | Restrict engineering access, use DCP read-only, monitor DCP traffic |
| Secure AR will not establish while plain works | Endpoint without the required security class, invalid or expired certificate, untrusted CA | Check declared class, certificate dates and trust anchors |
| GSD signature warning | File modified or signature not trusted | Download the file again from the vendor |

---

### Packet Capture Techniques

A capture is decisive when other sources disagree.

#### Setting Up the Capture

- Use a **mirror (SPAN) port** on a managed switch, or a hardware **network TAP**. A laptop connected as a normal node will not see traffic between other nodes on a switched network.
- Capture on the port nearest the controller for a system view, and on the device port for a device view.
- Ensure the capture adapter and driver do not drop VLAN tags, and keep the capture host from being overloaded on fast networks.
- Use a ring buffer for long-running intermittent faults, and stop the capture when the fault occurs.

#### Useful Wireshark Display Filters

The names below exist in common Wireshark versions, and availability may vary with version.

| Goal | Filter |
| --- | --- |
| All PROFINET traffic | `pn_rt || pn_dcp || pn_io || pn_ptcp` |
| Cyclic real-time frames | `pn_rt` |
| Discovery and configuration | `pn_dcp` |
| RPC connect, control, read and write | `pn_io` |
| Alarms | `pn_rt.frame_id >= 0xFE00 && pn_rt.frame_id <= 0xFEFF` [Unverified, frame ID ranges are defined in the specification, check them] |
| LLDP | `lldp` |
| MRP | `mrp` |
| Time synchronization | `pn_ptcp` |
| Frames from one MAC | `eth.src == aa:bb:cc:dd:ee:ff` |
| RPC errors | look for non-zero PNIO status in `pn_io` responses |

#### What to Look For

| Observation | Interpretation |
| --- | --- |
| Regular cyclic frames with incrementing cycle counter | Healthy cyclic exchange |
| Gaps in the cycle counter | Lost or delayed frames |
| Data status bits showing invalid data or provider stop | Provider reports problem, or controller in STOP |
| Repeated DCP Identify requests without responses | Name or reachability problem |
| Connect Response with error codes in PNIO status | Read the ErrorCode, ErrorDecode, ErrorCode1 and ErrorCode2 to find the reason |
| Repeated connect attempts | Startup failing and retrying |
| Bursts of multicast or broadcast | Discovery scans, storms or loops |
| Retransmitted or duplicate ARP | Address conflicts or resolution problems |

#### PNIO Error Status

Failed RPC services return a **PNIO status** consisting of four bytes: ErrorCode, ErrorDecode, ErrorCode1 and ErrorCode2. The dissector shows readable text for many values, and the specification defines the meaning of each combination. Reading these fields is often the fastest way to learn *why* a connect or write was rejected (for example a timing violation or a parameter error).

---

### Scripted Assistance: DCP Scan and Duplicate Detection

The following script performs a DCP Identify-all on Linux, collects responses, and reports duplicate names and missing names. It is an illustrative aid. It needs raw socket privileges and must be used only on networks where scanning is permitted, since multicast scans can burden weak devices.

```python
#!/usr/bin/env python3
"""
DCP Identify-all scan (illustrative). Requires root and Linux raw sockets.
Usage: sudo python3 dcp_scan.py eth0
Frame layout follows the PROFINET DCP identify request (verify against the specification).
"""
import socket
import struct
import sys
import time
from collections import defaultdict

ETH_P_PN = 0x8892
DCP_MCAST = bytes.fromhex("010ecf000000")
FRAME_ID_IDENT_REQ = 0xFEFE


def build_identify_all(src_mac: bytes) -> bytes:
    eth = DCP_MCAST + src_mac + struct.pack("!H", ETH_P_PN)
    # DCP header: ServiceID=5 (Identify), ServiceType=0 (request),
    # Xid, ResponseDelay factor, DCPDataLength
    xid = 0x1234_5678
    # Block: option=0xFF (All), suboption=0xFF, length=0
    block = struct.pack("!BBH", 0xFF, 0xFF, 0)
    dcp = struct.pack("!BBIHH", 5, 0, xid, 1, len(block)) + block
    payload = struct.pack("!H", FRAME_ID_IDENT_REQ) + dcp
    frame = eth + payload
    return frame.ljust(60, b"\x00")


def parse_response(frame: bytes):
    if len(frame) < 26 or struct.unpack("!H", frame[12:14])[0] != ETH_P_PN:
        return None
    frame_id = struct.unpack("!H", frame[14:16])[0]
    if frame_id != 0xFEFF:          # Identify response frame ID
        return None
    mac = frame[6:12].hex(":")
    data_len = struct.unpack("!H", frame[24:26])[0]
    blocks = frame[26:26 + data_len]
    info = {"mac": mac, "name": None, "ip": None}
    pos = 0
    while pos + 4 <= len(blocks):
        opt, sub, length = struct.unpack("!BBH", blocks[pos:pos + 4])
        value = blocks[pos + 4:pos + 4 + length]
        if opt == 2 and sub == 2:                 # NameOfStation
            info["name"] = value[2:].decode("ascii", "replace")
        elif opt == 1 and sub == 2 and len(value) >= 6:   # IP suite
            info["ip"] = socket.inet_ntoa(value[2:6])
        pos += 4 + length + (length % 2)          # blocks are padded to even length
    return info


def main(iface: str):
    sock = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(ETH_P_PN))
    sock.bind((iface, 0))
    src_mac = sock.getsockname()[4]
    sock.send(build_identify_all(src_mac))

    devices = {}
    end = time.time() + 3.0
    sock.settimeout(0.5)
    while time.time() < end:
        try:
            frame = sock.recv(2048)
        except socket.timeout:
            continue
        info = parse_response(frame)
        if info:
            devices[info["mac"]] = info

    names = defaultdict(list)
    for d in devices.values():
        print(f"{d['mac']}  name={d['name'] or '<empty>'}  ip={d['ip']}")
        if d["name"]:
            names[d["name"].lower()].append(d["mac"])
    for name, macs in names.items():
        if len(macs) > 1:
            print(f"DUPLICATE NAME '{name}': {', '.join(macs)}")
    empty = [d["mac"] for d in devices.values() if not d["name"]]
    if empty:
        print("Devices without name:", ", ".join(empty))


if __name__ == "__main__":
    main(sys.argv[1])
```

Field offsets, response delay handling and VLAN-tagged responses are simplified here, so verify the frame layout against the DCP specification and a Wireshark capture before relying on the output.

---

### Device Replacement Procedure

A repeatable procedure is a core commissioning deliverable.

| Situation | Procedure |
| --- | --- |
| Topology-based naming configured | Fit the replacement device (factory state) in the same position and connect the cables in the same ports. The controller recognizes the neighbor relationships via LLDP, assigns the name and IP, and establishes the AR automatically |
| No topology, tool-based | Connect the device to a programming device, scan, assign the project name by MAC, then let the controller connect |
| Modular device | Reinsert modules in the same slots, and check for module differences |
| Parameters | The controller re-sends parameters automatically at AR setup. Device-internal settings not covered by the project must be restored manually |
| Safety devices (PROFIsafe) | The PROFIsafe destination address usually must be set explicitly on the replacement, and a functional test of the safety function is required |
| Secure ARs | The replacement needs a valid identity and trust configuration before secure ARs can be set up [Inference] |
| Devices with a previous configuration | Reset to factory settings first, otherwise an old name can block automatic assignment |

---

### Preventive Practices

- Keep a **network baseline**: a capture, port counters, and a topology export taken when the system is healthy, to compare against during faults.
- Monitor **SNMP counters** (errors, discards) and switch port state, and alarm on CRC growth.
- Use **LLDP-based topology monitoring** so unexpected cabling changes are noticed.
- Standardize **naming**, **IP plans** and **labels** on devices and cables.
- Restrict who may run network scans and DCP Set operations, and consider DCP read-only mode after commissioning.
- Control **firmware and GSDML versions** and update both together.
- Test **failure scenarios** during commissioning, not only the healthy state.
- Keep **spare devices** pre-tested, with the same firmware and ideally reset to factory state.
- Maintain a **change log** so a new fault can be correlated with recent changes.

---

### Commissioning Checklist

- All GSDML files match installed firmware, and the engineering tool supports their schema versions.
- Cabling, shielding, grounding and power verified. All ports at the intended speed and full duplex.
- Every device has a unique, project-matching NameOfStation. IP addresses are unique and in the correct subnet.
- Topology configured, LLDP neighbors match the plan, and topology-based naming tested if used.
- All ARs established, no module differences, no persistent diagnosis, and LEDs show normal state.
- Update times, data hold factors and send clock consistent with device limits and network load calculations.
- Every I/O channel tested end to end, including scaling and substitute-value behavior.
- Alarm and diagnosis handling verified in the controller program.
- Failure tests completed: cable pull, device and controller restart, ring break, module removal, device replacement.
- Network baseline (capture, counters, topology) stored, and documentation and backups handed over.

---

### Conclusion

Successful PROFINET commissioning follows a fixed order: verify the physical layer, discover devices with DCP, assign names and IP settings, download the configuration, confirm that each Application Relation comes up without module differences, and then verify I/O behavior and failure handling. Troubleshooting uses the same layered logic in reverse: start with links and LEDs, move to discovery and naming, examine the AR and its configuration, and finally analyze cyclic exchange, watchdogs and load. Tool diagnostics, device diagnosis, SNMP and LLDP data, and protocol captures each answer different questions, and combining them turns most faults into a short, evidence-based search. A documented baseline, a defined replacement procedure, and tested failure scenarios keep later faults easy to isolate and fix.

**Related Topics**

- PROFINET Device Naming and DCP
- PROFINET Diagnosis and Alarms
- Topology Detection with LLDP and Topology-Based Naming
- MRP (Media Redundancy Protocol) Configuration and Recovery Times
- Wireshark Analysis of PROFINET Traffic
- SNMP and Network Component Diagnosis
- Identification and Maintenance (I&M) Data
- PROFINET Network Design and Load Calculation
- PROFIsafe Commissioning and Validation
- PROFINET Security Classes and Secure Commissioning
- Cabling and Installation Guidelines for PROFINET
- PROFINET Certification and Conformance Testing