## Controller Selection Criteria


### Overview

Controller selection is the engineering process of choosing the Programmable Logic Controller (PLC), Programmable Automation Controller (PAC), or other industrial controller that best fits an application's technical, environmental, commercial, and lifecycle requirements. A *Programmable Logic Controller* is a ruggedized, deterministic, cyclic-scan industrial computer that reads inputs, executes a user program, and updates outputs. A poor selection causes undersized I/O, scan-time overruns, missing network protocols, expensive late-stage redesigns, and long-term support problems.

Selection is a multi-criteria decision. A controller that is technically perfect but unsupported locally, incompatible with the plant's standards, or priced far beyond the project budget is a poor choice. Criteria fall into five groups:

| Group | Typical Questions |
| --- | --- |
| Functional | How many I/O points? What control tasks (discrete, process, motion, safety)? |
| Performance | How fast must the controller respond? How much memory is needed? |
| Connectivity | Which networks, protocols, and enterprise interfaces are required? |
| Environmental and regulatory | What temperature, hazardous-area, and safety certifications apply? |
| Commercial and lifecycle | What are total cost, vendor support, spare parts, and obsolescence risk? |

> Specifications, limits, and timing behavior vary by manufacturer, model, and firmware revision. Always confirm values against the current manufacturer datasheet and engineering manual before finalizing a selection.

### Selection Workflow

Selection works best as a gated, iterative process. Must-have requirements (hard constraints) eliminate candidates first. Weighted scoring then ranks the survivors.

```mermaid
flowchart TD
    A["1. Define process and functional requirements"] --> B["2. Build I/O list and special-function needs"]
    B --> C["3. Define performance, memory, and network needs"]
    C --> D["4. Apply environmental, safety, and certification gates"]
    D --> E{"Candidates meet all must-have gates?"}
    E -- No --> F["Re-scope requirements or widen vendor list"]
    F --> C
    E -- Yes --> G["5. Score with weighted decision matrix"]
    G --> H["6. Total cost of ownership and lifecycle analysis"]
    H --> I["7. Validate with sizing, scan-time estimate, and simulation or pilot"]
    I --> J["8. Final selection and documentation"]
```

### Controller Classes

Controllers are commonly grouped by capacity and architecture. The ranges below are approximate industry conventions and differ by vendor. [Inference]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Controller Class Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Controller Class Spectrum (svg_diagram)</text>
<rect x="20" y="55" width="160" height="130" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="100" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#0d47a1">Micro / Nano</text>
<text x="100" y="108" text-anchor="middle" font-size="12" fill="#1a1a1a">Fixed on-board I/O</text>
<text x="100" y="128" text-anchor="middle" font-size="12" fill="#1a1a1a">up to ~40 points</text>
<text x="100" y="148" text-anchor="middle" font-size="12" fill="#1a1a1a">Small machines</text>
<text x="100" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">Lowest cost</text>
<rect x="205" y="55" width="160" height="130" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="285" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#1b5e20">Compact / Small</text>
<text x="285" y="108" text-anchor="middle" font-size="12" fill="#1a1a1a">Fixed I/O + expansion</text>
<text x="285" y="128" text-anchor="middle" font-size="12" fill="#1a1a1a">~40 to 256 points</text>
<text x="285" y="148" text-anchor="middle" font-size="12" fill="#1a1a1a">Standalone machines</text>
<text x="285" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">Built-in Ethernet</text>
<rect x="390" y="55" width="160" height="130" rx="8" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="470" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#e65100">Modular / Medium</text>
<text x="470" y="108" text-anchor="middle" font-size="12" fill="#1a1a1a">Rack or DIN-rail modules</text>
<text x="470" y="128" text-anchor="middle" font-size="12" fill="#1a1a1a">~256 to 2,000+ points</text>
<text x="470" y="148" text-anchor="middle" font-size="12" fill="#1a1a1a">Motion, safety options</text>
<text x="470" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">Production lines</text>
<rect x="575" y="55" width="165" height="130" rx="8" fill="#fce4ec" stroke="#c2185b" stroke-width="2" />
<text x="657" y="82" text-anchor="middle" font-size="14" font-weight="bold" fill="#880e4f">Large / PAC / Soft</text>
<text x="657" y="108" text-anchor="middle" font-size="12" fill="#1a1a1a">Thousands of points</text>
<text x="657" y="128" text-anchor="middle" font-size="12" fill="#1a1a1a">Redundancy, multi-core</text>
<text x="657" y="148" text-anchor="middle" font-size="12" fill="#1a1a1a">Plant-wide, process</text>
<text x="657" y="168" text-anchor="middle" font-size="12" fill="#1a1a1a">Highest cost</text>
<line x1="40" y1="225" x2="715" y2="225" stroke="#424242" stroke-width="3" />
<polygon points="735,225 715,215 715,235" fill="#424242" />
<text x="380" y="255" text-anchor="middle" font-size="13" fill="#1a1a1a">Increasing I/O capacity, CPU performance, functionality, cost, and engineering effort</text>
</svg>

