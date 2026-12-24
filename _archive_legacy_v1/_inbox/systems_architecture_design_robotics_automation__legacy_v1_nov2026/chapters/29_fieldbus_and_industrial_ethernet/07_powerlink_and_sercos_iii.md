## POWERLINK and SERCOS III

POWERLINK (Ethernet POWERLINK, EPL) and SERCOS III (Serial Real-time Communication System, third generation) are two deterministic, hard-real-time Industrial Ethernet protocols aimed at synchronized motion control, drives, and high-speed I/O. Both run on 100 Mbit/s Fast Ethernet physical layers, and both are standardized in the IEC 61158 / IEC 61784 families. They achieve determinism in very different ways:

- **POWERLINK** uses a managing-node polling scheme (Slot Communication Network Management, SCNM) on top of standard Ethernet framing.
- **SERCOS III** uses a time-division telegram scheme in which slaves insert and extract data on the fly as telegrams pass through them, with built-in ring redundancy.

This document covers architecture, frame and cycle structure, state machines, configuration models, timing budgets, implementation approaches, and system-level selection guidance. Behavior described below follows the published specifications at a conceptual level. Exact parameters, object indices, and timing limits can vary by specification version, vendor implementation, and silicon, so verify them against the current normative documents before design freeze.

**Key Points**

- Both protocols guarantee cycle times in the hundreds of microseconds or lower, with sub-microsecond synchronization jitter targets.
- POWERLINK is master-polled (one Managing Node, many Controlled Nodes) with a CANopen-derived application layer.
- SERCOS III is master-driven with fixed telegram slots (MDT and AT), a built-in redundant ring, and a drive-oriented parameter model based on IDNs (Identification Numbers).
- Both reserve a protected time window for non-real-time (standard IP) traffic so that engineering and diagnostic access can coexist with real-time data.
- Both have functional-safety extensions: openSAFETY for POWERLINK, and CIP Safety on Sercos for SERCOS III.

---

### Position in the Industrial Ethernet Landscape

#### Why Determinism Needs More Than Plain Ethernet

Standard IEEE 802.3 Ethernet uses CSMA/CD or switched best-effort forwarding. Queuing delay and contention make latency non-deterministic, which breaks closed-loop motion control. A multi-axis servo system typically needs these properties:

- A fixed, repeatable communication cycle with bounded jitter.
- Tight clock alignment across axes. A common rule of thumb is that sync error should stay well below 1 µs for high-end coordinated motion.
- Bounded latency from command output to actuator and from sensor capture to controller.
- Coexistence with non-real-time traffic such as HTTP, FTP, and SNMP, without that traffic disturbing the real-time schedule.

#### Classification

| Aspect | POWERLINK | SERCOS III |
| --- | --- | --- |
| IEC 61158 type | Type 13 | Type 19 (SERCOS I/II are Type 16) |
| IEC 61784-2 profile family | CPF 13 | CPF 16 |
| Safety standard | openSAFETY, IEC 61784-3-13 | IEC 61784-3-16 (CIP Safety on Sercos) |
| Drive profile standard | CiA 402 via CANopen-style objects, also IEC 61800-7 mappings | IEC 61800-7 series (Sercos drive profile) |
| Stewardship | Ethernet POWERLINK Standardization Group (EPSG) | Sercos International e.V. |
| Access method | Master polling (SCNM) | Master-scheduled telegrams, on-the-fly slave processing |
| Frame EtherType | 0x88AB | 0x88CD |

---

### POWERLINK

#### Origins and Ecosystem

POWERLINK was introduced by B&R Industrial Automation in 2001 and opened up as a public specification, with the EPSG formed to maintain it. The reference open-source stack, **openPOWERLINK** (BSD-licensed, C), supports Linux, Windows, and several embedded and FPGA targets. Typical application areas are CNC and robotics, packaging, printing, and general machine automation.

#### Network Model

POWERLINK has two node roles:

- **Managing Node (MN):** exactly one active MN per segment. It owns the cycle, polls every node, and runs the network management state machine.
- **Controlled Node (CN):** responds only when polled (isochronous phase) or invited (asynchronous phase). Node IDs 1 to 239 are valid for CNs.

Because a CN transmits only when the MN grants it the medium, no collisions occur, and the schedule is deterministic regardless of hubs in the path. This access scheme is called **Slot Communication Network Management (SCNM)**.

Reserved node ID values:

| Node ID | Meaning |
| --- | --- |
| 1 to 239 | Controlled Nodes |
| 240 | Managing Node |
| 253 | Diagnostic device |
| 254 | POWERLINK-to-legacy-Ethernet router |
| 255 | Broadcast |

By default, nodes use IP addresses of the form `192.168.100.<NodeID>` with subnet mask `255.255.255.0`. Plain Ethernet devices can be attached through a router node.

#### Cycle Structure

Each POWERLINK cycle has three phases:

