## Fixed and Modular PLC Designs


### Overview

A **Programmable Logic Controller (PLC)** is a ruggedized industrial computer that cyclically reads inputs, executes a stored control program, and updates outputs. Physically, PLCs are built in two broad hardware philosophies:

- **Fixed (compact, brick, or integral) PLCs**: the CPU, power supply, communications ports and a set number of I/O points are housed in a single enclosure.
- **Modular PLCs**: the CPU, power supply, I/O modules, communications modules and special-function modules are separate units connected through a backplane (rack) or a DIN-rail bus, so the system is assembled to fit the application.

Many real products sit between these two extremes. **Expandable compact PLCs** are fixed units with a limited number of add-on modules, signal boards or expansion bricks. **Distributed (remote) I/O** moves modular I/O away from the CPU over a fieldbus or industrial Ethernet network.

Choosing between fixed and modular designs affects cost, panel space, expandability, maintainability, downtime, spare-parts strategy and long-term flexibility.

**Key Points**

- Fixed PLCs minimize cost, size and engineering effort for small machines with predictable I/O counts.
- Modular PLCs provide scalability, I/O type flexibility, redundancy options, hot-swap capability (on some platforms) and easier field repair.
- The "right" design depends on I/O count, I/O mix, growth expectations, environmental conditions, uptime requirements, safety and motion needs, and total lifecycle cost.
- The boundary between the categories is blurry. Compact PLCs commonly accept signal boards, expansion modules or communications modules.
- Specifications such as I/O capacity, backplane speed, current budgets and hot-swap support are vendor- and model-specific, so always confirm them against the manufacturer's datasheet and installation manual.

[Inference] Figures quoted in this reference (I/O counts, price ratios, current budgets, failure rates) are illustrative engineering values for explanation. Real products vary, so use manufacturer data for design decisions.

---

### Fixed (Compact) PLC Design

#### Definition and Architecture

A fixed PLC integrates all the essential hardware in one housing:

- Power supply (built-in, often 24 VDC or 100–240 VAC input)
- CPU and memory
- Onboard digital inputs and outputs (sometimes analog)
- Communication ports (serial, USB, Ethernet)
- Optional integrated display or keypad (on small units)

The I/O count and type are chosen at purchase, for example "14 inputs and 10 relay outputs".

#### Typical Characteristics

| Characteristic | Typical Fixed PLC |
| --- | --- |
| I/O count | Commonly from about 10 to 100 points, depending on the product |
| Expansion | None or limited (expansion bricks, plug-in signal boards, option cards) |
| Output types | Relay, transistor (sinking or sourcing), sometimes triac |
| Programming | Same IEC 61131-3 or vendor languages as larger PLCs, sometimes with restricted instruction sets or memory |
| Form factor | Small DIN-rail or panel-mounted unit |
| Typical use | Small machines, simple sequencing, packaging, HVAC, pumps, conveyors, standalone equipment |
| Cost | Lowest cost per I/O at small sizes |
| Repair | The whole unit is usually replaced on failure |

#### Advantages

- Lower purchase cost and simpler bill of materials.
- Compact size, with less panel space and wiring.
- Faster, easier engineering, since there is no rack configuration and no module addressing.
- Often factory-tested as a unit, with fewer connectors in the I/O path.
- Easy to specify for OEM machines produced in volume.

#### Limitations

- **Fixed I/O mix**: if the machine needs two more analog inputs than the PLC provides, a larger model or an expansion option is required.
- **Limited growth**: adding functions late in a project can force a platform change.
- **Whole-unit replacement** on failure: a single failed output may mean replacing the CPU, memory, power supply and all I/O.
- **Wasted capacity**: unused I/O points are paid for but not usable elsewhere.
- **Limited advanced functions**: motion, high-speed counting, redundancy and extensive networking are often restricted compared with modular platforms (this varies widely by product).

#### Output Types in Fixed PLCs

| Output Type | Characteristics | Typical Applications | Notes |
| --- | --- | --- | --- |
| Relay | Isolated dry contact, switches AC or DC, moderate speed (switching in the order of 10 ms) | Contactors, small solenoids, indicator lamps, mixed voltages | Limited mechanical and electrical life, with contact wear and arcing on inductive loads |
| Transistor (sourcing or sinking) | Solid-state, fast, DC only, long life | Solenoid valves, pulse outputs, high-speed signals | Observe polarity (PNP/NPN), current ratings and the need for flyback suppression |
| Triac | Solid-state AC switching | AC solenoids, heaters | Leakage current when off, with minimum load requirements |

Mixed output types are often grouped in common-isolated sections, so confirm the common (COM) grouping in the wiring diagram when mixing voltages.

