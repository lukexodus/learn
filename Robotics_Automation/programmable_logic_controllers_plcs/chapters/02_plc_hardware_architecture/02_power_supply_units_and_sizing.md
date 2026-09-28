## Power Supply Units and Sizing

### Overview

The power supply unit (PSU) provides regulated electrical power to the PLC CPU, backplane, and I/O modules. Proper power supply selection and sizing is a foundational hardware design step: an undersized or improperly specified supply can cause intermittent faults, unexpected shutdowns, or premature hardware failure, while oversizing wastes panel space and cost without functional benefit.

### Key Points

- PLC power supplies convert incoming AC or DC line voltage into the regulated low-voltage DC required by the CPU and backplane electronics (commonly 5V DC and/or 24V DC internally, depending on architecture).
- Sizing a power supply requires summing the current draw of all connected modules and field devices, then applying a safety margin.
- Redundant power supply configurations are used in high-availability applications to eliminate single points of failure.
- Separate consideration must be given to logic-side power (CPU/backplane) versus field-side power (sensors, actuators, and I/O field wiring).

### Types of PLC Power Supplies

- **Integrated/Built-in Power Supply** — common in fixed/compact PLCs (e.g., Micro800, FX series), where the power supply is embedded within the CPU housing and cannot be separated
- **Modular Power Supply** — a dedicated power supply module inserted into the backplane of modular rack-based systems (e.g., ControlLogix, S7-1500), sized independently based on the specific rack's module count and current draw
- **External DIN-Rail Power Supply** — a separate device converting facility AC power (commonly 120/240V AC) to 24V DC, used to power field devices (sensors, actuators, relays) independently from the PLC's internal backplane power

### Power Distribution Architecture

```mermaid
flowchart TD
    A[Facility AC Power Input] --> B[External 24V DC Power Supply]
    A --> C[PLC Backplane Power Supply Module]
    B --> D[Field Sensors]
    B --> E[Field Actuators/Relays/Solenoids]
    C --> F[CPU Module]
    C --> G[I/O Modules - Logic Side]
    G --> H[Field-Side Terminals]
    D --> H
    E --> H
```

This separation between **logic-side power** (backplane/CPU) and **field-side power** (sensors/actuators) is a standard design practice, allowing field wiring faults or short circuits to be isolated from the CPU's internal power rail, and enabling field power to be switched off independently for safe maintenance (e.g., via a safety-rated e-stop circuit) without de-energizing the CPU itself.

### Key Electrical Sizing Parameters

- **Input voltage range** — the AC or DC voltage range the supply accepts (e.g., 120/240V AC, or 24V DC input for DC-powered systems used in mobile or remote installations)
- **Output voltage** — the regulated DC voltage delivered (commonly 24V DC for field power; 5V DC internally for backplane logic in many architectures)
- **Output current rating** — the maximum continuous current the supply can deliver, expressed in amps (A)
- **Inrush current** — the brief surge current drawn at power-up, relevant when sizing upstream circuit breakers or fuses
- **Efficiency rating** — affects heat dissipation and enclosure thermal design

### Backplane Power Supply Sizing (Modular Systems)

For rack-based systems, the CPU and each I/O module draw a specified current from the backplane, documented in the manufacturer's module specification sheets (often listed in milliamps at 5V DC or the platform's specific backplane voltage).

**Sizing procedure:**

