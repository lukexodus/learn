## Comparing Platform Ecosystems and Selection Criteria


Choosing a PLC platform is a decision about an entire ecosystem: hardware families, engineering software, industrial networks, HMI/SCADA, drives and motion, safety, cybersecurity, cloud connectivity, training, and local support. The CPU is only one part of that. This reference compares the major platforms and gives a structured method for choosing among them.

> Product names, licensing models, and feature sets change between vendor releases. Treat platform-specific details as a snapshot and verify them against current vendor documentation before making purchasing or design decisions.

---

### What a Platform Ecosystem Includes

A **PLC platform ecosystem** is the set of vendor-supplied or vendor-supported components that together let you design, program, commission, operate, and maintain an automation system.

| Layer | Typical Elements | Selection Impact |
| --- | --- | --- |
| Controllers | Compact, modular, rack-based, PC-based, safety CPUs | Performance, scalability, cost per I/O |
| Distributed I/O | Remote I/O islands, IO-Link masters, fieldbus couplers | Wiring cost, topology flexibility |
| Engineering software | IDE, simulators, libraries, version control integration | Productivity, licensing cost, learning curve |
| Programming languages | IEC 61131-3 (LD, FBD, ST, SFC, IL) plus vendor extensions | Portability, developer availability |
| Industrial networks | PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, POWERLINK, Modbus TCP | Device compatibility, determinism |
| HMI/SCADA | Panels, runtime software, historians, MES links | Integration effort, tag reuse |
| Drives and motion | VFDs, servo drives, motion function blocks | Axis synchronization, commissioning speed |
| Functional safety | Safety PLCs, safety I/O, safety protocols | Certification (SIL/PL), wiring reduction |
| Security | Authentication, encryption, secure boot, network segmentation support | Compliance with IEC 62443 |
| Connectivity | OPC UA, MQTT, REST, cloud/edge gateways | IIoT and data analytics readiness |
| Support | Distributors, integrators, training, forums, spare parts | Downtime risk, lifecycle cost |

