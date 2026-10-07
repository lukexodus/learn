## Dynamic and Regenerative Braking Methods


Braking in a variable frequency drive (VFD) or servo drive is the controlled removal of kinetic or potential energy from a motor-driven load. When a load decelerates, or when gravity or process forces drive the shaft faster than the commanded speed (an overhauling load), the motor acts as a generator and returns energy to the drive. A standard drive with a diode rectifier front end cannot send this energy back to the AC line, so it accumulates on the DC bus capacitors and raises the bus voltage. Braking methods either dissipate this energy (as heat in a resistor or in the motor), share it with other loads, or return it to the supply.

Parameter names, thresholds, and available features vary by manufacturer, model, and firmware. The concepts below are vendor-neutral; confirm exact details in the specific drive documentation.

### Why Braking Is Needed

#### Motoring versus Generating Operation

The motor's operating mode is determined by the sign of speed and torque. The four-quadrant model summarizes this:

| Quadrant | Speed | Torque | Power flow | Mode |
| --- | --- | --- | --- | --- |
| I | Forward | Forward | Drive to load | Forward motoring |
| II | Forward | Reverse | Load to drive | Forward braking (generating) |
| III | Reverse | Reverse | Drive to load | Reverse motoring |
| IV | Reverse | Forward | Load to drive | Reverse braking (generating) |

In quadrants II and IV, mechanical power flows from the load into the drive. A diode-bridge drive can only operate in quadrants I and III without additional braking hardware.

#### Typical Regenerative Situations

- **Decelerating high-inertia loads:** Fans, centrifuges, flywheels, large rotating masses
- **Overhauling loads:** Lowering hoists and cranes, downhill conveyors, unwinders holding tension
- **Rapid reversals and frequent stops:** Cyclic machinery, indexing tables, presses
- **Speed reduction with external drive:** Loads that are pushed by a process (for example, a fan windmilling in a duct)

**Key Points**

- Without a braking solution, regenerated energy raises the DC bus voltage until the drive trips on overvoltage.
- The braking method must be selected based on the amount of energy, how often it occurs, and whether the energy has value.

### Energy and Power Fundamentals

#### Kinetic Energy of a Rotating Load

$$E_k = \frac{1}{2} J \omega^2$$

Where $J$ is total inertia referred to the motor shaft (kg·m²) and $\omega$ is angular speed (rad/s), related to speed in RPM by:

$$\omega = \frac{2\pi N}{60}$$

The energy released when slowing from $\omega_1$ to $\omega_2$ is:

$$\Delta E = \frac{1}{2} J \left(\omega_1^2 - \omega_2^2\right)$$

**Example:** A load with $J = 2$ kg·m² decelerating from 1800 RPM ($\omega_1 \approx 188.5$ rad/s) to 0:

$$\Delta E = \frac{1}{2} \times 2 \times 188.5^2 \approx 35{,}530\ \text{J}$$

Part of this energy is absorbed by friction, windage, and motor/drive losses, so the amount that reaches the DC bus is smaller. Ignoring losses gives a conservative (worst-case) estimate.

#### Average Braking Power

For a deceleration over time $t_{dec}$:

$$P_{avg} = \frac{\Delta E}{t_{dec}}$$

**Example:** Dissipating 35,530 J over 4 s gives $P_{avg} \approx 8.9$ kW.

For constant deceleration of a load with constant inertia, the instantaneous braking power peaks at the start of deceleration (when speed is highest):

$$P_{peak} = J \cdot \omega_1 \cdot \alpha = T_{brake} \cdot \omega_1$$

Where $\alpha$ is angular deceleration (rad/s²) and $T_{brake}$ is braking torque (N·m).

#### Overhauling Load Power

For a vertical hoist lowering a mass $m$ at velocity $v$:

$$P_{regen} = m \cdot g \cdot v$$

