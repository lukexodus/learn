## Motor Control Centers


A motor control center (MCC) is a factory-assembled, floor-standing assembly of one or more enclosed vertical sections that share a common power bus and house plug-in or fixed-mounted motor control units (buckets). Each unit typically contains a disconnecting means, short-circuit protection, a motor starter or drive, overload protection, and control devices. MCCs concentrate motor control for many loads in one location, standardize construction and maintenance, and provide the interface through which a PLC starts, stops, monitors, and protects motors. Ratings, dimensions, device names, and construction details vary by manufacturer, standard, and region, so verify details against the manufacturer's documentation and the applicable codes.

### Purpose and Role in a PLC-Based System

An MCC serves four functions in an automated plant:

- **Power distribution.** It takes a feeder from a switchboard or transformer and distributes power to many motor branch circuits through a horizontal bus and vertical buses.
- **Motor control.** Each unit starts and stops one motor or load using a contactor, soft starter, or variable frequency drive (VFD).
- **Protection.** Each unit provides short-circuit protection, overload protection, and often ground-fault, phase-loss, and undervoltage protection.
- **Control interface.** Each unit exposes control terminals or a network connection so a PLC can command the motor and read back status, current, and faults.

**Key Points**

- An MCC is an assembly, not a single device. Its performance depends on the bus, the structure, and every unit installed in it.
- The PLC usually sits in a separate control panel and connects to the MCC either by hardwired I/O or by an industrial network.
- Motor protection, power quality, and safety functions inside the MCC must work independently of PLC software.

### Standards and Classifications

Applicable standards depend on region. Verify the current editions and local code requirements for the installation.

| Region / Topic | Standard | Scope |
| --- | --- | --- |
| North America | UL 845 | Safety standard for motor control centers |
| North America | NEMA ICS 18 | Industrial control and systems: motor control centers (construction, classes, and types) |
| North America | NEMA ICS 2 | Industrial control devices, controllers, and assemblies |
| North America | NFPA 70 (NEC) | Installation requirements, including motor circuit rules |
| North America | NFPA 70E | Electrical safety in the workplace, arc flash |
| International | IEC 61439-1 and -2 | Low-voltage switchgear and controlgear assemblies (power switchgear and controlgear assemblies, including MCCs) |
| International | IEC 60947-4-1 | Contactors and motor starters |
| International | IEC 60947-4-2 | Soft starters |
| International | IEC 61800-5-1 | Safety requirements for adjustable speed drives |
| Arc resistance | IEEE C37.20.7 | Guide for testing arc-resistant switchgear (often referenced for arc-resistant assemblies) |
| Arc flash | IEEE 1584 | Arc-flash hazard calculation guide |
| Motor protection | IEC 60947-4-1, UL 508 / UL 60947-4-1 | Overload relays and starters |

#### NEMA Classes and Types

NEMA ICS 18 distinguishes how wiring is arranged and interconnected:

| Designation | Description |
| --- | --- |
| Class I | Independent units, with no wiring between units or sections provided by the manufacturer other than the power bus |
| Class II | Interconnected units, with manufacturer-furnished interlocking and interconnecting wiring between units and sections, usually via a master terminal block |
| Type A | Control terminals are on the unit (no master terminal block) |
| Type B | Control terminal blocks for external connections are located in the unit or at the section's wireway, with defined sub-types (B-D and B-T) |
| Type C | Master terminal blocks at the top or bottom of each section, with all control connections landed there |

Classes and types combine, for example "Class I, Type B." [Inference] Class II, Type C is common when full wiring diagrams and factory-wired interlocking are required, but confirm requirements in the current NEMA ICS 18 text and the manufacturer's literature.

#### IEC Forms of Internal Separation

IEC 61439 describes forms of separation (Forms 1 to 4) that define how busbars, functional units, and terminals are separated within an assembly:

| Form | Description |
| --- | --- |
| Form 1 | No internal separation |
| Form 2 | Separation of busbars from functional units |
| Form 3 | Separation of busbars from functional units, and functional units from each other, but not terminals |
| Form 4 | Separation of busbars, functional units, and terminals for external conductors |

Higher forms limit the extent of a fault and permit safer work on one unit while others stay energized, at greater cost and size.

