## Automotive Manufacturing


### Introduction and Industry Context

Automotive manufacturing is one of the largest and most demanding consumers of Programmable Logic Controllers (PLCs). A vehicle assembly plant combines high-volume discrete manufacturing (stamping, welding, assembly), continuous and batch processes (paint, fluids, heat treatment), and heavy logistics (conveyors, automated guided vehicles, sequencing) in one facility. The control system must sustain a fixed production rhythm, typically one vehicle every 45 to 90 seconds on a main line, while handling mixed-model production, strict quality traceability, and functional safety.

**Key Points**

- Production is paced by **takt time**: the PLC logic in every station is built around completing its work within the takt window.
- Lines are **mixed-model**: different body styles, colors, and option sets travel down the same line in an arbitrary sequence, so PLC programs are data-driven rather than hard-coded per model.
- Every vehicle is **individually tracked** (VIN, body ID, or sequence number) from the first weld to the shipping yard.
- Control systems are heavily **standardized**: OEMs publish controls standards (naming conventions, fault handling, mode logic, safety architectures) that integrators must follow. These differ between OEMs and plants.
- Downtime is extremely expensive. Control design prioritizes **fast diagnostics**, **recoverability**, and **maintainability** over elegance.

### Plant Process Flow

A conventional vehicle plant is organized into shops, each with distinct control characteristics.

```mermaid
flowchart LR
    A["Press Shop - Stamping"] --> B["Body Shop - Body in White"]
    B --> C["Paint Shop - E-coat, Sealer, Basecoat, Clearcoat"]
    C --> D["Trim, Chassis and Final Assembly"]
    D --> E["End of Line - Test and Audit"]
    E --> F["Shipping Yard and Logistics"]
    P["Powertrain - Engine, Transmission, e-Drive"] --> D
    BAT["Battery Pack Assembly - EV"] --> D
    SUP["Supplier Sequenced Parts - Seats, Cockpit, Wheels"] --> D
```

| Shop | Primary Function | Dominant Control Concerns |
| --- | --- | --- |
| Press shop | Stamps sheet metal into panels (doors, hoods, fenders, floor panels) | Press and die safety, tonnage monitoring, transfer or robot synchronization, die change, coil and blank handling |
| Body shop (Body in White, BIW) | Joins panels into a body structure by spot welding, laser welding, adhesive bonding, riveting, hemming | Robot cells, weld controllers, fixture clamping, geometry accuracy, vision measurement, high I/O density |
| Paint shop | Cleans, coats, seals, paints, and cures the body | Conveyor tracking, oven and booth temperature and airflow, color change, explosion-protection zones, long process queues |
| Trim, Chassis, Final (TCF) | Installs interior, glass, wiring, powertrain, wheels, fluids | Line tracking, torque tools, poka-yoke, sequencing, operator interaction, AGV marriage (decking) |
| Powertrain | Machines and assembles engines, transmissions, e-motors | Transfer-line machining, leak and pressure testing, cold and hot test, traceability by serial number |
| End of Line (EOL) | Verifies electrical, fluid, driving, and ADAS functions | Diagnostic communication, ECU flashing, dynamometer and calibration stations, audit data capture |
| Battery (EV plants) | Assembles cells, modules, and packs | Laser welding, torque and bonding records, leak and high-voltage insulation test, thermal management |

### Control System Architecture

Most plants follow the ISA-95 hierarchy, with PLCs at Level 1 and supervisory, MES, and ERP systems above them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Automotive Plant Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Automotive Plant Control Architecture (svg_diagram)</text>
<rect x="40" y="40" width="460" height="50" rx="6" fill="#dbe9f6" stroke="#2f5d8a" />
<text x="270" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 4: ERP, Order Management, Production Planning</text>
<rect x="40" y="100" width="460" height="50" rx="6" fill="#e3f1df" stroke="#3f7a3a" />
<text x="270" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 3: MES, Vehicle Tracking, Quality, Andon Server</text>
<rect x="40" y="160" width="460" height="50" rx="6" fill="#fdf0d5" stroke="#b07a10" />
<text x="270" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 2: SCADA, HMI Panels, Line Supervisory</text>
<rect x="40" y="220" width="460" height="50" rx="6" fill="#f9dede" stroke="#a33a3a" />
<text x="270" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 1: PLCs, Safety PLCs, Robot Controllers, Drives</text>
<rect x="40" y="280" width="460" height="50" rx="6" fill="#ece3f5" stroke="#6a4a8c" />
<text x="270" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 0: Sensors, Actuators, Weld Timers, Torque Tools, I/O</text>
<text x="515" y="70" font-family="Arial, sans-serif" font-size="12" fill="#333333">Business network</text>
<text x="515" y="130" font-family="Arial, sans-serif" font-size="12" fill="#333333">Plant network: SQL, OPC UA</text>
<text x="515" y="190" font-family="Arial, sans-serif" font-size="12" fill="#333333">Cell network: Ethernet</text>
<text x="515" y="250" font-family="Arial, sans-serif" font-size="12" fill="#333333">PROFINET, EtherNet/IP</text>
<text x="515" y="310" font-family="Arial, sans-serif" font-size="12" fill="#333333">IO-Link, discrete I/O</text>
</svg>