### Criterion 1: I/O Requirements

#### Building the I/O List

The I/O list is the foundation of controller sizing. It enumerates every signal that the controller must read or drive. Compile it from the P&IDs (Piping and Instrumentation Diagrams), electrical schematics, and the functional description.

| Signal Type | Abbreviation | Examples | Common Electrical Form |
| --- | --- | --- | --- |
| Digital Input | DI | Pushbuttons, limit switches, proximity sensors | 24 VDC sinking or sourcing, 120/230 VAC |
| Digital Output | DO | Contactors, solenoids, indicator lamps | Relay, transistor (sinking/sourcing), triac |
| Analog Input | AI | Pressure, level, temperature transmitters | 4–20 mA, 0–10 V, ±10 V |
| Analog Output | AO | Valve positioners, drive speed references | 4–20 mA, 0–10 V |
| Special / Technology | HSC, PTO, RTD, TC, load cell | Encoders, stepper pulse trains, thermocouples | Dedicated module or on-board channel |

#### Key I/O Considerations

- **Spare capacity:** Industry practice reserves roughly 10–25% spare I/O and spare slots for future changes. [Inference: the exact percentage is a project or company standard, not a fixed rule.]
- **Signal compatibility:** Match the sink/source configuration and voltage level of field devices to the module. A relay output suits mixed loads and isolation needs but has finite contact life and slower switching. A transistor output suits fast switching and DC loads.
- **Analog resolution and accuracy:** Resolution (12-bit, 14-bit, 16-bit) and accuracy (percent of full scale) determine whether a measurement is adequate. Count the number of channels per module and whether channels are isolated.
- **Direct sensor inputs:** RTD and thermocouple modules eliminate external transmitters, but they may cost more per channel than a standard analog module.
- **Distributed versus centralized I/O:** Remote I/O blocks placed near field devices reduce wiring cost and noise, but they add network dependency. Compare the controller's capacity for remote nodes.
- **Diagnostics:** Channel-level diagnostics such as wire-break detection, short circuit, and overload speed up troubleshooting.

#### Spare-Adjusted I/O Sizing

For each signal type, the required point count with spare is:

$$N_{req} = \lceil N_{base} \times (1 + s) \rceil$$

where $N_{base}$ is the counted I/O and $s$ is the spare fraction. The number of modules is:

$$M = \left\lceil \frac{N_{req}}{n_{module}} \right\rceil$$

where $n_{module}$ is the number of channels per module.

**Example**

A packaging line has 96 DI, 64 DO, 24 AI, and 8 AO, with 20% spare ($s = 0.20$). The modules are 16-point DI, 16-point DO, 8-channel AI, and 4-channel AO.

| Type | $N_{base}$ | $N_{base}\times 1.2$ | Channels per Module | Modules $M$ | Installed Points |
| --- | --- | --- | --- | --- | --- |
| DI | 96 | 115.2 | 16 | 8 | 128 |
| DO | 64 | 76.8 | 16 | 5 | 80 |
| AI | 24 | 28.8 | 8 | 4 | 32 |
| AO | 8 | 9.6 | 4 | 3 | 12 |

The total is 20 modules. The selection must confirm that the controller supports at least 20 local or remote modules, or an equivalent expansion capacity.

### Criterion 2: Processing Performance and Scan Time

#### The Scan Cycle

A PLC executes a repeating cycle of reading inputs, solving the program, writing outputs, and servicing communications and housekeeping. The total scan time is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{sys}$$

where $T_{in}$ is the input update time, $T_{prog}$ is the program execution time, $T_{out}$ is the output update time, and $T_{sys}$ is system overhead such as communications, diagnostics, and housekeeping.

