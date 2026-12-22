## Network Commissioning and Diagnostics


### Overview

**Commissioning** is the structured process of bringing a fieldbus or industrial Ethernet network from installed hardware to a verified, documented and operating system. **Diagnostics** is the set of mechanisms, tools and practices used to detect, locate and explain faults, both during commissioning and throughout operation. Together they determine how quickly a robot cell starts up, how reliably it runs, and how fast it recovers when something fails.

Industrial networks fail in ways that office networks rarely do. A marginal cable may cause only occasional frame loss that shows up as a watchdog trip on one device. A wrong device name, a missing bus terminator or a multicast-flooded switch can each produce symptoms far from the root cause. A layered method (physical, data link, network, application) turns this into a tractable process.

**Key Points**

- Commissioning is a sequence of verifiable gates: physical layer, addressing, configuration, connection establishment, application test, performance baseline, fault injection and handover.
- Diagnose bottom-up. A large share of intermittent faults are physical-layer problems (cabling, shielding, termination, connectors).
- Each protocol has its own state machine and diagnostic mechanisms (EtherCAT working counter and AL status, PROFINET alarms, CANopen EMCY, EtherNet/IP CIP objects). Learn what the protocol exposes before reaching for a packet capture.
- Record a performance baseline at commissioning. Without one, later measurements have nothing to be compared with.
- Figures in this reference are typical or illustrative. Actual limits depend on devices, cable types and protocol versions, so verify against the vendors' installation guidelines.

### Commissioning Lifecycle

```mermaid
flowchart TD
    A["1. Documentation review - topology, IP/name plan, device list"] --> B["2. Physical layer inspection and cable test"]
    B --> C{"Links up at correct speed and duplex?"}
    C -- "No" --> B
    C -- "Yes" --> D["3. Addressing - IP, device names, node IDs"]
    D --> E["4. Device configuration - description files, parameters, firmware"]
    E --> F["5. Network bring-up - connection establishment"]
    F --> G{"All devices in data exchange?"}
    G -- "No" --> H["Layered troubleshooting"]
    H --> D
    G -- "Yes" --> I["6. Application and I/O verification"]
    I --> J["7. Performance baseline - cycle time, jitter, load"]
    J --> K["8. Fault injection - cable pull, power cycle, failover"]
    K --> L["9. Backup, documentation, handover"]
```

| Phase | Objective | Typical Evidence |
| --- | --- | --- |
| **Design verification** | Confirm that as-installed matches the design (topology, cable lengths, device count) | Marked-up drawings, device list |
| **Physical layer** | Verify cabling, shielding, connectors, termination, link parameters | Cable test reports, link status screenshots |
| **Addressing** | Assign unique IP addresses, device names, node IDs | IP and name plan, discovery scan |
| **Configuration** | Load description files, parameters and firmware | Project files, firmware list |
| **Bring-up** | Establish cyclic connections with every device | Device state view all green |
| **Application test** | Verify inputs, outputs, safety functions, sequences | Signed I/O checkout lists |
| **Performance** | Measure cycle time, jitter, latency, network load | Capture files, statistics |
| **Robustness** | Verify behavior under failures | Fault-injection log |
| **Handover** | Provide backups, baselines and documentation | Archive, as-built package |

### Physical Layer Commissioning

Most commissioning delays trace back to the physical layer. Inspect and test before powering up the application.

#### Industrial Ethernet

