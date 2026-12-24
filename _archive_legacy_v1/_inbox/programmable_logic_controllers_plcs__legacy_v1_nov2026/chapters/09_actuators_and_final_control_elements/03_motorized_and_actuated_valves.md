## Motorized and Actuated Valves


### Overview

A **motorized valve** is a valve whose stem or shaft is moved by an electric motor through a gear train. An **actuated valve** is the broader term: any valve fitted with a powered actuator (electric, pneumatic, hydraulic, or electro-hydraulic) instead of a handwheel or lever. In PLC systems, these valves serve two roles:

1. **On/off (isolation) service:** the valve is driven fully open or fully closed, for example to start or stop flow to a tank or line.
2. **Modulating (regulating) service:** the valve is driven to any position between 0 and 100 %, for example to control flow, pressure, or temperature from a PID loop.

This topic covers the valve and actuator types, electric actuator construction, torque and thrust sizing, control interfaces to a PLC, limit and torque protection, fail-safe options, wiring, commissioning, and troubleshooting. Specific ratings, speeds, and features vary by manufacturer and model, so the datasheet of the selected valve and actuator always governs.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Linear vs. Rotary Valve Motion

- **Linear (multi-turn or rising-stem) valves**, such as gate and globe valves, close by moving a stem in a straight line. The actuator typically turns a stem nut, so the motion needs many turns (multi-turn).
- **Rotary (quarter-turn) valves**, such as ball, butterfly, and plug valves, move between open and closed with about 90 degrees of rotation.

#### Torque and Thrust

- **Torque** is rotational force, measured in N·m (or lbf·ft). Quarter-turn valves are sized by torque.
- **Thrust** is linear force, measured in N (or lbf). Linear valves are sized by thrust, which an actuator may produce by converting torque through a stem nut.

#### Limit Switches and Torque Switches

- A **limit switch** is a contact that changes state at a set position, used to stop the motor and to report open and closed positions.
- A **torque switch** is a contact that trips when the output torque exceeds a set value, used to protect the valve and actuator.

#### Motor Starter and Reversing Control

A motor that must run in both directions needs two contactors (forward and reverse) or a reversing drive, with an interlock so both can never be energized at once. A **PLC digital output** can drive these contactors or relays.

**Key Points**

- Quarter-turn valves are sized by torque. Linear valves are sized by thrust.
- Limit switches report position and stop travel. Torque switches protect against overload.
- A bidirectional motor needs interlocked forward and reverse control.

### Valve and Actuator Families

#### Actuator Types Compared

| Actuator type | Energy source | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| **Electric (motorized)** | Electrical supply (AC or DC) | No compressed air needed, precise position holding, easy remote control, good for remote sites | Slower than pneumatic, heat in continuous duty, fail-safe action needs spring return, battery, or capacitor options |
| **Pneumatic** | Compressed air | Fast, inherently simple, spring-return fail-safe is easy, suitable for hazardous areas | Needs clean air supply, less precise holding on double-acting types without a positioner |
| **Hydraulic** | Pressurized oil | Very high force, stiff, good for large valves | Needs a power unit, leak risk, more maintenance |
| **Electro-hydraulic** | Electrical supply driving a local hydraulic pump | High force and stiffness with only electrical supply, can include spring or accumulator fail-safe | More complex and costly |

#### Valve Types Commonly Motorized

| Valve type | Motion | Typical electric actuator | Typical use |
| --- | --- | --- | --- |
| **Gate** | Linear (multi-turn) | Multi-turn actuator | Isolation in water, oil, steam lines |
| **Globe** | Linear (multi-turn or linear actuator) | Multi-turn or linear thrust actuator | Throttling and shutoff |
| **Ball** | Rotary (quarter-turn) | Quarter-turn actuator | Isolation and some regulation |
| **Butterfly** | Rotary (quarter-turn) | Quarter-turn actuator | Large-diameter water and air lines |
| **Plug** | Rotary (quarter-turn) | Quarter-turn actuator | Gas and slurry service |
| **Damper (HVAC)** | Rotary | Small quarter-turn actuator | Air handling |
| **Small zone valves (2-way and 3-way)** | Rotary or linear | Small motor with spring return | Building heating and cooling |

### Electric Actuator Construction

An electric valve actuator is more than a motor: it is a motor, gearing, position and torque sensing, control electronics, and a manual override in one housing.

```mermaid
flowchart LR
    PWR["Power supply"] --> CTRL["Control electronics and contactors or drive"]
    CMD["Command from PLC: open, close, stop, or 4-20 mA"] --> CTRL
    CTRL --> MOTOR["Electric motor"]
    MOTOR --> GEAR["Gear train: worm gear or planetary"]
    GEAR --> OUT["Output drive: stem nut or quarter-turn output shaft"]
    OUT --> VALVE["Valve stem or shaft"]
    VALVE -. "position" .-> POSS["Position sensor: limit switches or potentiometer or encoder"]
    OUT -. "torque" .-> TORS["Torque sensing: switch or load cell"]
    POSS --> CTRL
    TORS --> CTRL
    HW["Handwheel with declutch"] --> GEAR
    CTRL --> FB["Status feedback to PLC: open, closed, fault, position"]
```