The program execution time can be approximated as:

$$T_{prog} \approx N_{instr} \times \bar{t}_{instr}$$

where $N_{instr}$ is the number of executed instructions and $\bar{t}_{instr}$ is the average instruction execution time. Vendors publish instruction times for Boolean, move, math, and floating-point operations. These vary widely, so benchmark with a representative instruction mix. Math, floating-point, string, and PID instructions are much slower than Boolean contacts.

#### Worst-Case Response Time

An input that changes just after the controller samples it waits nearly one full scan before being read. Its effect is then written at the end of the next scan. The worst-case input-to-output response is approximately:

$$T_{response,max} \approx T_{filter} + 2 \times T_{scan} + T_{out,delay}$$

where $T_{filter}$ is the input filter time and $T_{out,delay}$ is the output hardware switching delay.

**Example**

- Program: 8,000 instructions, average $0.3\,\mu s$ each, so $T_{prog} = 2.4\,ms$
- Input and output update: $T_{in} + T_{out} = 0.6\,ms$
- System overhead: $T_{sys} = 1.0\,ms$
- Scan time: $T_{scan} = 2.4 + 0.6 + 1.0 = 4.0\,ms$
- Input filter: $3\,ms$. Output delay: $1\,ms$.
- Worst-case response: $3 + 2(4.0) + 1 = 12\,ms$

If the process requires a response within 15 ms, this controller meets the requirement with a margin of 3 ms, which is 20%. If the requirement is 5 ms, the controller fails. The designer must then consider a faster CPU, a shorter input filter, an interrupt or periodic task, a high-speed counter, or on-board fast outputs and technology modules.

#### Performance Considerations

- **Task model:** Check the number and types of tasks supported, such as continuous, periodic, event-driven, and interrupt. Check how priorities and watchdog timers work.
- **Cyclic CPU load:** A common engineering practice is to keep average CPU utilization of cyclic tasks well below saturation, often around 60–70%, to leave room for communications bursts and future program growth. [Inference: the target varies by vendor and application.]
- **Floating-point and 64-bit support:** Required for math-heavy control, motion, or analytics. Verify support for `LREAL` and hardware floating-point acceleration.
- **Multi-core and determinism:** Multi-core CPUs and soft PLCs can offer high throughput, but verify how real-time determinism is guaranteed, such as core isolation or a real-time operating system or hypervisor.
- **Fast-response needs:** Applications such as high-speed registration, cam control, or sub-millisecond events often need dedicated hardware rather than general program scanning.

### Criterion 3: Memory

Controller memory is generally divided into the following areas:

| Memory Area | Purpose | Selection Concern |
| --- | --- | --- |
| Program (user) memory | Stores logic, function blocks, and add-on instructions | Must hold the program plus growth |
| Data memory | Tags, variables, arrays, recipes | Large arrays and recipe or log data consume it quickly |
| Retentive memory | Values preserved across power loss | Check size and retention method (battery, supercapacitor, flash) |
| Load/non-volatile memory | Project backup, documentation, source code | Often a flash card or on-board flash |
| Removable media | Data logging, firmware, recipe transfer | SD or CFast card support |

Practical guidance:

- Estimate memory from the number of I/O, number of PID loops, communications tags, recipes, and data logging needs.
- A frequently quoted rule of thumb sizes program memory per I/O point, but accuracy depends heavily on programming style and instruction mix. [Inference] Apply a growth margin of at least 25–50% and verify with an engineering estimate or a vendor sizing tool.
- Check whether the vendor counts memory in words, bytes, or "steps," because units are not directly comparable between platforms.
- Verify how many retained variables are allowed and how retention is implemented, because battery-backed retention requires periodic maintenance.

### Criterion 4: Communication and Networking

#### Required Interfaces

Identify every device that the controller must communicate with, then list the required protocols and the number of connections.

| Role | Common Protocols |
| --- | --- |
| Controller-to-I/O and drives (fieldbus / industrial Ethernet) | PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, CC-Link IE, POWERLINK, PROFIBUS DP, DeviceNet |
| Serial devices | Modbus RTU (RS-485/RS-232), ASCII, proprietary serial |
| Controller-to-controller | EtherNet/IP produced/consumed tags, PROFINET I/O controller-to-controller, OPC UA, vendor-specific peer links |
| HMI / SCADA | Native vendor protocols, OPC UA, Modbus TCP |
| IT / cloud / IIoT | OPC UA, MQTT (including Sparkplug B), REST/web services, SQL connectivity |
| Sensor level | IO-Link (via master modules) |

