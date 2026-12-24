## Control Valves and Valve Positioners


### Overview

A **control valve** is a final control element that varies the flow of a fluid (liquid, gas, or steam) by changing the size of an internal flow passage in response to a signal from a controller. In a PLC-based system, the PLC computes a control output (for example, from a PID loop) and sends it as an analog signal or digital command. The valve actuator converts that signal into stem motion, and the valve trim converts stem motion into a change in flow.

A **valve positioner** is a device mounted on the actuator that compares the commanded position with the measured stem or shaft position and adjusts actuator pressure (or drive) until the two agree. It improves accuracy, speed, and force compared with an actuator driven directly by a signal.

Specific ratings, characteristics, and performance figures vary by manufacturer and model, so the datasheet of the selected valve, actuator, and positioner always governs.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Process Variable, Manipulated Variable, and Final Control Element

- The **process variable (PV)** is the quantity being controlled (flow, pressure, level, temperature).
- The **manipulated variable (MV)** is the quantity the controller adjusts, such as valve position.
- A **final control element** is the device that acts on the process, such as a control valve.

#### PID Output and Analog Signals

A PLC **PID loop** produces an output commonly expressed as 0–100 %. That value is scaled to an analog output signal:

| Signal | Range | Notes |
| --- | --- | --- |
| Current loop | 4–20 mA | Most common. The "live zero" at 4 mA allows detection of a broken wire |
| Voltage | 0–10 V or 2–10 V | Used for short runs and some actuators |
| Digital | HART, FOUNDATION Fieldbus, PROFIBUS PA, IO-Link, PROFINET, EtherNet/IP | Adds diagnostics and configuration |

The linear scaling from controller output percentage to current is

$$I = 4 + 16 \cdot \frac{OUT\%}{100}$$

where $I$ is in mA. For example, 50 % output gives $I = 12$ mA.

#### Pressure and Flow Units

- Pneumatic actuators typically use air supply in the range of about 1.4 to 7 bar (20 to 100 psi), and standard actuator signals are often 0.2–1.0 bar (3–15 psi).
- Flow is measured as volumetric rate (for example, m³/h or gpm).

#### Fail-Safe Concept

A **fail position** is the valve position reached when the signal or the energy supply is lost. It is chosen to put the process in the safest state.

**Key Points**

- A PID output of 0–100 % maps to 4–20 mA for most control valves.
- The PLC commands position, and the valve and actuator (with positioner) are responsible for achieving it.
- The fail position is a safety decision made during selection.

### System Architecture

```mermaid
flowchart LR
    SP["Setpoint"] --> PID["PLC PID block"]
    PV["Process variable from transmitter"] --> PID
    PID --> AO["PLC analog output 4-20 mA"]
    AO --> POS["Valve positioner"]
    AIR["Instrument air supply"] --> POS
    POS --> ACT["Pneumatic actuator"]
    ACT --> VALVE["Control valve body and trim"]
    VALVE --> PROC["Process flow"]
    PROC --> TX["Transmitter"]
    TX --> PV
    VALVE -. "stem position feedback" .-> POS
    POS -. "position feedback 4-20 mA or HART" .-> AI["PLC analog input"]
```

The outer loop is the PLC process control (PV against setpoint). The inner loop is the positioner (commanded position against actual stem position). A well-tuned inner loop makes the valve behave more like the ideal element the outer loop assumes.

### Control Valve Components

A control valve assembly consists of a **valve body**, **trim**, **actuator**, and **accessories**.

| Component | Function |
| --- | --- |
| **Body** | Pressure-containing housing with inlet and outlet ports (cast or forged steel, stainless steel, bronze, alloys) |
| **Bonnet** | Cover that seals the stem entry and holds the packing |
| **Trim** | Internal parts that contact flow: plug (or ball, disc), seat, cage, stem |
| **Packing** | Seals around the stem to prevent external leakage (PTFE, graphite) |
| **Actuator** | Provides the force and motion that move the stem |
| **Positioner** | Closes the loop on stem position |
| **Accessories** | Handwheel, limit switches, position transmitter, solenoid valve for safety trip, air filter regulator, volume booster |