1. **Isochronous phase:** begins with the MN's Start of Cyclic (SoC) frame. The MN then sends a Poll Request (PReq) to each CN in sequence, and each CN answers with a Poll Response (PRes).
2. **Asynchronous phase:** begins with a Start of Asynchronous (SoA) frame. The MN grants the right to send one asynchronous frame, either its own or one from a CN, as an ASnd frame or a legacy Ethernet frame.
3. **Idle phase:** unused time that pads the cycle to the configured length.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="900" height="270" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="270" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">POWERLINK Cycle Timing (svg_diagram)</text>
<rect x="20" y="60" width="60" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="50" y="90" text-anchor="middle" font-size="12" fill="#111111">SoC</text>
<rect x="90" y="60" width="60" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="120" y="82" text-anchor="middle" font-size="12" fill="#111111">PReq</text>
<text x="120" y="98" text-anchor="middle" font-size="11" fill="#111111">to CN1</text>
<rect x="155" y="60" width="60" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="185" y="82" text-anchor="middle" font-size="12" fill="#111111">PRes</text>
<text x="185" y="98" text-anchor="middle" font-size="11" fill="#111111">from CN1</text>
<rect x="225" y="60" width="60" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="255" y="82" text-anchor="middle" font-size="12" fill="#111111">PReq</text>
<text x="255" y="98" text-anchor="middle" font-size="11" fill="#111111">to CN2</text>
<rect x="290" y="60" width="60" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="320" y="82" text-anchor="middle" font-size="12" fill="#111111">PRes</text>
<text x="320" y="98" text-anchor="middle" font-size="11" fill="#111111">from CN2</text>
<text x="380" y="92" text-anchor="middle" font-size="20" fill="#111111">...</text>
<rect x="410" y="60" width="60" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="440" y="82" text-anchor="middle" font-size="12" fill="#111111">PReq</text>
<text x="440" y="98" text-anchor="middle" font-size="11" fill="#111111">to CNn</text>
<rect x="475" y="60" width="60" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="505" y="82" text-anchor="middle" font-size="12" fill="#111111">PRes</text>
<text x="505" y="98" text-anchor="middle" font-size="11" fill="#111111">from CNn</text>
<rect x="550" y="60" width="60" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="580" y="90" text-anchor="middle" font-size="12" fill="#111111">SoA</text>
<rect x="620" y="60" width="90" height="50" fill="#ffe5b4" stroke="#b26a00" />
<text x="665" y="90" text-anchor="middle" font-size="12" fill="#111111">ASnd / legacy</text>
<rect x="720" y="60" width="160" height="50" fill="#eeeeee" stroke="#777777" stroke-dasharray="5,3" />
<text x="800" y="90" text-anchor="middle" font-size="12" fill="#111111">Idle</text>
<line x1="20" y1="135" x2="540" y2="135" stroke="#333333" stroke-width="2" />
<text x="280" y="155" text-anchor="middle" font-size="12" fill="#111111">Isochronous phase (cyclic PDO data)</text>
<line x1="550" y1="135" x2="710" y2="135" stroke="#333333" stroke-width="2" />
<text x="630" y="155" text-anchor="middle" font-size="12" fill="#111111">Asynchronous phase</text>
<line x1="720" y1="135" x2="880" y2="135" stroke="#333333" stroke-width="2" />
<text x="800" y="155" text-anchor="middle" font-size="12" fill="#111111">Idle phase</text>
<line x1="20" y1="195" x2="880" y2="195" stroke="#333333" stroke-width="2" />
<line x1="20" y1="187" x2="20" y2="203" stroke="#333333" stroke-width="2" />
<line x1="880" y1="187" x2="880" y2="203" stroke="#333333" stroke-width="2" />
<text x="450" y="218" text-anchor="middle" font-size="12" fill="#111111">Cycle time (object NMT_CycleLen_U32, in microseconds)</text>
<rect x="20" y="240" width="14" height="14" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="40" y="252" font-size="11" fill="#111111">MN transmits</text>
<rect x="150" y="240" width="14" height="14" fill="#d4edda" stroke="#2e7d32" />
<text x="170" y="252" font-size="11" fill="#111111">CN transmits (multicast PRes)</text>
<rect x="360" y="240" width="14" height="14" fill="#ffe5b4" stroke="#b26a00" />
<text x="380" y="252" font-size="11" fill="#111111">Invited asynchronous sender</text>
</svg>

#### Frame Types and Format

All POWERLINK frames use EtherType `0x88AB`, followed by a 3-byte POWERLINK header: MessageType, Destination node ID, Source node ID.

| Frame | MessageType | Direction | Addressing | Purpose |
| --- | --- | --- | --- | --- |
| SoC | 0x01 | MN to all | Multicast | Starts the cycle, carries sync info (flags, optional NetTime, RelativeTime) |
| PReq | 0x03 | MN to one CN | Unicast | Delivers output PDO data to a CN and polls it |
| PRes | 0x04 | CN (or MN) to all | Multicast | Delivers input PDO data, visible to the MN and to all other nodes |
| SoA | 0x05 | MN to all | Multicast | Grants the asynchronous slot, with a requested service ID |
| ASnd | 0x06 | Any node | Unicast or broadcast | Asynchronous data: identification, status, NMT, SDO |

Notes on frame behavior:

- **PRes is multicast.** Any other CN can consume PRes data from a peer without a second transmission. This enables CN-to-CN cross traffic with no extra bandwidth cost.
- **SoA service IDs** include `NO_SERVICE`, `IDENT_REQUEST`, `STATUS_REQUEST`, `NMT_REQUEST_INVITE`, and `UNSPECIFIED_INVITE`. The invited node may then send an ASnd frame or, for `UNSPECIFIED_INVITE`, a legacy Ethernet frame such as UDP/IP.
- **ASnd service IDs** include identification response, status response, NMT request, NMT command, and SDO.
- **Flags** in PReq and PRes include Ready (RD, meaning PDO data is valid), Exception New (EN), Request to Send (RS), Priority (PR), and Multiplexed Slot (MS).
- **Multicast MAC addresses** for SoC, PRes, SoA, and ASnd are in the `01:11:1E:00:00:xx` range.

#### Cycle Optimizations

- **Multiplexed cycles:** slow CNs (for example, temperature sensors) can be assigned to a multiplexed class and polled only once every n cycles (object `MultiplCycleAssign`, with the cycle count configured via `NMT_CycleTiming_REC`). This frees time in the fast cycles for time-critical axes.
- **Prescaled slot:** the SoC carries a Prescaled Slot (PS) flag so that nodes with a prescaler can identify the cycle in which they are to be active.
- **PollResponse Chaining (PRC):** defined in the extension specifications (DS 302 series, along with high-availability extensions). It lets a segment of CNs answer in a chain, with a single PReq to the first node followed by consecutive PRes frames, so that per-node PReq overhead is removed. Availability depends on specification and device support.

