## IEC 61850 Overview and GOOSE Messaging


### Overview

IEC 61850 is the international standard series "Communication networks and systems for power utility automation." It was created to replace proprietary and point-oriented substation protocols with a vendor-neutral, object-oriented data model, a set of abstract communication services, and mappings to Ethernet-based protocols. Its initial focus was substation automation, but it has been extended to hydroelectric plants, wind turbines, distributed energy resources (DERs), power quality, synchrophasors, and inter-substation and control-center communication.

**GOOSE** (Generic Object Oriented Substation Event) is the IEC 61850 service for fast, peer-to-peer, event-driven exchange of status and trip information between intelligent electronic devices (IEDs). It replaces hardwired copper signals between relays (for example breaker failure initiation, interlocking, and blocking schemes) with Ethernet multicast messages.

**Key Points**

- IEC 61850 separates the **data model** (logical nodes, data objects, attributes), the **abstract services** (ACSI, Abstract Communication Service Interface), and the **communication mappings** (SCSM: MMS, GOOSE, Sampled Values).
- GOOSE is mapped directly onto **Ethernet layer 2** (EtherType 0x88B8) using multicast, bypassing IP, TCP, and UDP, to achieve transfer times of a few milliseconds.
- GOOSE uses a **publisher/subscriber** model with **unacknowledged, repeated transmission**, which trades acknowledgement for speed and detects loss through timeouts and sequence numbers.
- Configuration is engineered with **SCL (Substation Configuration Language)** XML files rather than manual point mapping.
- Edition differences (Ed. 1, Ed. 2, Ed. 2.1), vendor implementations, and utility practices vary; verify against the applicable standard parts and product documentation.

### Standard Structure

| Part | Title / Content |
| --- | --- |
| 61850-1 | Introduction and overview |
| 61850-2 | Glossary |
| 61850-3 | General requirements (environmental, EMC) |
| 61850-4 | System and project management |
| 61850-5 | Communication requirements for functions and device models |
| 61850-6 | Configuration description language for communication in electrical substations (SCL) |
| 61850-7-1 | Principles and models |
| 61850-7-2 | Abstract Communication Service Interface (ACSI) |
| 61850-7-3 | Common data classes |
| 61850-7-4 | Compatible logical node classes and data object classes |
| 61850-7-410 | Hydroelectric power plants |
| 61850-7-420 | Distributed energy resources |
| 61850-8-1 | Mappings to MMS (ISO 9506) and ISO/IEC 8802-3 (includes GOOSE) |
| 61850-9-2 | Sampled Values over ISO/IEC 8802-3 |
| 61850-9-3 | PTP power utility profile |
| 61850-10 | Conformance testing |
| 61850-90-x | Technical reports (for example 90-1 inter-substation, 90-5 synchrophasors and routable GOOSE/SV) |
| 61850-80-1 | Mapping to IEC 60870-5-101/104 |

### Architecture

#### Design Principles

| Principle | Description |
| --- | --- |
| Object orientation | Functions are decomposed into logical nodes with standardized names and data |
| Self-description | An IED can report its own data model to clients |
| Separation of data model and communication | The same model can be mapped to different protocols over time |
| Free allocation of functions | Logical nodes can reside in any device |
| Engineering by configuration | SCL describes the system so tools can generate device configuration |
| Interoperability | Conformance testing and standardized services support multi-vendor systems |

#### Communication Profiles

```mermaid
flowchart TD
    APP[Application: ACSI Services and Data Model] --> CS[Client/Server: MMS]
    APP --> GS[GOOSE Publisher/Subscriber]
    APP --> SV[Sampled Values Publisher/Subscriber]
    APP --> TS[Time Sync: SNTP / PTP]
    CS --> TCP[TCP port 102 / IP]
    GS --> L2A[Ethernet Layer 2 - EtherType 0x88B8]
    SV --> L2B[Ethernet Layer 2 - EtherType 0x88BA]
    TS --> UDP[UDP / IP or Ethernet Layer 2 PTP]
    TCP --> ETH[IEEE 802.3 Ethernet]
    L2A --> ETH
    L2B --> ETH
    UDP --> ETH
```