| Check | What to Verify |
| --- | --- |
| **Cable category and type** | Use industrial-grade cable suited to the environment, with flexible cable in moving parts such as robot arms and drag chains |
| **Channel length** | Copper segments are typically limited to 100 m for 100BASE-TX. Check the protocol's installation guideline for specifics |
| **Wire map and continuity** | Correct pin assignment, no opens, shorts or split pairs |
| **Shielding and grounding** | Shield continuity and grounding concept as specified in the installation guide (typically both ends for noise immunity, subject to the plant's grounding design) |
| **Connectors** | Correct type (RJ45, M12 D-coded), fully seated, strain relief, ingress protection |
| **Separation** | Maintain distance between data cables and power cables or drives, with crossings at right angles |
| **Link parameters** | Expected speed and duplex on every port. A duplex mismatch causes collisions and errors on one side |
| **Certification test** | A certifier measures length, attenuation, crosstalk and return loss against the relevant cabling standard where required by the project |

#### PROFIBUS (RS-485)

PROFIBUS DP is sensitive to termination, stubs and cable length. Typical maximum segment lengths for cable type A depend on the baud rate:

| Baud Rate | Typical Max Segment Length |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 to 12 Mbit/s | 100 m |

Each segment is terminated at both ends with active termination (which needs power), and a segment typically holds up to 32 stations (repeaters extend this). Dedicated bus-quality testers measure signal amplitude, reflections and telegram statistics.

#### CAN and CANopen

A CAN segment needs a 120 Ω termination resistor at each end. With the network powered down, measuring between CAN_H and CAN_L should read about 60 Ω (two 120 Ω resistors in parallel). A reading near 120 Ω suggests one terminator is missing, and a reading much lower suggests extra terminators or a short. Bit rate, as a general guideline, trades off against bus length (for example, about 1 Mbit/s over tens of metres, and lower rates for hundreds of metres). Use the specification tables for exact figures.

### Addressing and Naming

Every protocol identifies devices differently, and duplicates or inconsistencies are a leading cause of failed bring-up.

| Protocol | Identifier | Typical Assignment Method |
| --- | --- | --- |
| **PROFINET IO** | Device name (and IP address) | Name assigned via DCP (Discovery and Configuration Protocol) from the engineering tool, IP supplied by the controller |
| **EtherNet/IP** | IP address | Rotary switches, BOOTP, DHCP or static configuration |
| **EtherCAT** | Position in the ring or a configured station address | Master assigns addresses during startup, based on topology |
| **Modbus TCP / RTU** | IP address plus unit ID (TCP), slave address 1 to 247 (RTU) | Static configuration |
| **PROFIBUS DP** | Station address (0 to 125) | DIP switches, software tool |
| **CANopen** | Node ID (1 to 127) | DIP switches, LSS (Layer Setting Services) |

Practices:

- Prepare an **IP and name plan** before site work: subnets, VLANs, reserved ranges, naming convention.
- Use a **discovery scan** (DCP identify for PROFINET, a CIP list-identity broadcast for EtherNet/IP, or a bus scan for fieldbuses) to compare found devices with the plan.
- **LLDP** (Link Layer Discovery Protocol) lets each device report its neighbors. Engineering tools use it to display the actual topology and to detect cabling errors against the planned topology.
- Avoid address overlap between the control network and other plant networks. If networks must interconnect, use routing with controlled rules, noting that real-time Ethernet frames of some protocols (for example PROFINET RT, which is carried directly over Ethernet) do not cross IP routers.

### Device Configuration

- **Description files:** GSDML (PROFINET), EDS (EtherNet/IP and CANopen), ESI (EtherCAT), GSD (PROFIBUS), IODD (IO-Link). Import the correct revision for the installed firmware, since mismatches cause parameterization failures.
- **Firmware:** Record versions and verify compatibility between devices, controller and engineering tool.
- **Parameters:** Set device parameters (filters, units, modes) and store them in the project. Use the controller to download them at startup where the protocol supports it, so that replacement devices come up identically.
- **Device replacement:** Some protocols and vendors support replacing a device without an engineering tool by using the neighbor information (for example topology-based name assignment with LLDP) or a stored configuration. Support varies by product, so confirm it during commissioning.
- **Safety devices:** Follow the safety manual's procedure for assigning safety addresses and validating the safety configuration. Treat it as a separate, documented step.

### Bring-up and Protocol State Machines

Understanding the state a device is stuck in narrows the cause quickly.

| Protocol | State Progression | Common Stuck Points |
| --- | --- | --- |
| **PROFINET IO** | Discovery (DCP) → name assignment → connection setup (Application Relationship) → parameterization → data exchange | Name mismatch, wrong GSDML, module configuration mismatch |
| **EtherNet/IP** | Network identity (IP) → explicit messaging → connection open (Forward_Open) → implicit I/O exchange | Wrong assembly instance or size, RPI too fast, multicast not delivered |
| **EtherCAT** | Init → Pre-Operational → Safe-Operational → Operational | Missing or wrong ESI, PDO mapping mismatch, distributed clocks configuration |
| **PROFIBUS DP** | Wait_Prm → Wait_Cfg → Data_Exchange | Wrong configuration length, parameter error, termination problems |
| **CANopen** | Initialization → Pre-operational → Operational (or Stopped) | Node ID clash, bit rate mismatch, no heartbeat |

The EtherCAT state machine in detail:

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp : mailbox communication configured
    PreOp --> SafeOp : PDO mapping and sync configured
    SafeOp --> Op : outputs enabled
    Op --> SafeOp : error or request
    SafeOp --> PreOp : error or request
    PreOp --> Init : error or request
    Init --> Bootstrap : firmware update
    Bootstrap --> Init : update done
```

In Pre-Operational, only acyclic mailbox communication runs. In Safe-Operational, inputs are read but outputs stay in a safe state. In Operational, full cyclic input and output run. A device that falls back from Operational shows an AL (application layer) status code that identifies the reason.

### Diagnostic Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Layered Diagnostic Model (svg_diagram)</text>
<text x="150" y="58" text-anchor="middle" font-weight="bold" fill="#111111">Layer</text>
<text x="400" y="58" text-anchor="middle" font-weight="bold" fill="#111111">Typical Symptoms</text>
<text x="640" y="58" text-anchor="middle" font-weight="bold" fill="#111111">Tools</text>
<rect x="20" y="70" width="260" height="60" rx="6" fill="#e9d5ff" stroke="#7e22ce" />
<text x="150" y="95" text-anchor="middle" font-weight="bold" fill="#111111">Application</text>
<text x="150" y="115" text-anchor="middle" fill="#111111">connections, alarms, I/O data</text>
<rect x="20" y="140" width="260" height="60" rx="6" fill="#bbf7d0" stroke="#15803d" />
<text x="150" y="165" text-anchor="middle" font-weight="bold" fill="#111111">Network / Transport</text>
<text x="150" y="185" text-anchor="middle" fill="#111111">IP, VLAN, multicast, routing</text>
<rect x="20" y="210" width="260" height="60" rx="6" fill="#fde68a" stroke="#b45309" />
<text x="150" y="235" text-anchor="middle" font-weight="bold" fill="#111111">Data Link</text>
<text x="150" y="255" text-anchor="middle" fill="#111111">frames, FCS errors, switching</text>
<rect x="20" y="280" width="260" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="150" y="305" text-anchor="middle" font-weight="bold" fill="#111111">Physical</text>
<text x="150" y="325" text-anchor="middle" fill="#111111">cable, connector, EMC, power</text>
<text x="400" y="105" text-anchor="middle" fill="#111111">watchdog trips, wrong data, alarms</text>
<text x="400" y="175" text-anchor="middle" fill="#111111">devices unreachable, flooding</text>
<text x="400" y="245" text-anchor="middle" fill="#111111">CRC errors, drops, loops</text>
<text x="400" y="315" text-anchor="middle" fill="#111111">link flaps, intermittent loss</text>
<text x="640" y="105" text-anchor="middle" fill="#111111">engineering tool diagnostics</text>
<text x="640" y="175" text-anchor="middle" fill="#111111">ping, ARP, packet capture</text>
<text x="640" y="245" text-anchor="middle" fill="#111111">switch counters, SNMP</text>
<text x="640" y="315" text-anchor="middle" fill="#111111">cable tester, scope, LEDs</text>
<line x1="285" y1="100" x2="515" y2="100" stroke="#999999" stroke-dasharray="3 3" />
<line x1="285" y1="170" x2="515" y2="170" stroke="#999999" stroke-dasharray="3 3" />
<line x1="285" y1="240" x2="515" y2="240" stroke="#999999" stroke-dasharray="3 3" />
<line x1="285" y1="310" x2="515" y2="310" stroke="#999999" stroke-dasharray="3 3" />
</svg>

### Diagnostic Mechanisms

#### Built-in Device Diagnostics

| Mechanism | Description |
| --- | --- |
| **Status LEDs** | Link/activity, network status, module status, bus error. Learn the LED code of each device and document it for maintenance |
| **PROFINET diagnosis and alarms** | Devices report channel diagnostics (for example wire break, short circuit, overtemperature) and alarms to the controller, which can surface them in the engineering tool and HMI |
| **EtherNet/IP CIP objects** | Identity, TCP/IP interface and Ethernet link objects expose device identity, network settings and link counters through explicit messaging |
| **EtherCAT working counter** | Each datagram carries a working counter that every addressed device increments. A value different from the expected sum indicates a missing or misbehaving device |
| **EtherCAT ESC error counters** | The EtherCAT slave controller keeps per-port counters (invalid frames, receive errors, lost link). Reading them localizes a bad cable segment, since errors accumulate at the port downstream of the fault |
| **CANopen EMCY and error register** | Emergency messages and the standard error register object report device faults. Heartbeat or node guarding detects absent nodes |
| **PROFIBUS diagnostic telegrams** | Slaves report standard and extended diagnostics to the master |
| **Web servers, syslog** | Many devices offer a web page or log output for settings and events. Treat them as part of the attack surface and secure them |

#### Network Management Protocols

- **SNMP:** Retrieves interface counters (errors, discards, octets), link status and device inventory from managed switches and many devices (MIB-II, LLDP-MIB, vendor MIBs). Polling the counters over time reveals trends.
- **LLDP:** Provides neighbor and topology information.
- **Syslog and traps:** Push event notifications to a central collector.
- **Port mirroring and network TAPs:** Provide copies of traffic to a protocol analyzer. A hardware TAP does not drop frames and is passive.

#### Protocol Analysis

A protocol analyzer such as Wireshark has dissectors for many industrial protocols. Typical capture identifiers:

| Protocol | Capture Filter (BPF) | Typical Wireshark Display Filter (verify per version) |
| --- | --- | --- |
| PROFINET RT / DCP | `ether proto 0x8892` | `pn_rt`, `pn_dcp` |
| EtherNet/IP explicit | `tcp port 44818` | `enip`, `cip` |
| EtherNet/IP implicit I/O | `udp port 2222` | `enip` |
| Modbus TCP | `tcp port 502` | `mbtcp` |
| EtherCAT | `ether proto 0x88a4` | `ecat` |
| LLDP | `ether proto 0x88cc` | `lldp` |

Practical notes:

- On a switched network, you only see traffic that the switch sends to your port, so configure port mirroring or insert a TAP.
- In a line topology, as used by EtherCAT, insert a TAP in the segment of interest or use a dedicated diagnostic tool.
- Capture at the controller port first, since all device traffic converges there.
- Time stamps from a general-purpose PC network card have limited accuracy (typically software time-stamped). For jitter measurements at the microsecond level, use hardware time-stamping (NIC or TAP) [Inference: accuracy depends on hardware and driver].

### Quantitative Diagnostics

#### Frame Error Ratio

$$FER = \frac{N_{err}}{N_{total}}$$

where $N_{err}$ is the number of frames with errors (for example FCS errors) and $N_{total}$ the total frames on a port. In a healthy industrial Ethernet link, error counters should stay at or very near zero. Treat any steadily increasing counter as a fault to investigate, since errors reflect physical problems such as damaged cable, poor shielding, EMC interference or a speed or duplex mismatch.

#### Cycle Jitter

For cyclic traffic with nominal period $T_{nom}$ and observed frame arrival times $t_k$, the intervals are $\Delta t_k = t_{k+1} - t_k$ and the jitter metrics are:

$$J_{max} = \max_k \left| \Delta t_k - T_{nom} \right| \qquad \sigma_J = \sqrt{\frac{1}{N-1}\sum_{k}\left(\Delta t_k - \overline{\Delta t}\right)^2}$$

A gap longer than one period indicates one or more missed cycles. The number of missed cycles is roughly $\mathrm{round}(\Delta t_k / T_{nom}) - 1$.

#### Watchdog and Data-Hold Time

Cyclic protocols supervise the exchange with a watchdog (a timeout that triggers a connection loss and the device's failsafe behavior). A generic form is:

$$T_{wd} = F_{wd} \cdot T_{cycle}$$

where $F_{wd}$ is the watchdog (or timeout multiplier) factor. PROFINET uses a watchdog factor applied to the send cycle, and CIP-based connections use a timeout multiplier on the requested packet interval (RPI). The exact configuration parameters differ by protocol, so consult the specific documentation.

Choosing $F_{wd}$ is a trade-off:

- **Too small:** Transient jitter or a single lost frame trips the watchdog, causing spurious connection loss and machine stops.
- **Too large:** Real failures take longer to detect, which lengthens the fault reaction time that the safety and process analyses allow.

**Example**

A jitter analyzer for captured arrival times of a 4 ms cyclic stream, with a watchdog factor of 3 (so the watchdog is 12 ms). The script separates regular intervals (for jitter statistics) from gaps (missed cycles) and checks whether any gap exceeds the watchdog.

```python
import statistics

def analyze(ts, t_nom, wd_factor):
    iv = [b - a for a, b in zip(ts, ts[1:])]
    gaps = [(i, x) for i, x in enumerate(iv) if x > 1.5 * t_nom]
    regular = [x for x in iv if x <= 1.5 * t_nom]
    dev = [x - t_nom for x in regular]
    wd = wd_factor * t_nom
    return {
        "frames": len(ts),
        "mean_ms": round(statistics.mean(regular), 4),
        "stdev_ms": round(statistics.stdev(regular), 4),
        "max_abs_jitter_ms": round(max(abs(d) for d in dev), 4),
        "gaps": [(i, round(x, 3), round(x / t_nom) - 1) for i, x in gaps],
        "watchdog_ms": wd,
        "watchdog_trips": [i for i, x in gaps if x > wd],
    }

ts = [0.000, 4.002, 7.998, 12.001, 16.003, 19.999, 24.004,
      36.001, 40.000, 44.002, 47.999]
for k, v in analyze(ts, 4.0, 3).items():
    print(f"{k}: {v}")
```

**Output**



```
frames: 11
mean_ms: 4.0002
stdev_ms: 0.0033
max_abs_jitter_ms: 0.005
gaps: [(6, 11.997, 2)]
watchdog_ms: 12.0
watchdog_trips: []
```

The regular cycles are tight (maximum jitter 5 µs), but the interval at index 6 is 11.997 ms, which means two cycles were missed. The gap is only 3 µs below the 12 ms watchdog, so no connection loss occurred this time. A slightly longer gap would have tripped the watchdog. The margin shows why missed-cycle statistics are worth tracking even when no alarm has been raised.

### Network Infrastructure Checks

Managed switches are part of the control system and must be commissioned like any other device.

| Feature | Commissioning Check |
| --- | --- |
| **Port speed and duplex** | Fixed or auto-negotiated settings match the connected devices, with no negotiation fallback to half duplex |
| **VLANs** | Control, safety-related, diagnostic and IT traffic are segmented as designed, with trunk ports configured correctly |
| **QoS** | Priority tagging (IEEE 802.1p, DSCP) preserves real-time traffic priority under load |
| **IGMP snooping and querier** | For protocols that use multicast (for example EtherNet/IP implicit I/O), snooping must be enabled and a querier present, otherwise multicast traffic is flooded to every port and can overload devices |
| **Spanning tree and ring protocols** | Loop protection or a ring protocol (RSTP, MRP, DLR) is configured, with a verified manager role |
| **Storm control** | Broadcast and multicast limits protect against floods |
| **LLDP and SNMP** | Enabled for topology detection and monitoring |
| **Port security** | Unused ports disabled, access control per the security concept |
| **Configuration backup** | Switch configuration saved and versioned |

For redundant networks, **measure the recovery time** instead of trusting the nominal value. For example, the Media Redundancy Protocol supports configurable maximum recovery times (such as 500 ms, 200 ms, 30 ms and 10 ms profiles) and ring-based protocols are generally designed for much faster recovery than classic spanning tree (typically hundreds of milliseconds to seconds, varying with topology and settings). Pull a ring cable under load and record when cyclic data resumes.

### Systematic Troubleshooting

#### Method

1. **Define the symptom precisely:** which device, since when, what changed, how often, what is the fault state?
2. **Check the physical layer first:** link LEDs, cable, connector, power, switch port counters.
3. **Check addressing:** names, IPs, node IDs, duplicates, VLAN membership.
4. **Check configuration:** description file revision, module configuration, assembly sizes, parameter values.
5. **Check the connection state:** the protocol's state view in the engineering tool.
6. **Capture and analyze traffic** if the cause remains unclear.
7. **Change one thing at a time** and record the result.
8. **Document the root cause** and the corrective action.

#### Symptom to Cause

| Symptom | Likely Causes | First Actions |
| --- | --- | --- |
| Device not discovered | No link, wrong VLAN, cable fault, device powered off, different subnet | Check link LED, ping, verify VLAN and cable |
| Device found but no data exchange | Name or IP mismatch, wrong description file, module configuration mismatch | Compare configured and actual identity and modules |
| Intermittent connection loss | EMC interference, damaged cable, duplex mismatch, watchdog too tight, overloaded switch | Check error counters, cable, shielding, and the watchdog factor |
| Slow or irregular cycle | Network overload, multicast flooding, controller CPU load, switch QoS misconfiguration | Check port utilization, IGMP snooping, controller load |
| Duplicate IP address | Static address reused, DHCP and static ranges overlapping | Scan the network and compare against the IP plan |
| Wrong values in the controller | Byte or word order, scaling, address offset, signedness | Compare raw bytes with the device documentation |
| EtherCAT working counter mismatch | Device not responding, PDO mapping error, device in wrong state | Read AL status, check ESC error counters, compare configured and actual devices |
| CAN bus-off or many error frames | Missing or extra termination, bit rate mismatch, wiring fault | Measure resistance with power off, verify bit rate on all nodes |
| PROFIBUS devices dropping | Missing termination, stubs, reflections, address duplicates, too many nodes | Use a bus-quality tester, check termination and cable |
| Fault after replacing a device | Wrong firmware, wrong name or address, parameters not downloaded | Check device identity and parameter download |

### Performance Baseline and Acceptance Testing

At acceptance, collect measurable evidence:

| Measurement | Method | Acceptance Reference |
| --- | --- | --- |
| **Cycle time and jitter** | Capture at controller port, analyze intervals | Within the specified cycle and jitter limits |
| **Link utilization** | Switch counters (SNMP) or capture statistics | Below the design limit (for example a utilization ceiling set in the design) |
| **End-to-end latency** | Toggle an output, time the corresponding input in a loopback test | Meets the process requirement |
| **Error counters** | Read counters at start and after a soak period | Zero or stable |
| **Redundancy failover** | Cable pull under load | Recovery within the specified time |
| **Device restart** | Power-cycle each device and the controller | Automatic recovery to data exchange |
| **Load robustness** | Add background traffic in a controlled test | Real-time traffic unaffected |
| **Device replacement** | Replace a device with a spare | Correct automatic or procedural recovery |

Also run a **soak test**, with the system operating under normal load for an extended period, and read the error counters again at the end. Faults caused by thermal, vibration or EMC effects often appear only after hours of operation.

For safety-related functions, verify safety response times and validate the safety configuration according to the safety manual and the machine's validation plan. This is separate from, and in addition to, the network performance tests.

### Fault Injection

Test that the system behaves as designed when parts fail:

- Pull the cable of one device, then of the controller port.
- Power-cycle a device during operation.
- Restart the controller.
- Break a ring segment (for redundant networks).
- Stop a producer while keeping the link up (a frozen device).
- Disconnect a switch.

For each case, record detection time, the fault indication visible to the operator, the machine's reaction (safe state, hold-last-value or substitute values) and the recovery behavior. Compare the results with the design's expected behavior.

### Tools Overview

| Tool | Purpose |
| --- | --- |
| **Cable certifier / tester** | Verify cabling parameters, wire map, length, fault location |
| **Bus-quality tester** | Analyze signal quality on PROFIBUS and other serial buses |
| **Oscilloscope** | Inspect signal shape and reflections on serial buses (CAN, RS-485) |
| **Protocol analyzer** | Capture and decode industrial protocol traffic |
| **Network TAP / port mirror** | Provide a passive copy of traffic for analysis |
| **Engineering tool diagnostics** | Controller and device state, alarms, topology view |
| **SNMP manager** | Poll switch and device counters, show topology |
| **ping, ARP, traceroute** | Basic reachability checks |
| **Traffic generator** | Create controlled load for robustness testing, used carefully on live networks |
| **Spare devices and cables** | Fast swap tests to isolate faults |

### Documentation and Handover

The delivered package should let someone else maintain the system:

- As-built topology drawing with cable IDs and port assignments
- IP and name plan, device list with firmware versions and serial numbers
- Backups of controller projects, device parameters and switch configurations
- Baseline captures and measurement reports from acceptance
- Fault-injection results and expected behavior
- LED and diagnostic code reference for maintenance
- Spare-parts list and replacement procedures
- Change-management procedure for future modifications
- Security documentation (access, accounts, patch status) following the plant's security concept, for example the IEC 62443 approach

### Ongoing Monitoring and Maintenance

Diagnostics should continue after handover:

- **Trend counters:** Poll error and discard counters on switch ports and device ports with SNMP. A slow rise points to a degrading cable or connector before it causes a stoppage.
- **Alarm integration:** Route device and network alarms into the HMI, SCADA or a maintenance system, with severity and clear responsibilities.
- **Periodic baseline comparison:** Repeat a subset of the acceptance measurements after changes and at maintenance intervals.
- **Time synchronization:** Keep logs time-aligned across devices (NTP, or PTP where available) so events can be correlated.
- **Configuration drift control:** Compare running configurations with the stored baseline and control changes.
- **Security monitoring:** Observe unexpected devices, new connections and protocol anomalies, since passive monitoring tools designed for industrial networks can detect these.
- **Spare strategy:** Keep tested spares and known-good configurations ready.

### Common Pitfalls

- **Skipping the physical layer:** Application-level symptoms are often caused by cabling and termination faults.
- **No documented baseline:** Later problems cannot be compared with the healthy state.
- **Ignoring error counters:** Low but growing error counts signal a coming failure.
- **Watchdog tuned only for the bench:** Values that work in the lab can cause spurious trips on a loaded production network, or detect failures too slowly.
- **Disabled IGMP snooping:** Multicast flooding can overload devices and cause intermittent loss.
- **Changing several things at once:** The cause becomes unclear and the fix unrepeatable.
- **Capturing at the wrong place:** A mirror port placed away from the fault shows nothing relevant.
- **Trusting nominal figures:** Failover and cycle time values must be measured in the actual installation.
- **Leaving diagnostic access open:** Web pages, SNMP communities and engineering ports left at defaults are a security risk.
- **Missing handover data:** Maintenance teams without the baseline, backups and LED references lose time at every fault.

### Recent and Emerging Directions

- **Network-wide monitoring and anomaly detection:** Passive monitoring that learns normal industrial traffic patterns and flags deviations, used for both diagnostics and security. [Unverified] Effectiveness and false-alarm rates vary by product and plant.
- **TSN diagnostics:** Time-Sensitive Networking adds scheduled traffic, time synchronization and its own configuration and monitoring needs, so commissioning includes verifying schedules and clock synchronization quality. [Unverified] Tooling maturity is still evolving.
- **Standardized asset and diagnostic data models:** Efforts to expose diagnostics through OPC UA information models for uniform access across vendors.
- **Ethernet-APL and Single Pair Ethernet:** New physical layers bring their own cable, power and segment commissioning checks.
- **Remote commissioning and digital twins:** Simulated networks and devices allow pre-commissioning of configurations before hardware is installed. [Speculation] The degree to which simulation can replace physical layer verification is limited.
- **Predictive maintenance:** Analytics on counters and error trends to schedule maintenance before failures.

**Conclusion**

Commissioning turns a collection of installed devices into a verified system, and diagnostics keep it that way. A layered approach works best: verify the physical layer, then addressing, configuration, connection establishment and application behavior. Use the protocol's own diagnostics before packet capture. Measure cycle time, jitter, error counters and failover time instead of trusting nominal values, and record a baseline for later comparison. Fault injection and complete documentation make the system maintainable, and continued monitoring of counters and alarms catches degradation before it stops production.

**Related Topics**

- Industrial Ethernet installation guidelines (cabling, shielding, grounding)
- PROFINET DCP, LLDP and topology-based device replacement
- EtherNet/IP CIP objects and connection management
- EtherCAT working counter, AL status codes and distributed clocks diagnostics
- CANopen NMT, heartbeat and EMCY handling
- PROFIBUS bus-quality analysis
- Managed switch configuration (VLAN, QoS, IGMP snooping)
- Media redundancy protocols (MRP, DLR, PRP, HSR)
- SNMP monitoring and network management for OT
- Wireshark analysis of industrial protocols
- Network load and stress testing
- Industrial network security monitoring (IEC 62443)
- Time-Sensitive Networking commissioning
- Gateway and protocol conversion diagnostics