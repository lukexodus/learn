## Sourcing vs Sinking Configurations


### Overview

Sourcing and sinking are the two complementary electrical conventions describing the direction of conventional current flow at a discrete I/O terminal, relative to the field device and the PLC's I/O module. Correctly identifying and matching sourcing and sinking conventions between field devices and I/O modules is one of the most fundamental practical wiring requirements in discrete I/O systems, and a mismatch between the two is among the most common sources of "logically correct but electrically non-functional" wiring problems encountered during commissioning.

### Fundamental Definitions

**Sourcing (Current Source)**

A device or terminal is said to be **sourcing** when it supplies (pushes out) positive current to the circuit it is connected to — conventional current flows out of the sourcing device/terminal, through the connected circuit, and back to a common/return point.

**Sinking (Current Sink)**

A device or terminal is said to be **sinking** when it accepts (pulls in) current from the circuit it is connected to — conventional current flows into the sinking device/terminal from the connected circuit, with the sinking device providing the path back to the negative/ground reference.

**Key Points**

- These terms describe a *relationship* between two connected points in a circuit, not an absolute, isolated property of a single device — a device that sources current must be connected to something that sinks it, and vice versa; the two conventions must complement each other correctly for current to flow.
- The terms PNP and NPN, borrowed from the transistor types typically used inside solid-state sensors and output modules, are commonly used interchangeably with sourcing (PNP) and sinking (NPN) in industrial wiring contexts.

### Sourcing (PNP) Input Configuration

**Circuit Behavior**

- A sourcing (PNP-output) field device connects the PLC input terminal to the positive supply rail when the device is active, sourcing current into that input terminal.
- The PLC input module's common (COM) terminal is wired to the negative/ground (0V) side of the supply, completing the circuit path.
- Current flows: Positive Supply → through the active PNP sensor → into the PLC input terminal → through the input module's internal circuitry → out the COM terminal → back to the negative supply.

### Sinking (NPN) Input Configuration

**Circuit Behavior**

- A sinking (NPN-output) field device connects the PLC input terminal to the negative/ground (0V) rail when the device is active, sinking current away from that input terminal.
- The PLC input module's common (COM) terminal is wired to the positive supply rail, completing the circuit path.
- Current flows: Positive Supply → into the PLC input module's COM terminal → through the input module's internal circuitry → out the input terminal → through the active NPN sensor → back to the negative supply.

**Key Points**

- Both configurations are electrically valid and widely used; the choice is generally driven by regional convention, available field device options, and existing plant/panel standards, rather than one configuration being inherently superior to the other for typical applications.
- Historically, sourcing (PNP) conventions have been more prevalent in North America, while sinking (NPN) conventions have been more common in parts of Europe and Asia, though this is a general historical tendency rather than a strict rule, and modern sensors are frequently available in either configuration, or sometimes both simultaneously via a third wire. [Inference — general regional-convention observation, not a strict or universal rule]

### Sourcing and Sinking for Discrete Outputs

**Key Points**

- The same sourcing/sinking distinction applies symmetrically to discrete transistor outputs: a sourcing (PNP) output module supplies current to the connected load when energized, with the load's other side returning to the negative rail, while a sinking (NPN) output module allows current to flow from the positive rail through the load and into the output terminal when energized.
- As with inputs, the connected field device (in this case, typically a load such as a small DC solenoid or indicator, or an interposing relay coil) must be wired in the complementary manner matching the output module's sourcing or sinking design for the circuit to function.
- Relay and triac outputs are inherently agnostic to sourcing/sinking distinctions, since they function as simple dry contacts (relay) or AC switches (triac) rather than polarity-specific solid-state DC switches — the sourcing/sinking distinction specifically applies to DC transistor-based outputs and their DC input counterparts.

### Comparison Table

| Aspect | Sourcing (PNP) | Sinking (NPN) |
| --- | --- | --- |
| Current direction at the I/O terminal | Current flows INTO the terminal from the field device | Current flows OUT OF the terminal into the field device |
| Common terminal connection | Common (COM) wired to negative/0V | Common (COM) wired to positive supply |
| Typical historical prevalence | North America | Europe, Asia (general tendency) |
| Applies to | DC discrete inputs and DC transistor outputs | DC discrete inputs and DC transistor outputs |
| Applies to relay/triac outputs? | No — not a meaningful distinction for dry-contact or AC-switching outputs | No |

### Diagram: Sourcing vs. Sinking Current Flow Comparison

```mermaid
flowchart TB
    subgraph Sourcing_PNP [Sourcing - PNP Configuration]
        A1[Positive Supply] --> A2[PNP Sensor - Active]
        A2 --> A3[PLC Input Terminal]
        A3 --> A4[Input Module Internal Circuit]
        A4 --> A5[COM Terminal]
        A5 --> A6[Negative Supply / 0V]
    end
    subgraph Sinking_NPN [Sinking - NPN Configuration]
        B1[Positive Supply] --> B2[COM Terminal]
        B2 --> B3[Input Module Internal Circuit]
        B3 --> B4[PLC Input Terminal]
        B4 --> B5[NPN Sensor - Active]
        B5 --> B6[Negative Supply / 0V]
    end
```

### Identifying Sourcing vs. Sinking in the Field

**Key Points**

- Field devices such as proximity sensors and photoelectric sensors are typically explicitly labeled or documented (in their datasheet or on the device body) as either PNP (sourcing) or NPN (sinking) output type; this specification must be checked and matched against the corresponding PLC input module's wiring configuration before connecting.
- Some I/O modules are designed to accept either sourcing or sinking field devices, with the actual convention determined entirely by how the module's common terminal is externally wired (to positive or to negative) — such modules offer wiring flexibility but require the installer to deliberately choose and correctly wire the intended convention, rather than the module enforcing one automatically. [Inference — verify against specific module documentation for dual-convention support]
- Some modern sensors provide both PNP and NPN outputs simultaneously via separate output wires (in addition to the supply wires), allowing the same physical sensor to be wired into either type of input module without needing a different sensor part number.

### Common Errors and Pitfalls

**Key Points**

- **Wiring a sourcing device to a sinking-configured input (or vice versa)**: This is the single most common sourcing/sinking-related wiring error, typically resulting in an input that never registers as active despite the field device appearing to function correctly when tested independently (e.g., with a multimeter at the device's own terminals).
- **Assuming regional convention without verification**: Assuming a device follows the "typical" regional convention (e.g., assuming PNP because the installation is in North America) without checking the actual device specification can lead to an incorrect wiring assumption, particularly with imported equipment or components from manufacturers following a different regional default.
- **Incorrect common terminal wiring on dual-capable modules**: On I/O modules that support either sourcing or sinking configuration depending on how the common terminal is externally wired, connecting the common terminal to the wrong supply rail for the intended field devices produces a non-functional circuit even though the module itself is not inherently faulty.
- **Confusing sourcing/sinking with voltage class**: Treating the sourcing/sinking distinction as equivalent to, or a substitute for, verifying the correct voltage class (e.g., 24VDC vs. 120VAC) is a related but separate wiring consideration — both must be independently verified.

**Next Steps**

- Discrete I/O Wiring Fundamentals
- Analog I/O Signal Types and Wiring
- I/O Module Selection and Sizing
- Grounding and Electrical Noise Mitigation
- Proximity and Photoelectric Sensor Fundamentals
- Intrinsically Safe Wiring for Hazardous Locations