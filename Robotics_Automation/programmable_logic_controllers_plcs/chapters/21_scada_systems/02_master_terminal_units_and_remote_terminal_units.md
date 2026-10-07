## Master terminal units and remote terminal units


### Overview

In a Supervisory Control and Data Acquisition (SCADA) system, the **Master Terminal Unit (MTU)** and the **Remote Terminal Unit (RTU)** form the two ends of the supervisory data path. The MTU sits at the central control site and collects data from, and sends commands to, many remote sites. An RTU sits at a remote site (a pump station, pipeline valve, substation, well pad, or reservoir), connects to local sensors and actuators, and communicates with the MTU over a wide-area link.

| Element | Location | Primary role | Typical hardware |
| --- | --- | --- | --- |
| MTU (master station) | Control center | Polls or receives data, presents it to operators, archives it, issues supervisory commands | Redundant servers, front-end processors, operator workstations |
| RTU | Remote field site | Acquires local I/O, executes local logic, buffers data, communicates with the master | Ruggedized, low-power controller with I/O, radio/cellular/serial/Ethernet interfaces |

**Key Points**

- The MTU provides supervision. The RTU provides local acquisition and, where programmed, local control. Time-critical control and protective functions should remain in the RTU, PLC, or protection device, so that a communication outage does not stop the process.
- Modern SCADA platforms often describe the MTU as the "SCADA server" or "master station", and modern RTUs increasingly overlap with PLCs. Naming and features vary by vendor, so confirm capabilities in product documentation.
- The pairing is defined by its communication protocol, polling strategy, and link characteristics as much as by the hardware.

### System Context

```mermaid
flowchart LR
    subgraph FIELD1[Remote Site A]
        S1[Sensors and Actuators] --> R1[RTU A]
    end
    subgraph FIELD2[Remote Site B]
        S2[Sensors and Actuators] --> R2[RTU B]
    end
    subgraph FIELD3[Remote Site C]
        S3[Sensors and Actuators] --> R3[RTU C]
    end
    R1 -- Radio --> COMM[Wide-Area Communication Network]
    R2 -- Cellular --> COMM
    R3 -- Leased line / Fiber --> COMM
    COMM --> FEP[Front-End Processor / Protocol Driver]
    FEP --> MTU[MTU: SCADA Server]
    MTU --> HIS[(Historian)]
    MTU --> HMI[Operator Workstations]
    HMI --> MTU
    MTU --> FEP
```

### Master Terminal Unit (MTU)

#### Functions

| Function | Description |
| --- | --- |
| Data acquisition | Polls RTUs or receives unsolicited reports and updates the real-time database |
| Supervisory control | Sends commands (open/close, start/stop, setpoint) with permission checks |
| Alarm and event processing | Evaluates alarm conditions, prioritizes, and records acknowledgment |
| Data archiving | Passes values to the historian with quality flags and timestamps |
| Human interface | Serves screens, trends, and alarm lists to operator clients |
| Communications management | Manages channels, retries, timeouts, and link health for every remote |
| Time synchronization | Distributes time to RTUs where the protocol supports it |
| Integration | Exposes data to other systems (MES, enterprise, OPC UA) through gateways or a demilitarized zone |

#### Components

| Component | Purpose |
| --- | --- |
| Front-end processor (FEP) | Handles protocol communication with remotes, offloading the main server |
| SCADA server | Hosts the tag database, alarm engine, scripting, and client services |
| Communication servers / terminal servers | Provide serial or radio channel interfaces |
| Historian | Time-series archive |
| Operator workstations | Human-machine interface |
| Engineering workstation | Configuration and downloads |
| Redundancy manager | Controls failover between primary and standby servers |
| Time source | GPS or NTP/PTP reference |

#### Master Communication Behavior

The MTU is typically the bus master on polled links: it decides when each RTU may transmit, so that shared media are not overloaded. On modern event-driven links the RTU may also initiate messages (unsolicited responses), and the MTU must be configured to accept them.

### Remote Terminal Unit (RTU)

#### Functions