### Valve Body Types

| Type | Motion | Typical features | Typical use |
| --- | --- | --- | --- |
| **Globe (single-seat, double-seat, cage-guided)** | Linear (rising stem) | Good throttling, tight shutoff possible (single seat), wide range of trims | General-purpose control of liquids, gas, steam |
| **Ball (segmented or V-notch)** | Rotary (quarter-turn) | High capacity, wide rangeability, good for slurries and fibers | Pulp and paper, slurries, high-capacity control |
| **Butterfly** | Rotary (quarter-turn) | Low cost and weight, large sizes, lower pressure drop capability | Large water and air lines, low-pressure control |
| **Eccentric (rotary) plug** | Rotary | Good shutoff and throttling in a rotary format | General process control |
| **Diaphragm** | Linear | Excellent for corrosive and sanitary fluids, no stem packing | Chemical, pharma, food |
| **Pinch** | Linear | Flexible sleeve squeezed to throttle | Abrasive slurries, powders |

**Linear** (sliding stem) valves move the stem straight in and out. **Rotary** valves turn a shaft through typically 60 to 90 degrees. The choice interacts with the actuator type and the positioner mounting style.

### Inherent Flow Characteristics

The **inherent flow characteristic** describes how flow capacity changes with valve travel when the pressure drop across the valve is held constant.

Let $x$ be the fractional travel (0 to 1) and $q$ the flow as a fraction of maximum flow, $C_{v,max}$ the maximum flow coefficient.

| Characteristic | Relationship | Behavior |
| --- | --- | --- |
| **Linear** | $q = x$ | Equal change in flow per equal change in travel |
| **Equal percentage** | $q = R^{(x-1)}$ | Equal percentage change in flow per equal increment of travel |
| **Quick opening** | Large flow at small travel | On/off or relief service |

For equal percentage, $R$ is the **rangeability** parameter, often about 50 for standard trims. With $R = 50$:

- At $x = 0.5$: $q = 50^{(0.5-1)} = 50^{-0.5} \approx 0.141$
- At $x = 1.0$: $q = 1$

The incremental gain (slope) of an equal percentage valve increases as the valve opens, which can compensate for a process whose gain drops as the valve opens.

#### Installed Flow Characteristic

In a real piping system, the pressure drop across the valve changes with flow, so the **installed characteristic** differs from the inherent one. As the valve opens, the line friction consumes a larger share of the available pressure, and the valve pressure drop falls.

A common selection rule: when the valve takes a **large fraction** of the system pressure drop (a high ratio, often cited in vendor guidance as around 25 to 40 % or more at design flow), a linear characteristic tends to stay near linear in installed performance. When the valve takes a **small fraction** (a low ratio), an equal percentage trim usually gives a more linear installed behavior. [Unverified] These ratio thresholds vary among handbooks and manufacturers and are rules of thumb, not exact limits.

```plaintext
Inherent characteristic (constant pressure drop)      Installed (pressure drop shared with piping)

 flow                                                  flow
|           ...  quick opening                        |            linear shifts toward quick opening
|        ../  ____ linear                              |         .../
|      ./ ../                                          |      ../
|    ./../   .....  equal percentage                   |   ../  equal percentage moves toward linear
|__./.../.............                                |../__________
          travel                                                 travel
```

**Rangeability** (turndown) is the ratio of maximum to minimum controllable flow:

$$\text{Rangeability} = \frac{Q_{max}}{Q_{min}}$$

Typical figures are much higher for rotary V-notch ball valves and equal percentage trims than for simple quick-opening designs, but real values depend on the product.

### Flow Coefficient and Sizing

#### Cv and Kv

- **Cv:** gallons per minute (US) of water at 60 °F that pass through the valve with a 1 psi pressure drop.
- **Kv:** cubic meters per hour of water that pass with a 1 bar pressure drop.

$$K_v \approx 0.865 \cdot C_v$$

#### Liquid Sizing (Non-Choked, Turbulent)

$$Q = C_v \sqrt{\frac{\Delta P}{SG}}$$

where $Q$ is in gpm, $\Delta P$ in psi, and $SG$ is specific gravity relative to water. Solving for the required coefficient:

$$C_v = Q \sqrt{\frac{SG}{\Delta P}}$$

**Example:** A valve must pass 120 gpm of water with a 9 psi pressure drop at the design condition.

$$C_v = 120\sqrt{\frac{1}{9}} = 40$$

The selected valve should have a rated Cv at the design opening somewhat above 40, so that the design flow falls within the controllable portion of the travel (a typical target is roughly 60 to 80 % open at maximum design flow, a common rule of thumb).

#### Gas and Steam Sizing

Compressible-flow sizing needs additional factors (expansion factor, specific heat ratio, compressibility, and whether flow is choked). The standard methods are defined in IEC 60534-2-1 and ISA S75.01 (now ANSI/ISA-75.01.01). Manufacturer software normally implements these, and hand calculation should follow the standard.

#### Choked Flow, Flashing, and Cavitation

| Phenomenon | What happens | Consequences |
| --- | --- | --- |
| **Choked flow** | Flow stops increasing even as downstream pressure falls, because the flow reaches a maximum at the vena contracta | Sizing equations without choked-flow correction over-predict flow |
| **Flashing** | In liquid service, downstream pressure stays below the vapor pressure, so liquid remains partly vapor | Erosion of trim and body, noise |
| **Cavitation** | Vapor bubbles form at the vena contracta (pressure falls below vapor pressure) and then collapse as pressure recovers | Noise, vibration, and pitting damage |

Remedies include anti-cavitation trim, staged pressure drops, a harder trim material, or locating the valve where downstream pressure is higher.

#### Noise

Aerodynamic noise in high-pressure-drop gas service can be significant. Low-noise trim (multi-path or multi-stage) and downstream silencers are common solutions. Predictive standards such as IEC 60534-8-3 are used by manufacturers' sizing tools.

**Key Points**

- Size from process data using Cv or Kv, then verify the valve operates within a sensible portion of travel.
- Choose the inherent characteristic to give a roughly linear installed behavior in the actual piping.
- Check for choked flow, flashing, and cavitation before finalizing the selection.

### Actuators

| Actuator type | Principle | Features |
| --- | --- | --- |
| **Pneumatic diaphragm (spring-and-diaphragm)** | Air pressure on a diaphragm opposes a spring | Simple, reliable, inherent fail position from the spring, common for linear valves |
| **Pneumatic piston (cylinder)** | Air pressure acts on a piston | Higher force and stiffness, can be double-acting or spring-return |
| **Pneumatic rotary (scotch yoke, rack and pinion, vane)** | Converts piston or vane motion to rotation | Used with ball, butterfly, and plug rotary valves |
| **Electric (motorized)** | Motor and gearbox, with or without modulating electronics | Needs no air, precise position holding, slower, may include battery or spring fail-safe options |
| **Electro-hydraulic** | Hydraulic pump or accumulator with electric control | High thrust and stiffness, used on large valves |

#### Spring Action and Fail Position

For a spring-and-diaphragm actuator with the spring below the diaphragm:

- **Air-to-open (fail-closed, "direct" acting in some conventions):** air pressure opens the valve, and loss of air lets the spring close it.
- **Air-to-close (fail-open, "reverse" acting):** air pressure closes the valve, and loss of air lets the spring open it.

Terminology differs among vendors, so the convention should be stated explicitly in the specification rather than relying only on "direct" or "reverse."

Typical selection examples: a fuel gas supply valve to a burner is normally specified to fail closed, whereas a cooling water valve on a reactor jacket is often specified to fail open. These are illustrations of the reasoning, and the correct choice depends on a process hazard analysis.

For **double-acting** pneumatic actuators (no spring), loss of air leaves the valve in an indeterminate or last position. A fail-safe action then needs an air-storage tank, a spring-return design, or a lock-up arrangement.

#### Actuator Sizing

The actuator must supply enough force or torque to:

1. Overcome the **unbalanced fluid force** on the plug (fluid pressure acting on the plug area).
2. Overcome **friction** (packing, guide, seat load).
3. Provide **seat load** to achieve the specified shutoff class.
4. Overcome the **spring** where applicable.