#### Main Components

| Component | Function |
| --- | --- |
| **Motor** | Provides rotational power. Types include AC induction (three-phase or single-phase), DC, and brushless DC |
| **Gear train** | Reduces speed and multiplies torque. A **worm gear** is common because it resists back-driving (the load cannot spin the motor) |
| **Output drive** | Couples to the valve: a **stem nut** (multi-turn) or an output shaft with a standard flange (quarter-turn) |
| **Position sensing** | Limit switches, potentiometer, encoder, or Hall sensors report travel |
| **Torque sensing** | Torque switch or electronic load measurement protects the mechanism |
| **Handwheel and declutch** | Lets an operator move the valve by hand when power is off or the motor has failed |
| **Control electronics** | Integral starter, logic, local controls, indication, and network interface (on intelligent actuators) |
| **Local control selector** | Local, off, and remote positions, so maintenance can block remote commands |
| **Heater (anti-condensation)** | Small heater that keeps the interior dry in humid or cold surroundings |

The **self-locking** feature of a worm gear means the valve holds its position without power or braking. [Inference] Self-locking depends on the gear lead angle and friction, so it should be confirmed in the manufacturer's data for the specific unit rather than assumed.

#### Mounting Standards

Interchangeable mounting reduces custom brackets:

- **ISO 5211** defines flange dimensions and drive interfaces for quarter-turn valve actuators.
- **ISO 5210** defines the flange and stem-drive connection for multi-turn actuators.

Using these standardized flanges means an actuator from one maker can often be matched to a valve from another, provided torque and stem dimensions are suitable.

### Torque and Thrust Sizing

#### Why Sizing Matters

An undersized actuator may not open or close the valve under line pressure (especially breakaway after a long period at rest). An oversized actuator can deliver more torque than the valve stem or stem connection can withstand, damaging the valve. Sizing therefore finds the required torque and then selects an actuator with sufficient but not excessive output.

#### Required Torque

For a quarter-turn valve, the manufacturer publishes torque values for conditions such as:

- **Breakaway torque:** torque to start moving the valve from rest. This is often the highest value after a long idle period.
- **Running (dynamic) torque:** torque to keep the valve moving.
- **Seating (end) torque:** torque to compress the seat and achieve tight shutoff.

The torque requirement depends on differential pressure, seat and seal material, medium (clean liquid, gas, or abrasive slurry), temperature, and time since last operation. Valve manufacturers provide torque tables or software, which should be used for the final selection.

#### Safety Factor

A safety factor is applied to the maximum valve torque:

$$T_{act} \ge T_{valve,max} \cdot SF$$

where $T_{act}$ is the actuator's rated output torque, $T_{valve,max}$ is the highest required valve torque, and $SF$ is a safety factor. [Unverified] A factor in the range of roughly 1.25 to 1.5 is often quoted in vendor guidance for typical service, with higher values for dirty, sticky, or infrequently operated valves. Follow the valve and actuator manufacturers' recommendations.

**Example:** A butterfly valve requires 180 N·m maximum torque at the worst-case differential pressure. With $SF = 1.3$:

$$T_{act} \ge 180 \times 1.3 = 234\ \text{N·m}$$

Select an actuator with a rated output torque above 234 N·m, such as the next standard size in the manufacturer's range, and confirm the result does not exceed the valve's maximum allowable stem torque.

#### Thrust for Linear Valves

For a stem-driven multi-turn actuator, the actuator produces torque, and a stem nut converts it into thrust. For a threaded stem:

$$F = \frac{2\pi \cdot T \cdot \eta}{p}$$

where $F$ is axial thrust, $T$ is input torque, $p$ is the thread pitch (lead), and $\eta$ is the efficiency of the thread. This shows why thread efficiency matters, because a large part of the torque is lost to thread friction.

[Unverified] Typical power-screw efficiencies for trapezoidal (ACME-type) threads are low, often in the range of roughly 20 to 40 %, which is also why the stem nut tends to be self-locking. Exact figures depend on thread geometry, lubrication, and materials.

The thrust required to seat a globe or gate valve is approximately the sum of the pressure force on the closing element and the seat load:

$$F_{req} \approx \Delta P \cdot A_{seat} + F_{seat\ load} + F_{packing\ friction}$$

#### Operating Time

Operating time is the time to travel from fully open to fully closed. For a multi-turn valve:

$$t = \frac{N_{turns}}{n_{out}}$$

