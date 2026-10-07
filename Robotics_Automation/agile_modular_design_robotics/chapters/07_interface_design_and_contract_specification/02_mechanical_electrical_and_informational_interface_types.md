## Mechanical, Electrical, and Informational Interface Types

### Overview

Every module boundary in a robotic system must be crossed by three distinct classes of interface simultaneously: a mechanical interface that transmits physical force and constrains geometric position, an electrical interface that delivers power and carries raw signals, and an informational interface that structures the meaning of data exchanged between modules. Clean interface design, as discussed under principles of clean interface design, must be applied independently to each of these three types, since they involve different physical domains, failure modes, and design constraints.

### Mechanical Interfaces

#### Function

A mechanical interface transmits force, torque, and motion between modules while constraining their relative position and orientation. It is the physical connection that allows a module to be structurally integrated into the system.

#### Key Design Elements

- **Mounting geometry**: bolt patterns, alignment pins, or keyed features that establish a repeatable, precise physical connection (bolt circle diameter, hole spacing, alignment tolerances)
- **Load path**: the mechanical interface must be sized to carry the maximum expected force/torque/moment loads across the joint without excessive deflection or failure, including dynamic and shock loads beyond steady-state operating loads
- **Alignment and tolerance stack-up**: repeated mechanical interfaces in a kinematic chain accumulate positional tolerance; interface design must specify tolerances tight enough that accumulated error across multiple modules remains within the system's required precision
- **Connector durability**: for interfaces intended for repeated connect/disconnect cycles (component-swapping applications, see component-sharing versus component-swapping modularity), the mechanical interface must be rated for the expected number of mating cycles without wear-induced play or misalignment

#### Common Robotic Examples

- Standardized bolt-circle joint-to-link interfaces in modular arm systems
- Quick-disconnect tool-changer interfaces for field-swappable end-effectors
- Keyed shaft couplings that transmit rotary motion while preventing slip

### Electrical Interfaces

#### Function

An electrical interface delivers power and carries raw electrical signals between modules, prior to any informational structuring of that signal's meaning.

#### Key Design Elements

- **Power delivery**: voltage level, current capacity, and connector current rating must be specified and matched across all modules on a shared power interface; under-rated connectors are a common source of thermal failure at high current draw
- **Signal integrity**: for analog signals, the electrical interface must account for noise susceptibility, impedance matching, and cable length limits (see signal conditioning and interfacing considerations); for digital signals, differential pairs (as in RS-485 or CAN bus) improve noise immunity over longer cable runs
- **Connector pinout standardization**: a consistent, unambiguous pin assignment convention across all modules of a given type prevents miswiring, which is a common integration failure mode in systems with many similar-looking connectors
- **Grounding scheme**: a defined grounding strategy (single-point ground, isolated grounds, or shared ground plane) prevents ground loops and associated noise injection, particularly important when mixing high-current actuator power with low-level sensor signals

#### Common Robotic Examples

- Shared power/data bus connectors along a bus architecture backbone (see bus, sectional, and slot modular architectures)
- Motor phase and encoder signal connectors between an actuator module and its driver
- Isolated communication connectors (CAN, RS-485) between distributed module controllers

### Informational Interfaces

#### Function

An informational interface structures the meaning of data exchanged across the electrical (or wireless) connection — defining message format, units, semantics, and protocol behavior, independent of the underlying electrical signaling.

#### Key Design Elements

- **Message schema**: the structure of commands and telemetry (e.g., a defined byte layout or serialized message format) that both sender and receiver agree upon
- **Units and semantics**: as emphasized under principles of clean interface design, explicit units (SI preferred) and clearly defined semantics (e.g., is a reported "position" absolute or relative to a home position?) prevent misinterpretation across modules
- **Protocol behavior**: timing guarantees, message ordering requirements, acknowledgment/retry behavior, and addressing scheme (particularly relevant on a shared bus where multiple modules must be individually addressable)
- **Capability declaration format**: a standardized way for a module to report its own type, limits, and supported commands, enabling the automatic capability discovery discussed under control architecture implications for modularity

#### Common Robotic Examples

- CAN bus message definitions (DBC-style message/signal definitions) specifying which bits of a CAN frame represent which physical quantity
- A joint module's capability metadata block, queried at startup to inform a central planner's kinematic model
- Standardized robotic middleware message types (e.g., ROS message definitions) that structure sensor and command data across a distributed system

### Three-Layer Interface Stack (svg_diagram)

```mermaid
flowchart TB
    A[Informational Interface: Message Schema, Units, Semantics] --> B[Electrical Interface: Power, Signal, Connector]
    B --> C[Mechanical Interface: Mounting, Load Path, Alignment]
    C --> D[Physical Module Connection]
```

The layers are interdependent but distinct: a correctly mated mechanical interface does not guarantee correct electrical connection (miswired pins can still occur within a correctly mated connector), and a correctly wired electrical interface does not guarantee correct informational interpretation (two modules can exchange properly formed electrical signals while disagreeing on what those signals mean).

### Interface Type Comparison

| Interface Type | Physical Domain | Primary Failure Mode | Key Design Concern |
| --- | --- | --- | --- |
| Mechanical | Force, torque, motion | Structural failure, misalignment, wear | Load path sizing, tolerance stack-up |
| Electrical | Power, raw signal | Overcurrent, noise, ground loops | Connector rating, signal integrity, grounding |
| Informational | Structured data/meaning | Misinterpretation, protocol mismatch | Explicit units/semantics, capability declaration |

**Example**

```plaintext
Interface specification for a modular joint-to-link connection:

Mechanical:
  - 42 mm bolt circle, 4x M4 bolts, dowel-pin aligned
  - Rated for 25 Nm continuous, 60 Nm peak moment load

Electrical:
  - 6-pin connector: 2x power (24V, 8A max), 4x signal
    (CAN-H, CAN-L, GND, shield)
  - Connector rated for 500 mating cycles minimum

Informational:
  - CAN message ID 0x1A0: position_rad (float32),
    velocity_rad_s (float32), torque_nm (float32),
    fault_flags (uint8)
  - Capability query response includes joint_type,
    max_torque_nm, position_limits_rad
```

A module fully satisfies its interface contract only when all three layers — mechanical, electrical, and informational — are simultaneously correct and consistent with the declared specification.

#### Key Points

- Every modular interface must be independently specified across three distinct layers: mechanical (force/motion transmission), electrical (power/raw signal delivery), and informational (structured data meaning)
- Correctness at one layer does not imply correctness at another — mechanical mating, electrical wiring, and informational interpretation can each fail independently even when the other layers are correct
- Mechanical interface design centers on load path sizing, alignment tolerance, and connector durability under repeated mating cycles
- Electrical interface design centers on power/signal ratings, signal integrity, and grounding scheme
- Informational interface design centers on explicit units, semantics, and protocol behavior, directly extending the clean interface design principles of minimality, stability, and explicitness to the data layer specifically

**Next Steps**

- Connector selection and durability rating for repeated-mating robotic interfaces
- Tolerance stack-up analysis in multi-module kinematic chains
- CAN bus message schema design (DBC format and equivalents)
- Grounding and noise mitigation strategies for mixed power/signal robotic wiring
- Capability declaration formats for automatic modular system discovery