For a linear actuator, the unbalanced fluid force on the plug in the closed position is approximately

$$F_{fluid} = \Delta P \cdot A_{seat}$$

where $A_{seat}$ is the seat area. The available actuator force is

$$F_{act} = P_{air} \cdot A_{diaphragm} - F_{spring}$$

with all quantities in consistent units. The manufacturer's sizing software accounts for friction, seat load, and safety margin, and should be used for the final selection.

### Valve Positioners

#### Why a Positioner Is Used

A pneumatic actuator driven directly by a controller signal has limitations:

- **Friction and hysteresis:** stem packing friction causes dead band, so the stem may not move for small signal changes.
- **Low force:** the signal pressure alone may not overcome high process forces.
- **Slow response:** a long tubing run and a large actuator volume slow the response.
- **Nonlinearity:** the actuator and spring may not give an exact signal-to-position relation.

A positioner measures the actual stem position and drives actuator pressure until the position matches the command, using the full air supply pressure to generate force.

```mermaid
flowchart LR
    CMD["Command signal 4-20 mA"] --> SUM(("Compare"))
    FB["Position feedback from stem or shaft"] --> SUM
    SUM --> ERR["Position error"]
    ERR --> CTRL["Positioner control algorithm"]
    CTRL --> PRESS["Pneumatic stage or I/P converter and relay"]
    PRESS --> ACTP["Actuator pressure"]
    ACTP --> STEM["Stem or shaft position"]
    STEM --> FB
```

#### Positioner Types

| Type | Input | Principle | Notes |
| --- | --- | --- | --- |
| **Pneumatic positioner** | 3–15 psi (0.2–1 bar) pneumatic signal | Force-balance or motion-balance with a flapper-nozzle and relay | Needs a separate I/P converter if the controller output is electrical |
| **Electro-pneumatic positioner (analog)** | 4–20 mA | Integrates the I/P conversion and positioner in one housing | Common upgrade from pneumatic |
| **Smart (digital) positioner** | 4–20 mA with HART, or fieldbus, or Ethernet-based protocols | Microprocessor-based, auto-calibration, diagnostics, tuning, characterization | Dominant type in modern installations |
| **Electric actuator with integral positioning** | 4–20 mA or fieldbus | Motor controller with position feedback in the actuator | No pneumatic positioner is needed |

An **I/P converter (current-to-pressure transducer)** converts a 4–20 mA signal into a proportional pneumatic pressure, typically 3–15 psi (0.2–1 bar). Without a positioner, it can drive a small actuator directly. With a positioner, it may be a separate stage ahead of a pneumatic positioner.

#### Single-Acting vs. Double-Acting Positioners

- **Single-acting** positioners supply air to one side of a spring-return actuator and exhaust it from the same port.
- **Double-acting** positioners supply air to one side and exhaust the other side of a double-acting actuator. They provide high stiffness in both directions.

#### Feedback Mechanisms

- **Linear stem:** a feedback arm or lever follows the stem, or a non-contact magnetic sensor measures the position.
- **Rotary shaft:** a rotary coupling transfers shaft angle to the sensor.

Mounting follows standards such as **IEC 60534-6** (linear, "NAMUR" style mounting) and **VDI/VDE 3845** (rotary). Following these standards allows interchangeable positioners across actuators.

#### Smart Positioner Functions

| Function | Description |
| --- | --- |
| **Auto-calibration (auto-stroke)** | The positioner drives the valve through its full travel and records endpoints, then sets the position range automatically |
| **Characterization** | Applies a custom curve (linear, equal percentage, or user-defined) between the command and the position, to adjust installed characteristics |
| **Tuning parameters** | Gain, rate, and dead band settings for the inner loop |
| **Tight shutoff / cutoff** | Drives the valve fully closed or open when the command goes below or above set thresholds, which helps seat load |
| **Split range** | Responds to a part of the input range, enabling one controller output to drive two valves |
| **Diagnostics** | Monitors friction, travel, air supply pressure, cycle counts, and deviation, and can report alarms (for example, via HART or fieldbus) |
| **Partial stroke testing (PST)** | Moves an on/off safety valve slightly to confirm that it is not stuck, without disturbing the process |
| **Position feedback output** | Provides a 4–20 mA or fieldbus signal to report the actual position to the PLC |

