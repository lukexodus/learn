## PROFIBUS to PROFINET Migration and Proxy Integration


### Scope and Terminology

This reference covers the strategies, architectures, and engineering steps used to move from PROFIBUS-based automation to PROFINET, and to integrate existing PROFIBUS devices into a PROFINET network through proxy devices.

- **PROFIBUS DP:** A master/slave fieldbus on an RS-485 physical layer (9.6 kbit/s to 12 Mbit/s) with cyclic `Data_Exchange` between a Class 1 master and slaves. Devices are described by GSD files.
- **PROFIBUS PA:** The process automation variant using the MBP physical layer at 31.25 kbit/s, connected to DP through segment couplers or DP/PA links.
- **PROFINET IO:** An Industrial Ethernet protocol (IEC 61158 / IEC 61784-2, CPF 3) that uses a provider/consumer model. Real-time data is carried in Ethernet frames (EtherType 0x8892) without TCP/IP, and engineering and acyclic services use UDP/IP.
- **IO-Controller:** The PROFINET counterpart of a PROFIBUS Class 1 master (typically a PLC).
- **IO-Device:** The PROFINET counterpart of a PROFIBUS slave.
- **IO-Supervisor:** The PROFINET counterpart of a Class 2 master (an engineering or diagnostic tool).
- **GSDML file:** The XML-based device description for PROFINET IO-Devices (General Station Description Markup Language).
- **PROFIBUS Master Proxy (also called IE/PB Link or PN/PB Link):** A gateway that acts as a PROFIBUS DP master on the PROFIBUS side and as an IO-Device on the PROFINET side. The PROFIBUS slaves behind it appear as modules or sub-devices of the proxy.
- **PROFINET Proxy / Device Proxy:** In this context, a device that represents non-PROFINET devices (such as PROFIBUS slaves) as PROFINET IO-Devices to the IO-Controller.
- **Migration:** The planned transition of control, field devices, or both from PROFIBUS to PROFINET, whether in one step or in stages.

Product names, port counts, and capacity limits differ between vendors and firmware versions. The figures below are typical examples, so confirm them against the data sheets of the specific products used. Behavior may vary between devices and firmware versions.

---

### Why Migrate

| Driver | Explanation |
| --- | --- |
| Bandwidth | PROFINET runs on 100 Mbit/s or 1 Gbit/s Ethernet, well above the 12 Mbit/s DP maximum |
| Topology flexibility | Line, star, tree, and ring (with media redundancy) using standard Ethernet switching |
| Integrated services | One network for control, diagnostics, web services, and IT integration |
| Cabling and tooling | Standard Ethernet cabling and widely available technicians and components |
| Diagnostics | Rich standardized alarm and diagnostics model with topology detection |
| Device availability | New devices are increasingly offered with PROFINET only |
| Lifecycle | Aging PROFIBUS masters, spares, and expertise become harder to source |
| Extended functions | Support for IRT, TSN-based profiles, PROFIsafe over the same network, and Ethernet-APL for process devices |

Migration is not always necessary. Stable PROFIBUS installations with adequate spares and expertise may continue to run, and the business case should weigh downtime, engineering cost, and risk against the benefits.

---

### Protocol Comparison

| Aspect | PROFIBUS DP | PROFINET IO |
| --- | --- | --- |
| Physical layer | RS-485 (copper), fiber options | Ethernet (copper, fiber, wireless variants) |
| Maximum speed | 12 Mbit/s | 100 Mbit/s, 1 Gbit/s (and higher in newer profiles) |
| Access method | Token passing plus master/slave polling | Full-duplex switched Ethernet, scheduled by provider cycle |
| Addressing | Station address 0–125 | MAC address, IP address, and device name |
| Device naming | Address set by switch or `Set_Slave_Add` | Device name assigned through DCP (Discovery and Configuration Protocol) |
| Device description | GSD | GSDML |
| Max stations per segment | 32 (with repeaters, up to 126 per network) | Limited by switch infrastructure and controller capacity |
| Real-time classes | Single cyclic scheme | RT (Class 1), IRT (Class 3), and TSN-based real-time in newer versions |
| Typical cycle time | About 1 ms to tens of ms | Typically 1 ms to several hundred ms (RT), down to 250 µs or less (IRT) |
| Redundancy | Fiber ring, redundant masters (vendor-specific) | MRP (Media Redundancy Protocol), S2 and R1/R2 system redundancy |
| Safety | PROFIsafe over DP | PROFIsafe over PROFINET |
| Diagnostics | Standard, extended, channel-related | Alarms (diagnostic, process, pull/plug), I&M data, topology data |
| Parameterization | `Set_Prm` | Record data and parameter records through acyclic services |

