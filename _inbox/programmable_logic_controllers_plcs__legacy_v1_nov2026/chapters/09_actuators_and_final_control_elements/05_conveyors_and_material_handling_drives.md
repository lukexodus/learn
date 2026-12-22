## Conveyors and Material Handling Drives


### Overview

A **conveyor** is a machine that moves discrete items (cartons, pallets, parts, totes) or bulk material (grain, aggregate, powders) along a defined path. A **material handling drive** is the motor, gearbox, and electronic or electromechanical controller that supplies the motion. In PLC systems, conveyors are among the most common final control elements: the PLC starts and stops them, sets their speed, sequences zones, accumulates product, tracks items, and protects the equipment from jams, overloads, and unsafe conditions.

This topic covers conveyor types, drive components, load and power calculations, motor starting and speed control methods, PLC interfaces, zone and accumulation control, product tracking, protection and interlocks, safety, installation, commissioning, and troubleshooting. Ratings, speeds, and features vary by manufacturer and model, so the datasheets of the selected conveyor, motor, gearbox, and drive always govern.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Torque, Speed, and Power

- **Torque ($T$)** is rotational force, measured in N·m.
- **Angular speed ($\omega$)** is rotation rate, in rad/s. It relates to rpm by $\omega = 2\pi n / 60$.
- **Mechanical power** is the product of torque and angular speed:

$$P = T \, \omega = \frac{2\pi \, n \, T}{60}$$

with $P$ in watts, $n$ in rpm, and $T$ in N·m.

#### Gear Ratio

A gearbox reduces speed and multiplies torque. For a reduction ratio $i$ (input speed divided by output speed), ignoring losses:

$$n_{out} = \frac{n_{in}}{i} \qquad T_{out} = T_{in} \cdot i \cdot \eta_{gear}$$

where $\eta_{gear}$ is gearbox efficiency.

#### Induction Motor Speed

The synchronous speed of an AC induction motor is

$$n_s = \frac{120 \, f}{p}$$

where $f$ is supply frequency (Hz) and $p$ is the number of poles. A 4-pole motor on 50 Hz has $n_s = 1500$ rpm, and on 60 Hz has 1800 rpm. Actual speed is slightly lower because of slip.

#### Variable Frequency Drive (VFD)

A **VFD** converts fixed-frequency AC supply into variable frequency and voltage, allowing motor speed and acceleration to be controlled. A PLC typically gives it a run command and a speed reference.

#### Friction and Normal Force

Friction force is $F = \mu N$, where $\mu$ is the coefficient of friction and $N$ is the force pressing the surfaces together. On a horizontal conveyor, $N$ equals the load weight. On an incline, it is the component perpendicular to the slope.

**Key Points**

- Power equals torque times speed. A gearbox trades speed for torque.
- Motor speed depends on frequency and pole count, so a VFD can change conveyor speed.
- Conveyor load calculations are built from friction, gravity (on inclines), and acceleration forces.

### Conveyor Types

```mermaid
flowchart TD
    A["Conveyors"] --> B["Belt"]
    A --> C["Roller"]
    A --> D["Chain and slat"]
    A --> E["Screw (auger)"]
    A --> F["Bucket and vertical"]
    A --> G["Pneumatic"]
    A --> H["Overhead and power-and-free"]
    B --> B1["Flat belt"]
    B --> B2["Troughed belt (bulk)"]
    B --> B3["Modular plastic belt"]
    C --> C1["Gravity roller"]
    C --> C2["Belt-driven live roller"]
    C --> C3["Chain-driven live roller"]
    C --> C4["Motorized roller (MDR)"]
```

| Type | How it moves material | Typical use | Control notes |
| --- | --- | --- | --- |
| **Flat belt** | Continuous belt over pulleys | Parcels, parts, assembly lines | Simple speed control, belt tracking needed |
| **Troughed belt** | Belt supported on angled idlers forming a trough | Bulk material (mining, aggregates, grain) | High power, long lengths, belt tension and protection devices |
| **Modular plastic belt** | Interlocking plastic modules driven by sprockets | Food, washdown, curves | Positive drive, no tracking issues |
| **Live roller** | Powered rollers rotate to move items | Cartons, totes, pallets | Zoned control and accumulation |
| **Motorized driven roller (MDR)** | Motor built inside the roller tube | Zoned accumulation conveyors | Low-voltage DC control cards per zone |
| **Chain and slat** | Chain pulls slats or carriers | Heavy items, pallets, automotive | High torque, chain tension and lubrication |
| **Screw (auger)** | Rotating helix in a trough or tube | Powders, grain, sludge | Never dead-head, blockage protection |
| **Bucket elevator** | Buckets on a belt or chain lift material vertically | Grain, cement, aggregates | Zero-speed and misalignment monitoring |
| **Pneumatic** | Air flow carries material through a pipe | Fine powders and pellets | Blower, valve, and filter sequencing |
| **Overhead / power-and-free** | Trolleys on a track, driven by chain | Paint lines, assembly | Complex zone and switch control |

### Drive Components

A conveyor drive train typically consists of the following.