**Split-range example:** Two valves (heating and cooling) controlled from one 4–20 mA output. Valve A uses 4–12 mA to move from 0 to 100 %, and Valve B uses 12–20 mA to move from 0 to 100 %. This is set in the positioner and avoids needing separate PLC outputs.

#### Positioner Tuning Concepts

The positioner is itself a feedback controller, typically proportional with some derivative or rate action. Higher gain gives faster response and less dead band, but too high a gain causes oscillation (hunting). Auto-tune routines select reasonable values, which may then be adjusted for fast or slow valves. [Inference] Positioner tuning interacts with actuator volume, tubing length, and friction, so results depend on the specific installation.

**Key Points**

- A positioner compensates for friction, low force, and nonlinearity by closing a position loop on the valve stem.
- Smart positioners add auto-calibration, characterization, diagnostics, and digital communication.
- Standardized mounting (IEC 60534-6 and VDI/VDE 3845) keeps positioners interchangeable.

### Interfacing with a PLC

#### Analog Output Wiring

A PLC analog output module provides a 4–20 mA signal to the positioner. A two-wire loop-powered positioner draws its operating power from the loop itself.

```plaintext
PLC AO module (+) ----> Positioner input (+)
PLC AO module (-) <---- Positioner input (-)      (loop-powered, 4-20 mA)
```

Key practices:

- Check the **compliance voltage** of the output. A loop-powered positioner has a minimum terminal voltage requirement (commonly a few volts, vendor specific), and the total loop resistance (cable plus any series devices) must stay below the module's maximum load.
- Use **shielded twisted-pair cable**, with the shield grounded at one end only (typically at the control cabinet) to reduce noise pickup.
- Keep the signal wiring separate from power wiring.

Maximum loop resistance:

$$R_{max} = \frac{V_{AO,compliance} - V_{min,device}}{0.020\ \text{A}}$$

**Example:** If the analog output has 20 V compliance and the positioner needs a minimum of 9.5 V at 20 mA:

$$R_{max} = \frac{20 - 9.5}{0.020} = 525\ \Omega$$

The cable and any series devices must total less than 525 Ω.

#### Scaling in the PLC

Convert the PID output (0–100 %) into the analog module's raw units. For a module whose 4–20 mA range maps to a raw integer range $N_{min}$ to $N_{max}$ (for example 0 to 27648 for many Siemens modules, or other values for other vendors):

$$N = N_{min} + \frac{OUT\%}{100}\,(N_{max} - N_{min})$$

Always consult the specific module's manual, since raw ranges and handling of 4–20 mA differ by manufacturer.

#### Position Feedback

Feeding the valve's actual position back to the PLC allows:

- **Deviation alarms:** command versus feedback differing for too long indicates a stuck valve or air failure.
- **Diagnostics and reporting** of valve travel.
- **Verification of fully closed or open status** for sequencing.

```plaintext
|--[ ABS(Cmd_Pct - Fdbk_Pct) > 5.0 ]--[ TON T2 PT=10s ]--( Valve_Deviation_Alarm )--|
```

The deviation threshold and delay must allow for normal valve travel time, so a slow valve is not falsely alarmed.

#### Bumpless Transfer and Manual Mode

When an operator switches a PID loop between manual and automatic modes, the controller should track the manual output so there is no sudden valve movement (bumpless transfer). Most PLC PID function blocks provide this feature, but its configuration should be checked.

#### Output Limits and Anti-Windup

- Clamp the PID output to the valve's useful range (for example, 0–100 %), and prevent the integral term from growing while the output is saturated (anti-windup). This avoids a long recovery delay once the valve comes off its limit.
- Consider the valve's travel speed. A very fast PLC loop can request changes faster than the actuator can follow, so rate limits or a slower loop sample time may help.

#### Digital Integration: HART and Fieldbus