---

### Concept Mapping

| PROFIBUS concept | PROFINET equivalent | Notes |
| --- | --- | --- |
| Class 1 master | IO-Controller | Exchanges cyclic data with IO-Devices |
| Class 2 master | IO-Supervisor | Engineering and diagnostics |
| Slave | IO-Device | Described by GSDML |
| Station address | Device name plus IP address | Name resolution through DCP |
| GSD | GSDML | XML schema, supports multiple modules and submodules |
| Module / slot | Slot / subslot / submodule | PROFINET has an additional level of hierarchy |
| Ident number | Vendor ID and Device ID | Both required for identification |
| `Data_Exchange` | Cyclic RT frames | Provider/consumer model |
| `Slave_Diag` | Diagnostic alarms and diagnostic records | Event-driven in PROFINET |
| DPV1 acyclic (MSAC_C1) | Record Data services (`Read`, `Write`) | Index and slot addressing similar in intent |
| DPV1 alarms | PROFINET alarm model | Alarm types include Process, Diagnosis, Pull, Plug, Update |
| `Set_Slave_Add` | DCP `Set` (name and IP) | Name assigned over the network |
| Slave watchdog | Watchdog factor and data hold factor | Configured per Application Relationship |
| Sync/Freeze | IRT isochronous mode (if used) | Different mechanism and configuration |

---

### Migration Strategies

#### Strategy Overview

| Strategy | Description | Typical use | Risk |
| --- | --- | --- | --- |
| Controller-first with proxy | Replace the PLC or master with a PROFINET IO-Controller, keep the PROFIBUS field devices behind a master proxy | Aging controller, field devices still healthy | Low field wiring risk, but the proxy adds cost and a point of failure |
| Field-device-first with PN/PB gateway | Replace field devices with PROFINET versions while the old controller remains, using a gateway where needed | Older controller still supported, new devices needed | Controller must support the necessary interface |
| Segment-by-segment migration | Convert one machine or area at a time | Large plants with downtime windows | Longer mixed-technology period |
| Big-bang migration | Replace controller, network, and devices together | New line, major rebuild | Highest risk, shortest mixed period |
| Parallel operation | Run old and new control in parallel for validation | Critical processes | Highest short-term effort |
| Keep PROFIBUS permanently | Use proxy for the long term | Hard-to-replace instruments, large installed PA base | Dependence on the proxy lifecycle |

```mermaid
flowchart TD
    A["Assess installed PROFIBUS base"] --> B{"Controller end-of-life?"}
    B -- Yes --> C["Controller-first: new PROFINET IO-Controller + master proxy"]
    B -- No --> D{"Field devices end-of-life?"}
    D -- Yes --> E["Field-device-first: PROFINET devices + gateway to existing master"]
    D -- No --> F["Retain PROFIBUS, plan monitoring and spares"]
    C --> G{"Downtime window large?"}
    G -- Yes --> H["Big-bang or large-area cutover"]
    G -- No --> I["Segment-by-segment migration"]
    E --> I
    H --> J["Validation and handover"]
    I --> J
    F --> J
```

#### Decision Factors

- Remaining lifetime and availability of the current PLC and field devices.
- Available shutdown windows and the cost of downtime.
- Application cycle-time and determinism needs.
- Number of PROFIBUS segments and the diversity of devices.
- Availability of PROFINET equivalents for each device (including PA instruments).
- Existing software investment (PLC logic, HMI tags, I/O addressing).
- Safety (PROFIsafe) requirements and recertification effort.
- Staff skills for Ethernet and IT networking.
- Cybersecurity requirements for the new Ethernet-based architecture.