| Component | Function |
| --- | --- |
| **Motor** | Provides mechanical power. AC induction is most common, with brushless DC or servo in precision or MDR applications |
| **Gearbox (gear reducer)** | Reduces speed and raises torque. Types include helical, worm, bevel-helical, and planetary |
| **Coupling** | Connects motor or gearbox shafts, accommodating small misalignment |
| **Drive pulley or sprocket** | Transmits torque to the belt or chain through friction (pulley lagging) or tooth engagement |
| **Brake** | Holds or stops the load, important on inclines |
| **Backstop** | Prevents reverse rotation of an inclined conveyor on power loss |
| **Take-up** | Adjusts belt or chain tension |
| **Starter or VFD** | Controls starting, stopping, and speed |

#### Gearbox Selection Notes

- **Worm gearboxes** are compact and can be self-locking at high ratios, but have lower efficiency than helical gearboxes. [Inference] Self-locking should not be relied upon to hold an inclined load, because it depends on lead angle, friction, and vibration, so a brake or backstop is typically used instead.
- **Helical and bevel-helical gearboxes** have higher efficiency and are common on heavier or continuous-duty conveyors.
- **Gearmotors** combine motor and gearbox as one unit, which simplifies installation on small and medium conveyors.
- **Service factor** accounts for shock loads and duty hours. A conveyor with frequent starts or uneven loading needs a higher service factor than a smooth continuous one.

#### Belt Speed from Drive Parameters

For a drive pulley of diameter $D$ turning at output speed $n_{out}$:

$$v = \pi \, D \, \frac{n_{out}}{60}$$

with $v$ in m/s, $D$ in m, and $n_{out}$ in rpm.

**Example:** A 4-pole, 50 Hz motor (about 1450 rpm at load) drives a 30:1 gearbox and a 0.15 m diameter pulley.

$$n_{out} = \frac{1450}{30} \approx 48.3\ \text{rpm}$$



$$v = \pi \times 0.15 \times \frac{48.3}{60} \approx 0.38\ \text{m/s}$$

### Load and Power Calculations

#### Forces on a Conveyor

The tension (effective pull) the drive must deliver is the sum of resistances:

$$F_{total} = F_{friction} + F_{incline} + F_{accel} + F_{other}$$

| Component | Expression | Notes |
| --- | --- | --- |
| Friction (belt, idlers, material) | $F_{friction} = \mu_{eff} \, m_{total} \, g \cos\theta$ | $\mu_{eff}$ is an effective coefficient lumping belt, idler, and slider-bed friction |
| Incline (gravity) | $F_{incline} = m_{load} \, g \sin\theta$ | $\theta$ is the incline angle. Negative on declines |
| Acceleration | $F_{accel} = m_{total} \, a$ | Important for frequent starts and heavy loads |
| Other | Skirts, scrapers, ploughs, accumulation friction | Add per design data |

Here $m_{total}$ includes moving parts (belt, rollers) and the load, while $m_{load}$ is the conveyed material only.

#### Drive Power

$$P_{shaft} = \frac{F_{total} \, v}{\eta_{drive}}$$

where $\eta_{drive}$ is the overall efficiency of the gearbox and transmission. The motor is chosen with a margin above this value, and checked against starting torque requirements.

**Example:** A horizontal flat belt conveyor carries a total moving mass of 800 kg (belt, rollers, and load) at $v = 0.5$ m/s. Take $\mu_{eff} = 0.05$ and $\eta_{drive} = 0.85$. Steady-state pull:

$$F_{friction} = 0.05 \times 800 \times 9.81 \approx 392\ \text{N}$$



$$P_{shaft} = \frac{392 \times 0.5}{0.85} \approx 231\ \text{W}$$

A 0.37 kW motor gives margin for starting and uncertainty, subject to the starting torque check and the manufacturer's selection guidance.

**Example with incline:** Add a 10° incline carrying 300 kg of load.

$$F_{incline} = 300 \times 9.81 \times \sin 10^\circ \approx 511\ \text{N}$$



$$P_{shaft} = \frac{(392 + 511) \times 0.5}{0.85} \approx 531\ \text{W}$$

The incline more than doubles the required power, which shows why inclines need careful sizing and a brake or backstop.

#### Starting Torque and Acceleration

At start, the drive must supply the running load plus the force to accelerate all moving mass. The required acceleration force is $m_{total} a$, and the acceleration chosen sets the ramp time:

$$a = \frac{v}{t_{ramp}}$$

A long, heavy bulk belt may need a controlled, slow ramp to avoid belt stretch, material spillage, and tension surges. Items on a short flat conveyor may slip or topple if acceleration is too high, so the limit is set by friction between item and belt:

$$a_{max} \approx \mu_{item} \, g$$

For $\mu_{item} = 0.3$, $a_{max} \approx 2.9\ \text{m/s}^2$. In practice, ramps are set well below this value.

#### Stopping and Braking

Stopping distance of items on a belt, with deceleration $a_d$ (limited again by friction):

$$d_{stop} = \frac{v^2}{2 \, a_d}$$