- **HART** superimposes a digital signal on the 4–20 mA loop. It permits configuration and diagnostics without extra wiring, provided the PLC or an asset management system includes a HART-capable module or multiplexer.
- **FOUNDATION Fieldbus, PROFIBUS PA, PROFINET, EtherNet/IP, and IO-Link** variants support richer diagnostics and may carry both command and feedback over one cable.
- Configuration tools often use **FDT/DTM**, **EDDL**, or **FDI** device descriptions, depending on the vendor and protocol.

Fieldbus operation, device description support, and available diagnostics vary by product and by the host system.

**Key Points**

- Match loop compliance and loop resistance to the positioner's requirements.
- Scale PID output to the analog module's raw range per the module manual.
- Use feedback comparison for deviation alarms, and apply anti-windup and bumpless transfer.

### Valve Performance Characteristics

| Characteristic | Definition | Practical effect |
| --- | --- | --- |
| **Dead band** | Range of input signal change that produces no output movement | Causes limit cycling in a control loop |
| **Hysteresis** | Difference in output for the same input approached from opposite directions | Position error that depends on direction of travel |
| **Stiction (stick-slip)** | Static friction that exceeds dynamic friction, so the stem sticks then jumps | Small commands don't move the valve, then it overshoots |
| **Resolution** | Smallest input change that produces a repeatable movement | Limits fine control |
| **Linearity** | Deviation of the position-versus-signal curve from a straight line | Affects the installed characteristic |
| **Response time (stroking speed)** | Time to travel through a step change in position | Limits how fast the loop can be tuned |
| **Shutoff leakage class** | Allowable leakage when closed (ANSI/FCI 70-2 and IEC 60534-4 classes, from Class II up to Class VI) | Determines whether the valve can also serve as an isolation device |

[Inference] A valve with significant dead band or stiction in a PID loop often produces a sustained oscillation around setpoint, because the integral term winds up until the valve finally moves, overshoots, and repeats. A positioner reduces these effects but cannot eliminate mechanical problems such as a badly worn packing.

#### Shutoff Leakage

Leakage classes range from Class I (unspecified) through Class VI (bubble-tight, soft-seated). A standard metal-seated control valve is commonly Class IV, and soft-seated trims reach Class VI. A control valve that must provide positive isolation for safety often needs a separate shutoff valve, because a throttling valve is not typically designed to serve as a safety isolation device.

### Safety Considerations

- **Fail position:** choose to move the process to its safest state. This should be set using a hazard analysis and documented.
- **Loss of instrument air:** stored air volume tanks or lock-in-last-position devices can hold the valve for a limited time if the supply fails, and the fail action is then triggered.
- **Safety instrumented functions:** when a valve is part of a safety function, it must meet the required safety integrity level (SIL) according to IEC 61511 and IEC 61508. This involves a dedicated on/off safety valve (often with a solenoid trip, and with partial stroke testing) and a safety-rated logic solver. A standard modulating control valve with a positioner is not automatically a safety device.
- **Solenoid trip valves on actuators:** a solenoid valve in the air line can vent the actuator for emergency trip. It must be sized to vent the actuator volume within the required time.
- **Hazardous areas:** positioners and I/P converters in explosive atmospheres need appropriate certification (intrinsically safe, flameproof, or other protection concept) and installation according to the applicable code.
- **Stored energy and lockout:** isolate and bleed pneumatic and process pressure before maintenance, following lockout/tagout procedures.
- **Handwheel and bypass:** manual override and a bypass line allow the valve to be serviced while the process continues, subject to the plant's operating procedures.

### Installation and Maintenance

#### Installation Practices

- Install with **adequate straight pipe** upstream and downstream where the valve's flow performance or noise specifications require it.
- Observe the **flow direction arrow** on the body. Flow direction also affects stability and trim loading (for example, flow-to-open versus flow-to-close arrangements on globe valves).
- Provide **isolation valves and a bypass** around the control valve for maintenance, where appropriate.
- Supply **clean, dry, oil-free instrument air** at the pressure specified by the positioner and actuator. Install a filter regulator at each positioner.
- Mount the positioner with the specified bracket and linkage, and keep the feedback arm free of obstruction.
- Use appropriate tubing size and keep tubing runs short so the actuator volume fills quickly.
- Protect equipment from extreme ambient temperature, vibration, and weather as specified by its ratings.