**Example:** A 1000 kg load lowered at 0.5 m/s gives $P_{regen} \approx 1000 \times 9.81 \times 0.5 \approx 4.9$ kW (before mechanical and electrical losses). This power is continuous during lowering, unlike deceleration braking that occurs in short bursts.

#### DC Bus Voltage Rise

The energy stored in the DC bus capacitors is:

$$E_C = \frac{1}{2} C V^2$$

Absorbing energy $E_{regen}$ raises the bus voltage from $V_1$ to $V_2$:

$$E_{regen} = \frac{1}{2} C \left(V_2^2 - V_1^2\right)$$

Because the capacitance is small relative to the energy in most loads, regenerated energy pushes the bus voltage up rapidly, which is why drives include a fast-acting overvoltage protection or braking control.

**Key Points**

- Typical nominal DC bus voltage for a 480 V AC class drive is approximately 1.35 × 480 ≈ 648 V DC; braking chopper turn-on thresholds are commonly in the region of 700–800 V DC, and overvoltage trip thresholds are higher. [Inference] Exact values vary by drive design.
- Overhauling loads require continuous braking capability, while decelerating loads require energy and peak-power capability.

### Braking Method Overview

```mermaid
flowchart TD
    A[Regenerative Energy from Load] --> B{Braking Strategy}
    B --> C[Dissipate in Motor]
    B --> D[Dissipate in Resistor]
    B --> E[Share Across Drives]
    B --> F[Return to AC Supply]
    B --> G[Mechanical Brake]
    C --> C1[Ramp extension and overvoltage control]
    C --> C2[Flux braking]
    C --> C3[DC injection braking]
    D --> D1[Brake chopper plus braking resistor]
    E --> E1[Common DC bus]
    F --> F1[Active front end regenerative unit]
    F --> F2[Line-regenerative converter]
    G --> G1[Holding or emergency brake]
```

| Method | Energy fate | Relative cost | Typical use |
| --- | --- | --- | --- |
| Coast to stop | Absorbed by friction and load | None | Low-inertia loads, non-critical stops |
| Ramp extension (overvoltage controller) | Slower stop limits regeneration | None | Loads where longer stop time is acceptable |
| Flux braking | Extra motor losses | None | Moderate braking without hardware |
| DC injection braking | Rotor losses | None | Final stop to standstill, holding |
| Dynamic braking (chopper and resistor) | Heat in resistor | Low to moderate | Frequent or high-energy braking |
| Common DC bus | Consumed by other motoring drives | Moderate | Multi-drive lines with simultaneous motoring and braking |
| Regenerative front end | Returned to AC line | High | Continuous regeneration, energy recovery |
| Mechanical brake | Heat in brake friction surface | Low to moderate | Holding, emergency stopping |

### Coast to Stop

The drive disables its output and the motor freewheels. No electrical braking occurs, so stopping time depends on load friction and inertia. It is safe for the drive because no energy returns to the DC bus, but stopping time is unpredictable and can be long for high-inertia loads.

### Ramp Extension and Overvoltage Control

Many drives include an automatic function that monitors DC bus voltage and prolongs the deceleration ramp, or momentarily holds frequency, to keep the bus voltage below a set threshold. This is sometimes called a DC bus regulator, overvoltage controller, or deceleration extension.

- Advantages: No added hardware.
- Limitations: Stopping time is not deterministic and can become much longer than commanded; it does not help with continuously overhauling loads.

**Key Points**

- If a braking resistor is used, disable or coordinate this function with the chopper according to the manual, because the two can conflict and result in longer than expected stopping times.

### Flux Braking

The drive raises the motor flux above the normal level during deceleration, increasing stator and rotor losses so that more of the regenerated energy is dissipated in the motor as heat. The extra flux also increases current.

- Provides moderate additional braking torque without external hardware.
- Increases motor heating, so it is suited to occasional stops rather than continuous cycles.
- Availability is drive-dependent.

### DC Injection Braking

The drive applies a DC voltage or current to the stator windings, producing a stationary magnetic field. As the rotor moves through this field, currents are induced in the rotor and generate braking torque.