| Service | Communication Type | Transport | Typical Use |
| --- | --- | --- | --- |
| Reporting, control, read/write, logging, file transfer | Client/server | MMS over TCP/IP (port 102) | SCADA and engineering access |
| GOOSE | Publisher/subscriber, multicast | Ethernet layer 2 | Trips, interlocking, blocking |
| Sampled Values | Publisher/subscriber, multicast | Ethernet layer 2 | Digitized current and voltage |
| Time synchronization | Various | SNTP (UDP), PTP (IEEE 1588) | Timestamping, SV alignment |
| R-GOOSE / R-SV (IEC 61850-90-5) | Routable multicast | UDP/IP with security | Wide-area exchange |

### Data Model

#### Hierarchy

| Level | Description | Example |
| --- | --- | --- |
| Server / physical device | The IED with its network address | Feeder relay |
| Logical device (LD) | Group of logical nodes | `Protection`, `Control`, `Meas` |
| Logical node (LN) | Function building block with a four-letter class name | `XCBR1`, `PTOC1`, `MMXU1` |
| Data object (DO) | Named data within a logical node, typed by a common data class | `Pos`, `Op`, `A` |
| Data attribute (DA) | Individual value, quality, or timestamp | `stVal`, `q`, `t` |

An object reference follows the pattern `LDName/LNName.DOName.DAName`, for example `Protection/XCBR1.Pos.stVal`. Each attribute has a **functional constraint (FC)** describing its role.

| FC | Meaning |
| --- | --- |
| `ST` | Status information |
| `MX` | Measured value |
| `CO` | Control |
| `SP` | Setpoint |
| `CF` | Configuration |
| `DC` | Description |
| `SG` / `SE` | Setting group / editable setting group |
| `SV` | Substitution |
| `EX` | Extended definition |

#### Logical Node Groups

| Group | Letter | Examples |
| --- | --- | --- |
| System | L | `LLN0`, `LPHD` |
| Protection functions | P | `PDIS` (distance), `PTOC` (time overcurrent), `PDIF` (differential), `PTRC` (trip conditioning) |
| Protection related | R | `RREC` (auto-reclosing), `RBRF` (breaker failure) |
| Control | C | `CSWI` (switch controller), `CILO` (interlocking) |
| Measurement | M | `MMXU`, `MMTR` |
| Switchgear | X | `XCBR`, `XSWI` |
| Instrument transformers | T | `TCTR`, `TVTR` |
| Generic | G | `GGIO` |
| Supervisory | S | `SIML` and similar |

#### Quality and Time

Process values carry a **quality** attribute `q` (validity, detail quality bits, source, test, operator blocked) and a **timestamp** `t`, so consumers know whether data is trustworthy and when it changed.

| Validity | Meaning |
| --- | --- |
| `good` | Value valid |
| `invalid` | Value not valid (for example wiring or device fault) |
| `reserved` | Not used in normal operation |
| `questionable` | Value may be unreliable |

### GOOSE Messaging

#### Concept

A GOOSE publisher transmits a **dataset** (a list of data attributes, called FCDAs, or functionally constrained data attributes) whenever any member changes. Receivers, called subscribers, listen for the multicast address and extract values. There is no acknowledgement. Reliability comes from **retransmission**: after an event the publisher sends the message repeatedly with increasing intervals until a stable heartbeat rate is reached.