#### Commissioning Checklist

1. Verify supply pressure, air quality, and tubing connections.
2. Check the mechanical stroke and fail position by removing and restoring the signal.
3. Perform positioner auto-calibration (or manual zero and span adjustment).
4. Step through 0, 25, 50, 75, and 100 % commands and check that the position feedback matches.
5. Verify direction of action (a higher PLC output opens or closes the valve as designed).
6. Test the fail-safe action on loss of signal and loss of air.
7. Confirm PLC scaling and any alarm thresholds.
8. Record baseline diagnostics (friction, travel time) if the positioner provides them.

#### Preventive Maintenance

| Task | Reason |
| --- | --- |
| Inspect and replace air filters | Contaminated air damages positioner relays and nozzles |
| Check for air leakage in tubing and fittings | Leaks waste air and cause position drift |
| Inspect and re-tighten stem packing | Packing leakage and friction rise over time |
| Re-calibrate positioner when travel or span has drifted | Maintains accuracy |
| Review smart-positioner diagnostics | Early warning of rising friction, supply problems, or deviation |
| Stroke-test safety and rarely moved valves | Prevents sticking from lack of movement |
| Check feedback linkage and mounting bolts | Loose linkage causes position error |

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Valve does not move | No signal, no air, positioner fault, actuator diaphragm failure, stem jammed | Measure mA at the positioner, check supply pressure, observe actuator pressure gauge, try manual override |
| Valve hunts (oscillates) | Positioner gain too high, stiction, loop tuning too aggressive, air supply fluctuations | Reduce positioner gain, check friction diagnostics, retune PID |
| Valve position does not match command | Calibration drift, loose feedback linkage, worn packing, insufficient air pressure | Re-calibrate, check linkage, check supply pressure |
| Slow response | Undersized tubing, large actuator without volume booster, low air supply | Check tubing, add booster, check supply |
| Valve moves in the wrong direction | Incorrect action setting (direct versus reverse), wrong actuator configuration, wrong PLC scaling | Verify positioner and PLC direction settings and fail position |
| Valve will not shut off tightly | Worn or damaged seat, insufficient seat load, incorrect leakage class | Inspect trim, verify actuator force and cutoff setting |
| Noise or vibration | Cavitation, flashing, high gas velocity | Review sizing, consider anti-cavitation or low-noise trim |
| PLC input shows a deviation alarm | Stuck valve, loss of air, signal wiring fault | Compare command and feedback, check air and loop |
| Loop signal reads below 4 mA | Open circuit, broken wire, or output fault | Check wiring continuity and module diagnostics |

### Worked Examples

#### Example 1: Flow Control Loop

**Requirement:** Control water flow at 80 gpm with a design pressure drop of 16 psi across the valve, using a PLC and a smart positioner.

**Step 1: Required Cv at design flow**

$$C_v = 80\sqrt{\frac{1}{16}} = 20$$

**Step 2: Selection.** Choose a globe valve with a rated Cv of around 28 to 30, so the design flow occurs at roughly 70 % of travel and still leaves capacity above it.

**Step 3: Characteristic.** Assume the valve is to take a small portion of the total system pressure drop (a flow loop with long piping). An equal percentage characteristic is a reasonable choice to keep the installed gain roughly steady.

**Step 4: Actuator.** An air-to-open (fail-closed) spring-and-diaphragm actuator, if the process should stop on air loss.

**Step 5: PLC.** A 4–20 mA output to the positioner and a 4–20 mA position feedback input. The PID block uses the flow transmitter as PV, with output limits of 0 to 100 % and anti-windup.

**Output:** A properly sized control valve with a positioner closes the inner loop on position, so the PID outer loop sees a more predictable valve.

#### Example 2: Split-Range Temperature Control

**Requirement:** A tank temperature loop controlled by one PID output that drives a steam heating valve and a cooling water valve.

- Steam valve: fail-closed, positioner configured to move 0 to 100 % as the signal rises from 12 to 20 mA.
- Cooling water valve: fail-open, positioner configured to move 100 to 0 % as the signal rises from 4 to 12 mA (reverse acting).
- At a 12 mA signal (50 % output), both valves are shut, creating a neutral dead zone.