On a decline or heavy-inertia conveyor, the motor can operate as a generator and push energy back into a VFD's DC bus, tripping it on overvoltage. A **braking resistor**, a regenerative drive, or a longer deceleration ramp handles this.

**Key Points**

- Total pull is friction plus incline plus acceleration (plus special items).
- Power equals pull times belt speed, divided by drive efficiency.
- Acceleration and deceleration limits depend on item-to-belt friction and on the stored energy of the moving mass.

### Motor Starting and Speed Control

#### Starting Methods

| Method | Description | Characteristics for conveyors |
| --- | --- | --- |
| **Direct-on-line (DOL)** | Full voltage via a contactor | Cheapest, but jerky start. Suitable for small, lightly loaded conveyors |
| **Star-delta** | Reduced voltage start | Reduces current, torque also falls, so only for light starting loads |
| **Soft starter** | Thyristors ramp voltage | Smooth start and stop, limits current and mechanical shock, fixed running speed |
| **VFD** | Ramps frequency and voltage | Controlled start, stop, and speed, best for variable speed, long belts, and fragile loads |

A **soft starter** is a good fit for long overland belts that run at constant speed but need gentle acceleration. A **VFD** is the choice when belt speed must vary, for example to synchronize with production rate or metering.

#### VFD Parameters Relevant to Conveyors

| Parameter | Typical role |
| --- | --- |
| Acceleration and deceleration ramp | Prevent slippage, product toppling, and belt tension surges |
| Minimum and maximum frequency | Limit speed to a safe range |
| Torque boost / constant-torque V/f | Conveyors are constant-torque loads, so low-speed torque must be maintained |
| Current limit and overload class | Handle starting and jam conditions |
| Braking function (DC injection, resistor, regen) | Stop heavy or high-inertia loads |
| Motor thermal model | Electronic overload protection |
| Fault auto-reset | Limited automatic restarts for transient faults |
| Preset speeds | Multiple fixed speeds selected by digital inputs |

**Constant-torque load:** Unlike centrifugal pumps and fans, a conveyor needs roughly the same torque at any speed (the friction and gravity forces do not drop with speed). The motor current stays high even at low speed, and a standard shaft-mounted fan loses cooling at low speed. The motor and drive guidance on minimum speed and forced ventilation (an external blower) should be followed for long periods of low-speed operation.

#### Slip and Speed Regulation

An open-loop VFD gives a speed that droops slightly under load because of motor slip. Where accurate speed matching is needed, use slip compensation or sensor feedback (encoder or vector control).

#### Servo and Positioning Drives

Indexing conveyors, pick-and-place feeds, and precise registration applications use servo motors with encoder feedback, sometimes coordinated with other axes through electronic gearing or camming. This allows exact positioning and synchronization to a moving line, at higher cost and complexity.

### PLC Interfaces

#### Signals Between PLC and Drive or Starter

| Signal | Direction | Typical form |
| --- | --- | --- |
| Run / stop | PLC to drive or starter | Digital output or fieldbus bit |
| Direction (forward / reverse) | PLC to drive | Digital output or fieldbus bit |
| Speed reference | PLC to drive | 4–20 mA, 0–10 V, or fieldbus word |
| Preset speed select | PLC to drive | Digital outputs |
| Run feedback | Drive/starter to PLC | Digital input |
| Fault / ready | Drive/starter to PLC | Digital input or fieldbus status |
| Actual speed or frequency | Drive to PLC | Analog input or fieldbus word |
| Motor current / torque | Drive to PLC | Analog input or fieldbus word |

Larger installations typically connect drives by PROFINET, EtherNet/IP, Modbus TCP, or similar networks, which cuts wiring and gives diagnostics. Loss-of-communication behavior (stop, hold speed, or go to a defined speed) must be configured deliberately.

#### Speed Reference Scaling

For a 4–20 mA speed reference over $f_{min}$ to $f_{max}$:

$$f_{ref} = f_{min} + \frac{I - 4}{16}\,(f_{max} - f_{min})$$

**Example:** With $f_{min} = 5$ Hz and $f_{max} = 50$ Hz, a 12 mA reference gives

$$f_{ref} = 5 + \frac{8}{16}\times 45 = 27.5\ \text{Hz}$$

and belt speed scales in proportion to frequency (ignoring slip).

#### Typical Sensors on Conveyors

| Sensor | Purpose |
| --- | --- |
| **Photoelectric (diffuse or retroreflective)** | Detect presence of items for zone control, jam detection, counting |
| **Inductive proximity** | Detect metal carriers, pallets, or rotation of a target wheel |
| **Encoder or tachometer** | Measure belt speed and position for tracking |
| **Zero-speed switch** | Detect belt slip or stall (shaft rotation sensor) |
| **Belt misalignment (tracking) switch** | Protect bulk belts from running off the pulleys |
| **Pull-cord switch** | Emergency stop along the length of a conveyor |
| **Load cell or belt scale** | Weigh material for feed rate |
| **Metal detector or other inspection** | Reject unwanted items |