```mermaid
sequenceDiagram
    participant P as Publisher (Feeder Relay)
    participant N as Ethernet Network (VLAN, multicast)
    participant S1 as Subscriber A (Breaker IED)
    participant S2 as Subscriber B (Bus Protection)
    P->>N: GOOSE (stNum=1, sqNum=0) steady state heartbeat
    Note over P: Trip condition occurs, dataset changes
    P->>N: GOOSE (stNum=2, sqNum=0) immediate
    N->>S1: Deliver
    N->>S2: Deliver
    P->>N: GOOSE (stNum=2, sqNum=1) after T1
    P->>N: GOOSE (stNum=2, sqNum=2) after T2
    P->>N: GOOSE (stNum=2, sqNum=3) after T3 (approaching heartbeat)
    Note over P,S2: Retransmission interval increases to heartbeat interval
```

#### GOOSE Control Block and Dataset

| Element | Description |
| --- | --- |
| **GSE Control Block (GoCB)** | Configuration object in `LLN0` defining a GOOSE stream |
| `GoID` | Identifier string for the stream, carried in the message |
| `DatSet` | Reference to the dataset published |
| `ConfRev` | Configuration revision; incremented when the dataset or control block changes, letting subscribers detect mismatches |
| `NdsCom` | Needs commissioning flag (set when configuration is incomplete) |
| `GoEna` | Enable flag, controls whether the stream is published |
| `AppID` | 16-bit application identifier, used with the multicast address to distinguish streams |
| `DstAddress` | Destination multicast MAC address, VLAN ID, and priority |
| `MinTime`, `MaxTime` | Minimum (first retransmission) and maximum (heartbeat) intervals, defined in SCL |

Datasets should contain the minimum necessary signals. Large datasets increase frame size and processing time, and unrelated signals cause spurious state changes that trigger retransmission bursts.

#### GOOSE Frame Structure

A GOOSE frame is an Ethernet frame with an optional IEEE 802.1Q VLAN tag and an ASN.1 BER-encoded application payload.

| Field | Size / Value | Description |
| --- | --- | --- |
| Destination MAC | 6 bytes | Multicast, commonly `01-0C-CD-01-00-00` to `01-0C-CD-01-01-FF` |
| Source MAC | 6 bytes | Publisher's MAC address |
| 802.1Q tag | 4 bytes | TPID `0x8100`, priority (PCP), VLAN ID |
| EtherType | 2 bytes | `0x88B8` for GOOSE |
| APPID | 2 bytes | Application ID (range `0x0000` to `0x3FFF` for GOOSE) |
| Length | 2 bytes | Length of the APDU including header |
| Reserved 1 and 2 | 2 bytes each | Reserved (used in security extensions in some editions) |
| goosePdu | Variable | BER-encoded GOOSE PDU |

#### GOOSE PDU Fields

| Field | Description |
| --- | --- |
| `gocbRef` | Reference to the GSE control block that produced the message |
| `timeAllowedToLive` | Time in milliseconds the subscriber should wait for the next message before declaring loss |
| `datSet` | Dataset reference |
| `goID` | GOOSE identifier |
| `t` | Timestamp of the last state change |
| `stNum` | State number, incremented on every dataset change (starts at 1) |
| `sqNum` | Sequence number, incremented on each retransmission and reset to 0 on state change |
| `simulation` | Flag marking simulated or test messages |
| `confRev` | Configuration revision |
| `ndsCom` | Needs commissioning |
| `numDatSetEntries` | Number of entries in the dataset |
| `allData` | Encoded dataset values |

`stNum` and `sqNum` allow subscribers to distinguish a new event (higher `stNum`) from a retransmission (same `stNum`, higher `sqNum`), and to detect lost frames from gaps.

#### Retransmission Scheme

After a state change the publisher transmits immediately, then repeats with intervals that grow toward `MaxTime`. A common representation is exponential back-off:

$$T_{n} = \min\left(T_{min} \cdot 2^{\,n-1},\; T_{max}\right)$$

where $T_{min}$ is the first retransmission interval (for example 2 to 4 ms) and $T_{max}$ is the heartbeat interval (for example 1 to 60 s). The exact profile is implementation dependent, and some devices use fixed stepped sequences rather than a strict doubling.