---

### Modular PLC Design

#### Definition and Architecture

A modular PLC is built from separately purchasable units that plug together:

- **Rack or chassis** with a backplane bus, or **DIN-rail modules** with side-connecting bus connectors.
- **Power supply module** (sometimes in the rack, sometimes separate).
- **CPU module** (processor and memory).
- **I/O modules**: digital input, digital output, analog input, analog output, temperature (RTD and thermocouple), high-speed counter, pulse output.
- **Specialty and communications modules**: Ethernet, serial, fieldbus master or slave, motion control, weighing, safety I/O, and gateway modules.

Hardware configuration software maps each module to its slot, address range and parameters. On many platforms the software compares the configured hardware with the physical hardware and raises a diagnostic if they differ.

#### Typical Characteristics

| Characteristic | Typical Modular PLC |
| --- | --- |
| I/O count | From dozens to thousands of points, plus remote I/O networks |
| Expansion | Add modules or racks as needed, within bus and power limits |
| I/O mix | Freely chosen per application |
| Diagnostics | Often channel-level (wire-break, short-circuit, overload) |
| Maintenance | Replace individual modules, sometimes with the system powered (hot swap) |
| Typical use | Production lines, process plants, large machines, safety systems, motion-intensive applications |
| Redundancy | CPU, power supply and network redundancy options on some platforms |
| Cost | Higher base cost (CPU, rack and power), but efficient at large I/O counts |

#### Advantages

- **Scalability**: start with the needed I/O and expand later.
- **Flexibility**: mix digital, analog, temperature, motion and communications modules.
- **Maintainability**: replace one module instead of the whole controller.
- **Standardization**: the same CPU family can serve small and large machines.
- **Advanced features**: higher performance, redundancy, integrated safety and motion options.
- **Better diagnostics**: richer module and channel-level fault information.

#### Limitations

- Higher initial cost and larger footprint.
- More configuration and engineering effort (hardware configuration, addressing, parameterization).
- More connectors and interfaces, which may be points of failure in vibration-prone installations.
- Backplane and power-budget limits constrain how many modules a rack can hold.
- Module compatibility rules (firmware, slot restrictions, keying) must be respected.

---

### Backplane Architectures

The backplane carries power and data between the CPU and modules. Designs differ by vendor.

| Architecture | Description | Characteristics |
| --- | --- | --- |
| Passive parallel or serial rack backplane | A circuit board in a metal chassis with slot connectors | Rugged and easy to expand with additional racks. The rack and slot positions determine addressing |
| DIN-rail bus (side-connecting) | Each module carries bus connectors that link with its neighbors | Compact and tool-free assembly, with no fixed slot count. Expansion limits depend on bus current and length |
| Bus coupler plus module string | A bus coupler (network adapter) with a string of I/O modules | Common in remote I/O, where the coupler talks to the controller by fieldbus or Ethernet |
| Chained expansion modules | A compact CPU with expansion modules attached to its side | Typical in mid-range compact-modular products |

**Hot swap and hot insertion**: some platforms support removing and inserting modules under power (often called RIUP, Removal and Insertion Under Power), but support varies by product and module type, and the manufacturer's installation rules must be followed. [Inference] Hot-swapping without verified support risks damage to modules, bus faults or unexpected process behavior.

**Keying and coding**: mechanical keys or electronic coding prevent a wrong module type from being installed in a given slot, so wiring is not connected to the wrong module.

---

### Comparison: Fixed vs Modular vs Expandable Compact

| Criterion | Fixed (Compact) | Expandable Compact | Modular |
| --- | --- | --- | --- |
| Initial cost | Lowest | Low to moderate | Moderate to high |
| Size | Smallest | Small | Larger |
| I/O flexibility | Low | Moderate | High |
| Scalability | Little | Limited, with a fixed maximum module count | High |
| Engineering effort | Lowest | Low | Higher |
| Maintainability | Replace whole unit | Replace CPU base or modules | Replace individual modules |
| Diagnostics | Basic | Moderate | Detailed |
| Redundancy | Rare | Rare | Available on some platforms |
| Special functions (motion, safety, high-speed) | Limited | Some | Wide |
| Best fit | Small, stable applications | Small-to-mid applications with moderate growth | Large, complex or critical systems |

---

### Architecture Diagrams