where $N_{turns}$ is the number of stem turns for the full stroke and $n_{out}$ is the actuator output speed in turns per unit time. For a quarter-turn valve, operating time is specified directly (commonly in seconds), and may be tens of seconds for electric actuators, depending on size.

Operating time matters for process reasons:

- **Slow closure reduces water hammer** (pressure surges from sudden flow stoppage in liquid lines).
- **Fast closure** may be required for emergency shutoff.
- The PLC must allow enough time before declaring a travel fault.

#### Duty Class

Actuators are rated for a duty type:

| Duty | Meaning | Typical use |
| --- | --- | --- |
| **Short-time duty (on/off)** | Rated for a limited run time per operation (for example 10 to 15 minutes), with cooling between operations | Isolation valves operated occasionally |
| **Intermittent duty with starts per hour limit** | Allows regular movement with a rated number of starts per hour | Frequently cycled valves |
| **Modulating (continuous) duty** | Designed for many starts per hour and a high percentage of on-time | Control valves driven by PID loops |

Using an on/off-duty actuator for modulating service causes motor overheating and premature wear, so a modulating-duty actuator (often with a higher starts-per-hour rating) must be used for loop control.

**Key Points**

- Size on the highest required torque or thrust, with a safety factor, and then check the valve's maximum permissible input.
- Breakaway torque after a long idle period is often the limiting case.
- Choose a duty class that matches the control mode: on/off versus modulating.

### Control Methods and PLC Interfaces

#### On/Off Control with Discrete Signals

The most basic arrangement uses two digital outputs for open and close commands and digital inputs for the end-of-travel feedback.

| Signal | Direction | Meaning |
| --- | --- | --- |
| Open command | PLC output to actuator | Drive toward open |
| Close command | PLC output to actuator | Drive toward closed |
| Stop command (optional) | PLC output to actuator | Halt travel |
| Open limit status | Actuator to PLC input | Valve fully open |
| Closed limit status | Actuator to PLC input | Valve fully closed |
| Fault or alarm status | Actuator to PLC input | Torque trip, overload, thermal trip |
| Local/Remote status | Actuator to PLC input | Selector position |

Three common command conventions exist, and the actuator's manual states which one applies:

1. **Maintained open / maintained close:** the command stays on while the valve should move or stay in that position.
2. **Pulsed (impulse) open / close:** a short pulse starts travel, which then continues until the limit.
3. **Two-wire (single signal) with spring return:** power applied opens the valve and removal of power returns it under spring force.

#### Modulating Control with Analog Signals

For positioning, the PLC sends an analog setpoint (4–20 mA or 0–10 V). The actuator's built-in positioner compares this setpoint with the measured position and drives the motor until they match.

| Signal | Direction | Typical range |
| --- | --- | --- |
| Position setpoint | PLC analog output to actuator | 4–20 mA or 0–10 V (2–10 V on some units) |
| Position feedback | Actuator to PLC analog input | 4–20 mA or 0–10 V |

The scaling from PID output to current is

$$I = 4 + 16 \cdot \frac{OUT\%}{100}$$

with $I$ in mA. Many actuators also allow selecting the **action on signal loss** (go to open, go to closed, or stay in place) and the **direction of action** (4 mA = closed or 4 mA = open), so these settings must be checked during commissioning.

#### Three-Point (Floating) Control

Some modulating actuators have no analog input. They accept an **increase** and **decrease** (open and close) pulse, and the PLC positions the valve by timing pulses. This is called three-point or floating control, because the output has three states: increase, decrease, and hold.

The position change per pulse is approximately

$$\Delta x = \frac{t_{pulse}}{t_{stroke}} \times 100\ \%$$

where $t_{pulse}$ is the pulse duration and $t_{stroke}$ is the full-stroke travel time.

**Example:** With a 60-second stroke, a 0.6-second pulse moves the valve about 1 % of travel.

Practical issues include:

- The position is tracked by timing, so errors accumulate and need periodic re-synchronization (for example, by driving to a limit).
- Pulses must be longer than the actuator's minimum response time and a minimum dead time, or the motor will not move.
- Many PLCs provide a built-in function block for three-point stepping control (for example, converting a PID output to pulses).

#### Fieldbus and Network Control

Intelligent actuators include a communication interface so the PLC can send commands and read status and diagnostics over a single cable.

| Interface | Notes |
| --- | --- |
| **Modbus (RTU or TCP)** | Common and widely supported, register-based |
| **PROFIBUS DP and PROFINET** | Common in process and manufacturing plants |
| **EtherNet/IP** | Used in many plants with Rockwell and other controllers |
| **HART** | Digital communication over the 4–20 mA loop, useful for configuration and diagnostics |
| **FOUNDATION Fieldbus and PROFIBUS PA** | Process automation fieldbuses |
| **Wireless options** | Available on some devices for hard-to-wire locations |

Network operation provides richer information (torque, number of operations, temperature, alarms) and may support redundancy. Availability depends on the product, and configuration files (such as GSD, EDS, or device descriptions) are needed in the PLC engineering tool.