The subscriber's supervision timer is derived from `timeAllowedToLive`, which is typically set to about twice the next expected retransmission interval:

$$T_{TAL} \approx 2 \times T_{next}$$

If no message arrives within $T_{TAL}$, the subscriber flags a GOOSE communication loss, sets associated quality to invalid, and applies its configured fallback behavior.

| Retransmission | Illustrative Interval |
| --- | --- |
| Event message | 0 ms (immediate) |
| 1st repeat | 2 ms |
| 2nd repeat | 4 ms |
| 3rd repeat | 8 ms |
| 4th repeat | 16 ms |
| Steady state | 1000 ms (heartbeat) |

#### Performance Classes

IEC 61850-5 defines transfer time classes, where transfer time includes the sender's processing, network transit, and receiver's processing.

| Class | Transfer Time | Typical Use |
| --- | --- | --- |
| TT6 | Above 1000 ms | Slow supervisory functions |
| TT5 | 1000 ms | Low-speed functions |
| TT4 | 500 ms | Automatic functions |
| TT3 | 100 ms | Operator commands |
| TT2 | 20 ms | Fast automation |
| TT1 | 10 ms | Interlocking |
| TT0 | 3 ms or less | Trip signals |

Message type 1A ("trip") requires TT0 or TT1 depending on performance class P1 (distribution) to P2/P3 (transmission). Values are drawn from the standard's performance classes, and utility requirements may be stricter. [Inference: exact numbers for each class should be confirmed in IEC 61850-5.]

### Networking Requirements for GOOSE

#### VLANs and Priority

| Practice | Rationale |
| --- | --- |
| Dedicated GOOSE VLAN (or several by function) | Contains multicast traffic and reduces the load on other devices |
| IEEE 802.1p priority 4 (commonly used default for GOOSE) | Places GOOSE ahead of best-effort traffic |
| Strict priority queuing on switches | Guarantees low queuing delay |
| Multicast MAC filtering / MMRP-like pruning | Delivers frames only to subscribers |
| Separate VLAN for MMS and engineering access | Prevents client/server traffic from interfering |

GOOSE uses layer 2 multicast without IP, so **IGMP snooping does not apply**. Filtering is done by static multicast MAC address entries, VLAN membership, or vendor multicast pruning features.

#### Redundancy

Protection-class GOOSE needs seamless failover:

| Method | Recovery | Comment |
| --- | --- | --- |
| PRP (IEC 62439-3) | Zero | Two independent LANs; duplicate frames discarded by the receiver |
| HSR (IEC 62439-3) | Zero | Ring; each frame sent in both directions |
| RSTP | Tens of ms to seconds | May cause GOOSE timeouts on reconvergence |
| MRP | About 10 to 200 ms | Ring; may still exceed strict trip times |

Publishers can also send GOOSE on two ports to independent networks, which combined with the retransmission scheme reduces the chance of message loss.

#### Bandwidth

Because frames are small and heartbeats slow, GOOSE bandwidth is low in steady state but can burst during events (for example a fault that triggers many signals simultaneously).

$$BW_{burst} = \sum_{i} \frac{N_{retx,i} \times S_{i} \times 8}{\Delta t}$$

where $N_{retx,i}$ is the number of retransmissions of stream $i$ during window $\Delta t$ and $S_{i}$ is the frame size in bytes. Typical frames are 100 to 300 bytes. Many streams switching together can create short bursts, so switch buffer depth and queue configuration matter.

#### Time and Sequence of Events

GOOSE messages carry a timestamp `t` from the publisher's clock. For sequence-of-events analysis across IEDs, clocks must be synchronized using SNTP, IRIG-B, or PTP. GOOSE does not itself provide time synchronization.

### Configuration with SCL

#### File Types