#### Selection Considerations

- **Port count and topology:** Verify on-board Ethernet ports, whether they are a switched pair (useful for line topology) or independent NICs (useful for network segregation between control and IT networks).
- **Protocol roles:** A controller may be a protocol *master* (scanner/controller) or only a *slave* (adapter/device). Confirm the role required by the application.
- **Connection and node limits:** Each protocol has limits on simultaneous connections, I/O nodes, and total tags exchanged. Verify these against the planned device count.
- **Update rates:** Check the minimum supported cyclic update time, such as the Requested Packet Interval (RPI) or the PROFINET send clock, and the effect on CPU load when many devices run at fast rates.
- **Network redundancy:** Ring technologies such as Device Level Ring (DLR), Media Redundancy Protocol (MRP), and Parallel Redundancy Protocol (PRP) can improve availability. Check controller support.
- **Time synchronization:** Applications such as motion and sequence-of-events recording may require protocols such as IEEE 1588 (PTP) or NTP.
- **Embedded services:** Web server, OPC UA server, FTP, email, and data logging reduce the need for gateways when supported.

### Criterion 5: Architecture and Form Factor

| Form Factor | Description | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Fixed / brick | CPU, power, and I/O in one housing | Low cost, compact, fast to install | Limited expansion and flexibility | Small machines, OEM equipment |
| Compact with expansion | Fixed unit plus add-on I/O or signal boards | Moderate flexibility at low cost | Expansion limits | Standalone machines |
| Modular / rack-based | Separate CPU, power supply, and I/O modules on a backplane or DIN rail | Highly scalable, mix of module types, hot-swap options on some platforms | Higher cost and space | Production lines, process areas |
| PAC | Modular controller with advanced multi-discipline control (motion, process, safety) in a single platform | Unified programming and data model | Cost and learning curve | Complex machines and plant-wide control |
| Soft PLC / PC-based | PLC runtime on an industrial PC with a real-time OS or hypervisor | Very high performance, IT integration, flexibility | Determinism, OS patching, and cybersecurity management | Advanced motion, data-heavy applications |
| Embedded / edge controller | Compact controller with edge computing and containerized apps | IIoT and analytics integration | Maturity and standardization vary | Smart machines, edge analytics |

Additional mechanical and installation concerns:

- **Mounting:** DIN rail, panel, or rack; cabinet depth and width budget.
- **Wiring:** Removable terminal blocks, pre-wired cable systems, and spring versus screw terminals affect installation and maintenance time.
- **Hot-swap and online changes:** Verify support for replacing modules under power and editing programs while running, if the process cannot be shut down.

### Criterion 6: Programming Languages and Software Ecosystem

The IEC 61131-3 standard defines five PLC programming languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and Instruction List (IL, deprecated in the third edition of the standard). Not every vendor supports all languages or implements them identically.

Evaluate the following:

- **Language support:** Does the platform support the languages the team uses, as well as object-oriented extensions and libraries?
- **Engineering software:** Licensing model (perpetual, subscription, free for small controllers), cost, hardware requirements, and operating system support.
- **Code reuse and portability:** Controllers built on the CODESYS runtime offer a common programming environment across many vendors. PLCopen XML supports partial portability of project data. Vendor-specific libraries and add-on instructions are generally not portable. [Inference: effort to migrate varies by project.]
- **Development tools:** Simulation or emulation, version control integration, online diagnostics, trending, motion commissioning tools, and device description import (GSD, GSDML, EDS, ESI).
- **Standardization:** Selecting the same platform used elsewhere in the facility reduces training, spare parts, and maintenance effort. This is often the dominant commercial factor.

### Criterion 7: Specialized Functional Requirements

#### Motion Control

- Number of axes and interpolation type (point-to-point, linear, circular, electronic gearing, camming).
- Motion network (EtherCAT, SERCOS III, PROFINET IRT, EtherNet/IP CIP Motion) and minimum cycle time.
- Whether motion runs in the main CPU, a dedicated motion module, or on the drive.

#### Process and Regulatory Control

- Number of PID loops, loop update times, and advanced control blocks (cascade, ratio, feedforward, auto-tuning).
- Analog resolution and HART pass-through support.
- Redundant I/O and controller options for continuous processes.