| Function | Description |
| --- | --- |
| Signal acquisition | Reads analog inputs, digital inputs, pulse/counter inputs, and serial or fieldbus devices |
| Output control | Drives relays and analog outputs for valves, breakers, pumps, and setpoints |
| Local logic | Executes interlocks, sequences, and control loops (for example, level control) per programming |
| Data processing | Scaling, filtering, deadband, alarm limit checking, and time-stamping at the source |
| Event buffering | Stores events and history while communication is lost, then forwards them |
| Communications | Talks to the MTU and often to other local devices |
| Diagnostics | Reports its own health: power, battery, temperature, communication status |
| Autonomous operation | Continues local control when the link to the master fails |

#### Hardware Architecture

| Block | Description |
| --- | --- |
| CPU and memory | Microprocessor, non-volatile storage for configuration and event buffers |
| Analog input (AI) | 4-20 mA, 0-10 V, thermocouple/RTD, depending on module |
| Digital input (DI) | Contact or voltage status, often with debounce and sequence-of-events time-stamping |
| Digital output (DO) | Relay or transistor outputs for commands |
| Analog output (AO) | 4-20 mA or voltage outputs |
| Counter/pulse input | Flow totalization, energy metering |
| Communication ports | Ethernet, RS-232/485, radio, cellular modem, sometimes satellite |
| Power system | Wide-range DC input, battery backup, solar charge controller for remote sites |
| Enclosure | Weatherproof, often IP65 or NEMA 4X, with lightning and surge protection |

#### Environmental and Power Considerations

RTUs often operate outdoors with extended temperature ranges, vibration, moisture, and electrical surges. Many sites have limited power, so low-power design and battery/solar support are common. A rough energy budget for a battery- and solar-powered site is:

$$E_{day} = P_{avg} \times 24\ \text{h}$$

where $P_{avg}$ is the average load in watts, including radio transmit duty cycle. Battery capacity should cover the required autonomy days at that daily energy, with derating for temperature and depth of discharge. Values depend on the equipment and site, so verify with manufacturer data.

**Example** (sizing battery capacity for an RTU site):

```python
def battery_ah(p_avg_w, autonomy_days, system_v=12.0, dod=0.5, derate=0.8):
    """Approximate battery capacity (Ah) for a given average load."""
    energy_wh = p_avg_w * 24 * autonomy_days
    return energy_wh / (system_v * dod * derate)

# 6 W average load (RTU plus radio), 3 days autonomy, 12 V battery
print(round(battery_ah(6.0, 3), 1), "Ah")
```

**Output**

```text
90.0 Ah
```

The depth of discharge (0.5) and derating (0.8) values are illustrative. Battery chemistry, temperature, and aging change the result.

### RTU Compared with PLC and IED

| Aspect | RTU | PLC | IED |
| --- | --- | --- | --- |
| Typical environment | Remote, harsh, low power | Plant, cabinet | Substation |
| Communication focus | Wide-area, low bandwidth, event reporting | Local networks and fieldbus | Protection and metering protocols |
| Store-and-forward | Common | Depends on model | Common for events |
| Power | Low-power, battery/solar options | Usually mains 24 V DC | Substation DC |
| Programming | Vendor tools, sometimes IEC 61131-3 | IEC 61131-3 | Vendor tools, IEC 61850 configuration |
| Timestamping | Device-level with sequence-of-events | Varies | Precise, often GPS-synchronized |
| Typical use | Pipelines, water, oil and gas, distribution | Factory and process control | Protection, relaying |

The boundary is blurred. Many modern PLCs offer RTU-style features (report by exception, cellular interfaces), and many RTUs support IEC 61131-3 programming. Choose by requirements, not by label.

### Communication Between MTU and RTU

#### Media

| Medium | Typical use | Considerations |
| --- | --- | --- |
| Licensed or unlicensed radio | Remote sites without cable | Line of sight, interference, regulatory rules vary by country |
| Cellular (LTE, 5G) | Distributed sites | Carrier dependence, needs secure tunnel or private APN |
| Fiber | Backbones, dense sites | Immune to EMI, higher installation cost |
| Copper/leased line | Legacy and utility networks | Availability decreasing in some regions |
| Satellite | Very remote assets | High latency, recurring cost |
| Serial multi-drop | Legacy links | Low bandwidth, shared medium |