### Construction and Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="900" height="540" role="img" aria-label="Motor Control Center Section Anatomy (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Motor Control Center Section Anatomy (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<rect x="60" y="80" width="300" height="400" rx="4" fill-opacity="0.06" />
<rect x="60" y="80" width="300" height="40" fill-opacity="0.14" />
<rect x="360" y="80" width="18" height="400" fill-opacity="0.2" />
<rect x="75" y="130" width="230" height="56" fill-opacity="0.12" />
<rect x="75" y="196" width="230" height="56" fill-opacity="0.12" />
<rect x="75" y="262" width="230" height="56" fill-opacity="0.12" />
<rect x="75" y="328" width="230" height="112" fill-opacity="0.12" />
<rect x="305" y="130" width="40" height="310" fill-opacity="0.2" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="60" y="80" width="300" height="400" rx="4" />
<line x1="60" y1="120" x2="360" y2="120" />
<rect x="75" y="130" width="230" height="56" rx="3" />
<rect x="75" y="196" width="230" height="56" rx="3" />
<rect x="75" y="262" width="230" height="56" rx="3" />
<rect x="75" y="328" width="230" height="112" rx="3" />
<rect x="305" y="130" width="40" height="310" />
<line x1="400" y1="104" x2="520" y2="104" marker-end="url(#mc1)" />
<line x1="400" y1="160" x2="520" y2="160" />
<line x1="300" y1="160" x2="400" y2="160" />
<line x1="400" y1="225" x2="520" y2="225" />
<line x1="300" y1="225" x2="400" y2="225" />
<line x1="345" y1="290" x2="400" y2="290" />
<line x1="400" y1="290" x2="520" y2="290" />
<line x1="360" y1="380" x2="400" y2="380" />
<line x1="400" y1="380" x2="520" y2="380" />
<line x1="150" y1="480" x2="150" y2="505" />
<line x1="150" y1="505" x2="330" y2="505" />
<line x1="330" y1="505" x2="330" y2="482" />
</g>
<g fill="currentColor" stroke="none">
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle">Motor Control Center Section Anatomy (svg_diagram)</text>
<text x="210" y="105" text-anchor="middle" font-weight="bold">Horizontal wireway and horizontal bus (top)</text>
<text x="190" y="162" text-anchor="middle">Unit: FVNR starter bucket</text>
<text x="190" y="228" text-anchor="middle">Unit: FVNR starter bucket</text>
<text x="190" y="294" text-anchor="middle">Unit: soft starter or VFD</text>
<text x="190" y="388" text-anchor="middle">Unit: large (double-height) VFD</text>
<text x="325" y="290" text-anchor="middle" transform="rotate(-90 325 290)" font-size="11">Vertical bus and wireway</text>
<text x="369" y="290" text-anchor="middle" transform="rotate(-90 369 290)" font-size="10">Barrier</text>
<text x="530" y="108">Incoming feeder lands on the horizontal bus</text>
<text x="530" y="164">Disconnect, short-circuit protection, contactor, overload</text>
<text x="530" y="229">Control power transformer, pilot devices, terminal blocks</text>
<text x="530" y="294">Power and control cables run in the vertical wireway to terminals</text>
<text x="530" y="384">Network or I/O connection to the PLC</text>
<text x="240" y="524" text-anchor="middle" font-size="11">Bottom or top conduit entry for load, control, and network cables</text>
</g>
</svg>

#### Structure

- **Vertical sections.** Standard sections are commonly about 20 in (508 mm) deep for single-front lineups, with back-to-back lineups available. Section height in North America is commonly 90 in (2286 mm) with a 72 in (1829 mm) usable unit-mounting space, though dimensions differ by manufacturer and region.
- **Unit space.** The vertical space is divided into units of "space factors" (typically 12 in or 305 mm per space factor), and a standard section offers about 6 space factors. Small starters occupy one space factor, and larger starters and VFDs occupy two or more.
- **Horizontal bus.** A bus running the length of the lineup, usually near the top, receives the incoming feeder.
- **Vertical bus.** Each section has a vertical bus connected to the horizontal bus. Plug-in units stab onto it.
- **Wireways.** Horizontal wireways and a vertical wireway carry control, load, and network wiring. A segregated vertical wireway separates power and control cabling.
- **Enclosure ratings.** Common North American enclosure types include NEMA Type 1 (general indoor), Type 12 (dust and dripping liquids), and Type 3R (outdoor); IEC equivalents are expressed as IP ratings (for example, IP31, IP42, IP54). Choose by environment.
- **Materials.** Bus bars are copper or aluminum (with plating), and the bus may be fully insulated and barrier-covered to reduce arc risk. Plated copper is common for high-reliability designs, and the choice affects thermal ratings.

#### Bus Ratings

The horizontal bus current rating is commonly 600 A, 800 A, 1200 A, 1600 A, 2000 A, 2500 A, or 3000 A (common North American values, with variation by manufacturer). Vertical bus ratings are commonly 300 A or 600 A, and some designs offer 1000 A or more. Typical voltage ratings are 600 V class (North America) or up to 690 V (IEC). Medium-voltage motor control centers (for example, 2.3 kV to 7.2 kV and up) use different construction (vacuum or fused contactors) and are separate products.

**Short-circuit ratings.** An MCC has a **short-circuit current rating (SCCR)** or bus bracing rating (for example, 42 kA, 65 kA, or 100 kA at 480 V), which must equal or exceed the available fault current at its location. Each unit also has its own interrupting rating, and the assembly's rating is limited by its weakest component unless the manufacturer lists a tested combination.

$$I_{sc,3\phi} = \frac{V_{LL}}{\sqrt{3}\,Z_{total}}$$

For a transformer-fed bus with an infinite source, the available fault current at the secondary is approximately:

$$I_{sc} \approx \frac{S_{kVA}\times 1000}{\sqrt{3}\,V_{LL}\,Z_{pu}}$$