#### Characteristics

- Effective at low speeds and for bringing a motor to a complete stop.
- Braking torque falls as speed increases, so it is often applied only below a set frequency.
- Energy is dissipated in the rotor (heat), so long or frequent use can overheat the motor.
- Can be used to provide a limited holding torque after stopping, although it is not a substitute for a mechanical brake.

#### Typical Parameters

| Parameter | Function |
| --- | --- |
| DC brake current or voltage level | Sets braking torque (typically as a percentage of motor rated current) |
| DC brake start frequency | Speed below which DC braking begins |
| DC brake time | Duration of DC injection |
| Pre-start DC brake | DC injection before starting to stop a spinning motor |

**Key Points**

- Excessive DC brake current or time can overheat the motor because the rotor produces heat with little cooling airflow at low speed.
- DC injection braking does not return energy to the DC bus, so it does not cause bus overvoltage.

### Dynamic Braking (Brake Chopper and Resistor)

Dynamic braking dissipates regenerated energy as heat in an external resistor. A brake chopper (a switching transistor, typically an IGBT) connects the resistor across the DC bus whenever the bus voltage rises above a threshold.

```mermaid
flowchart LR
    A[AC Mains] --> B[Rectifier]
    B --> C[DC Bus Capacitors]
    C --> D[Inverter]
    D --> E[Motor]
    C --> F[Brake Chopper IGBT]
    F --> G[Braking Resistor]
    H[Bus Voltage Monitor] --> F
    E -.regenerated energy.-> D
    D -.raises bus voltage.-> C
```

#### Operating Principle

1. During motoring, the bus voltage stays near its nominal value.
2. During regeneration, energy flows from the motor through the inverter's freewheeling diodes into the DC bus, and the bus voltage rises.
3. When the voltage reaches the chopper turn-on threshold, the chopper switches on and connects the resistor across the bus. Current flows through the resistor and dissipates energy.
4. When the voltage falls below the turn-off threshold (hysteresis), the chopper turns off.
5. The chopper modulates on and off (often using hysteresis or PWM control) to hold the bus voltage near the threshold.

#### Built-In versus External Choppers

- Small and medium drives often have a built-in brake chopper (standard or optional), with terminals for connecting an external resistor.
- Larger drives may require an external braking unit (a separate chopper module) that connects to the DC bus terminals.
- Not all drives have a chopper. Confirm the drive model before designing a dynamic braking system.

#### Braking Resistor Sizing

The resistor value must be low enough to dissipate the required power at the bus voltage, and high enough to limit the chopper current to its rated maximum.

**Resistance from power:**

$$R = \frac{V_{bus}^2}{P_{peak}}$$

Where $V_{bus}$ is the DC bus voltage at which braking occurs and $P_{peak}$ is the peak braking power.

**Example:** For a 480 V class drive with a braking threshold of 750 V DC and peak braking power of 10 kW:

$$R = \frac{750^2}{10{,}000} = 56.25\ \Omega$$

**Maximum chopper current check:**

$$I_{chopper} = \frac{V_{bus}}{R}$$



$$I_{chopper} = \frac{750}{56.25} \approx 13.3\ \text{A}$$

This current must not exceed the chopper's rated peak current, and the resistance must not fall below the drive's minimum specified resistance. Using a resistor below the minimum value can destroy the chopper.

**Braking torque estimate:** Peak braking torque available from a resistor sized for power $P_{peak}$ at speed $N$:

$$T_{brake} = \frac{9550 \cdot P_{peak}}{N}$$

Where $T_{brake}$ is in N·m, $P_{peak}$ in kW, and $N$ in RPM. Losses in the motor and drive reduce actual delivered torque.

#### Resistor Power Rating and Duty Cycle

Braking is usually intermittent, so the average power is much lower than the peak power.

$$P_{avg} = \frac{E_{cycle}}{t_{cycle}}$$