#### Choosing a Control Method

| Requirement | Suitable method |
| --- | --- |
| Simple open and close with limit feedback | Discrete open/close with limit inputs |
| Throttle based on a PID output | 4–20 mA modulating input with position feedback |
| Legacy actuator without analog input | Three-point floating control |
| Many valves, long distances, need for diagnostics | Fieldbus-enabled actuators |
| Safety function with defined failure state | Spring-return or safety-rated actuator with appropriate logic |

### Protection, Feedback, and Interlocks

#### Torque Protection

A torque switch (or electronic torque monitor) stops the motor if the output torque exceeds the set value. It guards against jamming, debris, and over-travel. The torque setting must be:

- **High enough** to unseat a stiff valve at breakaway and seat it against pressure.
- **Low enough** to prevent damage to the valve stem, seat, or gearbox.

Valves can be configured to stop on **torque** (typically for seating at the closed end, to ensure tight shutoff) or on **limit** (typically at the open end, so that the stem does not back-seat hard). Which end uses which mode depends on valve design, so the valve manufacturer's guidance determines the setting.

The torque trip should be treated as a fault by the PLC. A trip at mid-travel indicates an obstruction or mechanical problem, not normal seating, and a restart without investigation may damage the valve.

#### Position Limits and Over-Travel

Limit switches (or electronic end-position settings) stop the motor at the open and closed positions. Incorrect limit settings can cause:

- **Under-travel:** valve does not fully open (reduced flow) or does not fully close (leakage).
- **Over-travel:** motor drives against the mechanical stop, causing excess torque and wear.

#### Motor Thermal Protection

Many electric actuators have thermostats or thermistors in the motor windings. When temperature exceeds the limit, the motor stops. The PLC should read this thermal fault, and the actuator should be allowed to cool before restarting.

#### Phase Loss and Phase-Sequence Protection

Three-phase actuators rotate in the wrong direction if the phase sequence is reversed, which can drive the valve against its seat with the wrong limit logic. Many actuators include phase-detection electronics that correct for sequence automatically. If not, a phase-sequence relay provides protection. A single-phase loss can also overheat or stall the motor.

#### Interlocks in PLC Logic

PLC logic for a reversing on/off actuator should include:

- **Mutual exclusion** of open and close commands.
- **Command priority** (for example, close command from a safety trip overrides open request).
- **Local/remote permission**, so remote commands are ignored while the actuator is in local mode.
- **Travel timeout** to detect failure to reach the end position.

```plaintext
|--[ Open_Cmd ]--[ /Close_Cmd ]--[ /Open_Limit ]--[ /Fault ]--[ Remote_Mode ]---( Y_Open )--|
|--[ Close_Cmd ]--[ /Open_Cmd ]--[ /Closed_Limit ]--[ /Fault ]--[ Remote_Mode ]--( Y_Close )--|

|--[ Y_Open ]--[ /Open_Limit ]--[ TON T_Open PT=T_stroke+margin ]--|
|--[ T_Open.DN ]----------------------------------( Fault_OpenTimeout )--|
```

The timeout preset should be set slightly above the actuator's specified stroke time, to catch a stalled valve without false alarms on a slow valve.

#### Travel Time Supervision

A better diagnostic compares the **measured travel time** against a stored baseline. A rising travel time can indicate increasing friction, a failing motor, low supply voltage, or a clogging valve, which allows maintenance before failure. [Inference] The usefulness of this trending depends on consistent operating conditions, because temperature and differential pressure also affect travel time.

#### Position Indication Logic

A discrete valve with both limit switches gives four possible states:

| Open limit | Closed limit | Interpretation |
| --- | --- | --- |
| 1 | 0 | Fully open |
| 0 | 1 | Fully closed |
| 0 | 0 | In transit or at an intermediate position |
| 1 | 1 | Impossible: sensor wiring fault or limit switch failure |

The 1/1 state should be treated as an alarm. The 0/0 state is normal only during travel, so persistence beyond the expected travel time indicates a problem.

**Key Points**

- Torque and limit protection serve different purposes, and the correct mode depends on valve design.
- Treat torque trips and thermal trips as faults needing investigation, not as routine events.
- PLC logic needs interlocks, local/remote permission, and travel timeout supervision.
- The 1/1 limit state is impossible in normal operation and should alarm.

### Fail-Safe Options

Electric actuators do not have the natural spring failure mode of a spring-and-diaphragm pneumatic actuator. A fail-safe action on power loss needs an added design feature.