where $S_{kVA}$ is the transformer rating, $V_{LL}$ is the line-to-line secondary voltage, and $Z_{pu}$ is the per-unit transformer impedance.

**Example**

A 1000 kVA, 480 V transformer with 5.75% impedance feeds an MCC (infinite source, ignoring motor contribution and conductor impedance).

$$I_{fla} = \frac{1000\times1000}{\sqrt{3}\times480} \approx 1203\ \text{A}$$



$$I_{sc} \approx \frac{1203}{0.0575} \approx 20{,}900\ \text{A}$$

**Output**

The available fault current at the transformer terminals is about 20.9 kA. Connected motors contribute additional fault current (a rule of thumb is about four to six times full-load current for induction motors, though the contribution decays quickly), and cable impedance reduces the value at remote points. A formal short-circuit study determines the final figure, and the MCC bus and every unit must be rated for it.

### Unit (Bucket) Types

| Unit Type | Description | Use |
| --- | --- | --- |
| Combination starter | Disconnect plus starter in one enclosure | Most motor loads |
| Feeder unit | Disconnect plus branch protection feeding a distribution panel or load | Panelboards, heaters, transformers |
| Main or tie unit | Incoming feeder or bus tie | Lineup source or sectionalizing |
| VFD unit | Drive with input protection (and optionally a bypass) | Speed-controlled loads |
| Soft starter unit | Reduced-voltage electronic starter | Pumps, fans, conveyors needing smooth starts |
| Intelligent / smart unit | Starter with a network-connected motor-management relay | Networked PLC control and diagnostics |
| Control or PLC unit | Houses PLC rack, power supplies, or I/O | Remote I/O or local control in the MCC |
| Spare / space | Prepared for future addition | Expansion |

#### Plug-In, Fixed, and Withdrawable Construction

- **Plug-in units.** The unit stabs onto the vertical bus through spring-loaded stabs. Power and control connections use plug-in connectors, and removal is possible with the unit disconnected.
- **Fixed-mounted units.** Large starters and feeders can be bolted in place and wired directly, without plug-in stabs.
- **Withdrawable units.** The unit moves on rails between connected, test, and disconnected positions. In the test position the control circuits work while the power circuit is isolated, which enables control checks without energizing the motor. [Inference] Naming and positions differ by manufacturer, so confirm the features of the product in use.

**Key Points**

- A unit door interlock prevents opening the door while the disconnect is ON, and prevents turning the disconnect ON while the door is open, with a defeater for authorized work.
- Withdrawing a unit under load is unsafe. De-energize and verify before withdrawing, and use the manufacturer's racking procedure.
- Shutters or barriers can cover the stabs when a unit is removed, reducing contact risk.

### Short-Circuit and Overload Protection in the Unit

Each branch has a **disconnecting means** (to isolate the unit), **short-circuit protection** (to clear faults), and **overload protection** (to protect the motor from sustained over-current). Typical combinations are listed below.

| Protection Type | Device | Notes |
| --- | --- | --- |
| Fused disconnect | Fuses plus switch | High interrupting capability, current-limiting, fuses replaced after clearing |
| Thermal-magnetic circuit breaker | Breaker with thermal and instantaneous elements | Resettable, adjustable on some models |
| Motor circuit protector (MCP) | Instantaneous-trip breaker with no thermal element | Used with a separate overload relay, listed in combination |
| Solid-state breaker | Electronic trip unit | Adjustable settings, may provide ground-fault and communication |
| Current-limiting breaker | Limits let-through energy | Higher short-circuit combination ratings |

**Sizing the branch short-circuit device.** In North America, the NEC (NFPA 70) Article 430 sets maximum branch-circuit device ratings as a percentage of motor full-load current:

| Device | Typical Maximum Rating (percent of FLA from NEC tables) |
| --- | --- |
| Inverse-time circuit breaker | 250% |
| Non-time-delay fuse | 300% |
| Dual-element (time-delay) fuse | 175% |
| Instantaneous-trip breaker (MCP) | Up to 800% (up to 1300% for some energy-efficient motors, as permitted) |

These are code maxima and starting points, subject to the allowances for motors that fail to start, and to the manufacturer's listed combinations. Use the full-load current from the NEC motor tables for branch sizing, and the nameplate current for overload sizing. Confirm values in the applicable code edition.

**Example**

A 50 hp, 460 V, three-phase induction motor has an NEC table full-load current of 65 A and a nameplate FLA of 60 A with a 1.15 service factor.

- Overload relay (service factor 1.15 or more): trip setting up to $1.25 \times 60 = 75$ A (maximum), commonly set close to nameplate FLA.
- Dual-element fuse: maximum $1.75 \times 65 = 113.75$ A, so the next standard size at or below, with allowances, is 110 A (or 125 A if the motor cannot start on 110 A, as the NEC permits).
- Inverse-time breaker: maximum $2.5 \times 65 = 162.5$ A, so 150 A is the largest standard size at or below (175 A may be permitted when needed to start the motor).

**Output**

| Quantity | Value |
| --- | --- |
| Branch device (dual-element fuse) | 110 A typical, up to 125 A where permitted |
| Branch device (inverse-time breaker) | 150 A typical |
| Overload relay setting | About 60 to 75 A |