1. List every module planned for the rack (CPU, digital I/O, analog I/O, communication modules, specialty modules)
2. Record each module's backplane current draw from its datasheet
3. Sum the total current draw across all modules
4. Compare the total against the power supply module's rated output current
5. Apply a safety margin (commonly 20 percent, though [Inference] specific recommended margins vary by manufacturer guidance and should be confirmed against the platform's official sizing documentation)
6. Select a power supply module rated at or above the resulting margin-adjusted total

$$I_{required} = \left( \sum_{i=1}^{n} I_i \right) \times (1 + M)$$

Where $I_i$ is the backplane current draw of module $i$, $n$ is the total number of modules, and $M$ is the chosen safety margin (expressed as a decimal, e.g., 0.2 for 20 percent).

### Example: Backplane Power Budget Calculation

| Module | Backplane Current Draw (mA @ 5V) |
| --- | --- |
| CPU Module | 800 |
| 16-Point Digital Input Module | 120 |
| 16-Point Digital Output Module | 150 |
| 8-Channel Analog Input Module | 200 |
| Ethernet Communication Module | 250 |
| **Subtotal** | **1520 mA** |

Applying a 20 percent safety margin:

$$I_{required} = 1520\,\text{mA} \times 1.20 = 1824\,\text{mA} \approx 1.82\,\text{A}$$

A power supply module rated for 2A or higher backplane output would be selected in this scenario. [Inference] Actual module current draw figures vary significantly by manufacturer and model; the values in this table are illustrative only and must be replaced with figures from the actual datasheets of the modules being specified.

### Field-Side (24V DC) Power Sizing

Field power supplies must account for:

- **Sensor current draw** — proximity sensors, photoelectric sensors, and other 24V DC field devices typically draw tens of milliamps each
- **Actuator/relay coil current** — solenoid valves and relay coils often draw larger currents (hundreds of milliamps) especially during initial energization
- **Output module driving current** — if output modules source field-side power through the PLC, their current draw must also be included
- **Future expansion margin** — additional capacity reserved for anticipated future I/O additions

**Sizing procedure for field-side supply:**

1. Sum the steady-state current draw of all connected field devices
2. Add the highest single inrush current value (rather than summing all inrush currents, since simultaneous worst-case inrush across all devices is statistically less likely, though [Inference] this simplification should be validated against actual application timing and manufacturer guidance for critical systems)
3. Apply a safety margin (commonly 20 to 25 percent), and further margin for planned expansion
4. Select a supply with continuous output current rating meeting or exceeding this total

### Redundant Power Supply Configurations

In applications requiring high availability, **redundant power supplies** are configured in parallel, often using diode-OR'ing or dedicated redundancy modules to combine outputs so that failure of one supply does not interrupt power delivery.

```mermaid
flowchart LR
    A[AC Mains Feed 1] --> B[Power Supply Unit A]
    C[AC Mains Feed 2] --> D[Power Supply Unit B]
    B --> E[Redundancy Module / Diode-OR Circuit]
    D --> E
    E --> F[PLC Backplane / Field Power Bus]
```

[Inference] Redundant supply architectures are more common in high-value continuous processes (power generation, oil and gas, critical infrastructure) where unplanned downtime carries significant cost, and less common in simpler discrete manufacturing applications where the added cost and complexity may not be justified.

### Thermal and Enclosure Considerations

- Power supplies generate heat proportional to their inefficiency (power lost as heat equals input power minus output power)
- Enclosure ventilation, fans, or air conditioning may be required depending on total heat load from all installed power supplies and other panel components
- Derating may be necessary at elevated ambient temperatures; many manufacturers publish derating curves showing maximum continuous output current versus ambient temperature

### Common Sizing Mistakes

- Sizing only for currently installed I/O without reserving margin for future expansion
- Overlooking inrush current requirements for inductive loads (solenoids, contactor coils, motor starters)
- Failing to separate logic-side and field-side power budgets, leading to undersized backplane supplies when field loads are mistakenly included in that calculation
- Ignoring voltage drop over long field wiring runs, which can cause devices at the end of a run to receive insufficient voltage even when the supply itself is adequately sized at its terminals

### Conclusion

Power supply selection is a deceptively simple but critical step in PLC system design, requiring careful accounting of backplane logic power, field device power, inrush currents, and safety margins. Properly separating logic-side and field-side power budgets, applying manufacturer-recommended margins, and planning for future expansion helps ensure long-term system reliability and avoids intermittent faults traceable to marginal power capacity.

**Related Topics**

- I/O Module Electrical Specifications and Wiring
- Grounding and Shielding Practices in Control Panels
- Redundancy and High-Availability PLC Architectures
- Control Panel Thermal Management and Enclosure Ratings
- Circuit Protection: Fusing and Circuit Breaker Sizing
- Voltage Drop Calculations for Field Wiring Runs