| Fail-safe method | How it works | Notes |
| --- | --- | --- |
| **Fail in last position (stay-put)** | Self-locking gear holds the valve when power is lost | Default for many electric actuators, which suits many isolation and control tasks |
| **Spring return** | A spring stores energy as the motor drives the valve away from its rest position and releases it when power is lost | Common on smaller quarter-turn units, because a spring is practical only up to a certain torque |
| **Battery backup** | A battery pack drives the motor to the safe position on power loss | Needs battery monitoring and replacement |
| **Supercapacitor backup** | A capacitor bank stores enough energy for one stroke | Less maintenance than batteries, with limited torque capacity |
| **Electro-hydraulic with accumulator or spring** | Stored hydraulic or mechanical energy moves the valve | Suited to large valves needing a fast safe-state action |
| **Pneumatic spring-return actuator** | Air supply holds the valve and a spring returns it on air loss | Commonly chosen when fast, reliable fail-safe action is needed |

The safe position (open, closed, or last) must come from a process hazard analysis. For example, a cooling water valve may be required to fail open and a fuel valve to fail closed, which are illustrations of the reasoning and not universal rules.

#### Emergency Shutdown (ESD) Valves

Valves in an emergency shutdown role generally need:

- Defined and fast failure action, often with spring-return or stored energy.
- Compliance with the required safety integrity level (SIL) per IEC 61511 and IEC 61508.
- Partial-stroke testing to detect a stuck valve without full closure.
- Dedicated safety-rated logic solvers. A standard PLC and standard motorized valve are not automatically a safety function.

Many plants use pneumatic or electro-hydraulic spring-return actuators for ESD valves because of their fast, predictable fail-safe response. Electric actuators with certified ESD options also exist, and suitability depends on the specified response time and integrity level.

### Electrical Wiring

#### Power and Control Segregation

Typical connections to an actuator:

| Connection | Purpose |
| --- | --- |
| Motor power (three-phase or single-phase AC, or DC) | Drive the motor |
| Control supply | Powers electronics and indicators |
| Command inputs | Open, close, stop, or analog setpoint |
| Status outputs | Limit and fault relays or analog position feedback |
| Heater supply | Anti-condensation |
| Earth (protective ground) | Safety |

Practices:

- Keep **power and signal wiring separate** inside the actuator terminal compartment and in cable trays, to limit noise coupling.
- Use **shielded twisted-pair** cable for analog and network signals, with the shield terminated according to the plant's grounding standards.
- Use **cable glands** that match the cable and the enclosure's ingress rating, and seal unused entries with rated plugs.
- Fuse or protect the motor circuit by the actuator's current rating, and consider **motor protection circuit breakers**.

#### Contactor Reversing Circuit

For a basic three-phase actuator controlled directly by the PLC, a reversing contactor pair swaps two phases to reverse the motor.

```plaintext
L1, L2, L3 ---> [Fuse / Motor protection] ---> [K_Open contactor]  ---> Motor (U, V, W)
|-> [K_Close contactor] ---> Motor (U, W, V)  (two phases swapped)

K_Open and K_Close: mechanical interlock + electrical interlock (NC auxiliary contacts in series with each coil)
```