#### Protocols

| Protocol | Domain | Notable features |
| --- | --- | --- |
| Modbus RTU / TCP | General | Simple master/slave register model, no built-in security |
| DNP3 | Electric, water, oil and gas | Event buffering, timestamps, unsolicited responses, classes, Secure Authentication extension |
| IEC 60870-5-101 / 104 | Electric utilities | Telecontrol with event handling, 104 runs over TCP/IP |
| IEC 61850 | Substations | Object-oriented data model, fast messaging |
| OPC UA | Multi-vendor integration | Security modes, subscriptions, browsable model |
| MQTT (Sparkplug) | IIoT | Publish/subscribe, efficient on constrained links |

Default ports, options, and profiles depend on the product and version, so consult documentation. Many legacy protocols lack authentication or encryption, so segmentation and secure tunnels are needed.

#### Data Acquisition Methods

| Method | Description | Best for |
| --- | --- | --- |
| Cyclic polling | MTU requests each RTU in turn at fixed intervals | Simple, predictable systems |
| Report by exception (RBE) | RTU reports only when a value changes beyond its deadband | Low-bandwidth links |
| Unsolicited response | RTU initiates messages on events | Fast event delivery |
| Integrity poll | Periodic full read to resynchronize | Recovering from missed data |
| Class-based polling (DNP3) | Different data classes polled at different rates | Prioritizing critical points |
| Store-and-forward | RTU buffers data during outage and sends later | Unreliable links |

A common hybrid approach combines RBE or unsolicited reporting for changes with a slow periodic integrity poll to catch anything missed.

#### Poll Cycle Estimation

For $N$ RTUs on a shared channel, each needing $T_i$ seconds per exchange (request, transmission, turnaround, response), a full cycle takes roughly:

$$T_{cycle} \approx \sum_{i=1}^{N} T_i$$

Link time for a frame can be estimated from its size and bit rate:

$$T_{tx} \approx \frac{n_{bytes} \times 8}{R_{bps}}$$

For a 30-byte frame at 1200 bps, $T_{tx} \approx 30 \times 8 / 1200 = 0.2$ s each way, before radio keying delay, protocol overhead, and retries. [Inference: real exchange times are usually longer than the raw frame time, so measure on the actual link.]

**Example** (comparing polled and exception-based load):

```python
def polled_cycle(n_rtus, t_exchange_s):
    return n_rtus * t_exchange_s

def rbe_traffic(n_rtus, change_prob_per_cycle, t_exchange_s):
    """Expected time per cycle when only changed RTUs report."""
    return n_rtus * change_prob_per_cycle * t_exchange_s

n, t = 50, 0.6
print("Polled cycle:", polled_cycle(n, t), "s")
print("RBE expected (10% change):", rbe_traffic(n, 0.10, t), "s")
```

**Output**

```text
Polled cycle: 30.0 s
RBE expected (10% change): 3.0 s
```

The RBE figure ignores the periodic integrity poll and unsolicited-response collisions, so it is a best-case illustration.

### Timestamping and Sequence of Events

| Approach | Description | Trade-off |
| --- | --- | --- |
| Master-assigned time | MTU stamps the value when it receives it | Simple, but accuracy is limited by poll interval and link delay |
| RTU-assigned time | RTU stamps the value at the moment of change | Accurate, requires RTU clock synchronization |
| Sequence-of-events (SOE) | RTU records digital changes at millisecond-level resolution | Needed for fault analysis |

Clock sources include GPS, NTP, PTP, and protocol time-sync messages. Without synchronization, events from different RTUs cannot be ordered reliably. Time-sync accuracy depends on the protocol and link latency.

### Local Autonomy and Failure Behavior

| Situation | Recommended RTU behavior |
| --- | --- |
| Communication loss | Continue local control, buffer events, and report communication status |
| Power loss | Run from battery, send a low-battery alarm, and shut down safely if required |
| Restart | Restore configuration from non-volatile storage and resynchronize with the master |
| Master command lost | Defined safe state for outputs, with command timeouts where needed |
| Configuration change | Controlled download with authorization and version records |