| File | Purpose |
| --- | --- |
| ICD | IED capability description (vendor-supplied) |
| SSD | System specification (single-line and required logical nodes) |
| SCD | Full system configuration with communication, datasets, and subscriptions |
| CID | Configured IED description for download to one device |
| IID | Instantiated IED description |
| SED | System exchange description between projects |

#### Engineering Workflow

```mermaid
flowchart TD
    A[Import ICD/IID Files from Vendors] --> B[System Configurator: Build Substation Structure]
    B --> C[Create Datasets and GSE Control Blocks in Publishers]
    C --> D[Assign MAC, APPID, VLAN, Priority, MinTime, MaxTime]
    D --> E[Create Subscriptions: Link Publisher Data to Subscriber Inputs via ExtRef]
    E --> F[Export SCD and Per-IED CID Files]
    F --> G[Download CID Using Vendor IED Tools]
    G --> H[Test with GOOSE Simulator and Network Analyzer]
    H --> I[Commission and Archive SCD]
```

#### SCL Example

The following fragment defines a publisher's dataset and control block, its communication addressing, and a subscriber's input reference. It is simplified; real SCL files include data type templates and namespace declarations.

```xml
<IED name="FeederRelay1">
  <AccessPoint name="S1">
    <Server>
      <LDevice inst="Protection">
        <LN0 lnClass="LLN0" inst="" lnType="LLN0_T">
          <DataSet name="GooseTrip">
            <FCDA ldInst="Protection" lnClass="PTRC" lnInst="1"
                  doName="Tr" daName="general" fc="ST"/>
            <FCDA ldInst="Protection" lnClass="PTRC" lnInst="1"
                  doName="Tr" daName="q" fc="ST"/>
            <FCDA ldInst="Protection" lnClass="XCBR" lnInst="1"
                  doName="Pos" daName="stVal" fc="ST"/>
          </DataSet>
          <GSEControl name="gcbTrip" datSet="GooseTrip" confRev="1"
                      type="GOOSE" appID="FeederRelay1/Trip"/>
        </LN0>
      </LDevice>
    </Server>
  </AccessPoint>
</IED>

<IED name="BreakerIED1">
  <AccessPoint name="S1">
    <Server>
      <LDevice inst="Control">
        <LN lnClass="GGIO" inst="1" lnType="GGIO_T">
          <Inputs>
            <ExtRef iedName="FeederRelay1" ldInst="Protection"
                    lnClass="PTRC" lnInst="1" doName="Tr" daName="general"
                    serviceType="GOOSE" srcLDInst="Protection"
                    srcLNClass="LLN0" srcCBName="gcbTrip"
                    intAddr="Trip_In"/>
          </Inputs>
        </LN>
      </LDevice>
    </Server>
  </AccessPoint>
</IED>

<Communication>
  <SubNetwork name="StationBus" type="8-MMS">
    <ConnectedAP iedName="FeederRelay1" apName="S1">
      <GSE ldInst="Protection" cbName="gcbTrip">
        <Address>
          <P type="MAC-Address">01-0C-CD-01-00-01</P>
          <P type="APPID">0001</P>
          <P type="VLAN-ID">010</P>
          <P type="VLAN-PRIORITY">4</P>
        </Address>
        <MinTime multiplier="m" unit="s">4</MinTime>
        <MaxTime multiplier="m" unit="s">1000</MaxTime>
      </GSE>
    </ConnectedAP>
  </SubNetwork>
</Communication>
```

### GOOSE Subscriber Behavior

A subscriber accepts a GOOSE message only when several checks pass.

| Check | Action on Failure |
| --- | --- |
| Destination MAC and APPID match a subscription | Ignore frame |
| VLAN ID matches (if enforced) | Ignore frame |
| `gocbRef`, `datSet`, and `goID` match expected values | Ignore or alarm |
| `confRev` matches the configured value | Reject message and raise configuration mismatch alarm |
| `ndsCom` is false | If true, treat data as invalid |
| `simulation` flag | Accept only if the IED is in simulation/test mode; otherwise ignore |
| `stNum` and `sqNum` continuity | Process new `stNum`; detect and record missed frames |
| `timeAllowedToLive` supervision | On expiry, flag communication loss and set invalid quality |