#### Typical Controller Roles

- **Line or zone PLC**: coordinates conveyors, tracking, and station handshakes across a section of the line.
- **Station or cell PLC**: controls one workstation (clamps, tooling, sensors, and interfaces to a robot or tool controller).
- **Safety PLC or safety-rated controller**: handles emergency stops, guard doors, light curtains, and robot zone safety. It is often integrated into the same CPU family as a safety task, or a separate safety controller.
- **Robot controllers**: execute motion programs and are triggered by the PLC through a standardized I/O or fieldbus handshake.
- **Dedicated process controllers**: weld controllers, torque controllers, vision systems, and dispense (sealer or adhesive) controllers act as intelligent devices under PLC supervision.

#### Common Platforms

PLC platform choice depends on the OEM, region, and legacy base. [Inference] Siemens (S7-1500 with TIA Portal), Rockwell Automation (ControlLogix and GuardLogix with Studio 5000), Mitsubishi Electric (iQ-R series), Omron, Beckhoff (TwinCAT), and B&R are all widely seen in automotive plants. Specific plant and OEM standards dictate which are permitted.

#### Industrial Networks

| Network | Typical Use in Automotive | Notes |
| --- | --- | --- |
| PROFINET (RT/IRT) | I/O, drives, robots, safety through PROFIsafe | Common in European and Asian plants |
| EtherNet/IP | I/O, drives, robots, safety through CIP Safety | Common in North American plants |
| CC-Link IE | I/O and motion in Japanese-origin lines | Typical with Mitsubishi platforms |
| EtherCAT | Motion, high-speed I/O, test benches | Common with Beckhoff and servo-heavy machines |
| IO-Link | Smart sensors, valve terminals, tool-level diagnostics | Point-to-point under a master module |
| OPC UA | PLC-to-MES, PLC-to-cloud, vendor-neutral data models | Supports secure, structured data exchange |
| MQTT | Lightweight telemetry to IIoT platforms | Typically via gateway or PLC library |
| CAN, LIN, DoIP | Vehicle-side diagnostics and ECU programming at EOL | Via gateway interfaces to the vehicle |

### Press Shop Control

The press shop converts coil steel or aluminum into formed panels using large mechanical, hydraulic, or servo presses arranged in lines.

#### Control Functions

- **Press line synchronization**: tandem presses are coordinated so that transfer systems or robots can move a panel from one die to the next without collision. Press angle (crank position) is exchanged as a handshake signal, and motion windows are defined by press angle ranges.
- **Tonnage and force monitoring**: strain sensors on press uprights report forces. The PLC compares them to limits per die and trips on overload or abnormal signature changes.
- **Die management**: die ID is read (RFID or barcode) and checked against the expected product. Die clamping, shut height, cushion pressure, and transfer fingers are loaded from recipes.
- **Blank handling and destacking**: vision or sensors verify blank presence, double-blank detection (via ultrasonic or inductive sensors), and orientation.
- **Quick die change (QDC)**: sequenced automation of die carts, clamps, and moving bolsters to minimize changeover time.

#### Safety Considerations

Presses are among the highest-hazard machines in the plant. Safety architectures commonly include light curtains with certified stopping-time monitoring, two-hand control, guard interlocks, die-area access gating, and safe monitoring of the press motion (for example, safe stop and safe overrun checks). Applicable standards include ISO 16092 (machine tool presses) and regional standards such as ANSI B11.1 (mechanical power presses) and EN 693 (hydraulic presses). Required performance level depends on a documented risk assessment, and high levels (PL d to PL e) are common.

### Body Shop (Body in White) Control

The body shop is typically the most automated area: hundreds of robots weld, seal, and handle panels.

#### Station Types

- **Framing station**: locates floor, side frames, and roof in a geometry fixture to establish the body's dimensional integrity.
- **Welding stations**: resistance spot welding (RSW), MIG/MAG, laser welding, stud welding, and riveting.
- **Hemming**: folds and joins door, hood, and trunk panel edges.
- **Adhesive and sealer application**: structural adhesive and seam sealing, with bead inspection using vision.
- **Measurement stations**: inline laser or vision systems measure gaps, flush, and critical points.
- **Respot and finesse lines**: add welds and finish sub-assemblies.

#### Fixture and Clamp Control

Pneumatic or servo clamps hold panels at defined locating points. The PLC verifies clamp open and closed states via proximity or magnetic reed sensors before robots may enter or weld. Typical logic includes:

- Clamp sequence interlocks (clamp A before clamp B)
- Part-present and part-correct verification
- Clamp timeout supervision (alarm if a clamp does not reach position within a time limit)
- Pallet or skid model recognition (via RFID or coded sensors) so the correct fixture set is used

#### Robot to PLC Interface

PLCs and robots communicate through a standardized handshake so that PLC logic remains robot-vendor independent.

| Direction | Signal | Meaning |
| --- | --- | --- |
| PLC to Robot | System Ready / Enable | Safety OK and station permits motion |
| PLC to Robot | Job Select (binary or BCD) | Selects robot program for the current model |
| PLC to Robot | Start Cycle | Initiates job when part is clamped and verified |
| PLC to Robot | Hold / Stop | Pauses motion |
| PLC to Robot | Fault Reset | Acknowledges and clears recoverable faults |
| Robot to PLC | In Home | Robot is at home position (permits conveyor or part movement) |
| Robot to PLC | Cycle Running | Program is executing |
| Robot to PLC | Cycle Complete | Job done, part may be released |
| Robot to PLC | Fault / Warning | Robot error state |
| Robot to PLC | Zone Request / Zone Clear | Interference zone management with neighboring robots |

[Inference] Signal names and bit layouts vary by robot vendor and OEM specification, so this table illustrates the pattern rather than a universal map.

#### Resistance Spot Welding Control

A weld controller (timer) regulates welding current, time, and electrode force for each spot. The PLC selects the weld schedule per spot and model, triggers welding when the robot reports the gun is closed, and monitors results.

The heat generated at a weld nugget follows Joule heating:

$$Q = I^{2} R t$$

where $I$ is the welding current, $R$ is the effective resistance of the weld interface, and $t$ is the weld time.

Illustrative parameters for steel spot welding are currents of several to over ten kiloamperes, weld times in the hundreds of milliseconds or fewer, and electrode forces of a few kilonewtons. Real schedules are set by weld engineering for the material stack, coating, and quality specification.

Typical PLC responsibilities:

- Weld schedule selection by spot ID and body model
- Weld-complete and weld-fault handling (no current, low current, expulsion, stuck gun)
- Weld counting and **tip dressing** requests, which dress the electrode tips after a defined number of welds
- Stepper (current stepping) to compensate electrode wear
- Logging each weld's results to the MES for traceability

#### Geometry and Quality

Vision or laser sensors measure dimensional points on the body. The PLC or a measuring controller compares them to tolerances, then flags out-of-tolerance bodies and may adjust process parameters or alert maintenance. Trends are tracked using statistical process control.

### Paint Shop Control

The paint process is a long, sequential, conveyorized chain with strict environmental conditions.

#### Process Stages

1. **Pretreatment and e-coat**: dip tanks with chemical bath control (temperature, concentration, conductivity).
2. **Sealer and underbody coating**: robotic dispensing, with bead presence verification.
3. **Primer or surfacer (where applicable)** and **basecoat / clearcoat**: robotic bell or atomizer applicators in booths.
4. **Ovens**: multi-zone heated tunnels that cure the coats.
5. **Inspection and repair**: automated or manual inspection and spot repair.

#### Control Characteristics

- **Conveyor tracking**: bodies ride on skids and carriers. The PLC tracks position using encoders or sensors so that robots and dispensers can follow the moving body.
- **Oven control**: multiple zones controlled by PID loops. Setpoints follow the cure profile for the paint system. Illustrative cure temperatures are on the order of 140 to 190 degrees Celsius, but they depend on the coating chemistry.
- **Booth air control**: supply and exhaust airflow, booth pressure, temperature, and humidity are held in tight bands to maintain finish quality.
- **Color change**: valve sequences and flushing cycles managed by the PLC with quick sequence timing and minimal waste.
- **Explosion protection**: paint booths and mix rooms are classified hazardous areas (for example, ATEX zones in Europe or Class/Division areas in North America). Intrinsically safe or purged equipment is used, and the PLC handles purge timers and interlocks.
- **Energy management**: ovens are major energy consumers, so burner management, heat recovery, and energy monitoring are significant PLC functions. Burner safety is usually handled by dedicated burner management systems compliant with applicable standards.

#### PID Temperature Control Example

A basic discrete PID relation used in oven zone control is:

$$u(t) = K_p e(t) + K_i \int_{0}^{t} e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

where $e(t)$ is the temperature error (setpoint minus measured value). Most PLC platforms supply a PID instruction or function block with anti-windup and auto-tuning. Behavior and tuning options vary by platform.

### Trim, Chassis, and Final Assembly (TCF) Control

TCF involves the highest manual content, so the control system focuses on guiding operators, verifying work, and keeping the line moving.

#### Line Types

- **Continuous moving conveyors** (including slat, overhead, and floor-mounted chain systems)
- **Indexing lines** (stop-and-go)
- **Skillet conveyors** and **AGVs / AMRs** for flexible stations
- **Power and free** conveyors for buffered flow