[Inference] The values follow standard NEC multipliers, but local code amendments, motor design letter, and start-up conditions can alter results. Verify with the current code and the manufacturer's tables.

**Coordination and Type of Coordination.** IEC 60947-4-1 defines two levels of coordination between the short-circuit device and the starter after a fault:

| Type | Result After Short Circuit |
| --- | --- |
| Type 1 | Starter may be damaged and unfit for service without repair or replacement |
| Type 2 | No damage except light contact welding that is easily separated, and the starter remains fit for service |

### Starter and Drive Technologies in the MCC

| Technology | Operation | Typical MCC Use |
| --- | --- | --- |
| Full-voltage non-reversing (FVNR) | Contactor applies full voltage | Simple pumps, fans, compressors |
| Full-voltage reversing (FVR) | Two contactors, interlocked | Reversible conveyors, gates |
| Two-speed | Contactors for different speeds (separate winding or consequent pole) | Dual-speed fans |
| Reduced-voltage autotransformer | Autotransformer tap during start | Large motors with limited starting current |
| Wye-delta (star-delta) | Starts in wye, transitions to delta | Moderate starting torque loads |
| Part-winding | Starts with part of the winding | Motors designed for part-winding start |
| Soft starter | SCR modules ramp voltage | Pumps, fans, conveyors with torque control |
| VFD | Variable frequency and voltage | Speed control, energy savings, process control |

**Key Points**

- Reduced-voltage methods lower starting current and torque. The starting torque of a motor varies roughly with the square of applied voltage, so a start at 65% voltage delivers about 42% of the full-voltage starting torque ($0.65^2 \approx 0.42$).
- VFD units in an MCC require attention to heat dissipation, harmonics, and lineup arrangement, since drives generate heat and need airflow.
- The bypass contactor option on a soft starter or VFD lets the motor run across the line if the electronic device fails or after ramp completion.

#### Typical Control Circuit (FVNR)

A combination FVNR starter includes the disconnect, the contactor, the overload, a control power transformer (CPT), and pilot devices.

```mermaid
flowchart LR
    A["Incoming 3-phase bus"] --> B["Unit disconnect and short-circuit protection"]
    B --> C["Contactor (M)"]
    C --> D["Overload relay (OL)"]
    D --> E["Motor"]
    A --> F["Control power transformer (CPT)"]
    F --> G["Control circuit: stop, start, OL contact, M seal-in"]
    G --> C
    G --> H["Auxiliary contacts to PLC inputs: running, tripped"]
    I["PLC output (run command)"] --> G
```

**Control power.** A CPT (for example, 480 V to 120 V) in each unit provides isolated control voltage, with a primary fuse and secondary protection. Some designs use a common control power source feeding all units through the vertical wireway or a 24 VDC supply for PLC-interface circuits. Check each CPT's size for the coil inrush and any additional devices.

### Motor Protection and Monitoring Devices

| Device | Function |
| --- | --- |
| Bimetallic or eutectic overload relay | Basic thermal overload protection |
| Electronic overload relay | Adjustable trip class, phase-loss, ground-fault, jam, and underload detection, plus communication |
| Motor protection relay or motor management relay | Comprehensive protection with thermal model, starts-per-hour, current and voltage monitoring, and fieldbus data |
| Ground-fault relay and zero-sequence CT | Detects leakage to ground |
| Thermistor (PTC) relay | Responds to embedded motor winding temperature |
| Phase-loss / phase-reversal relay | Detects an incorrect or missing supply phase |
| Surge protective device | Limits transient voltages |

**Overload trip class.** The trip class indicates the maximum time for the overload to trip at 600% of its setting:

| Class | Maximum Trip Time at 600% | Typical Use |
| --- | --- | --- |
| 10 | 10 s | Fast-heating motors, hermetic compressors, submersible pumps |
| 20 | 20 s | Common general-purpose industrial motors |
| 30 | 30 s | Heavy-inertia loads with long start times |

**Thermal model.** Electronic relays estimate motor heating from current. A simplified thermal capacity model is:

$$\theta(t+\Delta t) = \theta(t) + \frac{\Delta t}{\tau}\left[\left(\frac{I}{I_{FLA}}\right)^2 - \theta(t)\right]$$

where $\theta$ is the normalized thermal state (1.0 at the trip limit in the simplified form), $\tau$ is the thermal time constant, and $I/I_{FLA}$ is the per-unit current. The relay trips when the thermal state reaches its limit. [Inference] Actual models include separate heating and cooling constants and negative-sequence terms, and they vary by product.

**Key Points**

- An overload relay protects the motor and its branch conductors from sustained overcurrent. It does not protect against short circuits, which are the job of the branch device.
- Smart overload relays can be set to alarm before they trip, giving the PLC time to react.
- Motor cooling at low speed (on VFDs) and ambient temperature changes the safe settings, and some relays account for them.

### Control Interface to the PLC

#### Hardwired Interface

The classic MCC-to-PLC connection uses discrete signals. A typical unit interfaces as follows:

| Signal | Direction | Description |
| --- | --- | --- |
| Run command | PLC → MCC | Output closes an interposing relay or the starter control circuit |
| Running status | MCC → PLC | Auxiliary contact on the contactor |
| Overload or fault | MCC → PLC | Contact from the overload relay (usually fail-safe, closed when healthy) |
| Hand-Off-Auto position | MCC → PLC | Selector position, so the PLC knows if the unit is under its control |
| Remote / ready | MCC → PLC | Unit connected, disconnect ON, and control power present |
| Analog reference and feedback | Both | For soft starters or VFDs |

**Hand-Off-Auto (HOA) selector.** The "Hand" position runs the motor locally regardless of the PLC, "Off" stops it, and "Auto" lets the PLC command it. Always bring the HOA position into the PLC as an input, so the program does not report faults or loss of control for a unit in Hand or Off.

**Design guidance for hardwired MCC interfaces:**

- **Fail-safe wiring.** Wire stop, overload, and permissive contacts as normally-closed in series so a broken wire stops the motor.
- **Interposing relays.** Use interposing relays to isolate PLC outputs from 120 VAC coil circuits and to handle inrush.
- **Terminal blocks.** Land all PLC connections at the unit's or section's terminal blocks for each wire, and use the manufacturer's numbering.
- **Segregation.** Keep 24 VDC and PLC wiring away from power cables, and keep these signals in a wireway segregated from line-voltage control wiring.

#### Networked Interface (Intelligent MCC)

Intelligent MCCs replace most of the control wiring with a network that connects each unit's electronic overload relay, soft starter, or drive to the PLC. Commonly used networks include EtherNet/IP, PROFINET, Modbus TCP, Modbus RTU, DeviceNet, and PROFIBUS DP. The first three are the most common in new work, while the older networks remain in installed plants.

Information available over the network typically includes:

| Category | Data |
| --- | --- |
| Control | Run forward, run reverse, fault reset, speed reference (drives) |
| Status | Ready, running, tripped, warning, local/remote |
| Measurements | Phase currents, average current as a percent of FLA, voltage, power, power factor, energy |
| Thermal | Motor thermal capacity used, time to trip, starts-per-hour counters |
| Diagnostics | Trip cause, trip history, run hours, number of starts |
| Configuration | Trip class, FLA setting, protection limits |

**Key Points**

- Network connectivity reduces wiring and adds diagnostics, but it makes the control of each motor depend on the network and on the correct addressing and configuration of each device.
- Define the unit's response to network loss in its configuration (stop, hold, or fault), and keep the emergency stop and safety functions hardwired or on a certified safety network.
- Configure the node addresses and device names based on the MCC section and bucket location, so that a field technician can map a unit to its network identity.

#### Network Architecture and Topology

```mermaid
flowchart TD
    A["PLC / Controller"] --> B["Managed Ethernet switch (control room)"]
    B --> C["MCC network switch or ring"]
    C --> D["Unit 1: electronic overload relay"]
    C --> E["Unit 2: soft starter"]
    C --> F["Unit 3: VFD"]
    C --> G["Incoming main: power meter / protective relay"]
    B --> H["SCADA / HMI / historian"]
    C --> I["Optional redundant ring link (DLR or MRP)"]
    I --> B
```

- **Star or ring.** A switch in the MCC with individual drops to each unit is a common design. A ring (Device Level Ring or Media Redundancy Protocol) adds redundancy where uptime matters.
- **Cabling.** Use shielded, industrial-rated cable. Routing within the MCC wireways must maintain the separation from power conductors that the manufacturer specifies.
- **Network segmentation.** Isolate the MCC network from the enterprise IT network, restrict access, and apply cybersecurity practice per IEC 62443, since network-connected motor controllers allow remote start and parameter changes.
- **Power supply.** Supply the network switches and devices from a reliable 24 VDC supply with proper protection, and consider backup power for critical diagnostics.

### PLC Programming for MCC Units

**Example**

The following illustrative Structured Text function block supervises one MCC starter unit that has hardwired status and HOA feedback. It handles the interlocked run command, the fault latching, the HOA awareness, and the run-feedback timeout. This code is application-level logic and not a safety function.