**Output:** A single analog output provides heating at high output and cooling at low output, set up entirely within the positioners.

#### Example 3: Scaling PID Output to the Analog Module

**Requirement:** A PLC analog output module represents 4–20 mA as raw values 0 to 27648. The PID output is 62.5 %.

$$N = 0 + \frac{62.5}{100}\times 27648 = 17280$$

The corresponding current is

$$I = 4 + 16 \times 0.625 = 14\ \text{mA}$$

**Output:** Writing 17280 to the module produces 14 mA, so the positioner commands 62.5 % travel.

#### Example 4: Diagnosing a Hunting Valve

**Observation:** A temperature loop oscillates with a period of about 40 seconds. The valve position feedback shows stepwise jumps rather than smooth movement.

**Reasoning:** Stepwise movement is a typical sign of **stiction**. The positioner's friction diagnostic reports a high value.

**Actions:**

1. Check packing tightness and condition, and correct over-tightened packing.
2. Run a positioner friction or step test to confirm the dead band.
3. Adjust positioner gain as appropriate for the installation.
4. If needed, reduce PID integral action so the loop does not wind up while the valve is stuck.

**Output:** Reduced friction and a better-tuned positioner remove the oscillation. A PID retune alone would not fix the mechanical cause.

### Checkpoint

Try these before moving on. Answers follow.

1. What does a valve positioner do that a bare actuator driven by a signal cannot?
2. A valve must fail closed on loss of air. Which spring action is that?
3. What is the PID output percentage if the signal is 8 mA?
4. Why can an equal percentage valve keep the installed gain steadier when the valve takes only a small share of system pressure drop?
5. What does a deviation alarm between command and feedback usually indicate?

**Answers**

1. It measures actual stem position and adjusts actuator pressure until position matches the command, overcoming friction, dead band, and low force.
2. Air-to-open (spring closes the valve when air is lost).
3. $OUT\% = \frac{8 - 4}{16}\times 100 = 25\ \%$.
4. As the valve opens, the pressure drop across it falls, which reduces the effective gain. The increasing gain of an equal percentage trim offsets this and tends to flatten the installed gain.
5. A stuck or slow valve, loss of air, a calibration or linkage fault, or a wiring or signal problem.

### Practical Selection Checklist

- **Process:** fluid, pressure, temperature, flow range, pressure drop, and viscosity or solids content.
- **Valve:** body type, size (Cv or Kv with margin), inherent characteristic, trim material, and shutoff class.
- **Hazards:** check for cavitation, flashing, noise, and erosion.
- **Actuator:** type, spring action and fail position, force or torque margin, and speed.
- **Positioner:** single or double acting, smart or analog, communication protocol, feedback type, and mounting standard.
- **PLC interface:** signal type, loop compliance, scaling, feedback input, and diagnostics integration.
- **Environment:** ambient temperature, hazardous area certification, IP rating, and vibration.
- **Safety:** fail-safe design, safety integrity requirements, and need for separate shutoff valves.
- **Lifecycle:** spare parts, diagnostics, calibration procedures, and maintenance access.

**Conclusion**

A control valve and its positioner form the inner loop that carries out the PLC's control decisions on the process. Reliable control comes from sizing the valve for the real operating range, choosing a characteristic that keeps the installed gain steady, selecting an actuator and fail position that suit the process hazards, and using a positioner that overcomes friction and nonlinearity. Correct signal scaling, feedback monitoring, anti-windup, and regular diagnostics keep the PLC loop stable and let problems be found before they affect production.

**Related Topics**

- PID control and loop tuning
- Analog output modules and 4–20 mA signal conditioning
- HART communication and device configuration
- I/P converters and pneumatic instrumentation
- Split-range and cascade control strategies
- Safety instrumented systems and partial stroke testing
- Pneumatic and electric actuator sizing
- Cavitation, flashing, and noise mitigation in valve trim
- Valve diagnostics and predictive maintenance
- Solenoid valves and on/off valve control