#### Functional Safety

When the application includes safety functions, the controller (or a dedicated safety controller) must be certified for the target integrity level.

| Standard | Scope | Typical Metric |
| --- | --- | --- |
| IEC 61508 | General functional safety of electrical/electronic systems | Safety Integrity Level (SIL 1–4) |
| IEC 62061 | Safety of machinery (electrical control systems) | SIL claim limit (SIL CL) |
| ISO 13849-1 | Safety of machinery (control system safety parts) | Performance Level (PL a–e) |
| IEC 61511 | Process industry safety instrumented systems | SIL |

Options include a separate safety relay, a standalone safety PLC, or an integrated safety CPU with a safety network protocol (CIP Safety, PROFIsafe, FSoE). Check the achievable SIL or PL, the response time, and whether safety logic must be segregated from standard logic.

#### High Availability and Redundancy

- Controller redundancy (hot standby, warm standby), including switchover time and bumpless transfer.
- Redundant power supplies, networks, and I/O.
- Ability to repair or replace components online. Required availability determines the architecture. A target availability is typically expressed as:

$$A = \frac{MTBF}{MTBF + MTTR}$$

where $MTBF$ is the Mean Time Between Failures and $MTTR$ is the Mean Time To Repair.

### Criterion 8: Environmental, Electrical, and Regulatory Requirements