Or, equivalently, using the duty cycle:

$$P_{avg} = P_{peak} \cdot \frac{t_{brake}}{t_{cycle}}$$

**Example:** A resistor absorbing 10 kW peak for 4 s in a 60 s cycle:

$$P_{avg} = 10 \times \frac{4}{60} \approx 0.67\ \text{kW}$$

The resistor must be able to withstand both the average power (continuous rating) and the pulse energy (short-term overload rating). Manufacturers publish resistor overload curves that allow higher power for short times. Wire-wound, aluminum-housed, and grid (stainless steel) resistors have different thermal time constants and mounting requirements.

**Sizing Procedure**

1. Determine the load inertia, speed range, and deceleration time.
2. Calculate the braking energy and peak power (or overhauling power for continuous cases).
3. Determine the cycle time and duty cycle.
4. Verify the motor and drive can supply the required braking torque (within current limits).
5. Select a resistance value at or above the drive's minimum, giving the required peak power at the braking threshold.
6. Select a resistor with continuous power rating covering the average power and pulse rating covering the peak energy.
7. Add thermal protection and verify the chopper's continuous and peak ratings.

**Key Points**

- Use the drive manufacturer's brake resistor selection tables when available, since they account for chopper limits and thermal ratings.
- Overhauling loads (hoists) generally require a continuously rated resistor and a chopper rated for continuous duty.

#### Braking Resistor Protection and Installation

- **Thermal protection:** A thermal overload relay, thermal switch, or thermistor on the resistor, wired to trip the drive or open the input contactor if the resistor overheats. A failed chopper (shorted transistor) can connect the resistor continuously across the bus, and the resistor can overheat and cause a fire, so thermal protection is a safety measure.
- **Drive-side resistor overload function:** Some drives calculate resistor thermal loading using entered resistance, power, and time constant parameters.
- **Mounting:** Resistors get very hot. Mount them in a location with airflow, away from combustible material and heat-sensitive components, often on top of the enclosure or in a separate ventilated cabinet.
- **Wiring:** Use appropriate cables rated for the temperature and voltage, twisted or shielded per the manufacturer's recommendation, and keep them short to limit inductance and EMI.
- **Fusing:** Follow manufacturer guidance on short-circuit protection for the brake circuit.

#### Typical Braking Parameters

| Parameter | Description |
| --- | --- |
| Brake chopper enable | Activates the brake transistor |
| Chopper turn-on voltage | DC bus threshold for braking to start |
| Braking resistor value | Ohmic value for resistor thermal protection |
| Braking resistor power/energy rating | Used for resistor overload calculation |
| Resistor thermal time constant | Used in drive I²t-type resistor model |
| Overvoltage controller | Disable or coordinate when a resistor is used |
| Decel time | Set according to braking capacity |

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Simple and robust | Wastes energy as heat |
| Relatively low cost | Requires ventilation and heat management |
| Fast braking response | Needs resistor protection to avoid fire hazards |
| Works with standard diode-front-end drives | Not suitable for very high continuous regeneration without large resistors |

### DC Bus Sharing (Common DC Bus)

Multiple drives connect their DC buses together, so regenerated energy from a braking drive is absorbed by drives that are motoring at the same time.

```mermaid
flowchart LR
    A[AC Mains] --> B[Common Rectifier or Supply Unit]
    B --> C[Shared DC Bus]
    C --> D[Inverter 1 Motoring]
    C --> E[Inverter 2 Braking]
    C --> F[Inverter 3 Motoring]
    D --> G[Motor 1]
    E --> H[Motor 2]
    F --> I[Motor 3]
    E -.regenerated energy.-> C
    C -.supplies.-> D
    C -.supplies.-> F
```

#### Characteristics