Define output "fail-safe" behavior explicitly. Hold last state, go to a safe state, or run local logic. The right choice depends on the process risk assessment. Interlocks and protective functions remain in the RTU, PLC, or safety system, independent of the master.

### Command Handling

| Practice | Purpose |
| --- | --- |
| Select-before-operate (SBO) | Two-step command: select the point, then operate, to reduce accidental actuation |
| Command timeout | Discard stale commands that arrive late |
| Feedback verification | Confirm the action through a status point |
| Local/remote switch | Physical switch determines whether local or SCADA commands are accepted |
| Interlock checks at the RTU | Commands rejected if unsafe conditions exist |
| Audit logging | Record who issued which command and the result |

### Redundancy and Reliability

| Level | Option |
| --- | --- |
| MTU | Hot-standby server pair with automatic failover, geographically separate backup control center for critical systems |
| Communication path | Dual paths to remote sites (for example, radio plus cellular) |
| RTU | Dual CPU or redundant controller for critical sites |
| Power | Battery backup, solar, and generator options |
| Data | Store-and-forward and historian mirroring |

For $n$ independent parallel units each with availability $A$, system availability is approximately:

$$A_{sys} = 1 - (1 - A)^{n}$$

Common failures such as shared power or shared software faults reduce the real figure. Failover time and behavior vary by product and should be verified by test.

### Security

| Control | Description |
| --- | --- |
| Network segmentation | Isolate the control network and remote-site links, using zones and conduits (ISA/IEC 62443) |
| Encrypted tunnels | VPN or TLS over cellular and radio backhaul where the protocol has no native security |
| Authentication | Secure authentication features in protocols such as DNP3 where supported, and individual accounts on RTU configuration interfaces |
| Firewalls and allow lists | Permit only the required master addresses and ports |
| Change default credentials | Remote devices often ship with default passwords |
| Disable unused services | Web servers, FTP, and remote-configuration ports |
| Physical security | Locked enclosures, tamper switches, and port protection at unattended sites |
| Firmware management | Signed firmware where available and a tested update process |
| Logging and monitoring | Central collection of RTU and master security events |

Unattended remote sites are physically exposed, so physical and cyber controls must work together.

### Configuration Workflow

```mermaid
flowchart TD
    A[Define site list, I/O counts, protocols, and link types] --> B[Select RTU model and power design]
    B --> C[Assign addresses and communication parameters]
    C --> D[Configure RTU I/O, scaling, deadbands, and alarm limits]
    D --> E[Configure local logic and fail-safe behavior]
    E --> F[Configure MTU channels, point database, and polling or RBE settings]
    F --> G[Set time synchronization and event buffering]
    G --> H[Bench test RTU with simulator or test master]
    H --> I[Install, wire, and perform point-to-point checkout]
    I --> J[Failure tests: link loss, power loss, restart, failover]
    J --> K[Document, back up configuration, and hand over]
```

### Point Database and Mapping

Both ends must agree on the data model. A typical point list records:

| Field | Purpose |
| --- | --- |
| Point name | Unique tag name used at the MTU |
| RTU and point address | Protocol object type and index (for example, a binary input index) |
| Data type | Binary, analog, counter, string |
| Scaling and units | Raw-to-engineering conversion |
| Deadband | Change threshold for report by exception |
| Alarm limits and priority | Limits and severity |
| Timestamp source | RTU or master |
| Class / poll group | Priority group for polling or event class |
| Access | Read-only or command permitted, with permission role |

**Example** (generating a point list template and checking for duplicate addresses):

```python
import csv
from collections import Counter

points = [
    # name, rtu, obj_type, index, units, deadband
    ("Res1_Level",  "RTU01", "AI", 0, "m",   0.05),
    ("Res1_PumpRun","RTU01", "BI", 0, "",    0),
    ("Res1_PumpCmd","RTU01", "BO", 0, "",    0),
    ("Res2_Level",  "RTU02", "AI", 0, "m",   0.05),
    ("Res2_Level_B","RTU02", "AI", 0, "m",   0.05),   # duplicate address
]

keys = Counter((p[1], p[2], p[3]) for p in points)
dupes = [k for k, c in keys.items() if c > 1]
print("Duplicate addresses:", dupes or "none")

with open("point_list.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["Name", "RTU", "Type", "Index", "Units", "Deadband"])
    w.writerows(points)
```