**IEC 61131-3** is the international standard defining PLC programming languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in recent editions). Vendors implement it with differing extensions, which limits how portable code is between platforms.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>PLC Platform Ecosystem Layers (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC Platform Ecosystem Layers (svg_diagram)</text>
<rect x="60" y="45" width="520" height="44" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="320" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Enterprise / Cloud: MES, ERP, Analytics, IIoT Platforms</text>
<rect x="60" y="99" width="520" height="44" rx="6" fill="#e6fcf5" stroke="#0ca678" />
<text x="320" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Supervision: HMI, SCADA, Historian, OPC UA / MQTT Gateways</text>
<rect x="60" y="153" width="520" height="44" rx="6" fill="#fff4e6" stroke="#f08c00" />
<text x="320" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Control: PLC / PAC / Soft PLC + Engineering Software (IEC 61131-3)</text>
<rect x="60" y="207" width="520" height="44" rx="6" fill="#fff0f6" stroke="#d6336c" />
<text x="320" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Networks: PROFINET, EtherNet/IP, EtherCAT, CC-Link IE, POWERLINK</text>
<rect x="60" y="261" width="520" height="44" rx="6" fill="#f3f0ff" stroke="#7048e8" />
<text x="320" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Field Devices: Distributed I/O, Drives, Servos, Safety, IO-Link</text>
<rect x="60" y="315" width="520" height="44" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="320" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Cross-cutting: Security, Lifecycle, Training, Local Support</text>
</svg>

---

### Major Platform Profiles

#### Siemens (SIMATIC)

- **Controllers:** S7-1200 (compact), S7-1500 (mid to high-end), ET 200 distributed I/O. Legacy S7-300/400 systems are being replaced by S7-1500 [Unverified: exact phase-out dates vary by region and product; check Siemens lifecycle notices].
- **Engineering:** TIA Portal integrates PLC programming (STEP 7), HMI (WinCC), drive configuration, and safety in one environment.
- **Languages:** LAD, FBD, SCL (Siemens' Structured Text), GRAPH (sequential), STL (legacy).
- **Networks:** PROFINET (native), PROFIBUS (legacy), OPC UA server on many CPUs.
- **Strengths:** Very broad product range, tight integration with SINAMICS drives, strong presence in Europe and many global markets, mature safety (PROFIsafe).
- **Considerations:** Engineering license costs, a large software footprint, and project-version compatibility between TIA Portal releases.

#### Rockwell Automation (Allen-Bradley)

- **Controllers:** ControlLogix, CompactLogix, GuardLogix (safety), Micro800 (small machines).
- **Engineering:** Studio 5000 Logix Designer, with Connected Components Workbench for Micro800.
- **Languages:** LD, FBD, ST, SFC, all with a tag-based (symbolic) memory model.
- **Networks:** EtherNet/IP (built on the Common Industrial Protocol, CIP), with CIP Safety and CIP Motion.
- **Strengths:** Dominant in North America [Inference: based on commonly cited regional market patterns], integration with FactoryTalk software, PowerFlex drives, and Kinetix servos, and a large integrator community.
- **Considerations:** Typically higher acquisition and software subscription cost, and a controller-centric architecture that suits process and hybrid plants well.

#### Mitsubishi Electric (MELSEC)

- **Controllers:** iQ-R (high-end modular), iQ-F (compact, successor to the FX series), legacy Q and L series.
- **Engineering:** GX Works3.
- **Languages:** LD, ST, FBD/LD, SFC.
- **Networks:** CC-Link IE (Field, TSN, Control), SLMP for open messaging, plus Ethernet options.
- **Strengths:** Strong presence in Asia, especially Japan, compact high-speed CPUs, and a robust ecosystem for machine builders and electronics manufacturing.
- **Considerations:** The CC-Link family is used less widely outside Asia, so verify local support.

#### Omron (Sysmac)

- **Controllers:** NX/NJ machine automation controllers, CP/CJ series (legacy).
- **Engineering:** Sysmac Studio, a single environment for logic, motion, safety, and vision.
- **Languages:** LD, ST, and function blocks with strongly typed variables.
- **Networks:** EtherCAT (master), EtherNet/IP.
- **Strengths:** Integrated motion, vision, safety, and robotics, and a machine-centric philosophy.
- **Considerations:** Narrower process-industry offering than the largest vendors.

#### Schneider Electric (Modicon)

- **Controllers:** M221/M241/M251 (machine, CODESYS-based runtimes), M340 and M580 (process and infrastructure).
- **Engineering:** EcoStruxure Machine Expert (machine controllers), EcoStruxure Control Expert (M340/M580).
- **Networks:** Modbus TCP (originated as a Modbus RTU serial protocol at Modicon), EtherNet/IP, PROFINET on some devices.
- **Strengths:** Utilities, building, water, and energy applications, with M580 offering Ethernet-native redundancy and cybersecurity features.
- **Considerations:** Different engineering tools across product lines.

#### Beckhoff (TwinCAT)

- **Controllers:** PC-based control using industrial PCs and embedded PCs (CX series), with I/O terminals over EtherCAT.
- **Engineering:** TwinCAT 3, integrated with Microsoft Visual Studio.
- **Languages:** IEC 61131-3 plus C/C++ real-time modules and MATLAB/Simulink integration.
- **Networks:** EtherCAT (created by Beckhoff, now managed by the EtherCAT Technology Group), ADS for messaging.
- **Strengths:** High performance, multi-core scaling, motion and CNC in one runtime, and an open, IT-friendly architecture.
- **Considerations:** Requires stronger PC and software skills and has a different maintenance model than traditional PLCs.

#### CODESYS-Based Platforms

**CODESYS** is a hardware-independent IEC 61131-3 development environment and runtime, licensed by many controller manufacturers (for example WAGO, Eaton, and others). The same IDE can target many brands of hardware.

- **Strengths:** Lower vendor lock-in for logic, a large pool of compatible hardware, and low-cost options.
- **Considerations:** Each vendor customizes libraries, I/O configuration, and diagnostics, so **the IDE is common but the projects are not fully portable** without rework.

#### B&R (ABB Group)

- **Engineering:** Automation Studio, with mapp Technology software components.
- **Networks:** POWERLINK (open, deterministic Ethernet), OPC UA, and others.
- **Strengths:** Machine building, high-speed motion, and modular software components.

#### Other Notable Vendors

Keyence (KV series), Delta (AH/DVP), Fuji Electric, ABB (AC500), Panasonic, Festo, and many regional brands. These are frequently chosen for cost, local availability, or specialized machine segments.

---

### Cross-Platform Comparison

| Attribute | Siemens | Rockwell | Mitsubishi | Omron | Schneider | Beckhoff |
| --- | --- | --- | --- | --- | --- | --- |
| Primary IDE | TIA Portal | Studio 5000 | GX Works3 | Sysmac Studio | Machine Expert / Control Expert | TwinCAT 3 |
| Addressing model | Symbolic and absolute | Tag-based | Device-based and labels | Typed variables | Symbolic and located | Symbolic (typed) |
| Native network | PROFINET | EtherNet/IP | CC-Link IE | EtherCAT | Modbus TCP | EtherCAT |
| Motion integration | Technology objects | CIP Motion | Simple Motion modules | Built-in NJ/NX motion | Motion via CODESYS or M580 modules | Very strong (TwinCAT Motion, CNC) |
| Safety | F-CPU, PROFIsafe | GuardLogix, CIP Safety | Safety CPUs, CC-Link IE Safety | Safety CPUs, FSoE | Safety modules | TwinSAFE (FSoE) |
| Strong regions | Europe, global | North America | Asia (Japan) | Asia, Europe | Europe, global | Europe, machine builders worldwide |
| Typical sweet spot | Discrete and process, all sizes | Large discrete and hybrid | Compact machines, electronics | Machines with vision and robotics | Utilities, buildings, infrastructure | High-performance machines and PC-based control |

Regional strength descriptions are general market tendencies [Inference] and vary by industry and country.

---

### Interoperability and Communication Standards

Open standards reduce lock-in. **OPC UA** (Open Platform Communications Unified Architecture) is a platform-independent, service-oriented protocol with built-in security and information modeling. It is the common way to connect PLCs from different vendors to SCADA, MES, and cloud systems.

| Protocol | Layer/Use | Determinism | Openness |
| --- | --- | --- | --- |
| PROFINET | Fieldbus/I-O and controller-to-controller | Real-time (RT/IRT) | Open standard, PROFIBUS and PROFINET International |
| EtherNet/IP | Fieldbus, controller-to-controller | Soft real-time, CIP Motion for sync | Open, managed by ODVA |
| EtherCAT | Fieldbus, I/O and servo | Hard real-time, sub-millisecond cycles | Open, EtherCAT Technology Group |
| CC-Link IE (TSN) | Fieldbus and controller network | Real-time, TSN-capable | Open, CC-Link Partner Association |
| POWERLINK | Fieldbus | Hard real-time | Open, EPSG |
| Modbus TCP | Simple device connectivity | Non-deterministic | Very open, widely supported |
| OPC UA | Vertical integration (PLC to SCADA/MES/cloud) | Not a hard real-time fieldbus by itself (OPC UA over TSN is an evolving extension) | Open, OPC Foundation |
| MQTT | Lightweight telemetry to IIoT brokers | Not real-time | Open |

**Key Points**

- Fieldbus and I/O protocols (PROFINET, EtherNet/IP, EtherCAT) are typically tied to a vendor's controllers and remote I/O. Mixing them requires gateways or dual-stack devices.
- Vertical integration (OPC UA, MQTT) is the practical point of neutrality between vendors.
- Verify that a chosen field device is certified for the network on your controller, not only "Ethernet-capable".

---

### Selection Criteria

#### Technical Criteria

1. **Performance:** CPU speed, memory, and the scan time budget. A simplified model of scan time is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ is input update time, $T_{prog}$ is program execution time, $T_{out}$ is output update time, and $T_{comm}$ is communications and housekeeping overhead. High-speed packaging or motion applications often need cycle times of a few milliseconds or less, which favors platforms with dedicated motion runtimes or EtherCAT-class fieldbuses. Check vendor benchmark methods, since they are not standardized.

2. **I/O capacity and topology:** Local versus distributed I/O count, analog and specialty modules (high-speed counters, temperature, weighing), and IO-Link support.
3. **Motion requirements:** Number of axes, synchronization type (cam, gearing, interpolation), and whether motion is controller-based or drive-based.
4. **Safety:** Required Safety Integrity Level (SIL, from IEC 61508) or Performance Level (PL, from ISO 13849), and whether safety runs on the same CPU or a dedicated one.
5. **Communications:** Required protocols, redundancy (ring, PRP/HSR), and OPC UA availability.
6. **Programming and standards support:** Languages available, library management, object-oriented ST support, and version control friendliness (text-based project exports help).
7. **Cybersecurity:** Support for **IEC 62443** (the industrial cybersecurity standard series) features such as role-based access, signed firmware, secure boot, and encrypted communication. Feature levels vary by product and firmware.
8. **Environment:** Temperature range, vibration, hazardous area certification, and marine or railway approvals.
9. **Redundancy and availability:** Hot-standby controllers, redundant power, and online changes.

#### Commercial and Lifecycle Criteria

1. **Total Cost of Ownership (TCO):** Expressed as the discounted sum of all costs over the system's life:

$$TCO = C_{acq} + C_{eng} + C_{train} + \sum_{t=1}^{T} \frac{C_{ops,t}}{(1+r)^t}$$

where $C_{acq}$ is hardware and software acquisition, $C_{eng}$ is engineering effort, $C_{train}$ is training, $C_{ops,t}$ is operations, maintenance, licensing, and spares in year $t$, $r$ is the discount rate, and $T$ is the planning horizon in years.

2. **Availability and lead time:** Distributor stock, regional warehouses, and delivery reliability.
3. **Lifecycle management:** Vendor commitments on spare parts and support after a product is discontinued, and migration tools for upgrades.
4. **Licensing model:** Perpetual versus subscription, per-seat versus per-project, and runtime license costs for soft PLCs.

#### Organizational Criteria

1. **Installed base and standardization:** An existing fleet often outweighs technical differences, since spare parts, skills, and libraries are reusable.
2. **Local skills and support:** Availability of qualified integrators, technicians, and vendor field engineers.
3. **Customer requirements:** End users often mandate a specific brand for machines delivered to their plants.
4. **Openness and lock-in risk:** Ability to use third-party I/O, drives, and HMIs, and the effort to migrate later.
5. **Team capabilities:** Traditional electrical/ladder-oriented teams versus software-oriented teams that suit PC-based or object-oriented approaches.

---

### Decision Framework

```mermaid
flowchart TD
    A["Define requirements: I/O, motion, safety, cycle time"] --> B{"Customer or site standard mandated?"}
    B -- Yes --> C["Use mandated platform and verify feature fit"]
    B -- No --> D{"Existing installed base and skills?"}
    D -- Yes --> E["Prefer incumbent platform unless a hard gap exists"]
    D -- No --> F{"Primary application type?"}
    F -- "High-speed machine with motion or vision" --> G["Shortlist: Beckhoff, Omron, B&R, Siemens, Rockwell"]
    F -- "Process or hybrid plant" --> H["Shortlist: Siemens, Rockwell, Schneider, ABB"]
    F -- "Small or cost-sensitive machine" --> I["Shortlist: Mitsubishi, Omron, Siemens S7-1200, CODESYS-based, Delta, Keyence"]
    G --> J["Score shortlist with weighted decision matrix"]
    H --> J
    I --> J
    C --> K["Validate TCO, lifecycle, support"]
    E --> K
    J --> K
    K --> L["Pilot or proof of concept"]
    L --> M["Final selection and standardization document"]
```

---

### Weighted Decision Matrix

A **weighted decision matrix** scores each candidate against weighted criteria. For candidate $j$ with score $r_{ij}$ on criterion $i$ and weight $w_i$, where $\sum_i w_i = 1$:

$$S_j = \sum_{i} w_i \, r_{ij}$$

**Example**

A hypothetical packaging machine OEM compares three candidate platforms. Scores use a 1 to 5 scale (5 is best) and are illustrative, not vendor benchmarks.

| Criterion | Weight | Siemens S7-1500 | Rockwell CompactLogix | Beckhoff CX + TwinCAT |
| --- | --- | --- | --- | --- |
| Performance and motion | 0.20 | 4 | 4 | 5 |
| Connectivity and openness | 0.15 | 5 | 4 | 5 |
| Local support and availability | 0.20 | 5 | 3 | 3 |
| Team familiarity | 0.15 | 4 | 3 | 3 |
| TCO | 0.20 | 3 | 2 | 4 |
| Lifecycle and security | 0.10 | 5 | 5 | 4 |

Weighted scores:

- Siemens: $0.20(4) + 0.15(5) + 0.20(5) + 0.15(4) + 0.20(3) + 0.10(5) = 4.25$
- Rockwell: $0.20(4) + 0.15(4) + 0.20(3) + 0.15(3) + 0.20(2) + 0.10(5) = 3.35$
- Beckhoff: $0.20(5) + 0.15(5) + 0.20(3) + 0.15(3) + 0.20(4) + 0.10(4) = 4.00$

**Sensitivity check.** If the weights change to performance 0.20, connectivity 0.15, support 0.05, familiarity 0.15, TCO 0.35, lifecycle 0.10, the totals become Siemens 3.95, Rockwell 3.20, and Beckhoff 4.15. The ranking flips, which shows how sensitive the outcome is to weighting. Always test alternative weight sets before committing.

**Example: Python implementation**

```python
weights = {
    "performance": 0.20,
    "connectivity": 0.15,
    "support": 0.20,
    "familiarity": 0.15,
    "tco": 0.20,
    "lifecycle": 0.10,
}

scores = {
    "Siemens S7-1500":       {"performance": 4, "connectivity": 5, "support": 5,
                              "familiarity": 4, "tco": 3, "lifecycle": 5},
    "Rockwell CompactLogix": {"performance": 4, "connectivity": 4, "support": 3,
                              "familiarity": 3, "tco": 2, "lifecycle": 5},
    "Beckhoff CX + TwinCAT": {"performance": 5, "connectivity": 5, "support": 3,
                              "familiarity": 3, "tco": 4, "lifecycle": 4},
}

assert abs(sum(weights.values()) - 1.0) < 1e-9, "Weights must sum to 1"

def total(candidate_scores):
    return sum(weights[c] * candidate_scores[c] for c in weights)

ranked = sorted(scores.items(), key=lambda kv: total(kv[1]), reverse=True)
for name, s in ranked:
    print(f"{name:<24}{total(s):.2f}")
```

**Output**



```
Siemens S7-1500         4.25
Beckhoff CX + TwinCAT   4.00
Rockwell CompactLogix   3.35
```

---

### Practical Portability Example

The same start/stop logic looks different across ecosystems because of addressing and variable models. The Structured Text below is generic IEC 61131-3 logic.

```iecst
(* Generic motor start/stop with seal-in *)
Motor_Run := (Start_PB OR Motor_Run) AND NOT Stop_PB AND NOT Fault;
```

Typical ways the I/O might be referenced (illustrative naming, not exact syntax for every project):

| Platform | Input example | Output example | Style |
| --- | --- | --- | --- |
| Siemens (TIA Portal) | `%I0.0` or PLC tag `"Start_PB"` | `%Q0.0` or `"Motor_Run"` | Absolute and symbolic |
| Rockwell (Studio 5000) | `Local:1:I.Data[0].0` aliased to `Start_PB` | `Local:2:O.Data[0].0` aliased to `Motor_Run` | Tag-based, aliases to I/O |
| Mitsubishi (GX Works3) | `X0` | `Y0` | Device-based, labels supported |
| Omron (Sysmac Studio) | Variable mapped in the I/O map | Variable mapped in the I/O map | Typed variables, I/O mapping |
| CODESYS-based | `%IX0.0` mapped in the device tree | `%QX0.0` mapped in the device tree | IEC-style located variables |

**Key Points**

- Core Boolean and arithmetic logic ports easily between platforms.
- I/O mapping, timers/counters, alarm handling, motion function blocks, and diagnostics are where most porting effort lies.
- Good practice for portability is to keep platform-independent logic in isolated function blocks and put I/O mapping and vendor-specific calls in a thin adapter layer.

---

### Ecosystem Strategies

#### Single-Vendor Standardization

- **Advantages:** Uniform tools and training, integrated diagnostics, simplified spares, and single-source support.
- **Risks:** Price leverage shifts to the vendor, and a single supply-chain disruption affects the whole plant.

#### Multi-Vendor with Open Interfaces

- **Advantages:** Best-fit selection per machine or process area, and negotiating flexibility.
- **Risks:** Higher training and spares burden, plus integration effort at interfaces.
- **Mitigation:** Standardize interfaces rather than controllers. Common tools are OPC UA, PackML state models for packaging machines, and PLCopen motion blocks.

#### Open and Software-Defined Approaches

Emerging directions include CODESYS-based runtimes on commodity hardware, containerized or virtualized PLCs, and IEC 61499 (event-driven function block standard for distributed control, implemented for example in the open-source Eclipse 4diac). Vendors also offer virtual or software-based controllers. Maturity, real-time guarantees, and support models differ by product [Unverified: check current vendor documentation and validation evidence for your use case].

---

### Common Pitfalls

1. Selecting on hardware price alone while ignoring engineering software licenses, training, and long-term spares.
2. Ignoring the customer's or plant's existing standard.
3. Overlooking regional support, which creates long downtime when failures occur.
4. Assuming "IEC 61131-3 compliant" means projects are portable.
5. Underestimating lifecycle events such as a product family being discontinued during the machine's life.
6. Treating cybersecurity as an afterthought, since features and hardening effort differ between platforms.
7. Not piloting first. A small proof of concept exposes tooling and performance problems early.

---

### Selection Checklist

1. Document functional requirements: I/O count, cycle time, axes, safety level, environment.
2. Record constraints: customer standards, installed base, budget, delivery time.
3. Shortlist two to three platforms using the decision flow.
4. Build a weighted decision matrix and run a sensitivity analysis.
5. Estimate a five- to ten-year TCO using the discounted formula.
6. Verify network and device certification compatibility for all field devices.
7. Confirm local support, training, and spare-parts availability.
8. Run a pilot on representative logic, such as motion, communication, and safety.
9. Publish an internal standard covering platform choice, naming conventions, libraries, and version control.

**Conclusion**

No platform is universally best. Platforms differ in strengths (for example integrated safety, motion performance, openness, regional support), and the right choice depends on the application, the installed base, team skills, and lifecycle expectations. A structured method combining technical requirements, weighted scoring, TCO analysis, and a pilot produces a defensible, documented decision. Standardizing interfaces (OPC UA, PackML, PLCopen) helps keep options open when a mixed-vendor environment is unavoidable.

**Related Topics**

- IEC 61131-3 language features and portability techniques
- OPC UA information modeling and companion specifications
- Industrial Ethernet protocol internals (PROFINET, EtherNet/IP, EtherCAT)
- Functional safety standards (IEC 61508, ISO 13849) and safety PLC selection
- IEC 62443 cybersecurity for PLC systems
- PLC migration and modernization strategies
- Soft PLCs, virtual PLCs, and IEC 61499
- TCO modeling and lifecycle cost estimation
- PackML and PLCopen standards