#### Core Control Functions

- **Line tracking**: positions of every body are known at all times through encoders and sensors.
- **Sequence and build data**: the PLC receives or looks up the build sheet (model, options, destination) for each vehicle and passes it to stations, tool controllers, and operator displays.
- **Torque tool integration**: electric nutrunners are controlled through a tool controller. The PLC supplies the program number and an enable signal, then receives results (OK/NOK, torque, angle) for quality records.
- **Poka-yoke (error proofing)**: confirms the right part, the right fastener, and the right sequence using barcode scanners, sensors, vision, and tool results.
- **Marriage (decking)**: aligns the powertrain or battery with the body, often via AGV or lifting carrier synchronized with the moving line.
- **Fluid fill stations**: brake, coolant, washer, refrigerant, and fuel fills with volume and pressure verification, and leak detection.
- **Vision-guided assembly**: windshield and glass installation, cockpit placement, and door fitting often use camera guidance.
- **Andon and line stop**: operators pull cords or press buttons to signal problems. Zones are stopped according to the plant's stop strategy.

#### Takt Time and Line Speed

Takt time sets the production pace:

$$T_{takt} = \frac{T_{available}}{D_{customer}}$$

where $T_{available}$ is the productive time in a period and $D_{customer}$ is the demand (vehicles) in that period.

**Example**

Two shifts per day, each 480 minutes with 30 minutes of breaks, give:

$$T_{available} = 2 \times (480 - 30) \times 60 = 54000 \text{ s}$$

With a demand of 900 vehicles per day:

$$T_{takt} = \frac{54000}{900} = 60 \text{ s}$$

**Output**

- Takt time: 60 seconds per vehicle
- Jobs per hour (JPH): $3600 / 60 = 60$
- If the line pitch (distance between consecutive vehicles) is 6 m, the conveyor speed is $6 / 60 = 0.1$ m/s, or 6 m/min.

#### Encoder Scaling for Conveyor Tracking

Tracked position is derived from encoder counts:

$$x = N \cdot k, \quad k = \frac{\pi D}{4 \cdot PPR \cdot i}$$

where $N$ is the accumulated count, $D$ is the drive roller diameter, $PPR$ is the encoder pulses per revolution (the factor 4 accounts for quadrature decoding), and $i$ is the gearbox ratio.

**Example**

For $D = 100$ mm, $PPR = 1024$, and $i = 10$:

$$k = \frac{\pi \times 100}{4 \times 1024 \times 10} \approx 0.00767 \text{ mm/count}$$

### Powertrain and Machining Control

Engine and transmission plants rely on transfer lines and machining centers.

- **Transfer lines**: multiple stations with synchronous indexing, hydraulic or servo clamping, tool-life tracking, and chip handling.
- **Tool management**: PLCs count cycles or measure wear to schedule tool changes and prevent defective parts.
- **Leak and pressure testing**: air or helium tests with pass/fail based on pressure decay or flow thresholds.
- **Cold and hot test**: engines or transmissions are run on test stands that record torque, speed, vibration, and noise signatures.
- **Traceability**: each component serial number is linked to its process data (torque curves, test results).
- **Electric drive units**: winding, magnet insertion, stator and rotor assembly, and end-of-line electrical tests (insulation resistance, high-potential test, back-EMF).

### Battery and EV Manufacturing

Electric vehicle production adds specialized processes:

- **Cell handling and module assembly**: pick-and-place, stacking, and clamping with precise force and position control.
- **Laser welding**: busbar and tab welding with process monitoring and traceability.
- **Adhesive and thermal interface material dispensing**: volume and bead verification.
- **Torque and joining records**: every fastener is recorded for safety-critical high-voltage assemblies.
- **Leak testing**: for cooling circuits and pack enclosure ingress protection.
- **High-voltage safety tests**: insulation resistance, isolation monitoring, and high-potential tests. Test stations include interlocked enclosures and discharge verification.
- **Dry room and environmental control (cell production)**: dew point control and low-humidity environments require tight HVAC and process control integration.
- **Formation and aging (cell manufacturing)**: charge and discharge cycling with thousands of channels and traceable data.

### End-of-Line (EOL) Testing

EOL stations verify that the vehicle functions correctly before shipment.

- **Vehicle communication and flashing**: stations connect to the vehicle diagnostic interface (for example, UDS over CAN or DoIP) to read configuration, flash ECU software, and verify fault memory is clear. The PLC coordinates the sequence with a dedicated test system.
- **Dynamometer testing**: roller stands simulate driving to test the powertrain, brakes, and speedometer.
- **Alignment and headlight aiming**: laser or camera systems measure and adjust toe, camber, and light direction.
- **ADAS calibration**: camera and radar calibration requires precise target placement and vehicle positioning.
- **Water test, squeak and rattle**, and **electrical function checks**.
- **Audit and release**: results are written to the MES, and a vehicle is released only if all required tests pass.