```iecst
FUNCTION_BLOCK FB_MccStarter
VAR_INPUT
    AutoRunReq     : BOOL;     (* process request to run the motor *)
    Permissive_OK  : BOOL;     (* process interlocks and safety circuit healthy *)
    ResetReq       : BOOL;     (* operator fault reset *)
    FB_Running     : BOOL;     (* contactor auxiliary contact, TRUE = motor running *)
    FB_Healthy     : BOOL;     (* overload and protection contact, TRUE = healthy *)
    FB_AutoSel     : BOOL;     (* HOA selector in Auto position *)
    FB_HandSel     : BOOL;     (* HOA selector in Hand position *)
    FB_UnitReady   : BOOL;     (* disconnect ON, control power present *)
    StartTimeout   : TIME := T#5s;   (* time allowed for run feedback after command *)
    StopTimeout    : TIME := T#5s;   (* time allowed for feedback to drop after stop *)
END_VAR
VAR_OUTPUT
    RunCmd         : BOOL;     (* PLC output to the unit *)
    Running        : BOOL;
    Faulted        : BOOL;
    InHand         : BOOL;
    Available      : BOOL;     (* unit can be started from the PLC *)
    Alarm          : INT;      (* 0 none, 401 protection trip, 402 no run feedback, 403 fails to stop, 404 unit not ready *)
    StartCount     : UDINT;
    RunHours       : REAL;
END_VAR
VAR
    tStart         : TON;
    tStop          : TON;
    tHours         : TON;
    rtRunning      : R_TRIG;
    rtReset        : R_TRIG;
    FaultLatch     : BOOL;
    AlarmLatch     : INT;
    ScanAccum      : REAL;
END_VAR

rtReset(CLK := ResetReq);
rtRunning(CLK := FB_Running);

InHand    := FB_HandSel;
Available := FB_AutoSel AND FB_UnitReady AND FB_Healthy AND (NOT FaultLatch);
Running   := FB_Running;

(* Run command is issued only when the unit is available and permissives are OK *)
RunCmd := AutoRunReq AND Permissive_OK AND Available;

(* Supervision applies only when the PLC controls the unit (Auto) *)
tStart(IN := RunCmd AND (NOT FB_Running), PT := StartTimeout);
tStop(IN := (NOT RunCmd) AND FB_Running AND FB_AutoSel, PT := StopTimeout);

IF FB_AutoSel AND (NOT FB_Healthy) AND FB_UnitReady THEN
    FaultLatch := TRUE;
    AlarmLatch := 401;
ELSIF tStart.Q THEN
    FaultLatch := TRUE;
    AlarmLatch := 402;
ELSIF tStop.Q THEN
    FaultLatch := TRUE;
    AlarmLatch := 403;
END_IF;

IF FB_AutoSel AND (NOT FB_UnitReady) AND AutoRunReq THEN
    Alarm := 404;                          (* informational: requested but unit not ready *)
ELSE
    Alarm := AlarmLatch;
END_IF;

(* Reset requires the fault condition to be cleared and no active run request *)
IF rtReset.Q AND FB_Healthy AND (NOT AutoRunReq) THEN
    FaultLatch := FALSE;
    AlarmLatch := 0;
END_IF;

Faulted := FaultLatch;

(* Run statistics *)
IF rtRunning.Q THEN
    StartCount := StartCount + 1;
END_IF;
tHours(IN := FB_Running, PT := T#1h);
IF tHours.Q THEN
    tHours(IN := FALSE);                   (* restart the one-hour interval *)
    RunHours := RunHours + 1.0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Situation | Result |
| --- | --- |
| Auto selected, permissives OK, run requested | RunCmd energizes; Running reported when feedback arrives |
| Selector in Hand | Available is FALSE; no supervision alarms; InHand TRUE |
| Overload trips while in Auto | Faulted TRUE with Alarm 401; RunCmd drops |
| No run feedback within 5 s | Alarm 402 latched (contactor failure, wiring fault, or lost control power) |
| Motor keeps running after the command drops | Alarm 403 (welded contactor or wiring fault); investigate before restart |
| Reset pressed while the request is still active | Reset ignored until the run request is removed |

**Key Points**

- Supervision timers catch failures that a protective trip contact does not: failed contactors, lost control power, and welded contacts.
- Limit starts per hour. Many motors permit only a few starts per hour, and repeated start attempts overheat the winding. The PLC should add an anti-recycle lockout where needed.
- Keep one function block instance per motor and expose a small set of tags to the HMI and the rest of the program.

#### Starts-Per-Hour Lockout

A simple rolling-window check can limit starts. For a motor limited to $N_{max}$ starts per hour, the minimum average spacing is:

$$t_{min} = \frac{3600}{N_{max}}\ \text{seconds}$$

For $N_{max}=6$, the minimum average spacing is 600 s (10 minutes). Many designs enforce a fixed lockout after each stop of about this length, or use the motor manufacturer's guidance (including limits on consecutive cold and hot starts) and the thermal model in an electronic relay.

### Power Quality and Thermal Considerations

#### Heat in the Lineup

Heat from contactors, drives, and bus connections raises the internal temperature. Overloaded or poorly ventilated sections shorten component life and can nuisance-trip electronics.

- Check the manufacturer's section and lineup derating, especially for VFD and soft starter units, which dissipate heat even while running.
- Maintain required clearances and ventilation in the electrical room, and consider cooling or air conditioning for dense VFD lineups.
- Monitor temperature in critical lineups with a thermal sensor connected to the PLC where practical.

#### Harmonics and Drives

VFDs with diode rectifier front ends draw non-sinusoidal current. Several drives on one bus raise the voltage distortion. Mitigation options include line reactors or DC chokes, 12- or 18-pulse front ends, passive or active harmonic filters, and active front end drives. Harmonic limits at the point of common coupling are commonly assessed against IEEE 519 or IEC 61000-3-12. [Inference] The degree of mitigation needed depends on the ratio of drive load to the available short-circuit capacity and on site requirements.

#### Voltage Drop and Starting

Large motors starting across the line draw about 6 to 8 times full-load current (locked-rotor current varies by design letter), which can pull down the bus voltage and cause nuisance trips, contactor dropout, or PLC resets. Use reduced-voltage starting, soft starters, or VFDs for large motors, and supply PLC and control power from a stable source.

### Arc Flash and Electrical Safety

MCCs are a recognized arc-flash hazard because the energized bus and units are within reach of workers.

- **Incident energy and labeling.** An arc-flash study (IEEE 1584) determines incident energy and the boundaries at each lineup location. NFPA 70E and NEC 110.16 require appropriate labeling of equipment likely to require examination, adjustment, servicing, or maintenance while energized, where applicable.
- **Arc-resistant construction.** Some MCCs are tested to direct arc energy and gases away from personnel through plenums or vents. Their performance applies only with doors closed and the installation conditions (ceiling height, relief path) stated by the manufacturer.
- **Reducing arc-flash exposure:**
  - Fully insulated and barriered buses and shutters.
  - Remote racking and remote operation of units.
  - Maintenance mode or fast-trip settings on upstream breakers, which reduce clearing time during work.
  - Current-limiting fuses or breakers, and arc-flash relays that sense light and current to trip in milliseconds.
  - Infrared windows so thermography can be performed with the doors closed.
- **Lockout/tagout.** De-energize, lock out, test for absence of voltage, and apply grounding where required before working. Local disconnects do not always isolate the vertical bus and the unit's line-side stabs, so confirm the isolation scope for each task.
- **Residual energy.** Capacitors in VFD units stay charged after de-energizing. Follow the manufacturer's discharge time and verify zero voltage before touching.
- **Control power backfeed.** A unit can remain energized from external control power sources (for example, PLC outputs and 120 VAC from another circuit). Identify and isolate all sources.

### Selection and Specification

**Example**

A water treatment plant needs an MCC for twelve pumps and fans. The following sequence illustrates the specification process:

1. **Load list.** Record each motor's horsepower or kW, voltage, FLA, service factor, duty, starting method, and control type.
2. **Starter technology.** Assign FVNR to small constant-speed loads, soft starters to large pumps needing smooth ramping, and VFDs to process-controlled flow.
3. **Bus and short-circuit rating.** Determine the available fault current, and specify bus bracing and unit ratings that meet or exceed it, with a margin for future changes.
4. **Bus ampacity.** Sum the connected load with demand factors, add the largest-motor start, and select the horizontal bus rating with expansion margin.
5. **Construction.** Choose the NEMA class and type (or IEC form), enclosure rating, and arc-resistance level.
6. **Control interface.** Decide between hardwired, networked (intelligent), or mixed, and define the network type, topology, and device naming.
7. **Spares and space.** Reserve spare units and bus extension capability.
8. **Environment and installation.** Define the ambient temperature, altitude, contamination, seismic requirements, and the cable entry (top or bottom).
9. **Documentation.** Require drawings, wiring diagrams, bills of materials, test reports, and device configuration files.

**Output**

| Specification Item | Illustrative Outcome |
| --- | --- |
| System voltage | 480 V, 3-phase, 60 Hz |
| Bus rating | 800 A horizontal, 300 A vertical (to be confirmed by load calculation) |
| Short-circuit rating | At least the study value (for example, 65 kA if the available fault current is below that value) |
| Enclosure | NEMA Type 12 in the pump room, with indoor ventilation requirements |
| Control | Class II, Type B (or manufacturer equivalent) with EtherNet/IP intelligent overload relays |
| Units | 8 FVNR, 2 soft starter, 2 VFD, 1 feeder, 2 spares |

[Inference] The outcome figures are illustrative. The load study and short-circuit study determine the real values.

### Installation and Commissioning

#### Installation Practice

- **Foundation and handling.** Install on a level pad or channel sills as specified. Lift using the designated lifting points, since sections are heavy and top-heavy.
- **Alignment and bus splicing.** Align sections and tighten the bus splice bolts to the specified torque. Improper torque is a common cause of overheating.
- **Grounding.** Connect the ground bus to the plant grounding system, and bond all sections together.
- **Cable entry.** Use the planned entry, seal openings against dust and moisture, and maintain the cable bending radii.
- **Working clearance.** Keep the NEC (or applicable code) working space in front of the lineup, and provide the required egress.

#### Commissioning Checklist

- Inspect for shipping damage, loose hardware, and correct unit and component labeling.
- Verify all bus connections and splice torque values, and check the grounding continuity.
- Perform insulation resistance (megger) tests on the bus and on motor circuits, following the manufacturer's test voltage guidance and disconnecting electronics that could be damaged.
- Verify overload settings, trip classes, and protective device settings against the coordination study.
- Check control circuits with the unit in the test position (or with the load disconnected), and confirm that each interlock and the E-stop work.
- Verify the motor rotation (before coupling the load, where possible), and check each unit's CPT, fuses, and control wiring.
- For intelligent MCCs, load the device configuration, confirm node addresses and names, and verify cyclic communication and each data point end to end with the PLC.
- Test communication-loss behavior by disconnecting the network cable, and verify that each unit reaches its defined safe state.
- Test the HOA selectors, auxiliary contact feedback, and alarms in the PLC.
- Record the as-found and as-left settings, and perform thermography once energized and under load.

### Maintenance and Diagnostics

| Task | Typical Purpose | Notes |
| --- | --- | --- |
| Infrared thermography | Finds hot connections and overloaded components | Perform under load, and use IR windows or follow arc-flash procedures |
| Bus connection and torque checks | Prevent loose-connection heating | Follow the manufacturer's intervals and torque values |
| Contactor inspection | Contact wear, pitting, coil condition | Replace per wear indication or operations count |
| Cleaning | Dust and contamination control | De-energized, with an approved vacuum and dry methods |
| Protective device testing | Verifies trip performance | Test breakers and relays per NETA or manufacturer guidance |
| Fan and filter service | Keeps drive cooling effective | Replace filters and fans on a schedule |
| Firmware and configuration backup | Restores intelligent devices | Store configurations under version control |
| Spare parts management | Reduces repair time | Keep common contactors, relays, fuses, and plug-in connectors |

**Condition monitoring with the PLC.** Intelligent MCCs allow the PLC or a monitoring system to trend motor current, thermal capacity used, starts and hours, voltage unbalance, and ground-fault current. Rising current at constant load can indicate mechanical wear or blockage, and rising thermal use points to excessive starts or a cooling problem. Unbalance and phase loss indicate supply or connection problems.

Voltage unbalance is commonly computed as:

$$\%\,\text{unbalance} = \frac{\max\left|V_{ph}-V_{avg}\right|}{V_{avg}}\times 100$$

Because even a few percent of unbalance can cause a disproportionately larger current unbalance and extra motor heating, motor manufacturers and standards (such as NEMA MG 1) recommend derating or correcting an unbalance above about 1%. Verify the current guidance for the motors in use.

### Troubleshooting

| Symptom | Likely Causes | Corrective Actions |
| --- | --- | --- |
| Motor will not start from the PLC | HOA not in Auto; unit disconnect OFF; control fuse or CPT open; overload tripped; permissive missing; PLC logic lockout | Check the HOA position and the unit status inputs, CPT fuses, and the overload indicator |
| Motor starts in Hand but not in Auto | PLC output not energized; interposing relay faulty; wiring or terminal fault; PLC interlock | Test the PLC output and the interposing relay, and check the terminal wiring |
| Contactor chatters | Low control voltage; undersized CPT; poor connection; dirty or damaged coil | Measure the coil voltage during pull-in, and check the CPT rating and connections |
| Overload trips repeatedly | Mechanical overload; wrong setting; voltage unbalance; failed bearings; too many starts | Measure the current in all phases, check the settings and the mechanical load, and check the supply |
| Branch breaker or fuse opens | Short circuit or ground fault; motor winding failure; locked rotor; wrong device rating | Isolate and test the cable and motor (insulation resistance), and inspect for damage before reclosing |
| Unit hot or discolored | Loose connection; overloaded unit; poor ventilation; failing contactor | De-energize, inspect, clean, and re-torque; verify the ratings and cooling |
| No run feedback alarm with the motor running | Failed auxiliary contact; wiring fault; PLC input fault | Check the auxiliary contact and wiring, and the input module |
| Network device drops out | Duplicate address; cable or connector fault; switch problem; excessive noise; configuration mismatch | Check the address, cabling, shields, and the switch port status |
| PLC resets or acts erratically during large motor starts | Bus voltage dip; noise on control wiring; insufficient control power supply | Check the supply and the power quality, use reduced-voltage starting, and improve the segregation and filtering |
| VFD unit overheats | Blocked airflow; high ambient temperature; section derating; fan failure | Check the cooling, the filters, and the lineup spacing and arrangement |
| Unit cannot be inserted or withdrawn | Disconnect not OFF; interlock engaged; bent stabs; misalignment | Verify the OFF position, and inspect the stabs and rails following the manufacturer's procedure |

**Conclusion**

A motor control center combines power distribution, motor starting, protection, and control interfacing in one organized assembly. Good MCC design starts from the load list, available fault current, and starting method, and it requires correct bus and unit ratings, coordination between short-circuit and overload devices, and attention to heat, harmonics, and arc-flash safety. PLC integration can be hardwired or networked, and in both cases the program should supervise feedback, respect the HOA selector, handle faults and communication loss in a defined way, and leave safety functions independent of standard control. Careful commissioning, documentation, and condition monitoring keep the lineup reliable over its service life.

**Related Topics**

- Intelligent MCC network design and device configuration management
- Arc-flash studies, incident energy reduction, and arc-resistant lineups
- Short-circuit and protective device coordination studies
- Soft starter and VFD bypass arrangements
- Motor management relays and thermal model settings
- Remote racking, remote operation, and maintenance switch practice
- Medium-voltage motor control and starters
- Harmonic analysis and mitigation for drive-heavy lineups
- Power monitoring and energy management through MCC data
- Thermographic inspection and predictive maintenance programs