- Reduces the net energy drawn from the AC line, because one drive's regeneration reduces another's demand.
- A shared brake chopper or one regenerative unit can serve the entire group.
- Common in multi-axis machines, winders, paper machines, and press lines.
- Requires drives designed for DC bus connection, matched voltage classes, proper DC fusing, and pre-charge coordination.
- Faults on the shared bus can affect all connected drives, so protection and grounding practices must follow manufacturer guidance.

**Key Points**

- Sharing works best when regeneration and motoring events occur at overlapping times. If all drives brake simultaneously, an external chopper or regenerative unit is still required.
- Do not connect drives to a common DC bus unless the manufacturer explicitly supports it.

### Regenerative Braking (Line Regeneration)

Regenerative drives return excess energy to the AC supply rather than wasting it as heat. This requires a bidirectional front end that can conduct current from the DC bus to the line.

#### Active Front End (AFE)

An active front end replaces the diode rectifier with an IGBT bridge, controlled by PWM, typically with an input filter (LCL or L filter).

```mermaid
flowchart LR
    A[AC Mains] --> B[Line Filter LCL]
    B --> C[Active Front End IGBT Bridge]
    C --> D[DC Bus]
    D --> E[Motor-side Inverter]
    E --> F[Motor]
    F -.motoring: energy flows right.-> E
    E -.braking: energy flows left.-> D
    D -.regeneration to grid.-> C
    C -.returns energy.-> A
```

**Operation**

- In motoring, the AFE acts as a controlled rectifier, regulating DC bus voltage (often boosting it above the rectified peak) and shaping input current.
- In regeneration, it reverses power flow and returns energy synchronously to the grid, keeping bus voltage regulated.

#### Benefits

- **Energy recovery:** Regenerated energy is returned to the plant supply.
- **Low harmonic distortion:** Sinusoidal input current, commonly meeting stringent limits such as those in IEEE 519 (compliance depends on installation and system conditions).
- **Power factor control:** Near-unity displacement power factor, and some units can supply reactive power.
- **Continuous regeneration capability:** Suitable for hoists, test stands, elevators, wind turbine test benches, and downhill conveyors.
- **Reduced heat:** No large brake resistors to cool.

#### Limitations

- Higher purchase cost and complexity than a chopper and resistor.
- Depends on grid availability: On loss of AC line, regeneration cannot occur, and a fallback (such as a brake chopper) may still be required for safe stopping, depending on the application.
- Requires appropriate input filtering, grid synchronization, and protection settings (voltage and frequency windows).
- Can be affected by weak grids, unbalance, or distortion. [Inference] Grid stability requirements vary by product.
- Standards, utility interconnection requirements, and local regulations may apply to energy fed back into the network.

#### Other Regenerative Solutions

- **Regenerative converter units (line regeneration modules):** A separate unit connected to the DC bus of a standard drive (or drives), which returns energy to the line when the bus voltage exceeds a threshold. The drives retain their diode rectifiers for motoring.
- **Fully regenerative (four-quadrant) drives:** Integrated drives with AFE or bidirectional thyristor/IGBT bridges.
- **Energy storage systems:** Capacitor banks, ultracapacitors, or batteries connected to the DC bus store regenerated energy for later reuse (for example, in cranes or elevators). Suitable when grid return is not permitted or when peak demand reduction is desired.

### Comparison of Dynamic and Regenerative Braking

| Criterion | Dynamic braking (resistor) | Common DC bus | Regenerative (AFE) |
| --- | --- | --- | --- |
| Energy fate | Heat | Shared with other drives | Returned to grid |
| Initial cost | Low | Moderate | High |
| Running cost | Wasted energy | Reduced | Lowest for frequent braking |
| Heat in enclosure | High (resistor) | Reduced | Low |
| Continuous regeneration | Limited by resistor size | Limited by other loads | Suitable |
| Harmonics | Standard rectifier harmonics | Depends on supply unit | Low (with AFE) |
| Complexity | Low | Moderate to high | High |
| Reliance on grid | None (except via drive supply) | Supply unit | Grid required for regeneration |
| Best for | Occasional or short braking | Multi-drive machines | Frequent or continuous braking |