### Vehicle Tracking and Traceability

Quality systems (such as IATF 16949) expect traceability linking vehicle, component, and process data.

#### Identification Technologies

- **Data matrix and barcode** labels on parts and bodies
- **RFID tags** on skids, carriers, and pallets
- **VIN or body-ID assignment** at a defined point in the process
- **Vision-based reading** for marked components

#### Tracking Logic in the PLC

A common approach is a **shift register** or **tracking table**: an array of records, with one record per physical position on the conveyor. When the conveyor indexes, records shift forward by one position, and new body data enters at the line entry.

**Example**

```pascal
TYPE T_BodyRecord :
STRUCT
    SeqNo       : UDINT;          // Unique production sequence number
    VIN         : STRING[17];
    ModelCode   : UINT;
    ColorCode   : UINT;
    OptionBits  : DWORD;          // Build options as bit flags
    DefectFlag  : BOOL;           // Quality flag set by upstream stations
    ReworkFlag  : BOOL;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_IndexTracking
VAR_INPUT
    iIndexDone   : BOOL;           // Conveyor completed one index
    iEntryValid  : BOOL;           // New body data available at line entry
    iEntryRecord : T_BodyRecord;   // Record from MES or sequence list
END_VAR
VAR_OUTPUT
    oRecord      : ARRAY[0..9] OF T_BodyRecord;
    oOccupied    : ARRAY[0..9] OF BOOL;
    oExitRecord  : T_BodyRecord;   // Record leaving the tracked zone
    oExitValid   : BOOL;
END_VAR
VAR
    rtIndex      : R_TRIG;
    EmptyRecord  : T_BodyRecord;   // Never written, remains zeroed
    i            : INT;
END_VAR

rtIndex(CLK := iIndexDone);

IF rtIndex.Q THEN
    // Capture the record leaving the zone
    oExitRecord := oRecord[9];
    oExitValid  := oOccupied[9];

    // Shift records forward, last position first
    FOR i := 9 TO 1 BY -1 DO
        oRecord[i]   := oRecord[i - 1];
        oOccupied[i] := oOccupied[i - 1];
    END_FOR;

    // Load new record at the entry position
    IF iEntryValid THEN
        oRecord[0]   := iEntryRecord;
        oOccupied[0] := TRUE;
    ELSE
        oRecord[0]   := EmptyRecord;
        oOccupied[0] := FALSE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

After each conveyor index, `oRecord[n]` holds the data for the body now in position $n$. Stations read their own position's record to select programs, torque parameters, or build options. Behavior depends on how the index pulse is generated. A missed or duplicate pulse corrupts tracking, so real systems add verification (sensor confirmation, body-ID re-read, and tracking correction logic).

### Station Control Logic and Mode Handling

OEM standards typically define uniform station logic so any maintenance technician can diagnose any station.

#### Operating Modes

| Mode | Purpose |
| --- | --- |
| Automatic | Normal production, full sequence and interlocks |
| Manual | Maintenance or setup, with operator-controlled individual functions and reduced interlocks |
| Semi-automatic / Step | Single-step or single-cycle execution for debugging |
| Dry cycle / Bypass | Runs without a part or process (for example, without welding) for testing |
| Reset / Home | Returns the station to a known starting condition |

#### Station State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Ready: Safety OK and Auto selected
    Ready --> Running: Part present and start permitted
    Running --> Complete: Cycle done
    Complete --> Ready: Part released
    Running --> Faulted: Fault detected
    Ready --> Faulted: Fault detected
    Faulted --> Idle: Fault cleared and reset
    Ready --> Idle: Mode change
```

**Example**

```pascal
FUNCTION_BLOCK FB_StationControl
VAR_INPUT
    iSafetyOK    : BOOL;   // Status from the safety system (not a safety signal itself)
    iAutoMode    : BOOL;
    iPartPresent : BOOL;
    iCycleDone   : BOOL;
    iFault       : BOOL;
    iFaultReset  : BOOL;
END_VAR
VAR_OUTPUT
    oState           : INT;
    oCycleActive     : BOOL;
    oStationComplete : BOOL;
END_VAR
VAR CONSTANT
    ST_IDLE     : INT := 0;
    ST_READY    : INT := 1;
    ST_RUN      : INT := 2;
    ST_COMPLETE : INT := 3;
    ST_FAULT    : INT := 9;
END_VAR

// Fault has priority over normal sequencing
IF iFault AND (oState <> ST_FAULT) THEN
    oState := ST_FAULT;
END_IF;

CASE oState OF
    ST_IDLE:
        IF iSafetyOK AND iAutoMode THEN
            oState := ST_READY;
        END_IF;

    ST_READY:
        IF NOT (iSafetyOK AND iAutoMode) THEN
            oState := ST_IDLE;
        ELSIF iPartPresent THEN
            oState := ST_RUN;
        END_IF;

    ST_RUN:
        IF iCycleDone THEN
            oState := ST_COMPLETE;
        END_IF;

    ST_COMPLETE:
        IF NOT iPartPresent THEN
            oState := ST_READY;
        END_IF;

    ST_FAULT:
        IF iFaultReset AND (NOT iFault) AND iSafetyOK THEN
            oState := ST_IDLE;
        END_IF;
END_CASE;

oCycleActive     := (oState = ST_RUN);
oStationComplete := (oState = ST_COMPLETE);
END_FUNCTION_BLOCK
```