#### Fallback Handling

When a GOOSE stream is lost, the subscriber's application applies a configured fallback: hold last value, force to a safe default (often "no trip" for blocking inputs or "true" for permissive inputs), or block the dependent function. The selection depends on the protection philosophy and must be engineered for each signal. [Inference: design choices vary by utility practice.]

### Typical GOOSE Applications

| Application | Description | Latency Need |
| --- | --- | --- |
| **Breaker trip from relay to breaker IED** | Relay publishes trip; breaker IED or merging unit with binary outputs operates the trip coil | TT0 |
| **Breaker failure initiation** | Feeder relay signals breaker failure relay to start timer | TT0 to TT1 |
| **Interlocking** | Bay controllers exchange breaker and disconnector positions to allow or block switching | TT1 to TT2 |
| **Reverse blocking (zone selective interlocking)** | Downstream relay blocks upstream relay during a fault | TT0 to TT1 |
| **Busbar protection** | Zone tripping and bay status exchanged | TT0 |
| **Auto-transfer and load shedding** | Coordinated switching across bays | TT1 to TT2 |
| **Alarm and status distribution** | Events distributed to gateways and other IEDs | TT2 or slower |

**Example**

A reverse-blocking scheme on a radial feeder: the downstream feeder relay detects a fault and publishes a GOOSE blocking signal (dataset containing `PTOC1.Str.general` and its quality). The incoming transformer relay subscribes to it and blocks its instantaneous overcurrent stage while the signal is true. If the GOOSE stream is lost, the transformer relay's fallback releases blocking after a defined delay so that backup protection remains available.

### Testing and Diagnostics

| Task | Method |
| --- | --- |
| Verify publication | Capture on a mirror port and decode with Wireshark (GOOSE dissector) |
| Confirm dataset contents | Compare decoded `allData` with expected FCDA list |
| Check retransmission profile | Trigger a state change and inspect timing between frames in the capture |
| Measure transfer time | Use relay test sets with IEC 61850 GOOSE simulation and end-to-end timing measurement |
| Simulate a publisher | Test sets or software tools emit GOOSE frames with the `simulation` flag or with the target IED in test mode |
| Validate subscription | Force publisher changes and monitor subscriber logic and status |
| Monitor health | IEDs expose GOOSE supervision indications and counters (for example `LGOS` logical node in IEC 61850 Ed. 2) |
| Failure tests | Disconnect links, fail switches, and verify redundancy behavior and fallback |

A simple capture and decode using tshark:

```bash
# Capture GOOSE on interface eth1 and show key fields
tshark -i eth1 -Y "goose" \
  -T fields -e frame.time_relative -e eth.src -e eth.dst \
  -e goose.gocbRef -e goose.stNum -e goose.sqNum -e goose.timeAllowedtoLive
```

**Output** (illustrative)

```text
0.000000  00:1a:e8:01:02:03  01:0c:cd:01:00:01  FeederRelay1Protection/LLN0$GO$gcbTrip  1  120  4000
1.000123  00:1a:e8:01:02:03  01:0c:cd:01:00:01  FeederRelay1Protection/LLN0$GO$gcbTrip  1  121  4000
1.254310  00:1a:e8:01:02:03  01:0c:cd:01:00:01  FeederRelay1Protection/LLN0$GO$gcbTrip  2  0    4000
1.256318  00:1a:e8:01:02:03  01:0c:cd:01:00:01  FeederRelay1Protection/LLN0$GO$gcbTrip  2  1    4000
```

The output shows a heartbeat at `stNum` 1, then a state change (`stNum` 2, `sqNum` 0) followed by fast retransmissions.