---

### Proxy Architecture

#### PROFIBUS Master Proxy

A master proxy sits between the two networks and performs two roles at once:

- On the **PROFINET side**, it is an IO-Device that the IO-Controller configures from a GSDML file.
- On the **PROFIBUS side**, it is a DP master (Class 1, and often Class 2 capable) that polls the DP slaves.

The data of the PROFIBUS slaves is mapped into the proxy's I/O image, and the IO-Controller sees it as modules in the proxy device. The cyclic data path is:

```mermaid
flowchart LR
    PLC["PROFINET IO-Controller"] -- "PROFINET RT cyclic" --> PX["Master Proxy (IO-Device + DP Master)"]
    PX -- "DP Data_Exchange" --> S1["DP Slave 3"]
    PX -- "DP Data_Exchange" --> S2["DP Slave 4"]
    PX -- "DP Data_Exchange" --> S3["DP Slave 5"]
    PX -- "DP/PA link" --> PA["PA segment devices"]
```

**Key Points**

- The IO-Controller does not need PROFIBUS hardware or knowledge of PROFIBUS timing.
- The PROFIBUS cycle runs independently of the PROFINET cycle, so data reaches the controller with the sum of both delays plus any buffering in the proxy.
- The proxy needs its own PROFIBUS configuration (baud rate, slave addresses, GSD modules) in addition to its PROFINET configuration.
- Some products also pass through acyclic and diagnostic data, so asset management tools can still reach PROFIBUS devices.

#### Gateway Variants

| Variant | Role | Typical use |
| --- | --- | --- |
| Master proxy (PN to DP) | IO-Device on PROFINET, DP master on PROFIBUS | Keeps DP slaves under a new PROFINET controller |
| Slave proxy / gateway (DP to PN) | DP slave toward an old master, IO-Controller toward PROFINET devices | Keeps old PLC while adding PROFINET devices |
| DP/PA link or coupler | Connects PA segments to a DP network | Process instruments, also behind a proxy |
| Ethernet-APL field switch with legacy gateway | Brings Ethernet-APL instruments into the network | Process modernization [Inference: product availability varies] |
| Transparent bridge for tools | Tunnels engineering tool access | Remote diagnostics of PROFIBUS devices |

#### Proxy Behavior and Constraints

- **Data consistency:** Verify the consistency lengths supported by the proxy and the data blocks it maps. Mixed-length or large I/O blocks may need explicit consistent-data handling.
- **Update times:** The PROFINET update time and the PROFIBUS cycle time are separate. The effective latency from sensor to controller is approximately the PROFIBUS cycle time plus the proxy buffering plus the PROFINET update time, and in the worst case about two cycles of the slower network. [Inference: exact latency depends on the proxy implementation.]
- **Capacity limits:** The proxy has maximum numbers of DP slaves, I/O bytes, and diagnostic entries. Check these before sizing.
- **Fail-safe behavior:** Define what happens to outputs when the PROFINET link drops, the proxy stops, or a PROFIBUS slave fails.
- **Diagnostics mapping:** Slave diagnostics may be reported as proxy-level alarms or as module-specific diagnostic records, and the controller program must handle them.
- **Alarms and DPV1:** DPV1 alarms may be mapped to PROFINET alarms, depending on the product.
- **Single point of failure:** The proxy concentrates a whole PROFIBUS segment. Consider redundancy options or spare strategies for critical segments.

---

### Network Architecture After Migration

#### PROFINET Topologies