This logic provides process sequencing only. Hazardous-energy protection must be implemented in the safety system, never solely in standard logic.

### Torque Tool Integration

Electric fastening tools are controlled by dedicated controllers that execute tightening strategies (torque control, torque-plus-angle, yield control). The PLC coordinates which program is used and records the results.

**Example**

```pascal
FUNCTION_BLOCK FB_TorqueOperation
VAR_INPUT
    iEnable      : BOOL;   // Station permits tightening
    iPSet        : INT;    // Tool program number selected for model and operation
    iToolReady   : BOOL;
    iResultNew   : BOOL;   // Pulse when a new result is available
    iResultOK    : BOOL;
    iTorque_Nm   : REAL;
    iAngle_deg   : REAL;
    iMaxRetries  : INT;    // Retries allowed by the quality specification
END_VAR
VAR_OUTPUT
    oToolEnable  : BOOL;
    oPSetSelect  : INT;
    oOpDone      : BOOL;   // Fastener tightened successfully
    oOpNOK       : BOOL;   // Retries exhausted, escalate
    oRetryCount  : INT;
    oLastTorque  : REAL;
    oLastAngle   : REAL;
END_VAR
VAR
    rtResult     : R_TRIG;
END_VAR

oPSetSelect := iPSet;
oToolEnable := iEnable AND iToolReady AND (NOT oOpDone) AND (NOT oOpNOK);

rtResult(CLK := iResultNew);

IF rtResult.Q THEN
    oLastTorque := iTorque_Nm;
    oLastAngle  := iAngle_deg;

    IF iResultOK THEN
        oOpDone := TRUE;
    ELSE
        oRetryCount := oRetryCount + 1;
        IF oRetryCount > iMaxRetries THEN
            oOpNOK := TRUE;
        END_IF;
    END_IF;
END_IF;

// Reset for the next operation when the station enable drops
IF NOT iEnable THEN
    oOpDone     := FALSE;
    oOpNOK      := FALSE;
    oRetryCount := 0;
END_IF;
END_FUNCTION_BLOCK
```

Whether retries are permitted is defined by the quality specification, since re-tightening a failed safety-critical fastener may be prohibited. Result data is normally sent to the MES together with the vehicle ID.

#### Process Capability Example

Torque results are monitored using the process capability index:

$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma}\right)$$

For a fastener with $LSL = 45$ Nm, $USL = 55$ Nm, measured mean $\mu = 50$ Nm, and standard deviation $\sigma = 1.2$ Nm:

$$C_{pk} = \frac{55 - 50}{3 \times 1.2} \approx 1.39$$

OEMs commonly specify minimum capability values (such as 1.33 or higher), but the exact threshold is specification-dependent.

### Spot Weld Counting and Tip Dress Example

```pascal
FUNCTION_BLOCK FB_TipDressCounter
VAR_INPUT
    iWeldComplete  : BOOL;    // Pulse for each completed weld
    iDressDone     : BOOL;    // Pulse when tip dressing finishes
    iDressInterval : UDINT;   // Welds allowed between dressings
    iWarnPercent   : UDINT;   // Warn at this percentage of the interval (e.g. 90)
END_VAR
VAR_OUTPUT
    oWeldCount     : UDINT;
    oDressWarning  : BOOL;
    oDressRequest  : BOOL;
END_VAR
VAR
    rtWeld  : R_TRIG;
    rtDress : R_TRIG;
END_VAR

rtWeld(CLK := iWeldComplete);
rtDress(CLK := iDressDone);

IF rtWeld.Q THEN
    oWeldCount := oWeldCount + 1;
END_IF;

IF rtDress.Q THEN
    oWeldCount := 0;
END_IF;

oDressWarning := (oWeldCount * 100) >= (iDressInterval * iWarnPercent);
oDressRequest := (oWeldCount >= iDressInterval);
END_FUNCTION_BLOCK
```

The counter must be retained across power cycles (use retentive memory), and the robot should only be sent to the dressing station at a safe point in the cycle.

### Production KPIs and OEE

Overall Equipment Effectiveness (OEE) is widely used in plants:

$$OEE = A \times P \times Q$$

- $A$ (Availability) = run time divided by planned production time
- $P$ (Performance) = (ideal cycle time $\times$ total count) divided by run time
- $Q$ (Quality) = good count divided by total count