(svg_diagram) Fixed versus modular PLC construction:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" role="img" aria-label="Fixed vs Modular PLC Construction (svg_diagram)">
<title>Fixed vs Modular PLC Construction (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Fixed vs Modular PLC Construction (svg_diagram)</text>
<text x="170" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Fixed (Compact) PLC</text>
<rect x="40" y="80" width="260" height="260" rx="8" fill="#eaf2fb" stroke="#3b6ea5" stroke-width="2" />
<rect x="55" y="95" width="230" height="40" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="170" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Power supply</text>
<rect x="55" y="145" width="230" height="40" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="170" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">CPU and memory</text>
<rect x="55" y="195" width="230" height="40" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="170" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Communication ports</text>
<rect x="55" y="245" width="108" height="40" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="109" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fixed inputs</text>
<rect x="177" y="245" width="108" height="40" rx="5" fill="#ffffff" stroke="#3b6ea5" />
<text x="231" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Fixed outputs</text>
<text x="170" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">One enclosure, set I/O count</text>
<text x="610" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Modular PLC on a backplane</text>
<rect x="340" y="80" width="540" height="260" rx="8" fill="#eef7ee" stroke="#4a8a4a" stroke-width="2" />
<rect x="352" y="170" width="516" height="22" rx="3" fill="#dddddd" stroke="#666666" />
<text x="610" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Backplane bus (power and data)</text>
<rect x="352" y="100" width="62" height="62" rx="4" fill="#fdf3e1" stroke="#c28a1e" />
<text x="383" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Power</text>
<text x="383" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">supply</text>
<rect x="424" y="100" width="62" height="62" rx="4" fill="#fdf3e1" stroke="#c28a1e" />
<text x="455" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CPU</text>
<rect x="496" y="100" width="62" height="62" rx="4" fill="#f3eefb" stroke="#6b4aa5" />
<text x="527" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Comms</text>
<text x="527" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">module</text>
<rect x="568" y="100" width="62" height="62" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="599" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Digital</text>
<text x="599" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">input</text>
<rect x="640" y="100" width="62" height="62" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="671" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Digital</text>
<text x="671" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">output</text>
<rect x="712" y="100" width="62" height="62" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="743" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Analog</text>
<text x="743" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">input</text>
<rect x="784" y="100" width="62" height="62" rx="4" fill="#ffffff" stroke="#3b6ea5" />
<text x="815" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Analog</text>
<text x="815" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">output</text>
<rect x="568" y="205" width="62" height="40" rx="4" fill="#ffffff" stroke="#999999" stroke-dasharray="4 3" />
<text x="599" y="230" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Spare slot</text>
<rect x="640" y="205" width="62" height="40" rx="4" fill="#ffffff" stroke="#999999" stroke-dasharray="4 3" />
<text x="671" y="230" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">Spare slot</text>
<text x="610" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Separate modules; mix and expand as needed</text>
<text x="450" y="390" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Representative layout only; module naming and slot rules vary by vendor.</text>
</svg>

Selection decision flow:

```mermaid
flowchart TD
    A["Define application requirements"] --> B["Count I/O by type and add spare allowance"]
    B --> C{"Large I/O count, or likely growth?"}
    C -- No --> D{"Special needs: motion, safety, redundancy, many analog?"}
    C -- Yes --> H["Modular PLC"]
    D -- No --> E["Fixed (compact) PLC"]
    D -- Some --> F["Expandable compact PLC"]
    D -- Many --> H
    E --> G["Check supply voltage, output types, ports"]
    F --> G
    H --> I["Select CPU, racks or buses, power budget, modules"]
    G --> J["Verify environment, certifications, lifecycle"]
    I --> J
    J --> K["Confirm cost, spares, vendor support"]
```

---

### I/O Sizing and Selection

#### Counting I/O

1. List every input (pushbuttons, selector switches, limit switches, proximity sensors, photoelectric sensors, feedback contacts) and every output (contactors, solenoid valves, indicator lamps, drives enable).
2. Separate digital from analog, and note signal types (24 VDC sinking or sourcing, 120/230 VAC, 4–20 mA, 0–10 V, RTD, thermocouple).
3. Add special-function needs: high-speed counters, pulse train outputs, encoders, serial devices.
4. Add a **spare allowance** for future changes. A typical engineering rule of thumb is to allow roughly 10–20% spare capacity, though project standards vary.

The required I/O capacity is

$$N_{design} = N_{counted} \cdot (1 + s)$$

where $s$ is the spare fraction.

**Example**: a machine counts 34 digital inputs, 22 digital outputs, and 6 analog inputs. With a 20% spare allowance:

- Digital inputs: $34 \times 1.2 = 40.8$, so about 41 points.
- Digital outputs: $22 \times 1.2 = 26.4$, so about 27 points.
- Analog inputs: $6 \times 1.2 = 7.2$, so about 8 channels.

If a candidate fixed PLC offers 24 inputs and 16 outputs onboard, it does not fit. The designer must choose an expandable or modular system. With modules of 16 digital inputs, 16 digital outputs and 4 analog input channels, the count is

- Input modules: $\lceil 41/16 \rceil = 3$ (48 points)
- Output modules: $\lceil 27/16 \rceil = 2$ (32 points)
- Analog modules: $\lceil 8/4 \rceil = 2$ (8 channels)

This gives 7 I/O modules plus the CPU and power supply, which maps naturally to a modular rack or DIN-rail system.

#### Module Granularity and Cost per Point

Fixed PLCs gain from low overhead, while modular systems pay for the CPU, power supply and rack but then add I/O in module steps. Larger module sizes lower the cost per point but strand more unused points.

A simple cost model for a modular system is

$$C_{mod} = C_{base} + \sum_{k} n_k\, c_k$$

where $C_{base}$ is the CPU, power supply, rack or bus hardware and software license, $n_k$ is the number of modules of type $k$, and $c_k$ is their unit cost. For a fixed PLC of the required size, $C_{fixed}$ is the single-unit price. Fixed-versus-modular selection can compare $C_{fixed}$ with $C_{mod}$ across the I/O range.

**Example** (illustrative values, not product prices): a fixed unit with 40 I/O costs 450 USD. A modular system has $C_{base} = 500$ USD and 16-point modules at 120 USD each. For 40 I/O it needs 3 modules, so $C_{mod} = 500 + 3 \times 120 = 860$ USD. At 160 I/O the modular system needs 10 modules, so $C_{mod} = 500 + 10 \times 120 = 1700$ USD, while a 160-point fixed arrangement may not exist at all. The comparison is therefore only meaningful where both options meet the requirement. Total lifecycle cost should include engineering time, downtime risk and spares.

#### Digital Input and Output Details

| Parameter | What to Check |
| --- | --- |
| Input voltage and type | 24 VDC (sinking or sourcing), 120/230 VAC. Match the field device type (PNP or NPN sensors) to the input module. |
| Input filter time | A longer filter rejects noise but adds delay. This contributes to response time |
| Output type | Relay, transistor or triac. Match the load voltage and current and the switching frequency |
| Output current | Per point and per group (common) ratings. Do not exceed the group total |
| Isolation | Group and channel isolation levels |
| Diagnostics | Wire break, short circuit, overload, loss of load supply |

#### Analog Modules

- **Signal types**: current (4–20 mA), voltage (0–10 V, ±10 V), RTD (Pt100), thermocouple types.
- **Resolution**: commonly 12 to 16 bits. The resolution of an $n$-bit converter over a span of $S$ is $S/2^n$.

**Example**: a 4–20 mA input with 12-bit resolution gives $16\ \text{mA} / 4096 \approx 3.9\ \mu\text{A}$ per count. For a 0–250 bar transmitter on this span, one count corresponds to about $250/4096 \approx 0.061$ bar.

- **Scaling** from raw counts to engineering units is linear:

$$EU = EU_{lo} + \frac{N - N_{lo}}{N_{hi} - N_{lo}}\,(EU_{hi} - EU_{lo})$$

where $N$ is the raw value, and $N_{lo}$ and $N_{hi}$ are the raw counts at the bottom and top of the span (module specific, so check the datasheet).

---

### Power Budgeting for Modular Systems

Modular systems have a limited current supply on the backplane (internal logic supply, often 5 V or 3.3 V) and a separate field supply (often 24 VDC) for sensors and outputs. Exceeding the backplane current rating causes unreliable or failed module operation.

**Backplane current budget**

$$I_{total} = \sum_{k} n_k\, I_{k} \le I_{supply,max}$$

where $I_k$ is the backplane current drawn by module type $k$, and $I_{supply,max}$ is the rating of the power supply or bus coupler. A design margin below the limit is recommended.

**Example** (illustrative values): a power supply provides 2.0 A on the backplane.

| Module | Qty | Current each (mA) | Subtotal (mA) |
| --- | --- | --- | --- |
| CPU | 1 | 600 | 600 |
| Digital input 16-point | 3 | 80 | 240 |
| Digital output 16-point | 2 | 100 | 200 |
| Analog input 4-channel | 2 | 150 | 300 |
| Ethernet comms module | 1 | 250 | 250 |
| **Total** |  |  | **1590** |

$I_{total} = 1.59$ A against 2.0 A, which is 79.5% utilization and leaves 410 mA of margin. If a motion module drawing 500 mA were added, the total would become 2.09 A and exceed the supply, requiring a larger supply or a second supply or rack.

**Field supply (24 VDC) budget**

$$I_{field} = I_{inputs} + I_{outputs} + I_{sensors}$$

For example, 41 inputs with 10 mA sensor current each when active, plus 27 outputs driving 0.5 A solenoid valves with 60% simultaneously on:

- Inputs/sensors: $41 \times 0.01 = 0.41$ A (worst case all active).
- Outputs: $27 \times 0.6 \times 0.5 = 8.1$ A.
- Total field current: about 8.5 A. A 10 A supply gives 15% margin, and a typical practice is to size with more headroom and consider inrush and the diversity of loads.

**Power dissipation and thermal design**

The power lost as heat in the enclosure is approximately

$$P_{loss} = P_{in} - P_{out} = P_{out}\left(\frac{1}{\eta} - 1\right)$$

For a 24 VDC supply delivering 240 W at 90% efficiency, $P_{loss} = 240\,(1/0.9 - 1) = 26.7$ W. The enclosure ventilation and ambient temperature must be sized to remove the total heat from all components. Module and PLC temperature ratings, derating curves and mounting orientation rules are given in the manufacturer's installation manual.

---

### Hardware Configuration and Addressing

#### Fixed and Compact Units

Addressing is predefined. For example, inputs may be addressed by byte and bit (e.g., I0.0 to I1.7), and outputs likewise. Few or no configuration steps are needed beyond setting communication parameters and any special functions (high-speed counters, pulse outputs).

#### Modular Systems

The engineer builds a **hardware configuration** in the engineering software:

1. Add the rack, CPU and power supply.
2. Insert each module in its slot (or position along the DIN rail) and set its parameters: input filters, analog range, wire-break detection, diagnostic enable, substitute values on fault.
3. The software assigns addresses, either by slot order or by user-defined mapping, depending on the platform.
4. The configuration is downloaded to the CPU, which compares it with the actual hardware at start-up.

**Addressing patterns (illustrative)**

| Platform style | Example Address | Meaning |
| --- | --- | --- |
| IEC 61131-3 direct representation | `%IX0.0` | Input bit, byte 0, bit 0 |
| Siemens-style absolute | `I0.0`, `Q4.0` | Input bit 0.0, output bit 4.0 |
| Rack/slot-based legacy | `I:1/03` | Input file, slot 1, terminal 3 (convention varies by platform) |
| Tag-based modules | `Local:2:I.Data[3]` | Module in slot 2, input data word, bit 3 |
| Remote I/O | `Node5:Slot3.Ch2` | Remote station 5, slot 3, channel 2 (naming varies) |

Address formats and mapping rules vary widely by vendor, so use the platform's documentation.

**Parameterization example in Structured Text**: a module's analog value may be scaled in the program. The raw-count range 0 to 27648 for 4 to 20 mA is typical of some platforms but not universal.

```pascal
FUNCTION Scale_Analog : REAL
VAR_INPUT
    iRaw  : INT;      // raw module value
    rLo   : REAL;     // engineering value at module low count
    rHi   : REAL;     // engineering value at module high count
END_VAR
VAR_INPUT CONSTANT
    iRawLo : INT := 0;
    iRawHi : INT := 27648;   // module/platform dependent
END_VAR

Scale_Analog := rLo + (INT_TO_REAL(iRaw - iRawLo) / INT_TO_REAL(iRawHi - iRawLo)) * (rHi - rLo);
END_FUNCTION
```

**Output**: for `iRaw = 13824`, `rLo = 0.0` and `rHi = 250.0`, the function returns $0 + (13824/27648) \times 250 = 125.0$, which is mid-span (12 mA on a 4–20 mA input).

#### Hardware Mismatch and Fault Behavior

Modular systems usually provide diagnostic data for:

- Missing, wrong or failed modules.
- Backplane communication faults.
- Channel faults (wire break, overload, short).
- Power supply faults and low voltage.

Configure what the CPU does on a module fault (continue running, stop, or substitute values). This is a safety and process decision, so define it explicitly in the design.

---

### Expansion and Distributed I/O

#### Local Expansion

- **Local expansion modules** share the CPU's backplane or bus, which provides the fastest access, within power and slot limits.
- **Expansion racks** are linked through extension cables or modules, with a maximum number of racks and cable length. [Inference] Extension adds propagation and scan overhead, and limits are model specific.

#### Remote and Distributed I/O

Remote I/O stations (bus couplers with I/O modules) connect to the CPU over a fieldbus or industrial Ethernet (for example PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, PROFIBUS).

Benefits:

- Shorter field wiring, because I/O is placed near sensors and actuators, reducing copper cost and noise pickup.
- Smaller main control cabinet.
- Easier modular expansion across a large machine or plant.

Trade-offs:

- Network latency and determinism must suit the application.
- Network failure may disconnect I/O, so configure fail-safe behavior, watchdog and substitute values.
- Additional engineering effort for network configuration.

**Wiring savings estimate**

If $n$ points are wired individually over an average run of $L$ meters at a cost $c_w$ per meter, the field cable cost is approximately

$$C_{wire,central} = n\,L\,c_w$$

For remote I/O with a network cable of length $L_{net}$ plus short runs of length $L_s$ from each point to its local station:

$$C_{wire,remote} = L_{net}\,c_{net} + n\,L_s\,c_w + C_{stations}$$

**Example** (illustrative): 120 points, average central run 40 m, cable cost 0.30 USD per meter, gives $C_{wire,central} = 120 \times 40 \times 0.30 = 1440$ USD. With remote I/O (network cable 80 m at 1.50 USD/m, short runs of 6 m, and 4 stations at 250 USD each): $120 + 120 \times 6 \times 0.30 + 1000 = 120 + 216 + 1000 = 1336$ USD. The savings are small in this case, but labor, installation time and troubleshooting benefits are usually larger. Compare the whole project cost, not wire alone.

#### Response Time Considerations

Digital response time for a local I/O point is dominated by the scan and the filter, with the worst case approximately

$$T_{resp,max} \approx T_{in\_filter} + 2\,T_{scan} + T_{out\_delay}$$

Remote I/O adds network cycle time:

$$T_{resp,max,remote} \approx T_{in\_filter} + T_{net,in} + 2\,T_{scan} + T_{net,out} + T_{out\_delay}$$

**Example**: input filter 3 ms, scan 5 ms, output delay 1 ms (relay outputs are slower, often several milliseconds, so use datasheet values), and a 2 ms network update each way.

- Local: $3 + 10 + 1 = 14$ ms.
- Remote: $3 + 2 + 10 + 2 + 1 = 18$ ms.

If the requirement is 15 ms, the remote option fails unless the architecture changes (faster scan, interrupt-driven local I/O, synchronized or isochronous I/O, or a technology-specific mechanism). Verify with the vendor's timing data for the exact hardware.

---

### Reliability, Maintenance and Availability

#### Failure and Repair Differences

| Aspect | Fixed PLC | Modular PLC |
| --- | --- | --- |
| Typical failure | Single output, input, or CPU failure may require full replacement | A single module fails, and only that module is replaced |
| Downtime on repair | Replace the unit, reload the program and re-wire terminals (unless they are removable) | Swap a module, with possible auto-configuration or hot swap on some platforms |
| Spare strategy | Keep a spare whole unit per model | Keep a spare of each module type |
| Field wiring | Often fixed terminals, so wires are disconnected for replacement | Removable terminal blocks and front connectors on many modules |

**Mean Time To Repair (MTTR)** contributes to availability:

$$A = \frac{MTBF}{MTBF + MTTR}$$

**Example** (illustrative values): a fixed PLC has an MTBF of 200,000 h and an MTTR of 3 h, so $A = 200000/200003 = 0.999985$. If wiring and program restoration make the actual MTTR 3 h with modular spare modules, 0.5 h instead, availability is $200000/200000.5 \approx 0.9999975$. For a single device these differences are small. Across many controllers, or where each stoppage is costly, shorter repair time is valuable.

#### System Reliability with Series Components

A modular system's CPU, power supply, backplane and each module in the critical path act in series. If each of $N$ series components has reliability $R_i$ over the same period,

$$R_{sys} = \prod_{i=1}^{N} R_i$$

**Example**: 9 series components each with a one-year reliability of 0.998 give $R_{sys} = 0.998^9 \approx 0.982$. More modules mean more potential failure points, even though individual repairs are faster. Redundancy of critical components (CPU, power supply, networks) changes the calculation for those parts.

#### Redundancy Options (Modular Platforms)

- **Redundant power supplies** feeding the same rack or bus (supported on many modular systems).
- **Redundant CPUs** in hot-standby: a primary controller and a synchronized standby that takes over on failure.
- **Redundant networks and rings** (for example media redundancy protocols) for I/O communication.
- **Redundant I/O modules**, usually for critical or safety loops.

[Inference] Redundancy adds cost and complexity, and its behavior (switchover time, synchronized data, bumpless transfer) is platform specific.

#### Maintenance Practices

- Keep an up-to-date backup of the program, hardware configuration and parameters.
- Label modules, slots and terminal blocks consistently with the drawings.
- Use removable terminal blocks to replace modules without rewiring.
- Maintain spares for critical module types and the CPU, and keep firmware versions documented, because a replacement module may need matching firmware.
- Check status LEDs and diagnostic buffers regularly.
- Observe lifecycle notices from the manufacturer for discontinued modules.
- Replace backup batteries or verify retention memory systems according to the manual (not all modern PLCs use batteries).

---

### Environmental and Installation Considerations

| Factor | Considerations |
| --- | --- |
| Temperature | Operating range, mounting orientation, derating at high temperature, enclosure heat load |
| Humidity and condensation | Rated humidity, conformal coating options, enclosure rating |
| Vibration and shock | Compact units and secured connections tolerate vibration better in some cases. Modular systems need secure locking mechanisms and may have vibration limits |
| Dust and liquids | Enclosure ingress rating (IP or NEMA), filters, sealing |
| Electrical noise (EMC) | Shielding, grounding, separation of power and signal wiring, filters, surge protection |
| Altitude | Cooling and dielectric derating at high altitude |
| Hazardous areas | Certified equipment, remote I/O in classified locations, intrinsically safe barriers |
| Space and mounting | Panel depth and DIN-rail length, bend radius of cables, front access to terminals |

Compliance standards such as IEC 61131-2 define requirements and tests for PLC equipment (electrical, mechanical and environmental). Regional approvals (for example UL/cUL, CE, ATEX, IECEx) depend on the target market and installation, so confirm them for the specific part.

---

### Special Capabilities Often Distinguishing Modular Platforms

| Capability | Fixed or Compact PLC | Modular PLC |
| --- | --- | --- |
| High-speed counters | Often available on a few onboard inputs, with limited channels and frequency | Dedicated counter modules and multiple channels |
| Motion control | Limited pulse-train outputs, simple positioning | Dedicated motion modules or fully integrated motion, with multi-axis control |
| Safety functions | Some compact safety controllers exist as separate product lines | Safety CPUs and safety I/O modules mixed with standard I/O |
| Process control (PID, many analog) | Basic PID on a few channels | Many analog channels, advanced regulatory control, and dedicated temperature modules |
| Communications | Few ports, limited protocols | Many communication modules, gateways and fieldbus masters |
| Redundancy | Rare | Available on some platforms |
| Data logging and large memory | Smaller memory, limited data logging | Larger memory, removable storage, historians |

[Inference] These patterns describe typical market positioning, and specific products may exceed or fall short of them, so evaluate the actual datasheet.

---

### Selection Methodology

**Step-by-step process**

1. **Collect requirements**: I/O list, signal types, performance, special functions, safety needs, networks, environment, standards, expected life and growth.
2. **Estimate capacity**: apply spare allowance and compute power budgets.
3. **Shortlist platforms**: compare fixed, expandable compact and modular options against requirements.
4. **Evaluate non-hardware factors**: engineering software, licensing, existing standards at the plant, available skills, support, spare parts, lifecycle status.
5. **Compute cost and risk**: purchase cost, engineering time, installation, spares, downtime, and potential migration costs.
6. **Validate**: check timing, memory, communications capacity and compliance with datasheets or vendor tools.
7. **Document**: record decisions, assumptions, I/O allocation, addressing and spare policy.

#### Weighted Decision Matrix Example

Criteria are scored 1 to 5 (5 is best) and multiplied by a weight. The weights and scores below are illustrative.

| Criterion | Weight | Fixed PLC Score | Modular PLC Score |
| --- | --- | --- | --- |
| Initial cost | 0.20 | 5 | 3 |
| Scalability | 0.20 | 2 | 5 |
| Maintainability | 0.15 | 2 | 5 |
| Engineering effort | 0.10 | 5 | 3 |
| Special functions | 0.15 | 2 | 5 |
| Footprint | 0.10 | 5 | 3 |
| Diagnostics | 0.10 | 2 | 5 |

Weighted score:

$$S = \sum_i w_i\, s_i$$

- Fixed: $0.20 \times 5 + 0.20 \times 2 + 0.15 \times 2 + 0.10 \times 5 + 0.15 \times 2 + 0.10 \times 5 + 0.10 \times 2 = 1.0 + 0.4 + 0.3 + 0.5 + 0.3 + 0.5 + 0.2 = 3.2$
- Modular: $0.20 \times 3 + 0.20 \times 5 + 0.15 \times 5 + 0.10 \times 3 + 0.15 \times 5 + 0.10 \times 3 + 0.10 \times 5 = 0.6 + 1.0 + 0.75 + 0.3 + 0.75 + 0.3 + 0.5 = 4.2$

For this weighting the modular design wins, but changing the weights (for example, raising cost and footprint for a small OEM machine) can reverse the outcome. The matrix is a structured way to make assumptions explicit and is not an objective result.

---

### Worked Application Examples

**Example 1: Small standalone conveyor and packaging station (fixed PLC)**

- **Requirements**: 12 digital inputs (photo-eyes, pushbuttons, limit switches), 8 digital outputs (contactors, solenoid valves, lamps), one serial HMI connection, no growth expected, an OEM machine produced in quantities of hundreds.
- **Design decision**: a fixed PLC with 16 inputs and 12 outputs (about 30% spare) and a built-in Ethernet or serial port.
- **Rationale**: lowest cost, smallest size, simplest engineering. If a later version needs two analog inputs, a signal board or small expansion module (if the product supports it) can be used.
- **Check**: verify output types. Contactors and lamps on relay outputs, and fast-switching valves on transistor outputs, so that mixed voltages and fast cycling are handled.

**Example 2: Packaging line with motion and mixed I/O (modular PLC)**

- **Requirements**: 150 digital inputs, 100 digital outputs, 24 analog inputs (4–20 mA and RTD), 4 servo axes, safety interlocks, plant network connectivity, expected expansion in 2 years.
- **Design decision**: a modular PLC with a CPU supporting integrated motion and safety, local I/O in two racks or rail segments, and distributed I/O stations at remote machine sections.
- **Rationale**: scalability, advanced functions, diagnostic depth and component-level replacement.
- **Check**: compute backplane and 24 VDC budgets for each segment, confirm scan time and network update time against motion synchronization requirements, and plan spare modules.

**Example 3: Process skid with high availability (modular with redundancy)**

- **Requirements**: continuous operation, downtime cost of several thousand USD per hour, critical PID loops, and 60 analog I/O.
- **Design decision**: modular PLC with redundant CPUs, redundant power supplies, redundant network ring and replaceable I/O modules with hot-swap capability where the manufacturer supports it.
- **Rationale**: single-component failure should not stop the process.
- **Check**: confirm switchover time, synchronization of retained data and I/O behavior, and test failover on commissioning.

**Example 4: Growing from a fixed to a modular PLC**

- **Situation**: an existing machine with a fixed PLC (24 I/O) must be extended with 20 more I/O and an analog temperature loop.
- **Options**: (a) add an expansion unit if the model supports it, (b) add a remote I/O node on a network if the PLC has the matching communication port, (c) migrate to a modular platform.
- **Approach**: first check the existing PLC's maximum expansion, scan time headroom and memory. If expansions are not available or the PLC is near its limits, migration is the safer lifecycle choice, and it can be combined with other upgrades. Migration includes program conversion, I/O address mapping and testing.

---

### Common Mistakes and Best Practices

**Common mistakes**

- Selecting a fixed PLC with no spare I/O or no growth margin, then needing a platform change late in the project.
- Ignoring output type limits (a relay output used for fast switching, or a transistor output with the wrong polarity or load).
- Exceeding backplane or bus current budgets, or the group current rating of an output common.
- Forgetting that hot swap support is product specific and module specific.
- Assuming remote I/O has the same response time and failure behavior as local I/O.
- Not defining what happens to outputs on communication or module faults.
- Ignoring thermal derating and enclosure heat load.
- Selecting hardware purely on purchase price, without considering lifecycle, spare parts and engineering time.
- Not documenting hardware configuration and failing to back it up with the program.
- Mixing module firmware or CPU versions without checking compatibility.

**Best practices**

- Define the I/O list, special functions and growth margin before selecting hardware.
- Use standard modular platforms for plant-wide standardization, and fixed PLCs for repeated small OEM machines.
- Compute and document power, thermal and timing budgets.
- Use removable terminal blocks and consistent labeling for faster maintenance.
- Stock critical spares and document the firmware versions.
- Configure and test fail-safe behavior for module, bus and network faults.
- Verify compliance, certification and environmental ratings for the actual installation.
- Review the manufacturer's lifecycle status and support commitments when choosing a platform.

**Conclusion**

Fixed PLCs trade flexibility for low cost, small size and simple engineering, which suits small, stable machines. Modular PLCs trade a higher base cost and more engineering effort for scalability, I/O variety, diagnostics, serviceability and advanced functions. Expandable compact controllers and distributed I/O blur the boundary between the two. A sound selection comes from a structured process: count I/O with spare capacity, check power and thermal budgets, verify timing and special-function needs, and weigh lifecycle cost, repair strategy and risk rather than purchase price alone.

**Related Topics**

- PLC CPU, memory and power supply architecture
- Digital and analog I/O module specifications and wiring (sinking and sourcing)
- The PLC scan cycle and response-time analysis
- Remote and distributed I/O over industrial Ethernet and fieldbus
- PLC redundancy architectures and hot-standby systems
- Safety PLCs and safety-rated I/O modules
- Panel design, grounding, shielding and EMC practices
- Enclosure thermal management and derating
- PLC lifecycle management and obsolescence planning
- Hardware configuration, addressing and tag-based I/O mapping