**Output**

```text
Duplicate addresses: [('RTU02', 'AI', 0)]
```

Automated checks like this catch mapping errors before commissioning.

### Testing and Commissioning

| Test | Method |
| --- | --- |
| Point-to-point checkout | Inject or simulate each field signal and confirm the value at the MTU |
| Command test | Operate outputs with the process safe, and verify feedback |
| Scaling and units | Compare reading with a calibrator at low, mid, and high points |
| Communication quality | Measure signal strength, error counts, and response time |
| Event buffering | Disconnect the link, generate events, reconnect, and confirm forwarding with correct timestamps |
| Time synchronization | Compare RTU and master clocks against a reference |
| Failover | Fail the primary server and backup path, and measure recovery |
| Power test | Remove mains power and confirm battery operation and low-battery alarms |
| Security check | Verify credentials, closed ports, and access rules, under authorization |
| Restart recovery | Power-cycle the RTU and confirm configuration and resynchronization |

Testing on live equipment must follow site safety and change-control procedures.

### Common Problems and Troubleshooting

| Symptom | Likely causes | Corrective action |
| --- | --- | --- |
| RTU shows stale or offline | Link failure, radio interference, power loss, wrong address | Check link quality, power, and address settings |
| Slow update from remote sites | Cyclic polling on slow links, too many points per poll | Use RBE, class-based polling, and deadbands |
| Values wrong but plausible | Scaling, data type, or byte order mismatch | Verify point mapping and scaling at both ends |
| Events out of order | Unsynchronized clocks, master-assigned timestamps | Synchronize time and use RTU timestamps |
| Lost events after outage | No buffering or buffer overflow | Enable event buffering, size the buffer, and use integrity polls |
| Repeated reports (chatter) | Deadband too small or noisy signal | Increase deadband or filter the input |
| Commands not executed | Local/remote switch in local, permission missing, interlock active | Check switch position, roles, and RTU logic |
| Unsolicited collisions on shared radio | Multiple RTUs transmit simultaneously | Adjust collision avoidance, timing, or use polling on that channel |
| Battery drains early | Radio duty cycle too high, poor solar input, aging battery | Review load, charging, and battery health |
| Unauthorized access | Default passwords, exposed services | Change credentials, restrict access, and apply firewall rules |

### Best Practices

1. Keep control and protective logic in the RTU or PLC so supervision loss does not stop the process.
2. Match the acquisition method to the link, using report by exception and store-and-forward on constrained links, plus periodic integrity polls.
3. Use device-assigned timestamps and synchronized clocks for sequence-critical events.
4. Define fail-safe output behavior and communication-loss behavior for every RTU.
5. Use select-before-operate and feedback verification for consequential commands.
6. Design power for the worst-case autonomy period, and monitor battery health remotely.
7. Secure links with encryption, authentication, segmentation, and physical protection.
8. Maintain a controlled point database and verify it by automated checks and point-to-point tests.
9. Add redundancy where availability requirements justify it, and verify failover by test.
10. Document configurations, keep versioned backups, and manage changes formally.

**Conclusion**

The MTU and RTU form the supervisory backbone of a SCADA system. The MTU centralizes data collection, alarming, archiving, and operator interaction, while RTUs acquire field signals, execute local logic, buffer events, and keep the process running when communication fails. Reliable systems depend on protocols and acquisition methods suited to the link, synchronized device timestamps, deliberate failure behavior, adequate power design, redundancy where needed, and layered security. Systematic point-database management, commissioning, failure testing, and documentation keep the master-remote relationship dependable over the life of the installation.

**Related Topics**

- SCADA architecture and components
- DNP3 protocol configuration and event classes
- IEC 60870-5-104 and IEC 61850 telecontrol and substation protocols
- Radio, cellular, and satellite telemetry design
- Report-by-exception and deadband tuning
- Sequence of events recording and GPS time synchronization
- Solar and battery power design for remote sites
- SCADA redundancy and failover design
- Remote-site cybersecurity and secure remote access (ISA/IEC 62443)
- Point database design and commissioning checkout procedures