```pascal
FUNCTION FC_OEE : REAL
VAR_INPUT
    iPlannedTime_s : REAL;
    iDowntime_s    : REAL;
    iIdealCycle_s  : REAL;
    iTotalCount    : DINT;
    iGoodCount     : DINT;
END_VAR
VAR
    runTime : REAL;
    a       : REAL;
    p       : REAL;
    q       : REAL;
END_VAR

runTime := iPlannedTime_s - iDowntime_s;

IF (iPlannedTime_s <= 0.0) OR (runTime <= 0.0) OR (iTotalCount <= 0) THEN
    FC_OEE := 0.0;
    RETURN;
END_IF;

a := runTime / iPlannedTime_s;
p := MIN(1.0, (iIdealCycle_s * DINT_TO_REAL(iTotalCount)) / runTime);
q := DINT_TO_REAL(iGoodCount) / DINT_TO_REAL(iTotalCount);

FC_OEE := a * p * q;
END_FUNCTION
```

**Example**

Planned time 27000 s, downtime 2700 s, ideal cycle 60 s, total count 380, good count 376:

- $A = 24300 / 27000 = 0.90$
- $P = (60 \times 380) / 24300 \approx 0.938$
- $Q = 376 / 380 \approx 0.989$

**Output**

$$OEE \approx 0.90 \times 0.938 \times 0.989 \approx 0.836$$

The line achieves an OEE of about 83.6 percent.

### Machine Safety

Safety is designed to recognized standards, and the safety function is implemented in certified hardware and logic.

| Topic | Relevant Standards / Concepts |
| --- | --- |
| General machinery safety design | ISO 12100, ISO 13849-1 (Performance Level, PL), IEC 62061 and IEC 61508 (Safety Integrity Level, SIL) |
| Industrial robot cells | ISO 10218-1 and ISO 10218-2, ISO/TS 15066 for collaborative operation |
| Presses | ISO 16092, EN 693, ANSI B11.1 (regional variation) |
| Guarding and interlocks | ISO 14119 (interlocking devices), ISO 14120 (guards), ISO 13855 (positioning of protective equipment) |
| Emergency stop | ISO 13850 |
| Electrical equipment | IEC 60204-1, NFPA 79 |

#### Common Safety Practices

- **Zone-based safety**: the line is divided into safety zones so that a stop or door opening affects only the relevant area.
- **Safe fieldbus**: PROFIsafe or CIP Safety carries safety signals on the same network cable as standard data, with safety-rated devices.
- **Guard locking and light curtains** with muting (temporary bypass) for authorized material passage.
- **Safe robot functions**: safely limited speed, safe zones, and safe tool orientation.
- **Lockout/tagout (LOTO)** points and stored-energy dissipation (pneumatic, hydraulic, electrical).
- **Restart logic**: manual reset after a safety trip and verification before motion resumes.

**Conclusion (Safety)**: Standard PLC logic must not replace the certified safety system. Risk assessments, validation, and sign-off by a qualified engineer are required, and requirements vary by jurisdiction.

### Fault Handling, Diagnostics, and Andon

Fast fault recovery protects throughput.

- **Fault classification**: faults are categorized (for example, critical, process, warning, and information) with defined line-stop behavior.
- **Fault messages**: each message identifies the station, device, and cause in plain language with a unique code.
- **First-out fault detection**: identifies the initial fault in a cascade.
- **Timeout supervision**: every commanded motion (clamp, cylinder, conveyor) has an expected completion time. A violation raises a specific fault.
- **Starved and blocked logic**: stations indicate when they are waiting for parts (starved) or cannot discharge (blocked), which separates true faults from flow constraints.
- **Andon**: lights, boards, and audible signals show line status. Typical color usage is green (running), yellow (attention or request for help), and red (stopped), though conventions differ by plant.
- **Downtime logging**: durations and reasons are recorded to support mean time to repair (MTTR) and mean time between failures (MTBF) analysis.
- **Alarm management**: alarm rationalization following ISA-18.2 principles reduces nuisance alarms.

### Mixed-Model and Recipe-Driven Programming

A single PLC program must handle many variants.

- **Build data** (model, trim level, options) is received per vehicle and converted into **recipe selections** (robot job numbers, torque programs, weld schedules).
- **Model-dependent logic** uses lookup tables or UDT arrays instead of duplicated code.
- **Verification**: sensors or vision confirm that the physical part matches the build data (for example, correct door or wheel type) before assembly proceeds.
- **Standard function block libraries**: reusable blocks for valves, clamps, conveyors, motors, and faults ensure uniform behavior and reduce engineering time.

### Data Integration and Industry 4.0

