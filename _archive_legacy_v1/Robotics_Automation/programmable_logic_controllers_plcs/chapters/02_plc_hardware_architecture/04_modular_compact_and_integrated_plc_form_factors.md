## Modular, Compact, and Integrated PLC Form Factors


### Overview

A PLC's **form factor** is the way its functional blocks (power supply, CPU, memory, I/O, communications, and optional function modules) are packaged, connected, and expanded. Choosing a form factor is one of the earliest hardware decisions in any control project because it sets the boundaries for I/O count, expandability, cost, panel space, serviceability, and how the controller is deployed physically.

Three broad families dominate the market, and vendors often blur the lines between them:

1. **Compact (fixed) PLCs:** CPU, power supply, and a fixed set of I/O in one housing, sometimes with limited expansion.
2. **Modular PLCs:** separate, swappable modules for power, CPU, I/O, and communications, joined by a rack backplane or a side-connected bus.
3. **Integrated controllers:** the PLC function merged into another device, such as an HMI, drive, or industrial PC, so the controller is not a standalone box.

Terminology is not standardized. Some vendors call a small, expandable unit "compact," others "micro," "nano," "brick," or "fixed." Some call DIN-rail stackable systems "modular," while others reserve the word for rack-based systems. The categories below describe the underlying architecture, so map vendor product names onto them by function.

**Key Points**

- The form factor determines **how you scale**: adding modules (modular), adding expansion units (compact), or adding networked nodes (any).
- Compact units trade flexibility for **lower cost, smaller size, and simpler engineering**.
- Modular systems trade cost and size for **flexibility, serviceability, and high I/O capacity**.
- Integrated controllers trade a **standalone hardware boundary** for a smaller footprint and tighter coupling with the host device.

---

### Form Factor Landscape

```mermaid
flowchart TD
    A[PLC Form Factors] --> B[Compact / Fixed]
    A --> C[Modular]
    A --> D[Integrated]
    B --> B1[Brick: CPU + power + fixed I/O]
    B --> B2[Expandable compact: brick + expansion modules]
    C --> C1[Rack-based: rigid backplane, numbered slots]
    C --> C2[DIN-rail stackable: side-connected bus]
    D --> D1[PLC + HMI in one device]
    D --> D2[PLC inside a drive or servo controller]
    D --> D3[Soft PLC on industrial PC]
    D --> D4[PLC on a chip / embedded controller]
```

---

### Compact (Fixed) PLCs

**Definition**

A compact PLC packages the power supply, CPU, memory, and a fixed number of discrete inputs and outputs (and often some analog I/O and a communications port) into a single housing. The unit is bought as a complete controller in a given I/O configuration, for example 24 inputs and 16 outputs.

**Typical construction**

- Single enclosure, DIN-rail or panel mounted.
- Onboard terminals for I/O, often removable screw or spring terminal blocks.
- Built-in communication ports (commonly serial and/or Ethernet, depending on model).
- Fixed I/O type per point group, for example relay outputs on one variant and transistor outputs on another.
- Some models accept **plug-in option boards or signal boards** that add a small amount of I/O or a communication port without changing the footprint.
- Some models accept **expansion modules** on a side connector, which makes them "expandable compact" units. The expansion limit is small compared with a true modular system.

**Advantages**

- **Lower cost per point** at small I/O counts.
- **Small footprint,** ideal for compact machines and tight panels.
- **Simple selection and engineering.** There is no rack, slot planning, or per-module power budget beyond checking the expansion limit.
- **Fast installation.** One unit to mount and wire.
- Lower spare-parts complexity, since the whole unit is often the spare.

**Limitations**

- **Limited I/O count and expandability.** If the machine outgrows the unit, the usual fix is a larger model or a second controller.
- **Fixed I/O mix.** A shortage of one point type (for example analog inputs) can force an upgrade even when others are spare.
- **Failure granularity.** A fault in one internal section (such as an output circuit) may require replacing the whole unit, since I/O is not individually swappable.
- Often **reduced processing power, memory, and communication options** compared with the high end of modular families, though this has narrowed over time.

**Typical applications**

Stand-alone machines, small packaging or assembly equipment, pumping and HVAC skids, simple process control, building automation, and OEM machines produced in volume.

**Example: Sizing a compact controller**