**Sensor placement and timing:** Item detection requires a signal long enough to be seen by the PLC. For a box of length $L$ moving at speed $v$, the detection time is

$$t = \frac{L}{v}$$

This must exceed the PLC input filter time plus scan time, or a high-speed input should be used.

### Zone Control and Accumulation

On a zoned live-roller or MDR conveyor, the line is split into short **zones**. Each zone has its own drive and a sensor. Items move zone by zone, and zones can hold items back to form a queue without pushing them together (**zero-pressure accumulation**).

```mermaid
flowchart LR
    Z1["Zone 1: sensor S1, drive M1"] --> Z2["Zone 2: sensor S2, drive M2"]
    Z2 --> Z3["Zone 3: sensor S3, drive M3"]
    Z3 --> Z4["Zone 4 (discharge): sensor S4, drive M4"]
    Z4 --> OUT["Downstream process"]
    OUT -. "release signal" .-> Z4
```

#### Singulation Release Logic

A simple zero-pressure accumulation rule: a zone's drive runs when its own sensor is blocked or an item is arriving, **and** the next downstream zone is not occupied (or the downstream zone is also running and clear).

```plaintext
|--[ S_n (item present in zone n) ]--[ /S_n+1 (downstream clear) ]--------------( Run_Zone_n )--|
|--[ Run_Zone_n ]--[ TON T_Clear PT=2s (run-on after S_n clears) ]----------------( Run_Zone_n )--|
```

Common features:

- **Run-on timer:** keeps a zone running for a short time after its sensor clears so the item fully leaves the zone.
- **Release from the end:** the discharge zone waits for a downstream "ready" signal before releasing the item.
- **Slug release** (a group of zones released together) or **singulation release** (one item at a time) selected by mode.
- **Gap control:** the spacing between items is set by the release timing or speed of downstream zones.

#### Speed Matching and Merging

Merging two conveyors into one needs coordination so items do not collide. Typical approaches include:

- **Priority merge:** one line has priority and the other waits for a gap, detected by sensors or by tracking.
- **Timed or tracked merge:** the PLC calculates a gap from tracked positions and releases the merging item when the gap is big enough.
- **Speed difference:** a faster downstream conveyor stretches gaps between items.

Gap created by a speed step from $v_1$ to $v_2$ (with $v_2 > v_1$): an item of length $L$ spaced by a gap $G_1$ on the slow belt yields a gap on the fast belt of

$$G_2 = (L + G_1)\frac{v_2}{v_1} - L$$

**Example:** Boxes of length 0.4 m with 0.1 m gaps move at 0.5 m/s, then transfer to a belt at 1.0 m/s.

$$G_2 = (0.4 + 0.1)\times 2 - 0.4 = 0.6\ \text{m}$$

so the gap grows from 0.1 m to 0.6 m.

### Product Tracking and Throughput

#### Tracking by Encoder

For items to be diverted, labeled, or rejected downstream, the PLC tracks their position using an encoder on the belt. Distance traveled from an encoder with $N$ pulses per revolution on a roller of circumference $C$:

$$d = \frac{\text{pulse count}}{N}\times C$$

The PLC records the encoder count when an item is detected, then triggers an action (a pusher, a divert gate, a print head) when the count has advanced by the distance from the sensor to the action point. Using the encoder rather than time keeps tracking correct when belt speed changes.

**Example:** A 2000 pulse/rev encoder sits on a 0.1 m diameter roller (circumference $\pi \times 0.1 = 0.314$ m). The reject pusher is 1.5 m downstream of the detection sensor.

$$\text{counts per meter} = \frac{2000}{0.314} \approx 6366$$



$$\text{counts to action} = 1.5 \times 6366 \approx 9549$$

The PLC fires the pusher when the count has increased by about 9549 since detection. The pusher's own response time shifts the trigger point slightly and is compensated by firing a little earlier.

#### Throughput

Maximum throughput for items of length $L$ with minimum gap $G$ at speed $v$:

$$\dot{N}_{max} = \frac{v}{L + G}\ \text{(items per second)}$$

**Example:** With $v = 0.5$ m/s, $L = 0.4$ m, and $G = 0.1$ m, $\dot{N}_{max} = 1$ item/s, or 60 items per minute.

#### Bulk Material Flow

For a belt carrying bulk material with cross-sectional area $A$ of load, belt speed $v$, and bulk density $\rho_b$:

$$\dot{m} = \rho_b \, A \, v$$

A belt scale combined with a speed measurement yields the mass flow, which a PLC can integrate into total tonnage and control with a feeder speed loop.

### Protection and Interlocks