**Example**

A conceptual Python script using the `scapy` library to watch for gaps in GOOSE sequence numbers (scapy's GOOSE support depends on the installed contrib module; the field names here are illustrative):

```python
from scapy.all import sniff
from scapy.contrib.goose import GOOSE  # availability depends on scapy version

last = {}

def check(pkt):
    if not pkt.haslayer(GOOSE):
        return
    g = pkt[GOOSE]
    key = g.gocbRef
    st, sq = int(g.stNum), int(g.sqNum)
    if key in last:
        last_st, last_sq = last[key]
        if st == last_st and sq != last_sq + 1:
            print(f"Gap on {key}: sqNum {last_sq} -> {sq}")
        elif st > last_st:
            print(f"New event on {key}: stNum {st}")
    last[key] = (st, sq)

sniff(iface="eth1", prn=check, store=False)
```

### Security

IEC 62351 addresses security for IEC 61850.

| Standard Part | Scope |
| --- | --- |
| IEC 62351-3 | TLS profile for TCP/IP-based protocols (MMS) |
| IEC 62351-4 | Security for MMS profile |
| IEC 62351-6 | Security for IEC 61850 GOOSE and Sampled Values (message authentication using digital signatures or MACs) |
| IEC 62351-8 | Role-based access control |
| IEC 62351-9 | Key management |

Practical considerations:

- Standard layer 2 GOOSE is **unauthenticated and unencrypted**; anyone with access to the VLAN can inject or replay frames.
- IEC 62351-6 authentication adds processing overhead that may conflict with the 3 ms class requirement. Adoption in deployed devices is limited, so most sites rely on physical and network segmentation. [Inference: utilities weigh added latency against threat models.]
- R-GOOSE (IEC 61850-90-5) supports routed, secured transport over UDP/IP for wide-area use.
- Recommended controls: isolated GOOSE VLANs, port security and MAC filtering, disabled unused ports, 802.1X where feasible, passive OT monitoring for unexpected publishers or `stNum` anomalies, and restricted engineering access.
- Treat the `simulation` flag and test mode as sensitive; misuse could suppress or spoof real signals.

### Edition Differences

| Feature | Edition 1 | Edition 2 / 2.1 |
| --- | --- | --- |
| GOOSE `simulation` handling | Basic | Refined with `LPHD.Sim` and per-IED simulation behavior |
| Data model | Original LNs | Expanded LNs, additional attributes, clarified semantics |
| Client/server | Basic services | Added services and clarifications (for example additional control models) |
| SCL | Ed. 1 schema | Ed. 2 schema with extensions such as system specification and IID files |
| Interoperability | Mixed-edition operation possible but requires care | Backward compatibility features exist, though behavior varies by product |

Mixing editions in one system needs verification of GOOSE encoding, simulation handling, and SCL compatibility with each vendor's tool.

### Design Guidelines

1. **Keep datasets small and purposeful**: include only signals needed by subscribers, and group by function.
2. **Standardize addressing**: define ranges for multicast MACs, APPIDs, and VLAN IDs per bay or function and document them.
3. **Use consistent `MinTime` and `MaxTime`** across similar streams, and set `timeAllowedToLive` to match the heartbeat.
4. **Design network for protection traffic**: strict priority queues, multicast filtering, and seamless redundancy (PRP or HSR) for critical streams.
5. **Include quality in datasets** where subscribers must judge validity, especially trip and blocking signals.
6. **Define fallback behavior per signal** and test it.
7. **Version-control SCD files** and keep `confRev` changes under formal change management.
8. **Test with simulation** before energizing, and re-test after any configuration change.
9. **Monitor GOOSE health** through IED supervision points and network monitoring, with alarms integrated into SCADA.
10. **Plan for maintenance**: provide test switches or blocking modes so live GOOSE schemes can be tested without unintended tripping.

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Subscriber never receives GOOSE | Wrong multicast MAC, APPID, or VLAN; switch filter blocks frame; publisher not enabled (`GoEna`) | Capture at publisher and subscriber ports; compare with SCD |
| `confRev` mismatch alarm | Publisher and subscriber configured from different SCD revisions | Redeploy CID files from the same SCD |
| Repeated communication loss alarms | Congestion, priority not honored, loss on redundant path, `timeAllowedToLive` too short | Check port counters, queue settings, and configuration values |
| `stNum` jumps unexpectedly | Publisher restarts, dataset toggling, or flapping input | Review publisher logs and input debounce settings |
| Trips do not occur despite GOOSE received | Simulation flag set, IED in test mode, quality invalid, logic mapping error | Inspect `simulation`, `q`, and internal logic mapping |
| Unintended operation during test | Test messages reach live subscribers | Use test mode and `simulation` flag correctly; isolate test VLAN |
| Delays exceeding limits | Store-and-forward switching latency, queue contention, processing load | Measure end-to-end transfer time; review switch hop count and priorities |
| Burst loss during faults | Switch buffer overflow from simultaneous events | Review buffer sizes, dataset sizes, and streams sharing uplinks |
| Ed. 1 and Ed. 2 devices misbehave | Encoding or simulation handling differences | Check vendor compatibility notes and tool versions |
| Unknown publishers appear | Rogue device or misconfigured IED | Compare source MACs against inventory and isolate port |

### Comparison with Other Substation Signaling Approaches

| Attribute | Hardwired Copper | Serial (DNP3, Modbus) | MMS Reports | GOOSE |
| --- | --- | --- | --- | --- |
| Latency | Sub-millisecond | Tens to hundreds of ms | 10s to 100s of ms | Around 1 to 4 ms |
| Wiring | One pair per signal | Multidrop bus | Ethernet | Ethernet |
| Peer-to-peer | Yes (point-to-point) | Master/slave | Client/server | Yes (multicast) |
| Reliability method | Continuous circuit | Polling and retries | TCP acknowledgements | Repetition with sequence numbers |
| Supervision | Wire test, relay self-check | Poll timeout | TCP and association state | `timeAllowedToLive` and heartbeat |
| Flexibility | Rewiring needed | Point list changes | Configurable | Reconfigurable via SCL |
| Cost of changes | High | Moderate | Low | Low |
| Testing | Manual signal injection | Protocol tester | Client tools | Network capture and simulators |

**Conclusion**

IEC 61850 defines a self-describing data model, abstract services, and mappings that let substation devices from multiple vendors exchange information through configuration rather than custom wiring and point lists. GOOSE is its fast, layer 2, publisher/subscriber mechanism for trips, interlocking, and blocking, using repeated unacknowledged transmission, `stNum` and `sqNum` tracking, `timeAllowedToLive` supervision, and `confRev` consistency checks to achieve both speed and detectable reliability. Successful deployments engineer datasets and addressing through SCL, isolate and prioritize GOOSE traffic with VLANs and queues, use seamless redundancy for protection-class streams, define explicit fallback behavior, and treat security carefully because standard GOOSE lacks authentication. Requirements, edition features, and product behavior vary by utility and vendor, so consult the applicable IEC 61850 parts, IEC 62351, and equipment documentation for authoritative details.

**Related Topics**

- IEC 61850 Sampled Values and process bus design
- SCL engineering with System Configuration Tools and SCD management
- PRP and HSR redundancy design (IEC 62439-3)
- IEEE 1588 PTP power profile and time synchronization
- MMS client/server services, reports, and control models
- IEC 62351 security mechanisms for GOOSE and MMS
- R-GOOSE and routable communication (IEC 61850-90-5)
- IEC 61850 conformance testing and interoperability certification
- Protection scheme design using GOOSE (breaker failure, busbar, interlocking)
- Virtual protection, automation, and control (vPAC) architectures