#### Economic Evaluation

The energy returned per year is approximately:

$$E_{annual} = P_{regen,avg} \cdot t_{operating} \cdot \eta_{regen}$$

Where $P_{regen,avg}$ is the average regenerated power, $t_{operating}$ is annual operating hours, and $\eta_{regen}$ is the combined efficiency of the regeneration path. Comparing the value of this energy to the incremental cost of a regenerative system gives a simple payback estimate.

**Example:** An average regenerated power of 3 kW for 4000 h/yr with 90% efficiency:

$$E_{annual} = 3 \times 4000 \times 0.9 = 10{,}800\ \text{kWh}$$

At an assumed electricity cost of $0.12 per kWh, this equals about $1,296 per year. [Inference] The real payback depends on tariffs, utility rules on energy export, and equipment prices.

### Mechanical Braking and Its Coordination with the Drive

Electrical braking through a drive is generally not sufficient for holding a load at zero speed or for safety stops when the drive or its supply fails. Mechanical brakes provide holding torque and emergency stopping.

| Brake type | Description |
| --- | --- |
| Spring-applied, electrically released brake | Fail-safe: applies on loss of power |
| Electromagnetic power-on brake | Applies when energized; less common for safety |
| Disc or drum brake | Used on hoists, cranes, and conveyors |
| Servo motor holding brake | Small spring-applied brake integrated in the motor |

#### Brake Sequencing with a Drive

```mermaid
sequenceDiagram
    participant PLC
    participant VFD
    participant Brake
    PLC->>VFD: Run command
    VFD->>VFD: Pre-magnetize motor and build holding torque
    VFD->>Brake: Release brake output ON when torque threshold reached
    Brake-->>VFD: Brake released, motor supports load
    PLC->>VFD: Stop command
    VFD->>VFD: Ramp down to brake-close speed
    VFD->>Brake: Release output OFF
    Brake-->>VFD: Brake sets
    VFD->>VFD: Hold torque during brake-close delay, then remove torque
```

#### Key Settings

- **Brake release torque/current threshold:** Ensures the motor can hold the load before the brake opens, preventing rollback.
- **Brake release delay:** Allows time for the brake to fully open.
- **Brake close frequency:** Speed at which the brake is commanded to set.
- **Brake close delay:** Time the drive maintains torque while the brake sets, preventing load drop.
- **Brake feedback input:** Some designs monitor the brake contact status to confirm release and application.

**Key Points**

- Incorrect brake sequencing can drop or slip a load. Lifting equipment is subject to specific safety standards and must be designed and validated accordingly.
- The mechanical brake is normally not used for regular speed reduction. Use it for holding and emergency stops to limit wear.

### PLC Integration

#### PLC-Coordinated Braking Control

The PLC generally does not control brake chopper switching itself, since that is done in real time by the drive. The PLC coordinates:

- Stop mode selection (ramp, coast, quick stop, DC brake)
- Deceleration time or ramp selection
- Mechanical brake command (or monitoring of the drive-controlled brake output)
- Braking resistor overtemperature monitoring
- Drive fault handling (overvoltage, brake fault)
- Sequencing between the electrical stop and safety functions

#### Structured Text Example: Stop Sequence with Braking Supervision