- **Line:** Devices with built-in switches chained in series. Cost-effective, but a break can isolate downstream devices.
- **Star:** Central managed switches, with each device on its own port. Easy to troubleshoot.
- **Ring (MRP):** Media Redundancy Protocol provides recovery from a single link break. A typical MRP recovery time is on the order of tens to a few hundred milliseconds. [Inference: configured profile and ring size determine it, so verify against the application's tolerance.]
- **Tree:** A combination of star and line segments.

```mermaid
flowchart TD
    CTRL["PROFINET IO-Controller"] --- SW1["Managed Switch (MRP manager)"]
    SW1 --- SW2["Switch A"]
    SW2 --- SW3["Switch B"]
    SW3 --- SW1
    SW2 --- D1["IO-Device"]
    SW3 --- D2["IO-Device"]
    SW3 --- PXY["Master Proxy"]
    PXY --- PB["PROFIBUS segment with DP slaves"]
```

#### Design Rules for the Ethernet Side

- Use industrial-grade managed switches that support PROFINET features (LLDP, DCP, SNMP, MRP, and VLAN or priority tagging as needed).
- Respect Ethernet segment limits (100 m for copper twisted pair per link, longer with fiber).
- Plan bandwidth. RT traffic is time-sensitive, so keep non-real-time traffic limited and use VLAN priority tagging (priority 6 is commonly used for RT, per PROFINET practice).
- Use topology planning data (neighbor information from LLDP) to support device replacement without engineering tools.
- Separate the plant network from the office network using firewalls or industrial DMZ designs, and apply network segmentation and access control (see Cybersecurity below).

#### Bandwidth Estimate

For a PROFINET RT frame, the wire time at 100 Mbit/s is approximately:

$$T_{frame} = \frac{8 \cdot (N_{payload} + N_{overhead})}{f_{link}}$$

Ethernet overhead includes preamble and start delimiter (8 bytes), MAC header (14 bytes), VLAN tag (4 bytes), PROFINET RT header and status (about 4 bytes), FCS (4 bytes), and the interframe gap (12 bytes). A conservative overhead assumption is about 46 bytes, and a minimum Ethernet frame payload of 40 bytes with VLAN applies.

**Example**

An IO-Device sends 32 bytes of cyclic input data at 100 Mbit/s. Using a payload of 40 bytes minimum (padding included) and 46 bytes of overhead:

$$T_{frame} = \frac{8 \times (40 + 46)}{100\times10^{6}} = 6.9\ \mu s$$

**Output**

Each cyclic frame occupies about 7 µs of wire time. With 50 devices each sending and receiving one frame per cycle, the load per direction is about $50 \times 6.9\ \mu s \approx 345\ \mu s$ per cycle. At a 4 ms cycle that is about 8.6 % of the link, so a single 100 Mbit/s link has ample margin. [Inference: actual loading depends on frame sizes, switch behavior, and topology, so verify with a network analyzer.]

---

### Engineering Workflow

```mermaid
flowchart TD
    A["1. Inventory and documentation"] --> B["2. Select strategy and hardware"]
    B --> C["3. Design network and addressing"]
    C --> D["4. Prepare engineering project (GSDML, GSD, I/O mapping)"]
    D --> E["5. Offline test and simulation"]
    E --> F["6. Installation and cutover"]
    F --> G["7. Commissioning and device naming"]
    G --> H["8. Functional and performance validation"]
    H --> I["9. Baseline and documentation handover"]
```

#### Step 1: Inventory and Documentation

- List every PROFIBUS segment, station address, device type, GSD version, and firmware.
- Record baud rate, bus parameters, and the cyclic I/O size per slave.
- Identify DPV1 features in use (acyclic reads, alarms).
- Identify PROFIsafe devices, PA segments, and any repeaters or fiber links.
- Capture a PROFIBUS baseline (live list, signal quality, cycle time) before changing anything.
- Back up the controller program, HMI project, and device parameter sets.

#### Step 2: Select Strategy and Hardware

- Choose the migration strategy using the decision factors above.
- Check proxy capacity: number of DP slaves, I/O bytes, baud rates, and the supported DP features (DPV1, DPV2, redundancy).
- Check that every PROFIBUS device is supported by the proxy (GSD import, module support).
- Check PROFINET controller capacity (number of IO-Devices, I/O bytes, cycle times).

#### Step 3: Design Network and Addressing

**PROFINET addressing has three layers:**

| Layer | Identifier | How assigned |
| --- | --- | --- |
| MAC address | Hardware address | Fixed at manufacture |
| Device name | Unique string (DNS-style naming rules) | Assigned over DCP, or by the controller (name-based) |
| IP address | IPv4 address, subnet, gateway | Assigned by the controller at startup from the project, or by DCP |

- Define a naming convention (for example `plant1-line2-prx01`) that is unique and human-readable. Device names follow lowercase letters, digits, and hyphens, with length limits defined in the standard.
- Reserve IP ranges per area, and keep the subnet size consistent with segmentation.
- Retain the PROFIBUS station address plan inside the proxy, since the DP master needs unique addresses per segment.

#### Step 4: Prepare the Engineering Project

1. Import the **GSDML** file of the proxy into the PROFINET engineering tool.
2. Import the **GSD** files of the DP slaves into the proxy's PROFIBUS configuration tool (some tools integrate both in one project).
3. Configure the proxy's PROFIBUS side: baud rate, bus parameters, HSA, slave addresses, module configuration, and parameters.
4. Map the slaves' I/O into the proxy's PROFINET modules and note the new I/O addresses in the controller.
5. Update the PLC program to use the new I/O addresses or, where possible, preserve the old addresses through symbolic naming or address remapping, to reduce code changes.
6. Rewrite diagnostic handling to use the PROFINET alarm and diagnostic model.
7. Configure watchdog and update times for the proxy IO-Device.
8. Configure the fail-safe behavior for outputs on connection loss.

**Example: Update-time and watchdog check**

PROFINET watchdog time is derived from the send clock, reduction ratio, and watchdog factor:

$$T_{update} = T_{sendclock} \times RR$$



$$T_{watchdog} = T_{update} \times WDF$$

With a send clock of 1 ms, a reduction ratio of 4, and a watchdog factor of 3:

$$T_{update} = 1\ \text{ms} \times 4 = 4\ \text{ms}$$



$$T_{watchdog} = 4\ \text{ms} \times 3 = 12\ \text{ms}$$

**Output**

The connection is declared failed if no valid frame arrives within about 12 ms. Choose the factors so that the watchdog tolerates occasional frame loss but still meets the process safety time. [Inference: acceptable values depend on the application and the proxy's internal PROFIBUS cycle.]

#### Step 5: Offline Test and Simulation

- Test the PLC logic in simulation where possible.
- Pre-load the proxy configuration on a bench setup with a representative subset of slaves.
- Verify the I/O mapping and diagnostics with the engineering tool before installation.
- Confirm GSD and GSDML versions match the devices to be installed.

#### Step 6: Installation and Cutover

- Prepare a rollback plan, including how to restore the old controller and network quickly.
- Install Ethernet cabling and switches before the downtime window where possible.
- Retain the existing PROFIBUS cabling, terminators, and shield grounding. Check them against current guidelines, since a marginal segment that worked with an old master may not tolerate a different master's timing.
- Connect the proxy at the PROFIBUS segment. Keep exactly two active terminators per segment and treat the proxy's PROFIBUS port as a normal bus station for termination planning.
- Do not leave both old and new masters on the same PROFIBUS segment unless the design is intentional (for example, a Class 2 master or a multi-master setup).

#### Step 7: Commissioning and Device Naming

1. Power the proxy and PROFINET network.
2. Use the engineering tool to **scan** the network (DCP) and detect devices.
3. **Assign device names** (DCP `Set Name`) matching the project, and assign IP addresses where not set by the controller.
4. Download the configuration to the controller and, if required, to the proxy.
5. Verify that the Application Relationship (AR) is established and the proxy reports data exchange with all PROFIBUS slaves.
6. Check diagnostics on both sides: the PROFINET alarms in the controller and the proxy's DP slave status.

#### Step 8: Functional and Performance Validation

- Test every I/O point (force or simulate inputs, verify outputs).
- Measure end-to-end latency for time-critical signals.
- Verify fail-safe behavior by pulling PROFIBUS connectors, stopping the controller, or removing the PROFINET link in a safe test condition.
- Verify diagnostics and alarms flow to HMI and maintenance systems.
- Run a soak test under worst-case plant conditions and monitor both networks.
- Verify device replacement behavior (name assignment via topology information, if used).

#### Step 9: Baseline and Handover

- Record the new live lists, topology, IP and name tables, and cycle and update times.
- Archive the original PROFIBUS baseline for comparison.
- Document the PROFINET network design, switch configurations, and VLAN or priority settings.
- Keep backups of the proxy configuration, controller program, and device parameters.

---

### Special Topics

#### PROFIsafe Migration

PROFIsafe runs over both PROFIBUS and PROFINET, with a safety layer on top of the standard transport. Migration may affect safety verification.

- The safety function logic and F-parameters (F_Source_Add, F_Dest_Add, F_WD_Time) must be reviewed and revalidated.
- A proxy may or may not support PROFIsafe pass-through. Verify this in the product documentation, and do not assume it.
- Changing the transport can change the achievable watchdog (F_WD_Time) margins, because the added proxy cycle contributes to the response time.
- Safety response time must be recalculated and re-approved according to the applicable safety standards (for example IEC 61508 and IEC 62061 or ISO 13849). Follow the safety assessor's requirements.

#### PROFIBUS PA Migration

PA process instruments are often long-lived, so many installations keep PA while modernizing the host side.

- A **DP/PA link or coupler** stays in place, and a master proxy or controller connects to the DP side.
- Asset management tools (FDT/DTM or EDDL / FDI-based) can continue to reach PA devices through the proxy when it supports acyclic pass-through.
- Ethernet-APL (Advanced Physical Layer) is the Ethernet-based replacement for PA, offering 10 Mbit/s single-pair Ethernet with power and Ex capability. Moving PA devices to Ethernet-APL means replacing devices and trunk infrastructure, so it usually happens at instrument end-of-life rather than as a bulk rewire. [Inference: adoption timing depends on the plant and vendor roadmaps.]
- Check PA profile compatibility (PA Profile 3.x) between old and new devices to preserve process value structure and status bytes.

#### Redundancy

| Layer | PROFIBUS option | PROFINET option |
| --- | --- | --- |
| Media | Redundant fiber ring (vendor-specific) | MRP ring |
| Controller | Redundant masters (vendor-specific) | S2 and R1/R2 system redundancy |
| Proxy | Second proxy on a second segment, or redundant DP master with vendor support | Redundant proxies on separate IO connections |
| Power | Dual supplies | Dual supplies and PoE considerations |

Redundancy through a proxy is vendor-specific, so check whether the proxy supports redundant controller connections (for example S2 or R1 access) and whether the DP side supports redundant master operation.

#### Isochronous and High-Speed Applications

PROFIBUS offers isochronous mode (DPV2) for synchronized drives. PROFINET offers IRT, which requires IRT-capable switches in the devices and a topology-defined schedule. A proxy generally cannot preserve isochronous behavior across the two technologies, so applications that rely on isochronous mode (for example motion control) typically need native PROFINET IRT devices rather than a proxy. [Inference: verify per product.]

#### Cybersecurity

Ethernet-based architecture increases the attack surface compared with an isolated fieldbus.

- Segment the control network and use firewalls or an industrial DMZ at its boundary.
- Follow the defense-in-depth concepts of IEC 62443.
- Disable unused switch ports and services, and change default credentials.
- Use access control on engineering workstations and proxy configuration interfaces.
- Monitor network traffic and keep firmware updated, with a controlled patch process.
- Consider that DCP and the PROFINET real-time protocols have no built-in authentication in classic versions, so network-level protection matters. [Inference: newer PROFINET security classes add measures, but support depends on product versions.]

---

### Performance Considerations

#### Latency Chain

The end-to-end latency from a PROFIBUS sensor to a PLC variable includes:

$$T_{total} \approx T_{sensor} + T_{PB\,cycle} + T_{proxy} + T_{PN\,update} + T_{PLC\,scan}$$

**Example**

A sensor on a 1.5 Mbit/s DP segment has a PROFIBUS cycle of 5 ms. The proxy adds up to one buffering step, taken as 5 ms. The PROFINET update time is 4 ms, and the PLC scans every 10 ms.

Worst case, ignoring the sensor's own response time:

$$T_{total} \approx 5 + 5 + 4 + 10 = 24\ \text{ms}$$

**Output**

A worst-case latency of about 24 ms. If the application needs less than this, reduce the PROFIBUS cycle (higher baud rate, fewer slaves per master), reduce the PROFINET reduction ratio, use a faster PLC task, or replace the critical device with a native PROFINET device. [Inference: proxy buffering behavior is product-specific, so use measurements.]

#### Capacity and Scaling

- Split large PROFIBUS networks across several proxy ports or proxies, so the DP cycle stays acceptable.
- Check controller limits on the number of IO-Devices, the total I/O bytes, and the number of Application Relationships.
- Consider increasing the send clock or reduction ratio for non-critical proxies to free bandwidth.

---

### Troubleshooting Migration Issues

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Proxy not found during network scan | Wrong subnet, cable fault, switch port disabled | Check link LEDs, switch configuration, and tool network adapter |
| Proxy found but no name | Name not assigned yet | Assign the device name through DCP |
| Name mismatch error at startup | Name differs from project | Reassign the name exactly as configured |
| AR not established | Wrong GSDML version, module configuration mismatch | Compare module list with project, reimport GSDML |
| Proxy active but DP slaves missing | DP address, baud rate, or termination issue | Check live list on the PROFIBUS side and re-run physical layer tests |
| Slave in parameterization fault | Wrong GSD or module setup in proxy | Re-import GSD, correct the modules and parameters |
| Data appears shifted or swapped | Byte order or I/O mapping offset differences | Review mapping, check endianness and consistent-data settings |
| Intermittent connection loss | Watchdog too short, network congestion, cabling | Increase the watchdog factor, check switch loads and cables |
| High latency | Large DP cycle, high reduction ratio | Increase baud rate, reduce slaves per proxy, lower the reduction ratio |
| Diagnostics not shown in controller | Diagnostic mapping differs from PROFIBUS | Update PLC diagnostic handling and alarm OBs |
| Safety communication errors | F_WD_Time too tight, proxy delay not accounted | Recalculate response time and adjust the safety parameters |
| MRP ring does not recover | Wrong manager or client roles, mixed MRP domains | Review MRP configuration on all ring members |

Always determine first which network is at fault. Check the PROFINET side with the engineering tool and switch diagnostics, and the PROFIBUS side with the physical layer and protocol analysis methods.

---

### Best-Practice Checklist

**Key Points**

- Inventory the PROFIBUS installation, and record a baseline before changing it.
- Choose a migration strategy based on lifecycle, downtime windows, and risk, and do not assume a full replacement is needed.
- Verify proxy capacity, supported features (DPV1, PROFIsafe, PA, redundancy), and device compatibility before purchase.
- Keep the PROFIBUS segment compliant with installation guidelines (two active terminators, shield connection, correct cabling). A proxy does not repair a poor physical layer.
- Plan PROFINET naming, IP addressing, VLAN or priority settings, and topology before commissioning.
- Use managed industrial switches and apply MRP where link redundancy is required.
- Re-engineer diagnostics and alarm handling for the PROFINET model.
- Recalculate response times, watchdogs, and safety parameters, especially for PROFIsafe.
- Evaluate end-to-end latency for time-critical signals, and move those devices to native PROFINET if the proxy delay is too high.
- Segment the network and apply IEC 62443 cybersecurity measures.
- Test in advance, prepare a rollback plan, and record a new baseline after cutover.

**Conclusion**

Migration from PROFIBUS to PROFINET can be done incrementally and with low risk using proxy devices that present PROFIBUS slaves as PROFINET IO-Devices. The proxy preserves existing field investments while the controller and network move to Ethernet, and native PROFINET devices can replace PROFIBUS devices as they reach end of life. Success depends on careful inventory, correct sizing of the proxy and network, rework of addressing, diagnostics, and safety parameters, and disciplined commissioning and validation.

**Related Topics**

- PROFINET IO fundamentals: IO-Controller, IO-Device, Application Relationships, and communication relationships
- PROFINET real-time classes: RT, IRT, and TSN
- GSDML structure and device modeling (slots, subslots, submodules)
- DCP, LLDP, and topology detection
- Media Redundancy Protocol (MRP) and system redundancy
- PROFIsafe and functional safety over PROFINET
- Ethernet-APL and migration of process instrumentation
- IEC 62443 and industrial network cybersecurity
- PROFINET diagnostics and alarm handling
- Network design and switch configuration for industrial Ethernet