An OEM designs a bottle-capping machine with the following I/O:

| Signal type | Count |
| --- | --- |
| 24 VDC discrete inputs | 14 |
| Relay or transistor discrete outputs | 10 |
| 4–20 mA analog input | 2 |
| Thermocouple input | 1 |
| Ethernet for HMI | 1 port |

Design steps:

1. Sum the requirement: 14 DI, 10 DO, 2 AI, 1 thermocouple.
2. Add spare capacity, commonly 15–20% on digital points (a policy choice, not a standard): $14 \times 1.2 \approx 17$ DI and $10 \times 1.2 = 12$ DO.
3. Select a compact controller with at least 17 DI and 12 DO onboard, or a smaller base unit plus an expansion module.
4. Confirm that the analog and thermocouple needs are met by onboard channels, a plug-in signal board, or a small analog expansion module.
5. Verify the expansion limit: the number of expansion modules the base unit supports, and the power the base unit can supply to them.

If step 5 cannot be satisfied, the design should move to a modular platform.

---

### Modular PLCs

**Definition**

A modular PLC separates functions into individual, replaceable modules: a power supply, one or more CPUs, discrete and analog I/O modules, communication modules, and special-function modules (motion, high-speed counting, weighing, temperature, safety). The system is assembled to fit the application.

**Two common mechanical styles**

**1. Rack-based modular**

- A **chassis (rack)** with a fixed number of slots and a rigid **backplane** carrying power and data.
- Modules plug into slots and are retained by latches or screws.
- Racks can be extended with local expansion racks or remote I/O racks.
- Typical of medium and large controllers.

**2. DIN-rail stackable (bus-connected) modular**

- Modules mount side by side on a DIN rail and interlock.
- The bus passes through side connectors or a bus carrier under each module.
- No single rigid rack, so the "rack size" is however many modules fit on the rail and within the bus limits.
- Often used for small-to-medium systems and for remote I/O nodes.

**Typical construction**

- **Power supply module:** feeds the backplane or bus with logic power.
- **CPU module:** runs the program and manages the bus.
- **I/O modules:** discrete input, discrete output, analog input, analog output, temperature (thermocouple or RTD), and specialty types, each with a defined channel count.
- **Communication modules:** Ethernet, fieldbus masters and slaves, serial, and gateway modules.
- **Removable terminal blocks or wiring arms:** allow module replacement without rewiring on many platforms.

**Advantages**

- **Scalability:** add or remove modules to match the I/O count and type mix.
- **Flexibility:** mix discrete, analog, and specialty modules freely.
- **Serviceability:** replace a failed module without replacing the controller, and often without disturbing field wiring when removable terminals are used.
- **Higher capability ceiling:** larger memory, faster processors, redundancy options, and richer communication choices are commonly available in modular families.
- **Standardization across projects:** the same modules serve many applications.

**Limitations**

- **Higher cost** at small I/O counts, since each module carries its own housing and bus interface.
- **Larger footprint** than a compact unit with the same point count.
- **More engineering effort:** slot planning, power budgeting, hardware configuration, and spare-slot policy.
- **More connection points** (module-to-bus connectors) that must remain reliable under vibration and contamination.

**Typical applications**

Process plants, large machine lines, material handling, water and wastewater, power and energy systems, and any application with large or changing I/O requirements.

**Example: Modular configuration and expansion check**

A conveyor sorting line needs:

| Module type | Quantity | Points per module | Total points |
| --- | --- | --- | --- |
| 32-point DC input | 4 | 32 | 128 |
| 16-point transistor output | 4 | 16 | 64 |
| 8-channel analog input | 2 | 8 | 16 |
| Ethernet communication module | 1 | n/a | n/a |
| CPU | 1 | n/a | n/a |
| Power supply | 1 | n/a | n/a |

Module count for slot planning: 4 + 4 + 2 + 1 (comm) + 1 (CPU) = 12 modules, plus the power supply if it occupies a slot.

With roughly 20% spare capacity in slots (a design-policy choice), plan for about $12 \times 1.2 \approx 14.4$, so a rack or rail with at least 15 module positions. If the largest available single rack has fewer positions, the design needs a local expansion rack or remote I/O nodes.

Then verify the backplane power budget on each rail:

$$I_{rail,total} = \sum_{i=1}^{n} I_{module,i} \leq I_{rail,rated}$$

using the current draws given in each module's datasheet.

---

### Integrated Controllers

**Definition**

An integrated controller embeds PLC-style logic execution inside another device or platform, so there is no separate, dedicated PLC box in the architecture. The control function is a feature of the host.

**Common integrated forms**

```mermaid
flowchart LR
    subgraph HMI_PLC["PLC + HMI Integrated"]
        H1[Touchscreen + CPU + onboard I/O]
    end
    subgraph Drive_PLC["Drive-Integrated Controller"]
        D1[Frequency drive or servo drive + embedded logic]
    end
    subgraph Soft_PLC["Soft PLC / Industrial PC"]
        S1[Industrial PC + real-time runtime + I/O via fieldbus]
    end
    subgraph Embedded["Embedded / Controller-on-Module"]
        E1[Small controller board inside the machine or device]
    end
```

**1. PLC + HMI in one device**

The touchscreen and the controller share one housing, often with onboard I/O and communication ports. It saves panel space and wiring and suits small machines.

**2. Drive- or servo-integrated controllers**

Frequency drives, servo drives, and motion controllers include embedded PLC-style logic (often programmable in IEC 61131-3 languages) to run simple sequences or coordinated motion without an external PLC.

**3. Soft PLC (PC-based control)**

A real-time runtime executes IEC 61131-3 programs on an **industrial PC** or an embedded computer. I/O is typically reached through fieldbus or industrial Ethernet couplers, or through PCIe/embedded I/O cards. The "PLC" is software, and the hardware is standard computing hardware, ideally with a real-time operating system or real-time extension.

**4. Controller-on-module and embedded controllers**

Small controller boards or modules built into a machine or a device, sometimes running standard PLC runtimes on a general-purpose or microcontroller platform.

**5. Edge and containerized control**

[Inference] Some vendors now offer virtualized or containerized PLC runtimes running on edge computing hardware. Maturity, determinism guarantees, and certification status differ significantly by vendor and use case, so verify with current vendor documentation before relying on this option in production.

**Advantages**

- **Reduced hardware count and panel space** because functions are merged.
- **Lower wiring effort** between the controller and the host device.
- **Tighter data coupling:** the logic can access host device data (for example drive parameters or screen variables) directly.
- Soft PLCs offer **large computing power, integration with IT software, and flexible hardware choice.**

**Limitations**

- **Coupled lifecycle:** replacing or upgrading the host device may force replacing the controller too.
- **Determinism and reliability depend on the platform.** A general-purpose PC needs a real-time runtime and careful configuration to approach dedicated PLC determinism. [Inference] The achievable jitter and scan consistency vary by hardware, operating system, and load, and should be measured for each installation.
- **Limited scalability** for drive-integrated and HMI-integrated forms, which are usually sized for a machine or a single axis group.
- **Cybersecurity and maintenance concerns** for PC-based systems, including operating system patching and general IT hygiene.
- Vendor lock-in risk, since programming environments and runtimes are often proprietary.

**Typical applications**

Small machines where an HMI-PLC combination replaces two devices, simple pump and fan control in drives, coordinated motion inside servo systems, and high-performance or data-heavy applications on industrial PCs.

---

### Comparison

| Aspect | Compact | Modular | Integrated |
| --- | --- | --- | --- |
| Packaging | One housing with fixed I/O | Separate modules on a rack or rail | Embedded in HMI, drive, or PC |
| I/O capacity | Small to medium | Small to very large | Usually small, or large via networked I/O |
| Expandability | Limited (options or expansion units) | High | Depends on the host, often networked |
| Cost at low I/O | Lowest | Higher | Low if the host is needed anyway |
| Cost at high I/O | Not applicable | Efficient | Depends on the host |
| Footprint | Smallest for equal I/O count | Larger | Smallest overall, since devices merge |
| Serviceability | Replace whole unit | Replace individual modules | Depends on the host, often replace whole device |
| Engineering effort | Low | Medium to high | Low to medium |
| Processing headroom | Moderate | High | Varies widely, high for industrial PCs |
| Typical users | OEM machines, small systems | Plants, large machines | Small machines, motion, PC-based control |

---