| Factor | What to Verify |
| --- | --- |
| Operating temperature | Standard modules are commonly rated for roughly 0 to 55–60 °C, and extended-range variants are available. Check derating when mounted in enclosures. [Inference: ranges vary by product] |
| Humidity and condensation | Rated non-condensing humidity; conformal coating for corrosive or humid atmospheres |
| Vibration and shock | Compliance with relevant IEC 60068 tests for mobile equipment, marine, rail, or heavy machinery |
| Altitude | Derating for high altitude affects cooling and insulation |
| Ingress protection | IP20 modules require an enclosure. IP65/67 modules support machine-mounted installation. |
| Hazardous locations | ATEX/IECEx zones or North American Class I Division 2 / Zone 2 approvals for flammable atmospheres |
| EMC | Immunity to electrical noise and compliance with IEC 61131-2 and applicable EMC directives |
| Electrical approvals | CE, UKCA, UL/cUL, and region-specific marks such as marine classification (DNV, ABS, Lloyd's) |
| Supply voltage | 24 VDC, 120/240 VAC, or wide-range; behavior during brown-out and ride-through time |

The IEC 61131-2 standard defines equipment requirements and tests for programmable controllers, including electrical, mechanical, and environmental characteristics.

### Criterion 9: Power Supply Sizing

A controller's power budget has two parts: the *backplane* (internal) current that the power supply must provide to the CPU and modules, and the *field-side* 24 VDC supply for sensors and actuators.

For the field side, the supply current is:

$$I_{24V} = \left(I_{sensors} + D \times I_{outputs}\right) \times (1 + m)$$

where $D$ is a diversity (simultaneity) factor between 0 and 1 and $m$ is a safety margin.

**Example** (illustrative values)

- 60 simultaneously active inputs with 3-wire sensors drawing 15 mA each: $I_{sensors} = 60 \times 0.015 = 0.9\,A$
- 64 outputs driving solenoids at 0.25 A each: $I_{outputs} = 64 \times 0.25 = 16\,A$
- Diversity: $D = 0.4$, giving $0.4 \times 16 = 6.4\,A$
- Margin: $m = 0.25$
- $I_{24V} = (0.9 + 6.4) \times 1.25 = 9.125\,A$

A 10 A supply would be the next standard size. In practice, the designer also checks module-by-module backplane current from the datasheets, inrush current, and whether the supply must be redundant or have diagnostics.

### Criterion 10: Cybersecurity

Controllers are connected assets, and their security features should be part of the selection. The IEC 62443 series addresses security for industrial automation and control systems.

Evaluate:

- Secure boot, signed firmware, and firmware update procedures.
- Role-based access control, password and certificate management, and the ability to disable unused services and ports.
- Encrypted communications support, such as OPC UA security policies and TLS for web services.
- Logging and audit capability, and the ability to integrate with network monitoring.
- Vendor vulnerability disclosure and patching practices.
- Whether the controller has a security certification such as an IEC 62443-4-2 component certification. [Unverified: availability varies by model and vendor]

### Criterion 11: Vendor, Support, and Lifecycle

| Factor | Why It Matters |
| --- | --- |
| Installed base and standardization | Reuses training, spare parts, and code libraries |
| Local technical support and distribution | Shortens downtime when failures occur |
| Product lifecycle status | Check whether the product is active, mature, or announced for discontinuation, and the vendor's migration path |
| Spare parts availability | Long-lived plants may require support for 15–20 years or more |
| Training and documentation | Reduces commissioning risk |
| System integrator expertise | Availability of qualified integrators for the chosen platform |
| Third-party device support | Libraries and device description files for the sensors, drives, and instruments used |
| Warranty and repair services | Defines cost exposure and recovery options |

### Criterion 12: Total Cost of Ownership

Purchase price alone is a misleading basis. Total cost of ownership (TCO) over the planned life $N$ years, discounted at rate $r$, can be written as:

$$TCO = C_{hw} + C_{sw} + C_{eng} + C_{inst} + \sum_{t=1}^{N} \frac{C_{maint,t} + C_{down,t}}{(1+r)^t}$$

where $C_{hw}$ is hardware cost, $C_{sw}$ is software and licensing cost, $C_{eng}$ is engineering and programming cost, $C_{inst}$ is installation and commissioning cost, $C_{maint,t}$ is maintenance and spares cost in year $t$, and $C_{down,t}$ is the expected cost of downtime in year $t$.

Often-overlooked cost items include:

- Engineering software licenses and annual subscriptions
- Memory cards, communication modules, and specialty modules that are not part of the base CPU price
- Training and commissioning time on an unfamiliar platform
- Spare parts inventory
- Migration cost at end of life

### Criterion 13: Scalability and Future-Proofing

- **Expansion headroom:** Spare slots, spare I/O, spare memory, and spare CPU time.
- **Migration path:** Whether the product family offers a larger CPU with the same programming environment.
- **Open standards:** OPC UA, MQTT, and IEC 61131-3 reduce vendor lock-in.
- **Edge and IIoT readiness:** Ability to publish data to historians, cloud platforms, and analytics.
- **Firmware and feature updates:** Vendor update cadence and whether new features require hardware replacement.

### Weighted Decision Matrix

After hard constraints (must-have gates) eliminate unsuitable options, a weighted scoring model ranks the remaining candidates. The score for candidate $j$ is:

$$S_j = \sum_{i=1}^{n} w_i \, s_{ij}, \qquad \sum_{i=1}^{n} w_i = 1$$

where $w_i$ is the weight of criterion $i$ and $s_{ij}$ is the score (for example, 1–5) of candidate $j$ on criterion $i$.

**Example**

```python
# Weighted decision matrix for controller selection
weights = {
    "Performance":            0.20,
    "I/O & Expandability":    0.15,
    "Communications":         0.15,
    "Functional (motion/safety)": 0.15,
    "Software & Ecosystem":   0.10,
    "Lifecycle & Support":    0.10,
    "Total Cost (TCO)":       0.15,
}

# Scores are 1 (poor) to 5 (excellent); higher TCO score = lower cost
candidates = {
    "A: Modular PAC":    [5, 5, 5, 5, 4, 5, 2],
    "B: Compact PLC":    [4, 3, 4, 3, 4, 4, 4],
    "C: Micro PLC":      [2, 2, 2, 1, 3, 4, 5],
}

assert abs(sum(weights.values()) - 1.0) < 1e-9

for name, scores in candidates.items():
    total = sum(w * s for w, s in zip(weights.values(), scores))
    print(f"{name:<18} weighted score = {total:.2f}")
```

**Output**

```text
A: Modular PAC     weighted score = 4.45
B: Compact PLC     weighted score = 3.70
C: Micro PLC       weighted score = 2.60
```

In this example, Candidate A scores highest, but it also has the lowest TCO score. If the budget is the binding constraint, a sensitivity analysis should test how the ranking changes when the TCO weight increases. Scoring models support, but do not replace, engineering judgment, and they cannot compensate for a failed must-have gate. For example, a controller lacking the required safety rating must be rejected regardless of its total score.

### Worked Selection Example

**Example**

**Application:** A packaging line with a conveyor section, a pick-and-place unit with 4 servo axes, a safety light curtain and E-stops (target PL d), and an OEE data connection to a plant MES.

| Step | Requirement | Finding |
| --- | --- | --- |
| 1. I/O | 96 DI, 64 DO, 24 AI, 8 AO, 2 high-speed counter inputs | Sized to 20 modules with 20% spare |
| 2. Performance | Reject actuator response within 15 ms | Needs scan time near 4 ms or less with a 3 ms filter, or fast-response I/O |
| 3. Motion | 4 synchronized servo axes, 1 ms motion cycle | Needs an integrated motion function or EtherCAT/PROFINET IRT motion network |
| 4. Safety | Light curtain, E-stops, guard locks (PL d) | Safety-rated controller or separate safety PLC with a certified safety protocol |
| 5. Communications | Industrial Ethernet to drives, OPC UA to MES | At least two Ethernet ports with network segregation and an OPC UA server |
| 6. Environment | 0–45 °C inside a ventilated panel, standard factory atmosphere | Standard-temperature modules are acceptable |
| 7. Standardization | Plant standard is a specific vendor platform | Prefer same family for spares and training |
| 8. Result | Modular controller with integrated motion and safety, OPC UA, and 25–30% memory margin | Candidate selected and validated in simulation |

### Common Pitfalls

- Counting I/O from an early draft and not reserving spare points or slots.
- Selecting by CPU price alone and ignoring communication modules, memory cards, and software licensing.
- Ignoring scan-time impact of heavy math, string handling, or communications load on a small CPU.
- Not verifying protocol *role* (master versus slave) and device count limits.
- Overlooking hazardous-area or safety certification until late in the design.
- Ignoring product lifecycle status and choosing a product near discontinuation.
- Mixing too many platforms in one facility, which raises training and spare-parts costs.
- Skipping a simulation or pilot test for high-risk requirements such as fast motion or large network topologies.

### Selection Checklist

- [ ] Functional description and P&IDs reviewed
- [ ] I/O list complete, with signal types, voltage levels, and spare allowance
- [ ] Special functions identified (high-speed counters, motion, PID, RTD/TC, safety)
- [ ] Response-time and scan-time requirements calculated
- [ ] Program and data memory estimated with growth margin
- [ ] Required protocols, roles, and node counts verified
- [ ] Form factor, mounting, and cabinet space confirmed
- [ ] Programming languages and engineering software confirmed
- [ ] Safety, redundancy, and availability requirements defined
- [ ] Environmental and hazardous-area ratings verified
- [ ] Power supply sized (backplane and field side)
- [ ] Cybersecurity requirements evaluated
- [ ] Vendor support, lifecycle status, and spares confirmed
- [ ] TCO calculated, and weighted scoring and sensitivity analysis completed
- [ ] Selection documented, with rationale and assumptions recorded

### Key Points

- Controller selection is a gated, multi-criteria decision. Apply must-have constraints first, then score the remaining candidates.
- Size I/O from a complete I/O list and include spare capacity for expansion.
- Evaluate scan time and worst-case response time, not just advertised CPU speed.
- Memory, communications capabilities, and protocol roles are common sources of late-stage surprises.
- Safety, hazardous-area, and environmental certifications are pass/fail requirements and cannot be compensated by other strengths.
- Standardization and lifecycle support often outweigh small technical advantages.
- Evaluate total cost of ownership over the system life, not just purchase price.
- Verify all numerical limits against current manufacturer datasheets. Timing and capacity values vary by model and firmware.

### Conclusion

Controller selection translates process requirements into a defensible hardware and software platform choice. A systematic approach (requirements capture, I/O sizing, performance and memory estimates, protocol and environmental verification, weighted scoring, and TCO analysis) reduces redesign risk and supports long-term maintainability. Documenting assumptions and the scoring rationale also makes later expansions and audits easier.

### Related Topics

- I/O module types, sinking and sourcing wiring, and signal conditioning
- PLC scan cycle, task scheduling, and watchdog configuration
- Industrial network design: PROFINET, EtherNet/IP, EtherCAT, Modbus, and OPC UA
- Functional safety design with SIL and PL verification
- Redundant controller architectures and high-availability design
- IEC 61131-3 programming languages and code portability
- Soft PLCs, edge controllers, and virtualized control
- IEC 62443 industrial cybersecurity for controllers
- Panel design, power distribution, and grounding
- Obsolescence management and controller migration planning