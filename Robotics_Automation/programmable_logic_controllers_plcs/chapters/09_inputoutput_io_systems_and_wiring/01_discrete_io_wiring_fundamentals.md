## Discrete I/O Wiring Fundamentals


### Overview

Discrete I/O (also called digital I/O) wiring encompasses the physical connection of two-state (on/off) field devices — pushbuttons, limit switches, proximity sensors, solenoids, indicator lights, contactor coils — to a PLC's input and output modules. Understanding discrete wiring fundamentals, including sourcing/sinking conventions, voltage classes, and common wiring topologies, is essential groundwork before any control logic can meaningfully act on real-world signals, since a logically correct program will not function correctly if the underlying physical wiring convention is mismatched.

### Discrete Input Wiring

**Behavior**

A discrete input module reads the state of a field device (typically a switch, contact, or a sensor's output transistor) and converts it into a corresponding Boolean bit in the PLC's input image table, refreshed once per scan cycle during the input-read phase.

**Key Points**

- Discrete inputs are commonly available in several voltage classes, most frequently 24VDC in modern industrial control systems, though 120VAC and 240VAC discrete input modules remain common on older installations and in certain regions/industries.
- Input modules typically incorporate internal signal conditioning (filtering, isolation, and voltage-level translation) between the field wiring and the PLC's internal logic circuitry, protecting the processor from field-side voltage transients and providing electrical isolation.
- Input filtering (a small, configurable debounce delay applied to the raw input signal before it is reflected in the input image table) is commonly available and used to reject brief electrical noise or contact bounce that would otherwise register as spurious, rapid on/off transitions.

### Sourcing vs. Sinking Input Wiring

**Sourcing (PNP) Configuration**

- The field device (e.g., a sensor) supplies (sources) current to the PLC input terminal when active; the input module's common terminal is connected to the negative/ground side of the supply.
- Common in North American and some European conventions using PNP-output sensors.

**Sinking (NPN) Configuration**

- The field device sinks current away from the PLC input terminal to the negative/ground side of the supply when active; the input module's common terminal is connected to the positive side of the supply.
- Common in some European and Asian conventions using NPN-output sensors.

**Key Points**

- Sourcing and sinking are complementary conventions describing the direction of current flow at the input terminal, and a given PLC input module is generally designed to accept one or the other (though some modules support both, depending on how the common terminal is wired) — connecting a sourcing-output sensor to a module wired/configured for sinking input (or vice versa) will not register a valid signal.
- Mismatched sourcing/sinking conventions between a field device and the input module are a common and often confusing wiring/commissioning error, particularly when integrating equipment or components sourced from regions or manufacturers using differing regional conventions. [Inference — general field-wiring troubleshooting consideration]

### Diagram: Sourcing vs. Sinking Input Wiring (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
\<style\>
.box{fill:#fff;stroke:#222;stroke-width:2;}
.lbl{font-family:monospace;font-size:12px;fill:#111;}
.wire{stroke:#222;stroke-width:2;fill:none;}
\</style\>
<text x="10" y="20" class="lbl" font-size="14" font-weight="bold">Sourcing (PNP) Input (svg_diagram)</text>
<rect x="20" y="40" width="110" height="50" class="box" />
<text x="30" y="60" class="lbl">PNP Sensor</text>
<text x="30" y="75" class="lbl">(sources +)</text>
<rect x="200" y="40" width="110" height="50" class="box" />
<text x="210" y="60" class="lbl">PLC Input</text>
<text x="210" y="75" class="lbl">Module</text>
<path d="M130,55 L200,55" class="wire" />
<text x="140" y="50" class="lbl">Signal</text>
<path d="M75,90 L75,120 L265,120 L265,90" class="wire" />
<text x="140" y="135" class="lbl">Common (COM) to 0V/Neg</text>

<text x="330" y="20" class="lbl" font-size="14" font-weight="bold">Sinking (NPN) Input (svg_diagram)</text>

<rect x="340" y="40" width="110" height="50" class="box" />

<text x="350" y="60" class="lbl">NPN Sensor</text>

<text x="350" y="75" class="lbl">(sinks to -)</text>

<rect x="520" y="40" width="110" height="50" class="box" />

<text x="530" y="60" class="lbl">PLC Input</text>

<text x="530" y="75" class="lbl">Module</text>

<path d="M450,55 L520,55" class="wire" />

<text x="460" y="50" class="lbl">Signal</text>

<path d="M395,90 L395,150 L585,150 L585,90" class="wire" />

<text x="440" y="165" class="lbl">Common (COM) to +24V</text>

</svg>

### Discrete Output Wiring

**Behavior**

A discrete output module writes the Boolean state of an internal output image table bit to a physical field device, energizing or de-energizing that device according to the program's logic, during the output-write phase of the scan.

**Common Output Types**

| Output Type | Mechanism | Typical Characteristics |
| --- | --- | --- |
| Relay Output | Internal electromechanical relay contact | Can switch AC or DC loads; slower switching speed; has a finite mechanical/electrical life; provides galvanic isolation |
| Transistor Output (Sourcing/PNP or Sinking/NPN) | Solid-state transistor switch | DC only; fast switching speed; no moving parts; well suited for high-frequency switching applications |
| Triac Output | Solid-state AC switch | AC only; fast switching; no moving parts; commonly used for AC solenoids and small AC loads |

**Key Points**

- Relay outputs offer flexibility (switching either AC or DC loads on the same module type) at the cost of a finite mechanical switching life and slower switching speed, making them generally unsuitable for high-frequency or high-speed switching applications.
- Solid-state outputs (transistor or triac) offer much faster switching and effectively unlimited electrical life for typical duty cycles, but are restricted to a single voltage type (DC for transistor, AC for triac) and require the specific sourcing/sinking convention to be matched to the connected load, just as with discrete inputs.
- Output modules typically have defined maximum current ratings per point and, often, an aggregate maximum current rating across the entire module — exceeding either limit risks damaging the output module and must be checked against the actual connected load's current draw during design.

### Common Wiring Topologies

**Individual Point Wiring**

Each input or output device is wired directly to its own dedicated terminal on the I/O module, with a shared common terminal (or terminals) serving multiple points — the standard, most common wiring approach for straightforward discrete I/O.

**Wiring Through Terminal Blocks / Marshalling**

In larger installations, field wiring is often routed first to intermediate terminal blocks (marshalling panels), with shorter, standardized cable runs then connecting the terminal blocks to the actual I/O module terminals — simplifying field wiring termination, troubleshooting, and future module replacement without disturbing extensive field cabling.

**Key Points**

- Proper wire labeling and documentation (wire numbers, terminal designations matching the electrical drawings) at every termination point is essential for efficient troubleshooting and safe maintenance, particularly in larger installations with many similar-looking discrete points.

### Fusing and Overcurrent Protection

**Key Points**

- Discrete output circuits, particularly those switching inductive loads (solenoids, contactor coils, motor starters), commonly require external fusing or circuit protection sized appropriately for the connected load, both to protect the PLC output module from an overcurrent or short-circuit condition on the field side and to provide selective coordination with upstream protective devices.
- Inductive loads switched by discrete outputs (particularly relay and solid-state outputs) often require an external suppression device (a flyback diode for DC loads, an RC snubber or metal-oxide varistor for AC loads) to protect the output switching element from the voltage transient/back-EMF generated when an inductive load is de-energized; some output modules include this suppression internally, while others require it to be added externally in the field wiring. [Inference — verify against the specific output module's documentation for internal suppression provisions]

### Diagram: Typical Discrete I/O Signal Path

```mermaid
flowchart LR
    A[Field Device: Switch/Sensor] --> B[Input Module Terminal]
    B --> C[Input Image Table Bit]
    C --> D[PLC Program Logic Evaluation]
    D --> E[Output Image Table Bit]
    E --> F[Output Module Terminal]
    F --> G[Field Device: Solenoid/Contactor/Indicator]
```

### Common Errors and Pitfalls

**Key Points**

- **Sourcing/sinking mismatch**: Connecting a field device wired for one convention (sourcing or sinking) to an I/O module configured or wired for the opposite convention is one of the most common discrete I/O commissioning issues, typically presenting as an input that never registers or an output that never actually switches the load despite the program logic appearing correct.
- **Exceeding module current ratings**: Connecting a load that exceeds an output point's or module's rated current capacity risks damaging the output circuitry; always verify the connected load's actual current draw against the module's documented per-point and aggregate ratings.
- **Missing suppression on inductive loads**: Omitting appropriate transient suppression on inductive loads (solenoids, contactor coils) switched by solid-state outputs can lead to premature output failure from repeated voltage transients. [Inference — general electrical design practice]
- **Inadequate wire labeling**: Failing to consistently label and document field wiring terminations makes troubleshooting significantly more time-consuming and increases the risk of miswiring during maintenance or module replacement.
- **Voltage class mismatch**: Connecting a device of one voltage class (e.g., a 120VAC device) to a module configured or rated for a different voltage class (e.g., 24VDC) can damage both the device and the module.

**Next Steps**

- Analog I/O Signal Types and Wiring
- Normally Open and Normally Closed Logic
- I/O Module Selection and Sizing
- Grounding and Electrical Noise Mitigation
- Intrinsically Safe Wiring for Hazardous Locations
- PLC Hardware Architecture and Rack Configuration