- **MES interface**: PLCs exchange build data, results, and status with the MES through OPC UA, SQL-based handshakes, web services, or message brokers. Handshake designs include acknowledgment and retry so that data is not lost during network outages.
- **Historian and analytics**: process data (torque curves, weld currents, temperatures) is streamed to historians for statistical analysis and predictive maintenance.
- **Digital twin and virtual commissioning**: simulation tools model the line and connect to PLC code (via simulation PLCs or hardware-in-the-loop) so logic can be tested before installation. This reduces commissioning time.
- **OPC UA information models**: companion specifications standardize data from robots and machinery, supporting vendor-independent integration.
- **Edge computing**: local gateways collect high-rate data and forward summaries to central systems.

### Cybersecurity

Automotive plants are attractive targets and run long-lived equipment.

- Segment networks into **zones and conduits** following IEC 62443.
- Use industrial firewalls and demilitarized zones (DMZ) between the plant and enterprise networks.
- Apply role-based access, secure remote access, and change logging.
- Maintain **backups** of PLC, robot, and HMI programs under version control, with documented change management.
- Disable unused services and ports, and manage patching through coordinated maintenance windows.

### Commissioning, Maintenance, and Change Management

- **Factory acceptance test (FAT)** and **site acceptance test (SAT)** verify function against the specification.
- **Staged commissioning**: I/O check, device check, dry cycle, single-cycle, and full-rate trial.
- **Ramp-up**: production rate increases gradually as the line stabilizes.
- **Version control**: controlled project archives with release notes, plus a golden-copy backup to restore after failures.
- **Predictive maintenance**: motor current, vibration, cycle time drift, and valve response trends flag wear.
- **Spare parts and standardization**: common hardware reduces inventory and speeds repair.

### Typical Troubleshooting Scenarios

| Symptom | Possible Causes | Diagnostic Approach |
| --- | --- | --- |
| Conveyor stops repeatedly with no fault shown | Index sensor dirt or misalignment, noisy encoder, zone blocked logic | Monitor sensor and encoder signals live, check blocked and starved flags |
| Robot waits indefinitely for start | Clamp feedback missing, interlock not satisfied, wrong job number | Inspect the interlock conditions in the PLC cycle-start rung or block |
| Wrong torque program used | Tracking offset, build data mismatch, lookup table error | Compare body ID at the station with the expected record |
| Tracking mismatch after a stop | Lost index pulse, manual conveyor move, power loss without retention | Verify retentive data and implement re-sync using ID re-read |
| Intermittent weld fault | Worn tips, cable fault, low coolant flow, timer parameter error | Review weld controller logs and tip-dress count |
| Safety circuit will not reset | Door switch misalignment, light curtain obstruction, discrepancy fault | Check safety controller diagnostics for the specific channel |
| Data not reaching MES | Network fault, handshake stuck, database timeout | Monitor handshake bits and implement timeout and retry |

[Inference] The causes above are common patterns, and actual root causes depend on the specific equipment and installation.

### Design Best Practices

- Build logic with **standard, reusable function blocks** and consistent naming.
- Keep **sequence logic separate** from device control and fault handling.
- Apply **timeouts and plausibility checks** to every physical movement.
- Use **retentive data** for tracking, counters, and recipes where required, and define recovery behavior after power loss.
- Design **safe states** and **clear restart procedures**.
- Document I/O, interlocks, and faults in a way that maintenance technicians can use directly.
- Validate code with **simulation** before commissioning.
- Plan for **future changes** such as new models, higher line rates, and additional data points.
- Follow the **OEM controls standard** for the project. Where standards conflict, resolve them in writing with the customer.

**Key Points**

- Automotive plants are organized by shop (press, body, paint, TCF, powertrain, EOL), each with different control demands.
- Takt time, tracking, mixed-model recipes, and traceability form the backbone of PLC logic.
- Robot, torque, weld, and vision systems integrate with the PLC through standardized handshakes.
- Functional safety, standardized fault handling, and cybersecurity are non-negotiable design requirements.
- Many details (signals, naming, communication, thresholds) are set by OEM and plant standards and vary between projects.

**Conclusion**

Automotive manufacturing applies nearly every PLC discipline (sequencing, motion, process control, safety, networking, and data integration) at high speed and scale. Success depends on disciplined standardization, robust tracking and recovery logic, and strong diagnostics, supported by certified safety architectures and secure integration with MES and enterprise systems.

**Related Topics**

- Robot-PLC integration and interlock zone management
- Functional safety (ISO 13849-1 and IEC 62061) calculation and validation
- Safety PLC programming and safe fieldbus configuration
- Conveyor tracking and encoder-based synchronization
- Torque and fastening systems, including Open Protocol integration
- Weld controller parameterization and process monitoring
- OPC UA information modeling and MES integration
- Virtual commissioning and digital twins
- IEC 62443 industrial cybersecurity zoning
- Battery pack and cell manufacturing automation
- Alarm management (ISA-18.2) and Andon design
- Predictive maintenance and condition monitoring