#### Network Management (NMT) State Machine

The MN and each CN run NMT state machines inspired by the CANopen NMT. The MN decides when each CN advances. The CN state machine is summarized below.

```mermaid
stateDiagram-v2
    [*] --> NMT_CS_NOT_ACTIVE
    NMT_CS_NOT_ACTIVE --> NMT_CS_PRE_OPERATIONAL_1 : "POWERLINK frame (SoA or SoC) received"
    NMT_CS_NOT_ACTIVE --> NMT_CS_BASIC_ETHERNET : "Timeout, no POWERLINK traffic seen"
    NMT_CS_PRE_OPERATIONAL_1 --> NMT_CS_PRE_OPERATIONAL_2 : "SoC received, MN starts configuration"
    NMT_CS_PRE_OPERATIONAL_2 --> NMT_CS_READY_TO_OPERATE : "NMTEnableReadyToOperate"
    NMT_CS_READY_TO_OPERATE --> NMT_CS_OPERATIONAL : "NMTStartNode"
    NMT_CS_OPERATIONAL --> NMT_CS_STOPPED : "NMTStopNode"
    NMT_CS_STOPPED --> NMT_CS_PRE_OPERATIONAL_2 : "NMTEnterPreOperational2"
    NMT_CS_OPERATIONAL --> NMT_CS_PRE_OPERATIONAL_1 : "Loss of SoC / cycle error"
    NMT_CS_READY_TO_OPERATE --> NMT_CS_NOT_ACTIVE : "NMTResetCommunication"
    NMT_CS_BASIC_ETHERNET --> NMT_CS_PRE_OPERATIONAL_1 : "POWERLINK frame received"
```

State summary:

- **NOT_ACTIVE:** the node listens for POWERLINK traffic. If none appears, it falls back to Basic Ethernet mode, where it behaves as a plain Ethernet node.
- **PRE_OPERATIONAL_1:** only asynchronous communication. The MN identifies the node and reads its configuration (identification, device type, and so on).
- **PRE_OPERATIONAL_2:** the node takes part in the cyclic schedule, but PDO data is not yet valid. The MN downloads configuration, typically via SDO.
- **READY_TO_OPERATE:** configuration is complete, and the node signals readiness.
- **OPERATIONAL:** PDO data is valid and the node participates fully in the cyclic exchange.
- **STOPPED:** the node is excluded from cyclic exchange but still answers asynchronous requests.

The MN has its own set of states (for example `MS_NOT_ACTIVE`, `MS_PRE_OPERATIONAL_1`, `MS_PRE_OPERATIONAL_2`, `MS_READY_TO_OPERATE`, `MS_OPERATIONAL`, `MS_BASIC_ETHERNET`) and steps the whole segment through them.

#### Application Layer: Object Dictionary, PDO, SDO

POWERLINK reuses the CANopen application layer model (EPSG DS 301):