| Hazard or fault | Typical protection | PLC role |
| --- | --- | --- |
| **Overload / jam** | Motor overload relay, VFD current limit, torque monitoring | Read fault, stop, inhibit restart until cleared |
| **Belt slip or stall** | Zero-speed switch, speed comparison between drive and tail pulley | Trip if no rotation within a delay after start |
| **Belt misalignment** | Tracking (misalignment) switches | Alarm then trip |
| **Blocked chute** | Plugged-chute detector | Stop upstream feed first |
| **Overtravel / collision of items** | Photoeyes, accumulation logic | Stop or gap control |
| **Emergency stop** | E-stop buttons, pull-cord switches | Hardwired safety circuit |
| **Overtemperature (motor, gearbox, bearings)** | Thermistors, RTDs | Alarm and trip |
| **Phase loss / undervoltage** | Phase monitoring relay or drive | Fault handling |
| **Reverse rotation on incline** | Backstop, brake | Mechanical protection |
| **Brake failure** | Brake status feedback | Stop and alarm |

#### Start-Up and Shutdown Sequencing for Multi-Conveyor Lines

Material must never be fed onto a conveyor that is not running. For a line of conveyors:

- **Start sequence:** start from the **discharge end** backwards (the last conveyor first), so each conveyor is running before material arrives from upstream.
- **Stop sequence (normal):** stop from the **feed end** forwards, so each conveyor clears its material before it stops (optionally with run-on timers).
- **Fault stop:** if one conveyor trips, stop everything upstream immediately so material does not pile up on the stopped unit. Downstream conveyors can continue to run to clear.

```plaintext
|--[ Conv3_Run_Fb ]--[ TON T_S3 PT=3s ]--|
|--[ T_S3.DN ]--[ Line_Start_Cmd ]----------------( Conv2_Run_Cmd )--|

|--[ Conv2_Run_Fb ]--[ TON T_S2 PT=3s ]--|
|--[ T_S2.DN ]--[ Line_Start_Cmd ]----------------( Conv1_Run_Cmd )--|

|--[ Conv2_Fault ]-------------------------------( Conv1_Stop_Cmd )--|   (upstream stops on downstream fault)
```

The delay timers give each conveyor time to reach speed before the next one upstream starts.

#### Run Feedback and Speed Proving

Do not rely only on the run command. A running drive with a broken belt, a failed coupling, or a slipping pulley does not move material. Use a **zero-speed switch**, an encoder comparison, or a motor current check to prove movement.

```plaintext
|--[ Run_Cmd ]--[ TON T_Start PT=5s ]--|
|--[ T_Start.DN ]--[ /Speed_OK ]------------( Fault_NoMotion )--|
```

The timer preset must be longer than the acceleration time plus a margin.

### Safety Considerations

- **Lockout/tagout:** isolate and lock out electrical and stored energy (gravity on inclines, tensioned belts, pneumatic or hydraulic take-ups, and a loaded conveyor that may move when brakes are released) before any work.
- **Guarding:** conveyors have many **pinch points** (nip points) where belts meet pulleys and rollers meet chains. Guard these in accordance with the applicable standards, such as ISO 13857 (safety distances), ISO 14120 (guards), and the relevant conveyor standards (for example ASME B20.1 in the United States, or EN 618 and EN 620 in Europe, depending on the region and conveyor type).
- **Emergency stops and pull cords:** pull-cord switches along the length of accessible conveyors allow anyone to stop the conveyor from any point. They are wired through a safety relay or safety PLC, and a reset is required after use.
- **Unexpected start:** restart after a stop must be a deliberate action. Pre-start warning horns or lights are commonly used on long conveyors, with a delay before motion starts.
- **Stored energy and inclines:** an incline loaded with material can run backward if the drive fails. Use a backstop or brake, and confirm it works.
- **Fire and dust:** bulk conveyors can generate combustible dust, and a belt friction fire is possible if a belt stalls against a running pulley. Use zero-speed protection and follow the local explosion and fire protection requirements, including hazardous area certification where required.
- **Safety functions:** a standard PLC output and a standard drive are not a safety function. Safety-related stops need a safety relay or safety PLC and certified components meeting the required performance level (ISO 13849-1) or SIL (IEC 62061, IEC 61508). Many drives provide a **Safe Torque Off (STO)** input for this purpose.
- **Dust, wet, and washdown environments:** select motors, sensors, and enclosures with suitable ingress protection (IP) ratings.

**Key Points**

- Start from the discharge end and stop from the feed end. Stop upstream conveyors immediately on a downstream fault.
- Prove actual motion, not only the run command.
- Pinch points, stored energy on inclines, and unexpected starts are the major conveyor hazards.
- Emergency stops and pull cords belong in a certified safety circuit, not in standard PLC logic alone.

### Installation and Commissioning

#### Installation Practices

- **Alignment:** pulleys and rollers must be square to the conveyor frame and parallel to each other. Misalignment causes belt tracking problems and edge wear.
- **Belt tension:** set take-up tension per the belt manufacturer's guidance. Too low causes slip, too high shortens belt, bearing, and gearbox life.
- **Gearbox mounting:** support and align per manufacturer instructions, fill with the specified lubricant to the correct level, and fit breathers where needed.
- **Torque arm and shaft-mounted reducers:** restrain the reducer with a torque arm that allows slight movement and avoids side loading the shaft.
- **Cable routing:** separate power cables from sensor and signal cables, use shielded cable for encoders and analog signals, and use drag-chain cable where wiring moves with the machine.
- **Sensor mounting:** mount photoeyes rigidly with clear lines of sight, protected against knocks, and clean of dust.