```iecst
VAR
    Cmd_Stop            : BOOL;
    Cmd_QuickStop       : BOOL;
    Drv_Running         : BOOL;
    Drv_Fault           : BOOL;
    Drv_OverVoltFault   : BOOL;
    Brake_Res_OverTemp  : BOOL;    // Thermal switch on braking resistor
    Actual_Speed_RPM    : REAL;
    Zero_Speed_Thresh   : REAL := 5.0;

    Ramp_Select         : BOOL;    // TRUE = fast decel ramp (needs braking capability)
    Stop_Cmd_To_Drive   : BOOL;
    Mech_Brake_Cmd      : BOOL;    // TRUE = brake applied (fail-safe logic)
    Stop_Timer          : TON;
    Stop_Timeout        : TIME := T#30s;
    Stop_Timeout_Fault  : BOOL;
END_VAR

// Select decel ramp
Ramp_Select := Cmd_QuickStop;

// Resistor overtemperature forces controlled stop and blocks restart
IF Brake_Res_OverTemp THEN
    Stop_Cmd_To_Drive := TRUE;
END_IF;

IF Cmd_Stop OR Cmd_QuickStop THEN
    Stop_Cmd_To_Drive := TRUE;
END_IF;

// Apply mechanical brake only at or near zero speed (or on fault as a last resort)
Mech_Brake_Cmd := (Actual_Speed_RPM < Zero_Speed_Thresh AND Stop_Cmd_To_Drive)
                  OR NOT Drv_Running;

// Supervise stop time to detect insufficient braking
Stop_Timer(IN := Stop_Cmd_To_Drive AND Drv_Running, PT := Stop_Timeout);
Stop_Timeout_Fault := Stop_Timer.Q;
```

**Output:** The PLC requests a stop, selects the decel ramp, applies the fail-safe mechanical brake near zero speed, and raises an alarm if the drive has not stopped within the timeout, which can indicate braking limitation (for example, ramp extension due to bus voltage control or a saturated resistor).

#### Signals to Monitor

- DC bus voltage
- Brake chopper duty cycle or braking power (if available from the drive)
- Braking resistor temperature or thermal loading
- Drive overvoltage fault history
- Stop time versus commanded decel time
- Regenerative unit status and line voltage window

### Servo Drive Considerations

Servo drives use the same principles, with some differences:

- Many servo drives include a small internal braking resistor and chopper, with an option for a larger external resistor.
- Motion profiles with rapid deceleration generate short, high-power regenerative pulses.
- Multi-axis servo systems commonly share a DC bus with a central power supply that may include a regenerative or braking module.
- Servo motor holding brakes are typically spring-applied and released by a drive output; the brake is meant for holding, not for repeated dynamic stopping.
- Drive-side dynamic braking (shorting motor windings through resistors) is used by some servo systems as an emergency stopping method when power is lost. [Inference] Behavior varies by vendor and is often a configurable safety or fault reaction.

### Safety Considerations

- **Fire hazard from resistors:** Braking resistors can reach very high surface temperatures. Use thermal protection, correct mounting, and clearances.
- **Chopper failure:** A shorted chopper transistor can connect the resistor continuously across the bus. Resistor overtemperature protection should open the drive's supply contactor or trip the drive to limit damage.
- **Overhauling loads:** If braking capability is lost (resistor open circuit, chopper failure, or grid loss for a regenerative unit), the load may accelerate uncontrollably. A fail-safe mechanical brake is normally required for hoisting and similar applications.
- **Stored energy:** DC bus capacitors retain hazardous voltage after power removal. Wait for the discharge time stated on the drive before servicing, and verify with a meter.
- **Safe Torque Off (STO):** STO removes torque but does not provide braking. Where the load must stop under control or be held, a safe braking function or mechanical brake must be part of the safety concept.
- **Stop categories:** Emergency stop categories (per IEC 60204-1) define whether power is removed immediately or after a controlled stop. Category 1 stops rely on braking capability, so the braking system must be validated.
- Follow lockout/tagout procedures and applicable local electrical codes.

### Commissioning and Verification