Both contactor coils must never be energized together, since that creates a phase-to-phase short circuit through the contacts. A **mechanical interlock** between the two contactors plus **electrical interlocks** (the NC auxiliary of each contactor in the other's coil circuit) and PLC interlocks give layered protection. Many modern actuators integrate this reversing starter, so external contactors are unnecessary.

#### Wiring a Modulating Actuator

```plaintext
PLC AO (+) ----> Actuator setpoint input (+)       4-20 mA
PLC AO (-) <---- Actuator setpoint input (-)

Actuator feedback output (+) ----> PLC AI (+)      4-20 mA
Actuator feedback output (-) <---- PLC AI (-)
```

Check whether the actuator's inputs and outputs are **loop-powered or active**. A loop-powered feedback output needs a loop supply, and an active output supplies its own current. Mixing them up is a common source of "no signal" faults. Also check the output module's compliance voltage against the input burden:

$$R_{max} = \frac{V_{compliance} - V_{min,device}}{0.020\ \text{A}}$$

#### Grounding and EMC

- Bond the actuator body to protective earth.
- Use proper shield termination, typically at one end for low-frequency analog signals, unless the manufacturer states otherwise.
- Motors on variable-frequency drives produce high-frequency noise, so cable choice and separation are important.

### Environmental and Hazardous Area Considerations

| Factor | Consideration |
| --- | --- |
| **Ingress protection** | Outdoor and washdown service commonly needs IP67 or IP68, with correct gland and cover seating |
| **Ambient temperature** | Actuator electronics and lubricants have limits, so low-temperature or high-temperature versions may be required |
| **Condensation** | Anti-condensation heaters and breathers help in humid or fluctuating conditions |
| **Corrosion** | Coatings, stainless steel housings, or special paint for marine and chemical environments |
| **Vibration** | Mounting and bracket stiffness must be adequate, and gear lubricants must be suited to the conditions |
| **Hazardous areas** | Explosion-proof (flameproof) housings, or intrinsically safe devices where applicable, with the correct ATEX, IECEx, or NEC classification for the zone or division |
| **Valve temperature** | Hot media can transfer heat to the actuator, so a yoke or extension may be needed |

In hazardous areas, the actuator, cable glands, and wiring must all be certified for the classified location, and installation must follow local codes. A non-certified actuator must not be used in such zones.

### Installation and Commissioning

#### Installation

1. Verify the valve and actuator are compatible (flange standard, stem dimensions, torque and thrust rating).
2. Mount the actuator on the valve according to the manufacturer's instructions, ensuring correct alignment so the stem is not side-loaded.
3. Use the recommended mounting position. Many actuators have a preferred orientation so the motor and terminal compartment drain properly.
4. Keep cable entries facing downward or use drip loops so water does not run into the glands.
5. Allow clearance for handwheel operation and cover removal.
6. Do not use the handwheel to force a stuck valve to seat with excessive torque.

#### Commissioning Procedure

1. **Visual and mechanical check:** confirm secure mounting, correct coupling, and clear stroke path.
2. **Power-off manual operation:** move the valve by handwheel to a middle position, which also confirms the valve is free.
3. **Power and phase check:** verify supply voltage and (for three-phase) the correct direction of rotation, using the actuator's recommended method. Never run a motor against the stops to check rotation.
4. **Set end positions:** set open and closed limits (or run auto-calibration on electronic actuators).
5. **Set torque limits:** set per the valve manufacturer's data.
6. **Test local operation:** open and close from local controls and check travel time and indication.
7. **Test remote operation:** verify PLC commands, limit feedback, and status signals.
8. **Verify analog scaling (modulating):** step through 0, 25, 50, 75, and 100 % and compare commanded and feedback positions.
9. **Test fault and fail-safe behavior:** simulate loss of signal and loss of power and confirm the configured action.
10. **Record baseline data:** travel time, motor current, and torque readings, for future comparison.

### Programming Examples

#### Example 1: On/Off Isolation Valve Sequence

```plaintext
|--[ Open_Request ]--[ /Close_Request ]--[ /Open_Limit ]--[ /Actuator_Fault ]--[ Remote ]---( Y_Open )--|
|--[ Close_Request ]--[ /Open_Request ]--[ /Closed_Limit ]--[ /Actuator_Fault ]--[ Remote ]--( Y_Close )--|
|--[ Open_Limit ]--[ Closed_Limit ]-----------------------------------------------------------( Limit_Wiring_Alarm )--|
```

The final rung raises an alarm for the impossible 1/1 limit state.

#### Example 2: Modulating Valve Command and Feedback in Structured Text

```plaintext
// Scale PID output (0.0 to 100.0 %) to analog module raw counts (4-20 mA = 0 to 27648, module-dependent)
Valve_Out_Pct := LIMIT(0.0, PID_Out, 100.0);
AO_Raw        := REAL_TO_INT(Valve_Out_Pct * 276.48);

// Scale position feedback raw counts back to percent
Pos_Fdbk_Pct  := INT_TO_REAL(AI_Raw) / 276.48;

// Deviation alarm with delay
Deviation := ABS(Valve_Out_Pct - Pos_Fdbk_Pct);
Deviation_TON(IN := (Deviation > 5.0), PT := T#15s);
Deviation_Alarm := Deviation_TON.Q;

// Wire-break detection on feedback (live zero), assuming module reports below-range counts
Fdbk_Wire_Break := (AI_Raw < -1000);   // threshold depends on module and diagnostic configuration
```

The raw count range, wire-break behavior, and underrange handling depend on the specific analog module and must be taken from its manual.

#### Example 3: Three-Point Floating Control Pulse Generation

```plaintext
// Position error in %
Err := Setpoint_Pct - Est_Pos_Pct;

IF ABS(Err) > Deadband_Pct THEN
    Pulse_Time := ABS(Err) / 100.0 * Stroke_Time_s;      // seconds
    Pulse_Time := MAX(Pulse_Time, Min_Pulse_s);           // respect minimum pulse
    IF Err > 0 THEN Y_Open := TRUE; Y_Close := FALSE;
    ELSE Y_Close := TRUE; Y_Open := FALSE;
    END_IF;
    // Output held for Pulse_Time via a timer, then released
    // Est_Pos_Pct updated by pulse duration / stroke time
ELSE
    Y_Open := FALSE; Y_Close := FALSE;
END_IF;
```

This sketch illustrates the concept only. Production code needs a timer-based pulse state machine, dead-time between direction changes, and periodic resynchronization to an end limit.

### Worked Examples

#### Example 1: Actuator Torque Selection

**Requirement:** Motorize a ball valve whose published torque data gives 95 N·m at breakaway under maximum differential pressure. The valve's maximum allowable stem torque is 300 N·m.

Apply a safety factor of 1.5 (a conservative choice for a valve operated infrequently):

$$T_{act,min} = 95 \times 1.5 = 142.5\ \text{N·m}$$

Select an actuator with a rated output torque above 142.5 N·m, for example a unit rated at 150 N·m. Check the other side of the limit: the actuator's **maximum** torque (including the torque switch setting and any stall torque) must stay below the 300 N·m stem rating.

**Output:** A 150 N·m rated actuator meets the requirement, provided its maximum possible output stays below the valve's stem limit.

#### Example 2: Operating Time and Water Hammer

**Requirement:** A multi-turn gate valve needs 24 turns for a full stroke. The actuator output speed is 24 rpm.

$$t = \frac{24\ \text{turns}}{24\ \text{turns/min}} = 1\ \text{min}$$

The full stroke takes 60 seconds. For a water line prone to surge on shutoff, a 60-second closing time is typically gentler than a quick-closing valve. If a longer time is needed, select an actuator with a lower output speed. [Inference] Whether 60 seconds is sufficient to avoid damaging pressure surges depends on the line length, flow velocity, and pump characteristics, so a surge analysis is required for critical systems.

#### Example 3: Three-Point Stepping Resolution

**Requirement:** A modulating actuator with a 90-second full stroke and a minimum effective pulse of 0.2 seconds is driven by a PLC with three-point control.

$$\Delta x_{min} = \frac{0.2}{90} \times 100 \approx 0.22\ \%$$

The smallest reliable position step is about 0.22 % of travel. A deadband setting of 1 % in the PLC is therefore practical and prevents the valve from continuously hunting with tiny pulses.

**Output:** A deadband well above the minimum step, such as 1 %, gives stable positioning.

#### Example 4: Loop Resistance Check

**Requirement:** A 4–20 mA setpoint loop uses an analog output with 20 V compliance. The actuator's input needs at least 7 V at 20 mA, and 300 m of cable adds 50 Ω of resistance.

$$R_{max} = \frac{20 - 7}{0.020} = 650\ \Omega$$

The cable uses 50 Ω, leaving 600 Ω for the actuator's input and any series devices. The actuator's input burden is typically well below this, so the loop works.

**Output:** The loop meets the compliance requirement with margin.

#### Example 5: Diagnosing a Valve That Fails to Close

**Observation:** An on/off motorized valve stops 10 % short of the closed limit, and the PLC raises a torque fault.

**Reasoning:** A torque trip near the closed end can mean debris on the seat, a seat or stem problem, a torque setting that is too low for the differential pressure, or a limit position set beyond the real seat location.

**Actions:**

1. Isolate and lock out the actuator, then operate the valve by handwheel to feel for obstruction.
2. Inspect the seat and trim for debris or scale.
3. Compare the torque setting with the valve manufacturer's seating torque and the worst-case differential pressure.
4. Re-check limit and torque settings, and review motor current and travel time data for a rising trend.

**Output:** Removing debris or correcting the torque or limit settings restores full closure. Increasing the torque setting without investigating the cause can damage the valve.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Actuator does not move | No power, tripped breaker, thermal trip, local mode selected, missing command or interlock, no permissive | Check supply, thermal status, local/remote selector, PLC output and interlocks |
| Moves in the wrong direction | Phase sequence reversed (three-phase without correction), command wiring swapped, analog direction setting wrong | Verify phase order and the actuator's direction configuration |
| Stops mid-travel with torque trip | Obstruction, high friction, torque setting too low, valve stuck from long idle | Operate by handwheel, inspect valve, check torque setting and differential pressure |
| Does not reach end position | Limit set incorrectly, mechanical slip at coupling, stem wear | Reset limits, inspect coupling and stem |
| Overheats or thermal trips repeatedly | Excessive starts per hour (on/off actuator used for modulating), high ambient temperature, low supply voltage, stalled motor | Check duty class, ambient conditions, supply voltage, motor current |
| Position hunting (modulating) | Deadband set too small, noisy feedback signal, aggressive PID tuning, backlash | Increase deadband, check shielding, retune PID, check coupling |
| Position feedback incorrect | Calibration lost, potentiometer or sensor failure, scaling error | Re-calibrate, verify PLC scaling, test the sensor |
| Both limits show active | Limit wiring fault or failed switch | Inspect wiring and switch contacts |
| Signal below 4 mA | Wire break, failed output, wrong wiring | Check continuity and module diagnostics |
| Valve moves by itself or drifts | Back-driving due to non-self-locking gear, noisy command signal, uncommanded input | Verify brake or self-locking design, check signal noise |
| Intermittent network control | Communication errors, address conflicts, configuration mismatch | Check cabling, termination, addressing, and configuration files |
| Handwheel hard to turn | Valve stiction, seized stem, lack of lubrication | Inspect valve and lubricate per manufacturer guidance |

### Maintenance

| Task | Reason |
| --- | --- |
| Operate infrequently used valves periodically (exercise) | Prevents seizure and keeps seals supple |
| Check and tighten terminals and cable glands | Prevents loose connections and moisture ingress |
| Inspect and replace actuator seals and covers | Maintains ingress protection |
| Check gearbox lubricant level and condition per manufacturer schedule | Reduces wear and heat |
| Verify torque and limit settings after valve maintenance | Settings can change after repacking or reseating |
| Test fail-safe functions (power loss, backup battery) | Confirms safety actions work |
| Replace backup batteries or capacitors on schedule | These components age and lose capacity |
| Review travel time, torque, and starts count trends | Early detection of wear and friction |
| Test heaters and breathers | Prevents condensation damage |

### Safety Considerations

- **Lockout/tagout:** isolate electrical power and the process line, and release stored pressure before working on an actuated valve. Remember that handwheel operation or spring and battery stored energy can still move the valve.
- **Pinch and crush hazards:** quarter-turn and linear actuators can apply high force, and fingers or tools can be trapped by the valve linkage or handwheel.
- **Unexpected motion:** remote start commands, automatic sequences, or restoring power can move the valve while someone is working on it, so local-mode and lockout practices are important.
- **Safety functions:** a standard motorized valve is not a safety device. Safety functions require certified components and logic meeting the required SIL or performance level (IEC 61511, IEC 61508, ISO 13849-1).
- **Hazardous areas:** only certified equipment and wiring may be used.
- **Hot and pressurized media:** use caution when working near valves in steam, hot oil, or hazardous chemical service.

### Checkpoint

Try these before moving on. Answers follow.

1. Why is a worm gear commonly used in electric valve actuators?
2. What is the difference between a torque switch and a limit switch?
3. An actuator rated for on/off duty is used to modulate a valve from a PID loop. What problem is likely?
4. What does the limit state "open = 1, closed = 1" indicate?
5. A valve requires 120 N·m at breakaway. With a safety factor of 1.3, what is the minimum actuator torque?
6. Why does an electric actuator not have an inherent fail position like a spring-and-diaphragm pneumatic actuator?

**Answers**

1. It gives a high gear reduction and typically resists back-driving, so the valve holds its position without power. (Confirm self-locking in the manufacturer's data.)
2. A limit switch reports or stops travel at a position. A torque switch stops the motor when the output torque exceeds a set value, protecting the mechanism.
3. Motor overheating and premature wear from too many starts per hour, because on/off-duty actuators are not designed for continuous modulation.
4. An impossible state in normal operation, indicating a wiring fault or failed limit switch.
5. $120 \times 1.3 = 156\ \text{N·m}$.
6. A standard electric actuator has no stored energy to move the valve on power loss. It typically stays in its last position unless a spring return, battery, capacitor, or other stored-energy option is added.

### Practical Selection Checklist

- **Process and valve:** valve type, size, differential pressure, medium, temperature, and required torque or thrust (with breakaway).
- **Service:** on/off, modulating, or emergency shutdown, which sets the duty class and speed.
- **Actuator:** type, output torque or thrust with safety factor, operating time, mounting flange (ISO 5210 or ISO 5211), and maximum stem load.
- **Fail-safe:** required safe position and method (stay-put, spring return, battery, supercapacitor, hydraulic).
- **Control interface:** discrete, 4–20 mA or 0–10 V, three-point, or fieldbus, and the feedback signals needed.
- **Electrical:** supply voltage and phases, motor current, starter type, control supply, and cable and protection requirements.
- **Environment:** IP rating, temperature range, corrosion protection, vibration, and hazardous area certification.
- **Protection and diagnostics:** torque and thermal protection, position sensing, travel-time monitoring, and fault reporting.
- **Safety:** need for SIL-rated components, partial stroke testing, and lockout provisions.
- **Lifecycle:** spare parts, local service support, calibration procedures, and maintenance access.

**Conclusion**

A motorized or actuated valve combines a valve body, a powered actuator, protective sensing, and a control interface into one final control element. Reliable operation depends on sizing the actuator to the highest real torque or thrust with margin (without exceeding the valve's limits), choosing the duty class and control method to match on/off or modulating service, setting torque and limit protection to the valve manufacturer's guidance, selecting an appropriate fail-safe method, and wiring and programming the PLC with interlocks, feedback checks, and travel-time supervision. Commissioning tests and trend monitoring of travel time and torque turn the valve into a dependable and diagnosable part of the process.

**Related Topics**

- Control valves and valve positioners
- Solenoid valves and pneumatic actuators
- Motor starters, reversing contactors, and soft starters
- Variable frequency drives and motor control
- Analog output modules and 4–20 mA signal conditioning
- Fieldbus and industrial Ethernet device integration
- Safety instrumented systems and partial stroke testing
- Water hammer and surge analysis
- Hazardous area equipment and explosion protection
- Predictive maintenance and valve diagnostics