## Modular PCB Architecture and Daughterboard Design


### Overview

Modular PCB architecture applies the general component-based design principle — independently developable, testable, and replaceable units connected through well-defined interfaces — to the physical electrical hardware layer of a robotic system, rather than to software. A **daughterboard** (also called a daughtercard or mezzanine board) is a printed circuit board that connects to and extends a **motherboard** (or baseboard) via a defined physical and electrical connector interface, allowing specific functionality — a sensor interface, a motor driver, a communication module — to be developed, manufactured, tested, and replaced independently of the main board. This mirrors, at the hardware level, exactly the substitutability and encapsulation principles established for software components: a daughterboard satisfying a given connector's electrical interface contract can be swapped for a different daughterboard implementing the same contract without modifying the motherboard.

**Key Points**

- A daughterboard connects to a motherboard through a defined connector, carrying power, signal, and often communication bus lines
- Modular PCB architecture separates a stable, less-frequently-changed base (motherboard) from more frequently varied or upgraded functionality (daughterboards)
- Connector selection determines electrical, mechanical, and signal-integrity constraints on the whole modular system
- The same substitutability, interface-explicitness, and encapsulation principles from general component-based software design apply directly, now realized in physical connectors and electrical specifications rather than software interfaces

### Motherboard and Daughterboard Roles

**Motherboard (Baseboard)**

The motherboard typically hosts the components expected to remain stable across a product's variants or revisions — the main processor/microcontroller, primary power regulation, and the connector(s) that daughterboards attach to. In a modular robotics context, the motherboard often corresponds to whatever electronics are common across every module type or every unit of a given module type, analogous to the shared component stack running identically across modules in a modular robot's software architecture (see software modularity mapped to hardware modularity), now expressed as shared, common electrical hardware rather than shared software.

**Daughterboard**

A daughterboard hosts more specialized or more frequently varied functionality — a specific sensor's signal-conditioning circuitry, a particular actuator driver, a wireless communication module — designed to plug into the motherboard's connector interface. This allows a single motherboard design to support multiple product variants (different sensor packages, different actuator types) simply by swapping the attached daughterboard, without requiring a full board respin for each variant.

```mermaid
graph TD
    MB["Motherboard: processor, power, connector (svg_diagram)"] -->|defined connector interface| DB1["Daughterboard: Sensor Variant A"]
    MB -.swap.-> DB2["Daughterboard: Actuator Driver Variant"]
    MB -.swap.-> DB3["Daughterboard: Comms Module Variant"]
```

### Connector Interface as the Contract

**The Connector Defines the Interface Contract**

Exactly as a software component's interface (per general component-based design principles) specifies the operations and data a component provides and requires, a daughterboard connector's pinout specification defines the electrical contract between motherboard and daughterboard: which pins carry power (and at what voltage/current rating), which carry ground, which carry specific signal or bus lines (SPI, I2C, UART, CAN, USB, GPIO), and in what physical/mechanical arrangement. Any daughterboard conforming to this pinout specification can be physically and electrically substituted for another — the hardware-level realization of the substitutability principle.

**Common Connector Types for Daughterboard Interfaces**

- **Pin headers / socket headers**: Low-cost, widely available, suitable for lower pin-count, lower-speed signal interfaces; mechanically simple but generally less robust to vibration than a latching connector
- **Board-to-board (B2B) connectors**: Purpose-built connectors offering higher pin density, better mechanical retention, and often better signal integrity at higher pin counts, commonly used where board stacking height and connection reliability under mechanical stress both matter
- **Card-edge connectors**: The daughterboard itself has exposed gold-plated contacts along one edge that insert directly into a matching slot connector on the motherboard — common in expansion-card designs where the daughterboard needs to be easily inserted/removed
- **High-speed/differential-pair connectors**: For daughterboard interfaces carrying high-speed serial buses (USB 3.x, PCIe, high-speed camera/sensor interfaces), specialized connectors maintaining controlled impedance and minimizing crosstalk become necessary, since a generic low-speed connector's electrical characteristics can degrade high-speed signal integrity

**Signal, Power, and Ground Allocation**