### Selection Criteria

**Decision flow**

```mermaid
flowchart TD
    A[Start: define I/O count, type mix, growth, environment] --> B{Total I/O small and stable?}
    B -->|Yes| C{Needs specialty modules or high processing?}
    B -->|No| F[Modular]
    C -->|No| D{Separate HMI and PLC acceptable?}
    C -->|Yes| F
    D -->|Yes| E[Compact PLC]
    D -->|No, save space and cost| G[Integrated PLC + HMI]
    F --> H{Need large computing, IT integration, or advanced analytics?}
    H -->|Yes| I[Consider soft PLC on industrial PC]
    H -->|No| J[Standard modular PLC]
```

**Criteria checklist**

1. **I/O count and mix:** present and expected future points, including analog, temperature, and specialty types.
2. **Growth path:** how the system might expand within its life, and whether the platform supports it.
3. **Performance:** scan-time needs, program size, motion or high-speed requirements, and communication load.
4. **Footprint and mounting:** available panel space, depth, and mounting style.
5. **Serviceability and downtime cost:** module-level replacement versus whole-unit replacement, and available spares strategy.
6. **Environment:** temperature, vibration, contamination, and hazardous-location needs.
7. **Redundancy and safety:** whether high-availability or safety-rated controllers are required, which usually points to a modular family with those options.
8. **Cost:** compare total cost, including engineering, wiring, and spares, and not only the controller price.
9. **Ecosystem and standardization:** consistency with existing plant standards, available programming skills, and vendor support.
10. **Lifecycle:** product availability horizon, firmware support, and obsolescence risk.

---

### Blurring Boundaries and Hybrid Approaches

Real products do not always fit neatly into one category.

- **Expandable compact units** with several expansion modules behave much like small modular systems.
- **Modular systems used as remote I/O nodes** may have no CPU at all, only a network adapter and I/O modules.
- **Distributed architectures** commonly mix forms: a modular or compact main controller, remote I/O blocks near the machine, an HMI-PLC on a sub-machine, and drives with embedded logic.
- **Fixed-I/O CPUs in modular families:** some modular CPUs carry onboard I/O, giving a compact-style base with modular expansion.
- **Software-defined and virtualized approaches** move the controller runtime away from dedicated hardware while still using physical I/O nodes in the field.

**Key Points**

- Evaluate products by **capabilities and limits** (I/O count, expansion rules, performance, and services), not by their category label.
- Watch the **expansion ceiling** of compact and drive-integrated units early in design.
- Mixed architectures are common, and standardizing on one vendor's ecosystem often simplifies engineering, spares, and training.

---

### Common Mistakes

- Choosing a compact PLC for a machine that later needs specialty I/O, forcing a full controller replacement.
- Ignoring the **expansion module limit and power available** from a compact base unit.
- Overbuying a large modular system for a small, fixed application, driving up cost and footprint.
- Forgetting **spare capacity** for future changes.
- Assuming an integrated drive or HMI controller has the processing headroom and I/O of a dedicated PLC.
- Deploying a **soft PLC on general-purpose PC hardware** without validating real-time behavior, patch management, and failure recovery.
- Mixing vendors' form factors without considering programming tools, spare parts, and support overhead.
- Overlooking the **failure and replacement strategy:** whole-unit replacement of a compact PLC can mean longer downtime unless a pre-programmed spare is held.

---

### Conclusion

Compact, modular, and integrated PLC form factors represent different trade-offs among cost, size, scalability, serviceability, and performance. Compact PLCs favor simplicity and low cost for small, stable applications. Modular PLCs favor scalability, flexibility, and module-level serviceability for larger or evolving systems. Integrated controllers fold control into another device or a PC, saving space and wiring while tying the controller's lifecycle and capability to the host. A sound selection starts from the application's I/O, performance, growth, and environment requirements, and treats product categories as guides rather than rigid boundaries.

**Related Topics**

- Chassis, racks, and backplanes
- Power supply sizing and selection
- CPU modules and processor architecture
- I/O module types and specifications
- Remote and distributed I/O architectures
- Soft PLCs and PC-based control
- Drive-integrated and motion controllers
- Hardware configuration and electronic keying
- Redundant and fault-tolerant PLC systems
- Migration and obsolescence planning for controller platforms