| Step | Check |
| --- | --- |
| 1 | Confirm the drive has a chopper (or install an external braking unit) |
| 2 | Verify resistor value is at or above the drive's minimum resistance |
| 3 | Confirm resistor power and energy ratings against the calculated duty |
| 4 | Wire the resistor thermal protection into the drive trip or safety circuit |
| 5 | Enter braking parameters (chopper enable, resistor data) |
| 6 | Disable or coordinate ramp extension/overvoltage controller |
| 7 | Set deceleration times consistent with braking capability |
| 8 | Test stops from maximum speed at full inertia and observe DC bus voltage |
| 9 | Monitor resistor temperature during repeated cycles |
| 10 | Test mechanical brake sequencing and fault-condition behavior |
| 11 | For regenerative units, verify line voltage window, synchronization, and behavior on grid loss |
| 12 | Document parameters and test results |

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Overvoltage trip on deceleration | Decel time too short, no chopper/resistor, resistor open, chopper disabled | Lengthen ramp, add or enable braking, check resistor continuity and connections |
| Stopping takes longer than programmed | Overvoltage controller extending ramp, current limit reached | Add braking capacity, adjust ramp expectations, coordinate controller settings |
| Braking resistor overheats | Duty cycle exceeds rating, resistor undersized, chopper stuck on | Recalculate duty, increase rating, inspect chopper, verify thermal protection |
| Brake chopper fault | Resistance below minimum, short circuit in resistor wiring, chopper failure | Measure resistance, check wiring for shorts, replace failed components |
| Overvoltage during hoist lowering | Continuous regeneration exceeds resistor or chopper continuous rating | Use a continuous-duty resistor and chopper or a regenerative unit |
| Motor overheats during frequent stops | Heavy DC injection or flux braking use | Reduce DC brake current/time, use a braking resistor, allow cooling |
| Load rolls back at start of lift | Brake released before holding torque built | Adjust brake release torque threshold and delay |
| Regenerative unit trips on line fault | Grid voltage or frequency outside window, phase loss | Verify supply, adjust monitoring limits within manufacturer allowances |
| Input breaker trips or harmonic issues after adding units | Filter or supply undersized for shared DC bus | Recheck supply unit sizing and protection settings |

### Best Practices

1. **Quantify the energy first.** Calculate inertia, speed, deceleration time, and duty cycle before choosing hardware.
2. **Treat overhauling loads separately.** They need continuous braking capability, not just short-pulse capacity.
3. **Follow the drive manufacturer's tables** for minimum resistance, chopper ratings, and approved resistors.
4. **Protect the resistor.** Always include thermal supervision that can disconnect supply on overheating.
5. **Avoid conflicting functions.** Coordinate overvoltage controllers, flux braking, and chopper thresholds.
6. **Use mechanical brakes for holding and emergency stops,** not for routine stopping.
7. **Consider regeneration where braking is frequent and continuous,** evaluating energy value, grid rules, and fallback behavior.
8. **Test worst-case stops** at maximum speed, maximum inertia, and maximum ambient temperature.
9. **Monitor and log** DC bus voltage, resistor temperature, and stop times to catch degradation early.
10. **Document parameters and calculations** for maintenance and replacement.

### Conclusion

Dynamic and regenerative braking methods manage the energy that flows back into a drive when a motor decelerates or is overhauled by its load. Passive approaches such as coasting, ramp extension, flux braking, and DC injection require no extra hardware but have limited capability. Dynamic braking with a chopper and resistor dissipates energy as heat and suits intermittent, moderate-energy duty. Common DC bus sharing reuses energy among drives operating simultaneously. Regenerative front ends return energy to the grid and suit frequent or continuous regeneration. Correct selection depends on energy quantity, duty cycle, overhauling behavior, cost, and safety requirements, and mechanical brakes remain essential for holding and emergency stopping. Because thresholds, parameters, and ratings vary by manufacturer and firmware, the drive documentation is the authoritative source for design values.

**Related Topics**

- VFD operating principles and DC bus behavior
- VFD parameter configuration and commissioning
- Braking resistor selection and thermal modeling
- Active front end and harmonic mitigation
- Servo drive braking, holding brakes, and safe stop functions
- Safe Torque Off and safe braking functions (SBC, SS1, SS2)
- Hoist and crane drive applications
- PLC-to-VFD communication and control
- Motion profile design and deceleration planning
- Energy efficiency analysis and regeneration economics
- Drive fault diagnostics and preventive maintenance