A well-designed daughterboard connector interface allocates sufficient dedicated ground pins interspersed among signal pins (rather than concentrating grounds at the connector's edges only) to control return-current paths and reduce electromagnetic interference/crosstalk between signal lines — a standard high-speed and mixed-signal PCB design practice that becomes particularly important at a daughterboard connector boundary, since this is precisely the point where signal integrity is most vulnerable to discontinuity (impedance mismatches, ground-path interruption) as a signal transitions from one board to another.

```mermaid
graph LR
    subgraph Conn["Daughterboard Connector Pinout (svg_diagram)"]
    P1["Pin 1: VCC"] 
    P2["Pin 2: GND"]
    P3["Pin 3: SPI_MOSI"]
    P4["Pin 4: GND"]
    P5["Pin 5: SPI_MISO"]
    P6["Pin 6: GND"]
    P7["Pin 7: SPI_SCK"]
    P8["Pin 8: GND"]
    end
```

### Electrical and Mechanical Design Considerations

**Power Delivery Across the Connector**

The motherboard's power regulation must supply sufficient current at the correct voltage(s) to whatever daughterboard is attached, with the connector's power pins rated for the maximum current any anticipated daughterboard variant might draw — under-provisioning here silently limits which future daughterboard designs remain compatible with an existing motherboard, echoing the general reuse-barrier concern (undeclared assumptions limiting substitutability) discussed for software components, now manifesting as an electrical rather than a software constraint. Where daughterboard variants might have meaningfully different power needs, some designs include a means for the daughterboard to communicate its power requirements to the motherboard (an identification/presence-detection mechanism) rather than assuming a fixed worst-case allocation always applies.

**Mechanical Stacking and Board-to-Board Spacing**

Daughterboards commonly stack directly above (or beside) the motherboard, connected via a right-angle or vertical connector; the stacking height, mechanical support (standoffs, additional mounting points beyond the connector itself for larger or heavier daughterboards), and clearance for components on both boards must be co-designed. In a modular robot context, this stacking geometry directly interacts with the physical module's own mechanical envelope and connector-face constraints referenced generally under graph-based representations of modular robot states — a daughterboard's physical footprint is not merely an electronics concern but must fit within whatever mechanical volume the module's housing allocates to electronics.

**Signal Integrity Across the Board Boundary**

Every board-to-board connector introduces an impedance discontinuity relative to a signal trace remaining on a single continuous board; for lower-speed signals (basic GPIO, I2C, low-speed SPI) this is rarely a practical concern, but for higher-speed or longer-distance signals, connector selection, trace routing on both sides of the connector, and possibly signal termination/compensation become necessary to preserve signal integrity — a distinctly hardware-domain instantiation of the general principle that an interface boundary (here, a physical connector) is precisely where the risk of quality degradation or unexpected behavior concentrates.

**Identification and Presence Detection**

Many modular electronic systems include a mechanism for the motherboard to identify which daughterboard variant (if any) is currently attached — via a dedicated ID pin read through a resistor-divider or small identification EEPROM on the daughterboard, or a communication-bus-based query (reading a device ID register over I2C, for instance). This is the hardware-level analog of the software dependency-injection concept: rather than the motherboard's firmware hard-coding an assumption about which daughterboard is present, it can query and adapt at runtime — directly paralleling the general dependency injection and configuration management principle of resolving concrete implementation/configuration externally rather than hard-coding it.

### Application to Modular Robotics

**Module-Level Electrical Modularity**

In a modular robot composed of many physical modules (as described generally under graph-based representations of modular robot states), each module's internal electronics can itself follow a motherboard/daughterboard pattern: a common motherboard handling the module's core processing, power regulation, and physical inter-module connector interface, with daughterboards providing module-type-specific functionality (an actuator-module daughterboard carrying motor drivers, a sensor-module daughterboard carrying signal-conditioning circuitry for a specific sensor). This directly parallels — at the electrical hardware layer — the vertex-typing concept ($\phi(v)$) in the formal graph-based state representation, where different module types carry different capabilities, now realized as different daughterboards atop a common motherboard rather than purely as a software-level distinction.

**Consistency with Software-Hardware Mapping**

Because software modularity mapped to hardware modularity establishes that a module's software component stack should correspond to its physical hardware capabilities, a motherboard/daughterboard electrical architecture that exposes its attached-daughterboard identity to the onboard software (via the presence-detection mechanism described above) allows the software layer to correctly configure itself (which drivers to load, which interfaces to expose) based on the actual physical hardware present — directly extending the general dependency-injection principle across the hardware/software boundary itself.

```mermaid
graph TD
    HWID["Daughterboard ID detected (svg_diagram)"] --> FW["Module firmware/software"]
    FW -->|configures at runtime| Drv["Loads appropriate driver/component stack"]
    Drv --> Op["Module operates with correct capability set"]
```

### Worked Example: A Modular Sensor-Module Daughterboard Family

Consider a modular robot with a standardized motherboard used across all "sensor module" types, supporting three daughterboard variants:



```
Motherboard connector pinout (20-pin board-to-board connector):
  Pins 1-2:   VCC_3V3 (regulated 3.3V, up to 500mA)
  Pins 3-4:   GND
  Pins 5-6:   I2C_SDA / I2C_SCL (sensor data bus)
  Pin 7:      DAUGHTERBOARD_ID (analog input, resistor-divider identification)
  Pins 8-9:   GND
  Pins 10-13: GPIO_A through GPIO_D (general-purpose, daughterboard-specific use)
  Pins 14-15: GND
  Pins 16-20: (reserved for future use)

Daughterboard Variant A: LiDAR interface
  - Populates I2C_SDA/SCL for a rotational LiDAR sensor
  - ID resistor value signals "Variant A" to motherboard firmware
  - Uses GPIO_A for a motor-enable signal (LiDAR's internal spin motor)

Daughterboard Variant B: IMU interface
  - Populates I2C_SDA/SCL for an inertial measurement unit
  - ID resistor value signals "Variant B"
  - GPIO_A through D unused, left unpopulated

Daughterboard Variant C: Camera interface
  - Uses a higher-speed connector addition (not shown) for image data,
    beyond the base 20-pin connector's I2C bus, since camera bandwidth
    exceeds what I2C can practically support — illustrating that not
    every daughterboard variant can be accommodated by the same base
    connector without an extension, a real constraint the base connector
    design must anticipate or explicitly scope out
```

This illustrates the substitutability principle in practice (Variants A and B are freely interchangeable on the same motherboard, with firmware adapting via the ID pin), while Variant C demonstrates a genuine limitation — not every conceivable functional variant fits within a given connector's originally-specified pin/bandwidth budget, directly echoing the general software-reuse lesson that a component's declared interface must anticipate the actual range of variation it needs to support, or extension/versioning must be planned for explicitly.

### Common Pitfalls

- **Under-specifying the connector's power budget**: Designing the motherboard's power delivery and connector pin current rating around only the initially-anticipated daughterboard variants, without margin for future higher-power variants, silently constrains the system's future extensibility
- **Insufficient ground pins at the connector**: Concentrating too few ground pins relative to signal pins increases crosstalk and degrades signal integrity, particularly for any higher-speed signal lines crossing the board boundary
- **No identification mechanism**: Omitting a daughterboard-presence/identification mechanism forces firmware to either hard-code an assumption about which daughterboard is attached (fragile, error-prone if the wrong daughterboard is physically installed) or requires manual configuration at every deployment, undermining the dependency-injection-style adaptability the mechanism would otherwise provide
- **Mechanical-electrical co-design neglect**: Treating the connector's electrical pinout and the board's mechanical stacking/mounting as separate, independently-solved problems can produce a design where the electrically-correct connector choice is mechanically incompatible with the module's physical envelope, discovered only late in physical prototyping

### Related Topics

- Principles of component-based software design
- Software modularity mapped to hardware modularity
- Dependency injection and configuration management
- Graph-based representations of modular robot states
- Power distribution across modular connector interfaces
- Signal integrity and high-speed bus routing considerations
- Connector selection for modular electromechanical systems