- **Object Dictionary (OD):** every parameter and process variable is an object addressed by a 16-bit index and an 8-bit sub-index.
- **PDO (Process Data Object):** cyclic process data carried in PReq (outputs to the CN, RPDO from the CN's perspective) and PRes (inputs from the CN, TPDO). The mapping lives in dedicated OD entries (communication parameters at `0x1400` and `0x1800`, mapping parameters at `0x1600` and `0x1A00`).
- **SDO (Service Data Object):** acyclic, confirmed access to any OD entry. In POWERLINK it is carried either in ASnd frames or in UDP/IP.
- **Selected configuration objects:**
  - `0x1006 NMT_CycleLen_U32`: cycle length in µs.
  - `0x1F81 NMT_NodeAssignment_AU32`: which nodes the MN manages and how.
  - `0x1F98 NMT_CycleTiming_REC`: contains payload limits, response latency (`PresMaxLatency`), asynchronous MTU, multiplexed cycle count, and prescaler.
- **Device profiles:** CiA 401 (generic I/O) and CiA 402 (drives and motion control) are commonly mapped on top. A CiA 402 drive, for example, exposes a controlword, statusword, target position, and actual position as PDO-mappable objects.

#### Device Description and Configuration Files

- **XDD (XML Device Description):** vendor-supplied file that lists a device's objects and capabilities.
- **XDC (XML Device Configuration):** an XDD extended with the chosen configuration values.
- **CDC (Concise Device Configuration):** a compact binary configuration, typically `mnobd.cdc`, generated by a configuration tool from the XDDs of all nodes. The MN stores it and uses it to configure the network during start-up.

openCONFIGURATOR is an open-source tool that imports XDD files, lets you assign nodes and PDO mappings, and produces the CDC and process-image header files used by an openPOWERLINK application.

#### Time Synchronization

- The SoC frame is the common cyclic timing reference. All nodes can lock their local cycle to its arrival.
- The SoC can carry an optional **NetTime** and a **RelativeTime** value, which allows absolute and relative time distribution when needed.
- Sub-microsecond synchronization jitter is a commonly advertised capability, though actual results depend on silicon, timestamping hardware, and network size [Unverified].
- PRes timing is bounded by the configured maximum response latency, so a missing response is detected within a known timeout.

#### Topologies and Physical Layer

- 100BASE-TX or 100BASE-FX over standard Ethernet cabling.
- **Hubs and daisy chains:** POWERLINK traditionally uses repeater hubs rather than switches in the real-time segment, because hubs add small, constant, predictable delay. Most CNs have two ports with an integrated hub, which allows line (daisy-chain) topology without external infrastructure. Tree and star topologies also work.
- **Switches:** a switch can be used in a real-time segment only if its store-and-forward delay is accounted for in the timing configuration. Switches are more commonly used to connect non-real-time parts of a plant.
- **Depth:** the cumulative hub and cable delay between the MN and the farthest CN is added into the PRes timeout and cycle budget. Common design guidance limits the number of cascaded hubs (a figure around 10 is often cited) [Inference]. Check the DS 301 timing rules and component data for the actual limit.

#### Redundancy and Safety

- **Redundancy:** the extension specifications describe Managing Node redundancy (a standby MN monitors the active MN and takes over on failure) and media or cable redundancy. These need support from every device in the redundant path.
- **openSAFETY:** a vendor-neutral safety protocol (IEC 61784-3-13) that follows the black-channel principle. Safety frames are embedded in standard PDO payloads, and the safety layer does not depend on the integrity of the transport. A Safety Configuration Manager (SCM) configures safety nodes.

#### Timing Budget

Frame transmission time on Fast Ethernet, counting frame bytes from destination MAC through FCS and adding 8 bytes of preamble/SFD and 12 bytes of inter-frame gap (IFG):

$$t_{frame}(n) = 80\,\text{ns} \times (n + 20)$$

The minimum Ethernet frame is 64 bytes, so $t_{frame}(64) = 6.72\,\mu s$. The maximum frame is 1518 bytes, so $t_{frame}(1518) = 123.04\,\mu s$.

The minimum POWERLINK cycle is bounded below by:

$$T_{cycle} \ge t_{SoC} + \sum_{i=1}^{N}\left(t_{PReq,i} + t_{PRes,i} + t_{lat,i}\right) + t_{SoA} + t_{async}$$

where $t_{lat,i}$ combines hub and cable propagation delay plus CN turnaround time for node $i$, and $t_{async}$ is the time reserved for the largest asynchronous frame.

**Example**

A segment with $N = 16$ CNs, each exchanging a 16-byte payload in each direction.

- PReq and PRes frames are both padded to the 64-byte minimum, so each takes $6.72\,\mu s$.
- Assuming an average latency (propagation plus CN turnaround) of $3\,\mu s$ per CN [Inference]:

$$t_{node} = 6.72 + 6.72 + 3 \approx 16.4\,\mu s$$



$$\sum_{i=1}^{16} t_{node,i} \approx 262\,\mu s$$

- SoC and SoA are each $6.72\,\mu s$.
- A maximum-size asynchronous frame reserves $123\,\mu s$.

$$T_{cycle,min} \approx 262 + 6.72 + 6.72 + 123 \approx 399\,\mu s$$

A practical configuration would round this up to a 500 µs cycle, leaving idle margin. Shrinking the asynchronous MTU, multiplexing slow nodes, or using PollResponse Chaining would shorten the cycle.

**Output**

```text
N = 16 CNs, 16-byte PDO each way
Isochronous phase   ~ 275 us
Asynchronous phase  ~ 130 us (max-size frame)
Minimum cycle       ~ 400 us
Chosen cycle        500 us
```

#### Implementation: openPOWERLINK

openPOWERLINK has a layered, modular architecture:

- **User layer:** the application interface, event handling, SDO, OD, and process image access.
- **Kernel layer:** the real-time Data Link Layer (DLL), NMT, PDO handling, and the Ethernet driver.
- **Platform targets:** Linux (user-space daemon with kernel drivers, or pcap for non-real-time use), Windows (NDIS-based), and embedded and FPGA-based dual-processor designs where the kernel layer runs on a separate core or soft CPU. Availability varies by release.

A minimal MN application follows this shape. This is simplified, illustrative pseudo-C, and function names and structure fields differ across stack versions, so consult the headers of the release in use.

```c
#include <oplk/oplk.h>

static tOplkError processEvent(tOplkApiEventType eventType_p,
                               const tOplkApiEventArg* pEventArg_p,
                               void* pUserArg_p);
static tOplkError processSync(void);

int main(void)
{
    tOplkApiInitParam initParam;
    tOplkError        ret;

    memset(&initParam, 0, sizeof(initParam));
    initParam.sizeOfInitParam = sizeof(initParam);
    initParam.nodeId          = 240;                    /* Managing Node */
    initParam.ipAddress       = (0xC0A86400 | 240);     /* 192.168.100.240 */
    initParam.subnetMask      = 0xFFFFFF00;
    initParam.cycleLen        = 500;                    /* microseconds */
    initParam.pfnCbEvent      = processEvent;           /* NMT, SDO, error events */
    initParam.pfnCbSync       = processSync;            /* called once per cycle */

    ret = oplk_initialize();
    ret = oplk_create(&initParam);

    /* load mnobd.cdc generated by the configuration tool */
    ret = oplk_setCdcFilename("mnobd.cdc");

    /* allocate and link the process image generated from the CDC */
    ret = oplk_allocProcessImage(sizeof(PI_IN), sizeof(PI_OUT));

    /* start the NMT state machine, which brings the segment up */
    ret = oplk_execNmtCommand(kNmtEventSwReset);

    /* main loop handles events, shutdown, and diagnostics */
    /* ... */

    ret = oplk_shutdown();
    return 0;
}

static tOplkError processSync(void)
{
    oplk_exchangeProcessImageOut();   /* publish outputs (to PReq) */
    /* run control algorithm here, bounded by the cycle time */
    oplk_exchangeProcessImageIn();    /* consume inputs (from PRes) */
    return kErrorOk;
}
```

**Commissioning workflow**

1. Collect the XDD files for all devices.
2. Import them into the configuration tool and assign node IDs.
3. Define PDO mappings and cycle time.
4. Generate the CDC and process-image header.
5. Build the MN application and deploy the CDC.
6. Power on the segment and watch the nodes step through the NMT states.
7. Capture traffic with Wireshark (dissector filter `epl`) and verify the cycle timing and PRes latencies.

---

### SERCOS III

#### Origins and Ecosystem

SERCOS began as a fiber-optic serial interface between controls and drives, standardized as IEC 61491 (SERCOS I and II). SERCOS III, introduced in the mid-2000s, keeps the SERCOS application model (IDN parameters, drive profiles, communication phases) and replaces the optical ring with Fast Ethernet. It is maintained by Sercos International e.V., which also runs conformance and certification programs. Typical applications are CNC machine tools, printing, packaging, and robotics, where many servo axes must be tightly synchronized.

#### Topology and Redundancy

Each SERCOS III device has two Ethernet ports (P1 and P2) and contains integrated forwarding hardware. The master also has two ports. Supported topologies:

- **Line:** the last device has an unused port and reflects telegrams back toward the master.
- **Ring:** the last device connects back to the master's second port. The master sends identical telegram sets out of both ports (primary and secondary channels), so each device is reachable from both directions.
- **Redundancy behavior:** if a cable breaks in a ring, the ring degenerates into two lines. Because both channels already carry the same data, cyclic communication is designed to continue without a lost cycle. The master detects the break from link status and telegram flow. Exact recovery behavior depends on the implementation [Unverified].

SERCOS III does not use external switches or hubs in the real-time path. Branching or star layouts need special coupling devices and are not part of the core ring and line model.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">SERCOS III Ring Topology with Dual-Channel Telegrams (svg_diagram)</text>
<rect x="40" y="90" width="120" height="90" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="100" y="130" text-anchor="middle" font-size="14" fill="#111111">Master</text>
<text x="100" y="150" text-anchor="middle" font-size="11" fill="#111111">(controller)</text>
<text x="168" y="124" font-size="11" fill="#111111">P1</text>
<text x="108" y="196" font-size="11" fill="#111111">P2</text>
<rect x="260" y="90" width="100" height="90" fill="#d4edda" stroke="#2e7d32" />
<text x="310" y="140" text-anchor="middle" font-size="13" fill="#111111">Slave 1</text>
<rect x="430" y="90" width="100" height="90" fill="#d4edda" stroke="#2e7d32" />
<text x="480" y="140" text-anchor="middle" font-size="13" fill="#111111">Slave 2</text>
<rect x="600" y="90" width="100" height="90" fill="#d4edda" stroke="#2e7d32" />
<text x="650" y="140" text-anchor="middle" font-size="13" fill="#111111">Slave 3</text>
<path d="M160,130 H260" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M360,130 H430" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M530,130 H600" stroke="#333333" stroke-width="2" fill="none" marker-end="url(#arr)" />
<path d="M100,180 V240 H760 V150 H700" stroke="#b26a00" stroke-width="2" fill="none" marker-end="url(#arr)" />
<text x="360" y="80" text-anchor="middle" font-size="12" fill="#111111">Primary telegrams (MDT/AT) from P1</text>
<text x="430" y="262" text-anchor="middle" font-size="12" fill="#111111">Secondary telegrams (same content) from P2, opposite direction</text>
<text x="450" y="288" text-anchor="middle" font-size="11" fill="#111111">A single cable break turns the ring into two lines; both channels still reach every slave</text>
</svg>

#### Communication Cycle

A SERCOS III cycle is time-sliced into a real-time part and a non-real-time part:

- **MDT (Master Data Telegram), up to four per cycle (MDT0 to MDT3):** carries command values, device control words, and service channel data from the master to the slaves.
- **AT (Acknowledge Telegram, also called Amplifier Telegram), up to four per cycle (AT0 to AT3):** sent by the master as an empty, pre-formatted frame. Each slave inserts its feedback values and status into its reserved position as the frame passes through. This **on-the-fly insertion** is done in hardware and gives SERCOS III its low forwarding latency.
- **UCC (Unified Communication Channel):** a window at the end of the cycle for standard Ethernet frames (TCP/IP, UDP, HTTP, FTP, and so on). Real-time telegrams have priority, and non-real-time frames are only forwarded inside the UCC window. This protocol layer for IP services is also referred to as Sercos Internet Protocol Services (SIP).

Supported cycle times range from 31.25 µs up to 65 ms. The common values are 31.25 µs, 62.5 µs, 125 µs, and 250 µs, then multiples of 250 µs up to 65 ms. Synchronization jitter is specified to be below 1 µs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" width="900" height="230" font-family="Arial, Helvetica, sans-serif">
<rect width="900" height="230" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">SERCOS III Communication Cycle (svg_diagram)</text>
<rect x="20" y="60" width="130" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="85" y="82" text-anchor="middle" font-size="13" fill="#111111">MDT0</text>
<text x="85" y="98" text-anchor="middle" font-size="10" fill="#111111">MST + commands</text>
<rect x="155" y="60" width="130" height="50" fill="#cfe2ff" stroke="#1f4e8c" />
<text x="220" y="90" text-anchor="middle" font-size="13" fill="#111111">MDT1</text>
<rect x="300" y="60" width="130" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="365" y="82" text-anchor="middle" font-size="13" fill="#111111">AT0</text>
<text x="365" y="98" text-anchor="middle" font-size="10" fill="#111111">slaves insert feedback</text>
<rect x="435" y="60" width="130" height="50" fill="#d4edda" stroke="#2e7d32" />
<text x="500" y="90" text-anchor="middle" font-size="13" fill="#111111">AT1</text>
<rect x="580" y="60" width="300" height="50" fill="#eeeeee" stroke="#777777" stroke-dasharray="5,3" />
<text x="730" y="82" text-anchor="middle" font-size="13" fill="#111111">UCC</text>
<text x="730" y="98" text-anchor="middle" font-size="10" fill="#111111">non-real-time IP traffic window</text>
<line x1="20" y1="135" x2="565" y2="135" stroke="#333333" stroke-width="2" />
<text x="292" y="155" text-anchor="middle" font-size="12" fill="#111111">Real-time channel (RTC)</text>
<line x1="580" y1="135" x2="880" y2="135" stroke="#333333" stroke-width="2" />
<text x="730" y="155" text-anchor="middle" font-size="12" fill="#111111">Non-real-time channel (NRT)</text>
<path d="M300,200 V112" stroke="#b26a00" stroke-width="2" fill="none" marker-end="url(#arr2)" />
<text x="305" y="215" font-size="11" fill="#111111">t1: AT0 transmission start</text>
<text x="20" y="215" font-size="11" fill="#111111">Cycle start (MST sync)</text>
<text x="880" y="215" text-anchor="end" font-size="11" fill="#111111">Next cycle</text>
</svg>

#### Telegram Structure

SERCOS III telegrams use EtherType `0x88CD` and a broadcast destination address. Conceptually, each real-time telegram contains:

- **MST (Master Synchronization Telegram) field:** a short header with the telegram type, communication phase, cycle counter, and a CRC. Slaves use its arrival as the timing reference to synchronize their local clocks to the master cycle.
- **Per-slave Device Control (in MDT) and Device Status (in AT):** a 16-bit word per device, commonly called C-DEV and S-DEV.
- **Service Channel (SVC):** a small container per device per cycle, used for acyclic parameter access (reading and writing IDNs). Because only a few bytes move per cycle, a larger parameter transfer takes multiple cycles.
- **Real-Time Data (RTD):** the cyclic connection data, such as command values in the MDT and feedback values in the AT.
- **FCS:** the standard Ethernet frame check sequence.

The exact field widths, offsets, and header layout are defined in the specification. The Sercos parameters `S-0-1009` (Device Control offset in MDT) and `S-0-1011` (Device Status offset in AT) tell each slave where its data sits.

#### Communication Phases

SERCOS III starts up through a sequence of Communication Phases (CP0 to CP4). Phase transitions are driven by the master and, in the later phases, require the slaves to pass transition checks.

```mermaid
flowchart LR
    CP0["CP0: MST only, link and topology detection"] --> CP1["CP1: slave scan, addressing, identification"]
    CP1 --> CP2["CP2: timing and communication parameterization"]
    CP2 --> CP3["CP3: connection and application parameterization"]
    CP3 -->|"CP3 transition check passed"| CP4["CP4: cyclic operation"]
    CP4 -->|"Communication error or master command"| CP0
```

- **CP0:** the master sends only MST telegrams. Slaves check their links, and the master learns the topology (line or ring).
- **CP1:** the master scans and addresses slaves. Each slave has a topology address (derived from its position) and a configurable Sercos address (in the range 1 to 511, parameter `S-0-1040`).
- **CP2:** communication timing and non-real-time (IP) settings are configured, for example the cycle time (`S-0-1002`) and the timing parameters for the real-time channel.
- **CP3:** connections and application parameters are configured and the transition to CP4 is checked. Transition check commands use the IDNs `S-0-0127` (CP3 transition check) and `S-0-0128` (CP4 transition check).
- **CP4:** full cyclic operation. Drives can be enabled and controlled.
- **Hot-plug:** during CP4 the specification provides hot-plug phases that allow the master to add devices during operation without stopping the cycle (naming and behavior per the specification version in use).

#### The IDN Parameter Model

SERCOS describes every parameter as an **IDN (Identification Number)**. A 16-bit IDN encodes:

- A type bit: **S** (standard, defined by the Sercos specification) or **P** (product-specific, defined by the device vendor).
- A 3-bit parameter set number (0 to 7).
- A 12-bit data block number (0 to 4095).

Structured IDNs add instance and element indices, written as `S-0-1050.x.y`. Each IDN has seven data block elements:

| Element | Content |
| --- | --- |
| 1 | IDN |
| 2 | Name |
| 3 | Attribute (data type, scaling, access rights) |
| 4 | Unit |
| 5 | Minimum value |
| 6 | Maximum value |
| 7 | Operation data (the actual value) |

Examples of commonly used standard IDNs:

| IDN | Meaning |
| --- | --- |
| `S-0-0036` | Velocity command value |
| `S-0-0047` | Position command value |
| `S-0-0040` | Velocity feedback value 1 |
| `S-0-0051` | Position feedback 1 value |
| `S-0-0134` | Master control word |
| `S-0-0135` | Drive status word |
| `S-0-1002` | Communication cycle time (tScyc) |
| `S-0-1006` | AT0 transmission starting time (t1) |
| `S-0-1007` | Synchronization time (t2) |
| `S-0-1008` | Command value valid time (t3) |
| `S-0-1040` | Sercos address |
| `S-0-1050.x.y` | Connection configuration (structured IDN) |

Verify IDN numbers and element layouts against the current Sercos parameter specification before relying on them in a design.

Access to IDNs happens in two ways:

- **Cyclic:** IDNs mapped into a real-time connection are exchanged every cycle.
- **Acyclic via SVC:** any IDN can be read or written through the service channel, including procedure commands (such as transition checks) that run on the slave and report completion.

#### Connections and Cross Communication

Cyclic data exchange is organized as **connections**, defined through the `S-0-1050.x.y` IDN family. Each connection has one producer and one or more consumers, a defined length, and a telegram assignment (which MDT or AT it travels in). Connections also carry a connection control word that signals validity and allows the consumer to detect lost or stale data.

Beyond master-to-slave and slave-to-master connections, SERCOS III supports:

- **Cross Communication (CC):** slave-to-slave data exchange within the same ring. A slave produces data into an AT, and another slave reads it in the same cycle, without a detour through the master.
- **Controller-to-Controller (C2C):** synchronized data exchange between two or more Sercos masters, for coordinating multiple machine sections.

#### Synchronization and Timing Parameters

Slaves and master align on the MST. Because each device adds a small forwarding delay, the master measures the delay along the ring or line (via a delay measurement procedure such as `S-0-1024`) and communicates the offsets, so each slave can compensate its sampling and actuation instants. The key timing parameters are:

- **t1:** the instant (relative to cycle start) at which the AT0 transmission starts.
- **t2:** the synchronization time.
- **t3:** the instant at which received command values become valid.
- **Other timing instants** such as feedback capture and the minimum feedback processing time are also defined as IDNs, and the master calculates and distributes them during CP2.

The goal is that all axes apply new command values at the same instant (t3) and capture feedback at the same instant, regardless of position in the ring.

#### Profiles

SERCOS III defines **function-specific profiles (FSP)**:

- **FSP Drive:** servo and drive control, including operating modes such as torque, velocity, and position control, with the control word and status word as the state-machine interface.
- **FSP I/O:** digital and analog I/O devices.
- **FSP Encoder:** standalone encoder devices.

The drive profile is part of the IEC 61800-7 series (generic interface and use of profiles for power drive systems), which also provides mappings for CANopen, CIP Motion, PROFIdrive, and others. This lets control software describe a drive in a protocol-neutral way.

#### Safety, Energy, and IP Services

- **Safety:** CIP Safety on Sercos reuses the CIP Safety protocol as a black-channel layer over the Sercos transport (IEC 61784-3-16).
- **Energy:** the Sercos Energy profile standardizes energy-related data for drives and machines (energy monitoring and standby modes).
- **IP services:** standard IP services (web servers, FTP, SNMP, diagnostics) run in the UCC. Their throughput depends on the UCC window size and the cycle time, so large transfers are slow on short cycles.

#### Implementation

- **Master:** implemented either in hardware (FPGA, Sercos master ASIC, or multi-protocol communication controllers such as Hilscher netX) or as a software master running on a standard NIC under a real-time operating system or real-time extensions. A software master needs a driver or OS path with bounded latency, and achievable cycle times depend on that platform [Inference].
- **Slave:** requires dedicated hardware because telegrams must be processed on the fly. Common options are Sercos IP cores for FPGAs and multi-protocol controllers or ASICs that include a Sercos III slave. A standard Ethernet controller cannot implement a SERCOS III slave at the specified performance.
- **Engineering tools:** vendor engineering environments (for example Bosch Rexroth IndraWorks) and vendor-neutral Sercos tools handle device description, topology scan, connection configuration, and diagnosis.

**Commissioning workflow**

1. Wire the ring or line and connect master P1 and P2.
2. Power on and run the topology scan (CP0, CP1) to discover all devices.
3. Assign Sercos addresses where the default topology order is not wanted.
4. Choose the communication cycle time and let the tool compute the timing parameters.
5. Configure connections and map the cyclic IDNs.
6. Run CP2, CP3, and the transition checks, and move to CP4.
7. Enable drives with the master control word and verify synchronization.
8. Capture traffic with Wireshark (dissector filter `sercosiii`) to inspect telegram timing and errors.

#### Timing Budget

The cycle must contain all MDTs, all ATs, the minimum UCC window, and the propagation delay through the ring:

$$t_{Scyc} \ge \sum_{k} t_{MDT_k} + \sum_{k} t_{AT_k} + t_{UCC,min} + t_{prop}$$

where the propagation term is approximately:

$$t_{prop} \approx N \times (t_{PHY} + t_{fwd}) + t_{cable}$$

with $N$ devices, per-device PHY delay $t_{PHY}$, internal forwarding delay $t_{fwd}$, and total cable delay $t_{cable}$.

**Example**

16 servo axes, each with:

- MDT per axis: 2 bytes (C-DEV) + 4 bytes (SVC, assumed) + 8 bytes (command values) = 14 bytes.
- AT per axis: 2 bytes (S-DEV) + 4 bytes (SVC, assumed) + 8 bytes (feedback values) = 14 bytes.

Payload per telegram: $16 \times 14 = 224$ bytes. Assuming roughly 40 bytes of header, FCS, and framing overhead (the exact value depends on the telegram format) and adding the 20 bytes of preamble and IFG:

$$t_{MDT} \approx 80\,\text{ns} \times (224 + 40 + 20) \approx 22.7\,\mu s$$



$$t_{AT} \approx 22.7\,\mu s$$

If the ring delay is about $11\,\mu s$ (assuming roughly 0.7 µs per device, which is a rough estimate that depends on the hardware) [Inference]:

$$t_{MDT} + t_{AT} + t_{prop} \approx 22.7 + 22.7 + 11 \approx 56\,\mu s$$

That leaves about $69\,\mu s$ for the UCC in a $125\,\mu s$ cycle, enough for one standard frame of roughly 700 bytes. A 62.5 µs cycle would not fit this configuration.

**Output**

```text
16 axes, 14 B per axis per telegram direction
MDT                ~ 23 us
AT                 ~ 23 us
Ring propagation   ~ 11 us (estimate)
Real-time total    ~ 56 us
Cycle 125 us       -> UCC window ~ 69 us
```

---

### Comparison

| Aspect | POWERLINK | SERCOS III |
| --- | --- | --- |
| Access method | Master polls each node (PReq/PRes) | Master sends MDT; slaves insert data into AT on the fly |
| Frames per node per cycle | 2 (PReq and PRes) | Shared telegrams, no per-node frame |
| Efficiency with many small payloads | Lower: per-node frame overhead | Higher: data from all nodes packed in a few frames |
| Typical minimum cycle | Around 100 µs advertised for small networks [Unverified]; common practice 200 µs to a few ms | 31.25 µs minimum, common 125 µs to 1 ms |
| Maximum nodes | 240 (239 CNs plus MN) | Up to 511 slaves |
| Topologies | Star, tree, line (hubs, integrated hubs) | Line and ring |
| Redundancy | MN redundancy and media redundancy via extensions | Native ring redundancy, dual-channel telegrams |
| Slave-to-slave data | PRes multicast cross traffic | Cross Communication (CC) through AT |
| Synchronization | SoC-based, optional NetTime | MST-based with delay compensation |
| Application layer | CANopen-style OD, PDO, SDO, CiA profiles | IDN parameters, FSP profiles, IEC 61800-7 |
| Non-real-time traffic | Asynchronous phase (one frame per cycle) | UCC window (multiple frames) |
| Master requirement | Software possible on standard Ethernet (bounded by OS) | Software master possible with RT support; hardware for fastest cycles |
| Slave hardware | Software possible for slower cycles; FPGA or ASIC for fast cycles | Dedicated hardware required |
| Safety | openSAFETY | CIP Safety on Sercos |
| Specification model | Open specification and open-source stack | Specification and conformance through Sercos International |

---

### System Architecture and Design Guidance

#### Selection Criteria

```mermaid
flowchart TD
    A["Start: motion or I/O network requirement"] --> B{"Cycle time below about 125 us or many tightly coupled axes?"}
    B -->|"Yes"| C["SERCOS III: compact telegrams, strong sync"]
    B -->|"No"| D{"Star or tree layout, open-source stack, or CANopen ecosystem needed?"}
    D -->|"Yes"| E["POWERLINK: flexible topology, open stack"]
    D -->|"No"| F{"Native ring redundancy required?"}
    F -->|"Yes"| C
    F -->|"No"| G["Either: decide on vendor ecosystem, tooling, and device availability"]
```

Practical considerations beyond protocol features:

- **Device ecosystem:** check that the drives, I/O, and safety devices you need exist for the chosen protocol. This often decides the choice.
- **Controller platform:** the PLC or motion controller may only support one of the two natively.
- **Toolchain and licensing:** compare engineering tools, certification effort, and per-node silicon cost.
- **Team skills:** CANopen experience transfers to POWERLINK, and IDN and drive-profile experience transfers to SERCOS III.

#### Cycle Time Budgeting

1. Derive the required control-loop frequency from the slowest control loop that must close over the network (for example, position loop at 250 µs).
2. Choose the communication cycle as an integer divisor or multiple of the control loop time, so that command values arrive deterministically each loop.
3. Compute the real-time load with the formulas above, and keep headroom (a common guideline is to leave at least 10 to 20 percent of the cycle unused) [Inference].
4. Reserve a sufficient window for non-real-time traffic (asynchronous phase or UCC) so that diagnostics and parameter access do not starve.

#### Network Design Rules

- Keep non-real-time devices (laptops, cameras, enterprise network) out of the real-time ring or segment, and connect them through a defined gateway, router node, or the UCC and asynchronous channel.
- Use industrial-grade cabling and connectors, and respect maximum segment lengths of the physical layer (100 m for copper Fast Ethernet).
- For POWERLINK, account for hub and cable delay between the MN and the farthest CN when setting response timeouts.
- For SERCOS III rings, plan the cable routing so that a single physical event is unlikely to cut both directions of the ring.
- Document node IDs and Sercos addresses to simplify device replacement.

#### Diagnostics and Maintenance

- Use frame capture (Wireshark with the `epl` or `sercosiii` dissector) from a mirrored port or an inline tap that does not alter timing.
- Monitor per-port error counters and cycle-loss counters. In SERCOS III, per-port error counters are available as IDNs. In POWERLINK, status response frames and error history objects report errors.
- Plan device replacement: POWERLINK nodes are identified by node ID and verified against the configuration, while SERCOS III devices are identified by topology address and Sercos address and configured through the parameter model.

#### Gateways and Migration

- Bridging to other fieldbuses is usually done at the controller level, not at the wire level. Mapping cyclic data between protocols in a gateway adds latency and a decoupling of cycles.
- Migrating from SERCOS II to SERCOS III keeps the IDN-based parameter model, which eases porting of drive configurations.
- POWERLINK migration from CANopen can reuse OD structures and device profiles.

#### Common Pitfalls

- Choosing a cycle time without budgeting for the asynchronous or UCC window, which leaves too little room for SDO or IP traffic.
- Putting a store-and-forward switch inside a POWERLINK real-time segment without accounting for its delay.
- Connecting a standard Ethernet device directly into a SERCOS III ring, which can disturb the real-time channel.
- Mixing devices that support different specification versions or optional features (PollResponse Chaining, hot-plug, redundancy) without verifying support on every device.
- Underestimating PRes or ring delay on long or deep topologies, causing sporadic cycle losses that appear only under load.
- Treating the vendor-advertised minimum cycle as a design value rather than validating it with the actual device mix and topology.

**Conclusion**

POWERLINK and SERCOS III both deliver deterministic, synchronized Ethernet communication for motion control, but they make different trade-offs. POWERLINK offers flexible topologies, an open specification and stack, and a CANopen-derived application model, at the cost of per-node polling overhead. SERCOS III offers very short cycles, efficient on-the-fly data exchange, native ring redundancy, and a mature drive-centric parameter model, at the cost of dedicated slave hardware and a more constrained topology. Selection in practice is driven by the required cycle time, the device ecosystem, the controller platform, and redundancy needs, and every design should validate its timing budget against the actual devices and topology.

**Related Topics**

- EtherCAT and Safety over EtherCAT (FSoE)
- PROFINET RT and IRT
- EtherNet/IP and CIP Motion
- CANopen and CiA 402 drive profile
- openSAFETY and CIP Safety
- IEC 61800-7 generic drive interface
- IEEE 802.1 Time-Sensitive Networking (TSN) and OPC UA over TSN
- IEEE 1588 Precision Time Protocol
- Ring redundancy protocols (MRP, PRP, HSR)
- Real-time Linux and software master design
- Wireshark-based fieldbus diagnostics

**Next Steps**

- Build a small openPOWERLINK MN and CN test setup and measure cycle jitter with and without hubs.
- Write a timing budget spreadsheet for both protocols, using the formulas above, for a target axis count.
- Study the Sercos communication phase transition checks and IDN connection configuration in the specification.
- Compare both protocols against EtherCAT and PROFINET IRT for a given machine architecture.