#### Commissioning Procedure

1. **Mechanical inspection:** check guards, alignment, belt tension, lubricant, and that the belt and rollers turn freely by hand.
2. **Electrical checks:** verify supply voltage, protection settings, earth bonding, and the correct motor connection.
3. **Rotation direction:** jog briefly with no load (belt unloaded) and confirm the belt moves in the correct direction. Correct by swapping two motor phases (or the drive's direction parameter).
4. **Drive settings:** enter motor nameplate data, set ramps, minimum and maximum frequency, current limit, and braking.
5. **Sensor and encoder checks:** confirm each sensor changes state at the right place, and verify encoder counts per meter against a measured distance.
6. **Safety function test:** test every e-stop, pull cord, guard interlock, and STO function, and verify the stop behavior and reset.
7. **No-load run:** run for a period and check belt tracking, noise, temperatures, and motor current.
8. **Loaded run:** introduce product gradually. Verify accumulation, gaps, merges, and diverts at the normal throughput and at peak.
9. **Alarm and fault tests:** simulate jam, zero speed, drive fault, and communication loss to confirm correct responses.
10. **Record baselines:** motor current, run temperature, belt speed, and travel times for future comparison.

#### Belt Tracking Notes

On a flat belt, the belt tends to move toward the side where it first contacts a pulley or roller at a slant. Adjust tracking by small movements of the tail or snub pulley, making one adjustment at a time and letting the belt run several revolutions before judging the result. Large, quick adjustments cause overcorrection.

### Programming Examples

#### Example 1: Basic Conveyor Start/Stop with Proving

```plaintext
|--[ Auto ]--[ Start_Req ]--[ /Stop_Req ]--[ /EStop_Active ]--[ /Drive_Fault ]--[ Guards_OK ]---( Run_Cmd )--|
|--[ Run_Cmd ]--[ TON T_Prove PT=5s ]--|
|--[ T_Prove.DN ]--[ /Zero_Speed_Switch_Healthy ]--------------------------------( Fault_NoMotion )--|
```

The conveyor starts only when permissives are healthy, and a no-motion fault is raised if the zero-speed sensor does not confirm rotation within five seconds.

#### Example 2: Variable Speed from a Production Rate

```plaintext
// Scale a requested belt speed (m/s) to a 4-20 mA reference
Speed_Pct  := LIMIT(0.0, Speed_Req_mps / Speed_Max_mps * 100.0, 100.0);
Freq_Ref   := Freq_Min + Speed_Pct / 100.0 * (Freq_Max - Freq_Min);
AO_Raw     := REAL_TO_INT(Speed_Pct * 276.48);   // 0-27648 counts for 4-20 mA (module dependent)

// Ramp limiting in the PLC (optional if the drive ramp is used)
IF Speed_Cmd < AO_Target THEN Speed_Cmd := Speed_Cmd + Ramp_Step; END_IF;
IF Speed_Cmd > AO_Target THEN Speed_Cmd := Speed_Cmd - Ramp_Step; END_IF;
```

Raw count ranges, wire-break behavior, and scaling depend on the specific analog module and must be taken from its manual.

#### Example 3: Photoeye Jam Detection

```plaintext
|--[ Photoeye_Blocked ]--[ Conv_Running ]--[ TON T_Jam PT=10s ]--|
|--[ T_Jam.DN ]------------------------------------------------------( Jam_Alarm )--|
```

A photoeye that stays blocked longer than the longest expected item passage time while the conveyor runs indicates a jam. The preset should be set from measured item length and speed:

$$t_{preset} > \frac{L_{max}}{v} + \text{margin}$$

#### Example 4: Reject Using Encoder Tracking (Concept)

```plaintext
// On detection of a bad item at the inspection sensor
IF Inspect_Reject_Edge THEN
    Queue_Put(Enc_Count + Counts_To_Pusher);   // store target count in a FIFO
END_IF;

// At each scan
IF Queue_NotEmpty AND (Enc_Count >= Queue_Peek - Pusher_Lead_Counts) THEN
    Pusher_Cmd := TRUE;      // fire early to compensate for actuator delay
    Queue_Get();
END_IF;
```

An encoder counter that rolls over must be handled with unsigned or difference arithmetic. A production version also needs de-bouncing, queue overflow protection, and clearing the queue when the line stops or is emptied.

### Worked Examples

#### Example 1: Sizing a Flat Belt Drive

**Requirement:** Move 120 kg of boxes at 0.6 m/s on a horizontal belt. The belt and rollers have a moving mass of 150 kg. Use $\mu_{eff} = 0.04$ and $\eta_{drive} = 0.8$.

$$m_{total} = 120 + 150 = 270\ \text{kg}$$



$$F_{friction} = 0.04 \times 270 \times 9.81 \approx 106\ \text{N}$$



$$P_{shaft} = \frac{106 \times 0.6}{0.8} \approx 79.5\ \text{W}$$

Adding the acceleration requirement, with a 2 s ramp ($a = 0.3$ m/s²):

$$F_{accel} = 270 \times 0.3 = 81\ \text{N}$$



$$P_{peak} = \frac{(106 + 81)\times 0.6}{0.8} \approx 140\ \text{W}$$

**Output:** A 0.18 kW or 0.25 kW gearmotor is adequate, subject to the manufacturer's selection and starting torque data. The calculated power is small, so a standard small size is selected mainly for robustness and a service factor margin.

#### Example 2: Gearbox Ratio and Pulley Speed

**Requirement:** Achieve $v = 0.8$ m/s with a 0.2 m diameter drive pulley and a 4-pole 50 Hz motor running at about 1440 rpm.

Required pulley speed:

$$n_{out} = \frac{60 \, v}{\pi D} = \frac{60 \times 0.8}{\pi \times 0.2} \approx 76.4\ \text{rpm}$$

Required ratio:

$$i = \frac{1440}{76.4} \approx 18.8$$

**Output:** Select the nearest standard ratio (for example 20:1) and adjust with VFD frequency. At 20:1 and 50 Hz:

$$v = \pi \times 0.2 \times \frac{1440/20}{60} \approx 0.754\ \text{m/s}$$

The VFD can be set to about 53 Hz to reach 0.8 m/s, provided the motor and drive limits allow it, or a ratio closer to 19 chosen.

#### Example 3: Inclined Conveyor with Brake

**Requirement:** An incline at 15° carries 250 kg of load at 0.4 m/s. Friction mass is 300 kg total with $\mu_{eff} = 0.05$. Efficiency is 0.75.

$$F_{friction} = 0.05 \times (300 + 250)\times 9.81 \times \cos 15^\circ \approx 260\ \text{N}$$



$$F_{incline} = 250 \times 9.81 \times \sin 15^\circ \approx 635\ \text{N}$$



$$P_{shaft} = \frac{(260 + 635)\times 0.4}{0.75} \approx 477\ \text{W}$$

Holding torque on the drive pulley (radius $r = 0.1$ m) to prevent roll-back on power loss. The gravity component alone, less the friction that resists reversal, is about

$$F_{hold} \approx 635 - 260 = 375\ \text{N}$$



$$T_{hold} \approx 375 \times 0.1 = 37.5\ \text{N·m}$$

**Output:** A 0.75 kW motor is a reasonable choice. A brake or backstop must hold at least this torque at the pulley, with a safety factor. [Inference] Friction can vary or fall with vibration or lubrication, so brake sizing usually ignores or reduces the friction credit, and uses the full gravity torque of about $635 \times 0.1 = 63.5$ N·m with a safety factor.

#### Example 4: Gap Growth at a Speed Step

**Requirement:** Cartons 0.5 m long with 0.15 m gaps move at 0.4 m/s and transfer to a faster belt at 0.8 m/s.

$$G_2 = (0.5 + 0.15)\times \frac{0.8}{0.4} - 0.5 = 0.8\ \text{m}$$

**Output:** The gap grows from 0.15 m to 0.8 m, so a downstream scanner or labeler has more time between cartons. The throughput stays the same, since the same number of items per second pass.

#### Example 5: Photoeye Detection Timing

**Requirement:** Small parts 30 mm long travel at 1.5 m/s. The PLC input filter is 3 ms and scan time is 4 ms.

$$t = \frac{0.03}{1.5} = 20\ \text{ms}$$

The pulse is 20 ms, compared with a combined 7 ms of filter plus scan, which leaves limited margin (and variation in scan and sensor response). A configurable shorter filter, or a high-speed or interrupt input, gives more reliable counting.

**Output:** Reduce the input filter to about 1 ms on this channel or use a high-speed input.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Conveyor does not start | E-stop or guard open, drive fault, missing permissive, local mode selected, no run command | Check safety circuit, drive display, PLC permissives, selector positions |
| Motor runs, belt does not move | Belt slip, broken coupling or key, loose pulley, broken chain | Inspect drive train, check tension and lagging, zero-speed switch |
| Belt runs off to one side | Misaligned pulleys or rollers, uneven load, uneven tension, dirt buildup | Check alignment and tension, adjust tracking in small steps |
| Frequent overload trips | Jammed rollers, excessive load, low voltage, binding chain, worn bearings | Check current, free rotation, supply voltage, mechanical drag |
| VFD overvoltage trip on stopping | High-inertia load regeneration, short decel ramp | Lengthen ramp, fit braking resistor or regenerative unit |
| VFD overcurrent on starting | Ramp too short, high starting load, mechanical jam | Lengthen ramp, check for blockage, check torque boost |
| Items topple or slip on start/stop | Ramps too aggressive, belt surface contaminated | Lengthen ramps, clean belt |
| Items bunch up or collide at transfers | Speed mismatch, gap control faulty, sensor misplaced | Check speeds, sensor positions, release logic |
| Missed or double counts | Sensor too slow, input filter too long, reflections, dirty lens | Check filter time, sensor alignment, lens cleanliness, high-speed input |
| Reject fires at wrong place | Encoder slip or wrong counts-per-meter, queue error, actuator delay not compensated | Re-measure scaling, check encoder mounting, tune lead |
| Zone stays stopped | Downstream sensor stuck blocked, release signal missing, logic interlock | Check sensors, logic state, downstream status |
| Gearbox overheats or leaks | Overfilled or underfilled oil, overload, worn seals, blocked breather | Check oil level and type, load, seal condition |
| Noisy chain or belt | Poor lubrication, wear, misalignment | Lubricate, inspect sprockets and rollers |
| Speed drifts from setpoint | Slip, noisy analog reference, drive parameter issue | Check analog shielding, slip compensation, encoder feedback |
| Communication loss alarm | Cabling, termination, address conflict, configuration mismatch | Check network diagnostics and drive parameters |

### Maintenance

| Task | Reason |
| --- | --- |
| Lubricate chains, bearings, and gearboxes per schedule | Reduces wear and heat |
| Check belt tension and tracking | Prevents slip and edge damage |
| Inspect belts, splices, lagging, and sprocket teeth | Early detection of wear |
| Clean sensors, encoders, and rollers | Prevents false detections and slip |
| Test e-stops, pull cords, and guard interlocks | Confirms safety functions |
| Inspect brakes and backstops | Prevents roll-back and failure to stop |
| Check motor and gearbox temperatures and vibration | Predictive maintenance |
| Review drive fault logs and motor current trends | Detects rising load and mechanical wear |
| Verify tightness of terminals and mounting bolts | Prevents vibration-related failures |
| Replace consumables (belts, chains, rollers, seals) on schedule | Avoids unplanned downtime |

### Checkpoint

Try these before moving on. Answers follow.

1. A conveyor pulley has a 0.25 m diameter and turns at 60 rpm. What is the belt speed?
2. Why is a conveyor considered a constant-torque load, and what does that imply for VFD use at low speed?
3. In what order should a multi-conveyor line be started, and why?
4. Why is "drive running" not enough proof that a conveyor is moving material?
5. Boxes 0.6 m long with 0.2 m gaps move at 0.5 m/s onto a belt running at 1.0 m/s. What is the new gap?
6. Why can a VFD trip on overvoltage when stopping a heavy conveyor on a decline?

**Answers**

1. $v = \pi \times 0.25 \times 60/60 \approx 0.785\ \text{m/s}$.
2. Friction and gravity forces do not fall with speed, so torque stays roughly constant. Motor current stays high at low speed and a shaft-mounted fan cools less, so check minimum-speed guidance and consider forced cooling.
3. Start from the discharge end backwards, so each conveyor is running before material arrives from upstream.
4. A broken belt, coupling, or slipping pulley lets the drive run without moving material. A zero-speed switch, encoder, or current check proves actual motion.
5. $G_2 = (0.6 + 0.2)\times 2 - 0.6 = 1.0\ \text{m}$.
6. The load drives the motor as a generator and returns energy to the DC bus. A braking resistor, regenerative drive, or longer ramp is needed.

### Practical Selection Checklist

- **Application:** items or bulk, weight, size, throughput, speed range, incline, and environment.
- **Conveyor type:** belt, roller, chain, screw, or other, chosen for the product and cleanliness needs.
- **Drive sizing:** pull force, power, torque at start, gear ratio, service factor, and duty cycle.
- **Starting and speed control:** DOL, soft starter, VFD, or servo, chosen from the need for speed control and gentle starting.
- **Braking and holding:** brake, backstop, and braking resistor for inclines, declines, and high inertia.
- **Control strategy:** zones, accumulation, merging, tracking, and communication method.
- **Sensing:** photoeyes, encoders, zero-speed and misalignment switches placed for reliable detection.
- **Protection:** overload, belt slip, jam, thermal, phase loss, and interlocked start/stop sequencing.
- **Safety:** guarding of nip points, e-stops and pull cords, STO, lockout provisions, and fire or dust considerations.
- **Environment:** ingress protection, washdown, temperature, corrosion, and hazardous area certification.
- **Lifecycle:** spares, lubrication and inspection access, energy use, and condition monitoring.

**Conclusion**

Conveyors and their drives convert electrical energy into controlled material movement. Reliable PLC control depends on sizing the drive from friction, incline, and acceleration forces, choosing a starting and speed control method that suits the load and the product, and using braking or backstops where gravity or inertia can drive the load. Sensible zone, accumulation, and tracking logic, start and stop sequencing that protects the line, proof of actual motion rather than reliance on the run command, and a certified safety circuit for e-stops and guarding keep conveyor systems productive and safe. Commissioning baselines and trend monitoring then support dependable long-term operation.

**Related Topics**

- Variable frequency drives and motor control
- Motor starters, soft starters, and protection relays
- Servo drives and motion control
- Encoders and speed feedback devices
- Photoelectric and proximity sensors for presence detection
- Safety relays, safety PLCs, and Safe Torque Off
- Pumps and fans
- Product tracking, sorting, and diverter control
- Industrial networks for drives (PROFINET, EtherNet/IP, Modbus TCP)
- Predictive maintenance and condition monitoring