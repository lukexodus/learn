## Drive Control through Hardwired I/O and Fieldbus


A variable frequency drive (VFD) is a power converter that varies the frequency and voltage supplied to an AC motor. A PLC commands it in two ways. One is **hardwired I/O**, where discrete copper signals (24 VDC digital lines, 0-10 V or 4-20 mA analog lines) carry each command and status bit. The other is a **fieldbus**, where a digital network carries structured data such as control words, speed references, status words, and parameters. This topic covers both methods in detail: signal types, wiring, scaling, common drive profiles, timing and supervision, PLC logic, a comparison of the two, and hybrid architectures. Terminal names, parameter names, and behavior vary by manufacturer, model, and firmware, so verify details against the drive documentation.

### Control Interface Overview

#### Signal Categories

Every drive interface, hardwired or networked, carries some combination of the following:

| Category | Direction | Examples |
| --- | --- | --- |
| Commands | PLC → Drive | Run, stop, direction, jog, fault reset, ramp select, coast or quick-stop request |
| References | PLC → Drive | Speed (Hz or %), torque limit, PID setpoint |
| Status | Drive → PLC | Ready, running, fault, warning, at speed, rotating direction |
| Feedback | Drive → PLC | Actual speed, output current, torque, power, DC bus voltage, motor/heatsink temperature |
| Parameters | Both | Ramp times, limits, motor data, I/O assignments |
| Diagnostics | Drive → PLC | Fault code, warning word, fault history, run-time hours, energy counters |
| Safety | Hardwired or safety bus | Safe torque off (STO), emergency stop, safe stop functions |

Hardwired I/O is well suited to the first four categories at low signal counts. Fieldbus handles all categories with one cable, but safety functions require special treatment (see the safety section).

#### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img" aria-label="PLC-to-Drive Control Interfaces (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>PLC-to-Drive Control Interfaces (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<rect x="30" y="110" width="170" height="190" rx="6" fill-opacity="0.08" />
<rect x="520" y="110" width="200" height="290" rx="6" fill-opacity="0.08" />
<rect x="790" y="215" width="90" height="80" rx="6" fill-opacity="0.08" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="30" y="110" width="170" height="190" rx="6" />
<rect x="520" y="110" width="200" height="290" rx="6" />
<rect x="790" y="215" width="90" height="80" rx="6" />
<rect x="30" y="345" width="100" height="50" rx="6" />
<rect x="250" y="345" width="130" height="50" rx="6" />
<line x1="200" y1="170" x2="520" y2="170" stroke-width="2.5" marker-start="url(#a1)" marker-end="url(#a1)" />
<line x1="200" y1="215" x2="520" y2="215" marker-start="url(#a1)" marker-end="url(#a1)" />
<line x1="200" y1="260" x2="520" y2="260" marker-start="url(#a1)" marker-end="url(#a1)" />
<line x1="130" y1="370" x2="250" y2="370" stroke-dasharray="6 4" marker-end="url(#a1)" />
<line x1="380" y1="370" x2="520" y2="370" stroke-dasharray="6 4" marker-end="url(#a1)" />
<line x1="720" y1="255" x2="790" y2="255" stroke-width="2.5" marker-end="url(#a1)" />
<line x1="620" y1="470" x2="620" y2="402" stroke-width="2.5" marker-end="url(#a1)" />
</g>
<g fill="currentColor" stroke="none">
<text x="450" y="26" font-size="16" font-weight="bold" text-anchor="middle">PLC-to-Drive Control Interfaces (svg_diagram)</text>
<text x="115" y="132" font-weight="bold" text-anchor="middle" font-size="14">PLC</text>
<text x="45" y="174">Fieldbus scanner</text>
<text x="45" y="219">Digital I/O modules</text>
<text x="45" y="264">Analog I/O modules</text>
<text x="620" y="132" font-weight="bold" text-anchor="middle" font-size="14">Drive</text>
<text x="535" y="174">Fieldbus port or card</text>
<text x="535" y="219">Digital terminals</text>
<text x="535" y="264">Analog terminals</text>
<text x="535" y="320">Control + inverter</text>
<text x="535" y="378">STO inputs</text>
<text x="360" y="162" font-size="11" text-anchor="middle">Fieldbus: control/status, reference, parameters</text>
<text x="360" y="207" font-size="11" text-anchor="middle">Digital: run, reset, ready, fault (24 VDC)</text>
<text x="360" y="252" font-size="11" text-anchor="middle">Analog: speed ref, feedback (0-10 V / 4-20 mA)</text>
<text x="80" y="375" text-anchor="middle">E-stop</text>
<text x="315" y="366" text-anchor="middle">Safety relay</text>
<text x="315" y="382" text-anchor="middle" font-size="11">or safety PLC</text>
<text x="450" y="362" font-size="11" text-anchor="middle">STO (dual channel)</text>
<text x="835" y="248" text-anchor="middle" font-weight="bold">Motor</text>
<text x="835" y="266" text-anchor="middle" font-size="11">+ load</text>
<text x="755" y="245" font-size="11" text-anchor="middle">U V W</text>
<text x="620" y="490" text-anchor="middle" font-size="11">3-phase supply (L1 L2 L3)</text>
<text x="450" y="440" font-size="11" text-anchor="middle">Dashed = safety path (hardwired or certified safety protocol)</text>
</g>
</svg>

**Key Points**

- The three solid PLC-to-drive links are alternatives or complements. A given drive may use any one, or a mix.
- The safety path is independent of the standard control path.
- A drive uses a *command source* setting (which interface its start/stop is taken from) and a *reference source* setting (which interface its speed reference is taken from). These can be set to different interfaces.

### Hardwired I/O Control

#### Digital Inputs

Drive digital inputs typically operate at 24 VDC and are used for Run/Stop, direction, fault reset, preset speed select, ramp select, external fault, and enable. Many drives can power these inputs from an internal 24 VDC auxiliary supply with limited current. An external supply is common when the PLC drives the inputs.

**Current direction (source/sink).**

- A **sourcing (PNP)** output supplies +24 V to the load when ON.
- A **sinking (NPN)** output connects the load to 0 V when ON.
- Input terminology differs between vendors, so rely on the wiring diagram. If the input common is wired to 0 V, the input needs a switched +24 V signal, which suits PNP outputs. If the input common is wired to +24 V, the input needs a switch to 0 V, which suits NPN outputs.
- Many drives provide a jumper or parameter to select the mode. A mismatch causes the input to be stuck ON or stuck OFF.

**Multi-speed selection.** With $n$ digital inputs read as a binary number, the drive can select among $2^n$ combinations. One combination commonly selects the normal reference source, and the others select stored preset speeds, so verify the code table for the drive.

**Typical input functions**

| Function | Behavior |
| --- | --- |
| Run Forward / Run Reverse | Starts the drive in the selected direction |
| Enable (hardware enable) | Must be ON for output to be permitted. Dropping it normally causes coasting |
| Fault Reset | Usually edge-triggered (OFF to ON) |
| Preset Speed Select | Binary-coded selection of stored speeds |
| Ramp Select | Switches between ramp sets (e.g., normal and fast stop) |
| External Fault | Forces a drive fault from an external condition |
| Local/Remote | Switches command source |
| Motor Pot Up/Down | Increments or decrements the reference |
| Jog | Runs at jog speed while the input is held |

#### Run/Stop Control Schemes

**2-wire control.** A maintained contact (switch or PLC output) closes to run and opens to stop. Direction uses a second input. It is simple, but when power returns after an outage and the contact is still closed, the drive may restart automatically unless a parameter requires a fresh edge. Restart-on-power-up can be a hazard, so check the drive's restart configuration.

**3-wire control.** A momentary N.O. Start button and a maintained N.C. Stop contact feed the drive, which seals in the run state internally. A broken stop wire or opened stop contact stops the drive and prevents restart, which is a fail-safe form. This is the preferred arrangement for operator pushbuttons.

| Feature | 2-wire | 3-wire |
| --- | --- | --- |
| Contacts | One maintained | Momentary start + maintained N.C. stop |
| Typical sources | PLC output, selector switch | Pushbuttons |
| Restart after power loss | May restart if contact closed (configurable) | Requires a new start pulse |
| Wire-break behavior | Opening the run wire stops the drive | Opening the stop wire stops the drive |

#### Digital Outputs

Drive outputs (relay or transistor) report Ready, Running, Fault, At Speed, Zero Speed, Warning, Brake Control, and similar states. Design guidance:

- **Use fail-safe polarity.** Configure the fault/healthy output to be energized when healthy, so a broken wire or lost drive control power reads as a fault in the PLC.
- **Check ratings.** Relay contacts have resistive and inductive current limits at stated voltages. Do not directly switch inductive loads (contactor coils, solenoids) without confirming the rating and adding suppression.
- **Isolate where in doubt.** Use interposing relays between PLC outputs and drive inputs when the voltage levels, common references, or leakage currents differ. Triac or solid-state PLC outputs can leak enough current to hold a high-impedance drive input ON.

#### Analog Inputs and Scaling

Analog inputs carry the speed reference (and sometimes torque limit or PID setpoint/feedback).

| Signal | Typical Use | Notes |
| --- | --- | --- |
| 0-10 V | Short runs, simple potentiometer or PLC voltage output | Susceptible to noise and voltage drop; cannot distinguish a lost signal from a zero reference |
| 4-20 mA | PLC current output, long runs, noisy plants | Live zero at 4 mA allows wire-break detection; high noise immunity |
| ±10 V | Bidirectional reference | Negative voltage commands reverse in many drives |
| Pulse train | High-resolution frequency reference | Consult drive documentation for supported frequency range |

Many drives select voltage vs. current by a DIP switch, jumper, or parameter (sometimes all three must agree). A wrong setting leads to incorrect scaling or a loaded signal source.

**Scaling equations.** For a 4-20 mA reference mapped linearly between $f_{min}$ and $f_{max}$:

$$I_{mA} = 4 + 16\cdot\frac{f_{ref}-f_{min}}{f_{max}-f_{min}}$$



$$f_{ref} = f_{min} + \frac{I_{mA}-4}{16}\,(f_{max}-f_{min})$$

For a 0-10 V reference with $f_{min}=0$:

$$V = 10\cdot\frac{f_{ref}}{f_{max}}$$

**Resolution.** An $N$-bit conversion has a frequency step of approximately:

$$\Delta f = \frac{f_{max}-f_{min}}{2^{N}-1}$$

For $f_{max}=60$ Hz: a 10-bit drive input gives about 0.059 Hz per step, a 12-bit input about 0.015 Hz, and a 16-bit input about 0.0009 Hz. The coarsest converter in the chain limits effective resolution. A 16-bit PLC output feeding a 10-bit drive input is still limited to roughly 0.059 Hz steps.

**Example**

A conveyor drive maps 4 mA to 0 Hz and 20 mA to 60 Hz. The operator requests 45 Hz.

$$I = 4 + 16\cdot\frac{45-0}{60-0} = 4 + 16(0.75) = 16\ \text{mA}$$

**Output**

| Requested Speed | Required Current |
| --- | --- |
| 0 Hz | 4 mA |
| 30 Hz | 12 mA |
| 45 Hz | 16 mA |
| 60 Hz | 20 mA |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="4-20 mA Speed Reference Scaling (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>4-20 mA Speed Reference Scaling (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<rect x="80" y="60" width="72" height="240" fill-opacity="0.12" />
<rect x="500" y="60" width="60" height="240" fill-opacity="0.12" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<line x1="80" y1="300" x2="580" y2="300" marker-end="url(#ah3)" />
<line x1="80" y1="300" x2="80" y2="44" marker-end="url(#ah3)" />
<line x1="160" y1="300" x2="480" y2="60" stroke-width="2.5" />
<line x1="160" y1="300" x2="160" y2="307" />
<line x1="320" y1="300" x2="320" y2="307" />
<line x1="480" y1="300" x2="480" y2="307" />
<line x1="80" y1="180" x2="320" y2="180" stroke-dasharray="4 4" stroke-opacity="0.6" />
<line x1="320" y1="180" x2="320" y2="300" stroke-dasharray="4 4" stroke-opacity="0.6" />
</g>
<circle cx="320" cy="180" r="4" fill="currentColor" />
<g fill="currentColor" stroke="none">
<text x="320" y="26" font-size="16" font-weight="bold" text-anchor="middle">4-20 mA Speed Reference Scaling (svg_diagram)</text>
<text x="160" y="322" text-anchor="middle">4</text>
<text x="320" y="322" text-anchor="middle">12</text>
<text x="480" y="322" text-anchor="middle">20</text>
<text x="320" y="348" text-anchor="middle">Input current (mA)</text>
<text x="72" y="304" text-anchor="end">0</text>
<text x="72" y="184" text-anchor="end">30</text>
<text x="72" y="64" text-anchor="end">60</text>
<text x="28" y="180" text-anchor="middle" transform="rotate(-90 28 180)">Frequency (Hz)</text>
<text x="116" y="106" text-anchor="middle" font-size="11">Below 3.6 mA:</text>
<text x="116" y="121" text-anchor="middle" font-size="11">wire break</text>
<text x="530" y="106" text-anchor="middle" font-size="11">Above 21 mA:</text>
<text x="530" y="121" text-anchor="middle" font-size="11">over-range</text>
<text x="168" y="270" font-size="11">4 mA = 0 Hz (live zero)</text>
<text x="330" y="204" font-size="11">12 mA = 30 Hz</text>
<text x="474" y="50" font-size="11" text-anchor="end">20 mA = 60 Hz</text>
<text x="320" y="380" text-anchor="middle" font-size="11">Example scaling: 0 Hz at 4 mA, 60 Hz at 20 mA. Shaded bands are fault zones.</text>
</g>
</svg>

**Loss-of-signal handling.** A 4-20 mA signal that falls well below 4 mA indicates a broken wire or dead source. Industry practice (NAMUR NE 43 style) treats currents below roughly 3.6 mA, or above roughly 21 mA, as failures, with exact thresholds depending on the device. Drives typically offer an analog-loss action: fault, stop, hold last speed, or run at a preset speed. Pick the action by risk. For overhauling loads, a coast-based fault may be unsafe. A 0-10 V reference cannot make this distinction because a dead signal looks like a zero command.

#### Analog Outputs and Feedback

Drive analog outputs (0-10 V or 4-20 mA) can report output frequency, motor current, torque, power, or DC bus voltage. Configure the PLC analog input to the same range (voltage or current mode, single-ended or differential) and apply a known scaling: the drive parameter defines what value corresponds to full-scale output, and the PLC maps raw counts to engineering units. Read a 4-20 mA feedback signal with wire-break detection in the PLC.

#### Other Hardwired Interfaces

- **Encoder/pulse inputs.** Incremental encoder inputs (TTL, HTL, or differential) support closed-loop speed or position control and require cable shielding and correct voltage level.
- **Motor thermistor (PTC) inputs.** These allow the drive to trip on motor overtemperature without PLC involvement.
- **Safe torque off (STO) inputs.** Two redundant channels, typically 24 VDC, driven from a safety relay or safety PLC output. Removing either channel inhibits output torque. These inputs are separate from ordinary digital inputs and are not controlled by normal PLC outputs.
- **Brake control relay output.** Used with mechanical holding brakes (the sequence logic can live in the PLC or the drive).

#### Wiring, Grounding, and EMC

Drives produce fast-switching PWM output that couples noise into nearby wiring.

- **Cable selection.** Use twisted-pair, shielded cable for analog signals, and keep low-level wiring separate from motor and line power.
- **Separation.** Route control cables away from motor and power cables. When crossing is unavoidable, cross at 90 degrees. Do not share a conduit between motor leads and signal wires.
- **Shield termination.** For analog signals, terminate the shield at one end, typically at the receiving (drive or PLC) end per common practice, to avoid ground-loop current. Follow the drive manual's recommendation for each circuit.
- **Motor cable.** Use shielded or armored motor cable with a 360-degree shield termination at both ends where the drive manufacturer specifies it.
- **Mixed voltages.** Keep 24 VDC control wiring physically separate from 120/230 VAC wiring.
- **Suppression.** Add suppression to relay and contactor coils sharing wiring or panels.
- **Current loops.** Prefer 4-20 mA to 0-10 V for long runs or noisy environments. Signal isolators help break ground loops between equipment with different ground potentials.

#### PLC Logic for Hardwired Control

**Example**

The following illustrative function block runs a drive using a maintained (2-wire) run output, a pulsed reset, a 4-20 mA speed reference, and a fail-safe "healthy" relay input. Raw count values for the analog module are platform specific, so substitute the values from the analog module documentation.

```iecst
FUNCTION_BLOCK FB_HardwiredDrive
VAR_INPUT
    RunReq          : BOOL;          (* process run request *)
    ResetReq        : BOOL;          (* operator fault reset *)
    Permissive_OK   : BOOL;          (* interlocks and safety circuit healthy *)
    SpeedSP_Hz      : REAL;          (* requested speed in Hz *)
    FreqMin_Hz      : REAL := 0.0;   (* frequency at 4 mA; must match drive AI scaling *)
    FreqMax_Hz      : REAL := 60.0;  (* frequency at 20 mA; must match drive AI scaling *)
    RawAt4mA        : INT  := 0;     (* module-specific raw count at 4 mA *)
    RawAt20mA       : INT  := 27648; (* module-specific raw count at 20 mA *)
    Drv_Healthy     : BOOL;          (* drive relay: TRUE = no fault (energized when healthy) *)
    Drv_Running     : BOOL;          (* drive relay: running status *)
    Fb_mA           : REAL;          (* speed feedback, 4-20 mA, scaled to mA by the module *)
    FbFreqMax_Hz    : REAL := 60.0;  (* drive AO full scale (20 mA) in Hz *)
END_VAR
VAR_OUTPUT
    Drv_Run         : BOOL;          (* PLC output to drive Run terminal *)
    Drv_Reset       : BOOL;          (* PLC output to drive Reset terminal *)
    SpeedRef_Raw    : INT;           (* PLC analog output raw count *)
    Running         : BOOL;
    Faulted         : BOOL;
    ActualSpeed_Hz  : REAL;
    FbWireBreak     : BOOL;
    Alarm           : INT;           (* 0 none, 301 drive fault, 302 no run feedback, 303 feedback wire break *)
END_VAR
VAR
    rtRst           : R_TRIG;
    tpRst           : TP;
    tRunProve       : TON;
    frac            : REAL;
    spLimited       : REAL;
END_VAR

(* Fault reset: fixed-width pulse so the drive reliably sees the edge *)
rtRst(CLK := ResetReq);
tpRst(IN := rtRst.Q, PT := T#500ms);
Drv_Reset := tpRst.Q;

(* Run command is dropped when permissives are lost or the drive reports a fault *)
Drv_Run := RunReq AND Permissive_OK AND Drv_Healthy;

(* Speed reference scaling; zero demand maps to 4 mA (live zero) *)
spLimited := LIMIT(FreqMin_Hz, SpeedSP_Hz, FreqMax_Hz);
IF Drv_Run AND (FreqMax_Hz > FreqMin_Hz) THEN
    frac := (spLimited - FreqMin_Hz) / (FreqMax_Hz - FreqMin_Hz);
ELSE
    frac := 0.0;
END_IF;
SpeedRef_Raw := REAL_TO_INT(INT_TO_REAL(RawAt4mA) +
                frac * INT_TO_REAL(RawAt20mA - RawAt4mA));

(* Feedback decoding with wire-break detection (below about 3.6 mA) *)
FbWireBreak := Fb_mA < 3.6;
IF FbWireBreak THEN
    ActualSpeed_Hz := 0.0;
ELSE
    ActualSpeed_Hz := (Fb_mA - 4.0) / 16.0 * FbFreqMax_Hz;
END_IF;

(* Status and alarm supervision *)
Running := Drv_Running AND Drv_Healthy;
Faulted := NOT Drv_Healthy;

tRunProve(IN := Drv_Run AND NOT Drv_Running AND Drv_Healthy, PT := T#5s);

IF Faulted THEN
    Alarm := 301;
ELSIF tRunProve.Q THEN
    Alarm := 302;
ELSIF FbWireBreak AND Drv_Run THEN
    Alarm := 303;
ELSE
    Alarm := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | Result |
| --- | --- |
| RunReq TRUE, permissives and drive healthy | Drv_Run energizes; analog output follows scaling |
| Permissive lost | Drv_Run drops immediately; reference falls to 4 mA |
| Drive healthy relay drops (fault or lost control power) | Faulted TRUE, Alarm 301, Drv_Run off |
| Run commanded but no running feedback within 5 s | Alarm 302 |
| Feedback below 3.6 mA while running | Alarm 303, actual speed reported as zero |

#### Typical Hardwired Terminal Assignment

Terminal names and numbers vary by manufacturer. This table uses generic labels.

| Terminal | Function | Signal |
| --- | --- | --- |
| DI1 | Run (2-wire) | 24 VDC from PLC output |
| DI2 | Fault Reset | 24 VDC from PLC output |
| DI3 | Hardware Enable | 24 VDC from safety-rated permissive chain |
| AI1 | Speed reference | 4-20 mA from PLC analog output |
| AO1 | Actual speed | 4-20 mA to PLC analog input |
| DO1 / Relay 1 | Running | Dry contact to PLC input |
| DO2 / Relay 2 | Healthy (energized when no fault) | Dry contact to PLC input |
| STO1 / STO2 | Safe torque off | Dual-channel from safety relay |

### Fieldbus Control

#### Core Concepts

A fieldbus replaces many individual wires with a single digital link carrying two kinds of traffic:

- **Cyclic (process) data.** Fixed-size data blocks exchanged at a regular interval. For drives these are control word and speed reference (PLC to drive), and status word and actual speed (drive to PLC). Cyclic data is deterministic and is what controls the machine.
- **Acyclic (service) data.** On-demand messages used for parameter read/write, fault history, and configuration. Timing is not guaranteed, so it suits setup and diagnostics.

**Control word / status word.** Most drive networks pack commands into a 16-bit *control word*, where each bit is a command (start, quick stop, fault reset), and report states in a 16-bit *status word*. The reference and actual value follow as numeric words.

**Drive profile.** A profile defines the meaning of the control and status bits and the state machine behind them, so drives from different vendors respond similarly. Common profiles include PROFIdrive (PROFIBUS/PROFINET), the ODVA AC/DC Drive profile (CIP networks), and CiA 402, which IEC 61800-7 also covers (CANopen and EtherCAT). Some drives offer vendor-specific profiles, which are fixed to that vendor's register map.

**Normalization.** Reference and actual values are often transmitted as integers normalized to a reference value. In PROFIdrive-style speed setpoints, 16#4000 (16384) represents 100% of the configured reference speed:

$$N_{SOLL} = \text{round}\left(\frac{f_{sp}}{f_{ref}}\times 16384\right), \qquad f_{act} = \frac{N_{IST}}{16384}\cdot f_{ref}$$

For a 45 Hz setpoint with a 50 Hz reference frequency: $N_{SOLL} = 0.9 \times 16384 = 14746$, which is 16#399A.

Other protocols use direct engineering units (for example, rpm, Hz scaled by 10 or 100), so always confirm scaling in the drive manual.

#### Network Options

| Network | Physical Layer | Drive Profile / Map | Cyclic Mechanism | Acyclic / Parameters | Typical Use |
| --- | --- | --- | --- | --- | --- |
| EtherNet/IP | Ethernet | ODVA AC/DC Drive profile or vendor assemblies | CIP implicit (UDP) I/O connections | CIP explicit messaging | North American plants, Rockwell-centric systems |
| PROFINET IO | Ethernet | PROFIdrive telegrams | RT (and IRT) cyclic frames | Record data (PROFIdrive parameter access) | Siemens-centric and global plants |
| Modbus TCP | Ethernet | Vendor register map | Polled register read/write | Same registers | Broad compatibility, simple integration |
| Modbus RTU | RS-485 serial | Vendor register map | Master polling | Same registers | Retrofit, small systems, multi-drop panels |
| EtherCAT | Ethernet | CiA 402 (CoE) | Processed-on-the-fly frames | Mailbox (SDO) | Motion and high-speed servo-style systems |
| CANopen | CAN | CiA 402 | PDOs | SDOs | Machine builders, embedded systems |
| PROFIBUS DP | RS-485 | PROFIdrive | DP cyclic | DP-V1 | Legacy installations |
| DeviceNet | CAN | ODVA AC/DC Drive profile | I/O connections | Explicit messaging | Legacy installations |

[Inference] Legacy networks such as PROFIBUS and DeviceNet remain common in installed plants, but new designs typically choose an Ethernet-based network. Network choice is usually dictated by the PLC platform.

Most drives get fieldbus capability through a built-in port or a plug-in option card or adapter module. The drive firmware must support the chosen protocol and profile, and often only one fieldbus can be active at a time.

#### EtherNet/IP and CIP

EtherNet/IP carries the Common Industrial Protocol (CIP) over standard Ethernet. A PLC (the scanner/originator) opens a connection to the drive (the adapter/target) with a *Requested Packet Interval (RPI)*, and both sides exchange I/O assembly data at that rate.

- **Implicit messaging** carries cyclic I/O over UDP (port 2222) using produced/consumed data. **Explicit messaging** carries request/response services (such as Get/Set Attribute) over TCP (port 44818).
- The ODVA AC/DC Drive profile uses the Motor Data (class 0x28), Control Supervisor (0x29), and AC/DC Drive (0x2A) objects.
- Standard assembly pairs include output/input 20/70 (basic speed control) and 21/71 (extended speed control), with 22/72 and 23/73 adding torque control.

Simplified layout of the standard basic speed control assemblies (verify against the drive's EDS file and manual, since vendors map additional data):

| Assembly | Byte | Content |
| --- | --- | --- |
| Output 20 (PLC → Drive) | 0 | Bit 0 Run Forward, bit 2 Fault Reset |
|  | 2-3 | Speed Reference (speed units, scaled by the drive's speed scale) |
| Input 70 (Drive → PLC) | 0 | Bit 0 Faulted, bit 2 Running Forward |
|  | 2-3 | Actual Speed |

Extended assemblies (21/71) add Run Reverse, NetCtrl/NetRef bits (command and reference from the network), plus Ready, Warning, At Reference, and Drive State.

Most vendors also provide a custom profile (for example, a logic command/status word, reference/feedback words, and configurable *datalinks* for mapping additional parameters into the cyclic data).

**Key Points**

- The connection timeout is the RPI multiplied by a configurable timeout multiplier. When the drive stops receiving data within that time, it executes its communication-loss action.
- Multicast I/O traffic requires IGMP snooping or a managed switch design to avoid flooding the network.
- Use device description files (EDS) or add-on profiles from the manufacturer so the PLC knows the data layout.

#### PROFINET and PROFIdrive

On PROFINET IO, the PLC is the IO controller and the drive is an IO device described by a GSDML file. Device naming (station name) identifies each device, and the controller assigns IP addresses.

PROFIdrive defines standard telegrams. Telegram 1 carries two words in each direction, which is enough for basic speed control:

| Direction | Word 1 | Word 2 |
| --- | --- | --- |
| PLC → Drive | STW1 (control word 1) | NSOLL_A (speed setpoint) |
| Drive → PLC | ZSW1 (status word 1) | NIST_A (actual speed) |

Telegram 20 (VIK-NAMUR) adds smoothed actual values and fault code words, and vendors offer additional standard and free telegrams. Telegram numbers and word contents should be verified in the drive documentation.

**STW1 (control word) bits, PROFIdrive speed control**

| Bit | Function | Notes |
| --- | --- | --- |
| 0 | ON / OFF1 | 1 = run with ramp. 0 = ramp-down stop |
| 1 | OFF2 (coast stop) | Active LOW: 0 = coast to stop |
| 2 | OFF3 (quick stop) | Active LOW: 0 = fast ramp stop |
| 3 | Enable operation | 1 = pulse enable |
| 4 | Enable ramp generator |  |
| 5 | Unfreeze ramp generator |  |
| 6 | Enable setpoint |  |
| 7 | Acknowledge fault | Rising edge |
| 10 | Control by PLC | Must be 1 for process data to be accepted |

**ZSW1 (status word) bits**

| Bit | Function |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Ready for operation |
| 2 | Operation enabled |
| 3 | Fault present |
| 4 | OFF2 inactive |
| 5 | OFF3 inactive |
| 6 | Switching-on inhibited |
| 7 | Warning present |
| 8 | Setpoint/actual deviation within tolerance |
| 9 | Control requested |
| 10 | Speed reached or exceeded |

Bits above 10 are largely vendor specific.

**Typical control words** (confirm for your drive):

| Value | Meaning |
| --- | --- |
| 16#047E | Ready: bit 0 low, other enable and OFF bits high, control by PLC set |
| 16#047F | Run: same as above with ON/OFF1 high |
| 16#0480 combined with 16#047E pattern | Fault acknowledge: bit 7 pulsed with ON/OFF1 low |

A running drive typically reports a status word such as 16#0637, which sets Ready, Ready for operation, Operation enabled, OFF2 and OFF3 inactive, Control requested, and Speed reached.

Parameters are accessed acyclically through record data (the PROFIdrive parameter channel on data record 47), which engineering tools and PLC function blocks use to read and write drive parameters.

#### Modbus RTU and Modbus TCP

Modbus is a simple master/server request-response protocol. The meaning of each register is defined by the drive manufacturer (there is no universal drive profile), so the register map in the drive manual is the reference.

| Function Code | Name | Typical Drive Use |
| --- | --- | --- |
| 03 | Read Holding Registers | Status word, actual speed, parameters |
| 04 | Read Input Registers | Read-only data on some drives |
| 06 | Write Single Register | Control word, speed reference |
| 16 (0x10) | Write Multiple Registers | Control word and reference in one write |

**Serial settings.** Modbus RTU runs over RS-485 with matching baud rate, parity, and stop bits on all nodes (commonly 9600 to 38400 baud; 8E1 or 8N2 are typical). Modbus TCP uses port 502 over Ethernet.

**RTU frame (write single register).** The register address below is a placeholder:

```plaintext
Slave Addr | Func | Register Addr | Value     | CRC-16
   01      |  06  |   20 00       | 00 01     | CRC Lo, CRC Hi
```

**Example**

Estimate the polling time to write a control word to 20 drives on one RS-485 segment at 19200 baud, using 8E1 framing (11 bits per character).

$$t_{char} = \frac{11}{19200} = 0.573\ \text{ms}$$

A 06 request and its echo response are each 8 bytes: $8 \times 0.573 = 4.6$ ms each. Adding the silent interval of 3.5 character times between frames (about 2 ms each way) and drive response time, roughly 12 to 15 ms per drive is a reasonable planning figure.

**Output**

Twenty drives take roughly $20 \times 12 = 240$ ms or more per full update, before reading any status. Serial Modbus is therefore adequate for slow processes such as pumps and fans, but unsuitable for fast coordinated control.

**Key Points**

- Register address numbering is a frequent source of errors: some documents use 1-based or 4xxxx-style addresses and others use 0-based offsets. Confirm the convention in both the drive manual and the PLC driver.
- 32-bit values spanning two registers have vendor-dependent word order.
- Parameters changed over Modbus are often written to non-volatile memory by default, which has a limited write endurance. Use a RAM-only register or the drive's "do not save" option for values that change frequently (such as a reference).
- Add termination (typically 120 ohm) at both ends of an RS-485 segment, use a daisy-chain topology, and keep the stubs short.

#### CANopen and EtherCAT (CiA 402)

CiA 402 defines a standard drive state machine controlled by a *controlword* (object 0x6040) and reported by a *statusword* (0x6041). Common objects:

| Object | Name | Use |
| --- | --- | --- |
| 0x6040 | Controlword | Commands |
| 0x6041 | Statusword | States and flags |
| 0x6060 / 0x6061 | Modes of operation / display | Selects velocity, position, or torque mode |
| 0x6042 | vl target velocity | Velocity mode for frequency inverters |
| 0x6043 / 0x6044 | vl velocity demand / control effort | Velocity mode values |
| 0x60FF / 0x606C | Target / actual velocity | Profile velocity mode |
| 0x605A to 0x605E | Option codes | Quick stop, shutdown, disable operation, halt, fault reaction behavior |

On CANopen, cyclic data is mapped into PDOs and parameters use SDOs. On EtherCAT with CoE (CANopen over EtherCAT), the same objects are accessed using process data and mailbox transfers.

**Controlword commands (bits 0 to 3 and 7)**

| Command | Controlword (hex) | Notes |
| --- | --- | --- |
| Shutdown | 0x0006 |  |
| Switch on | 0x0007 |  |
| Enable operation | 0x000F |  |
| Disable voltage | 0x0000 | Bit 1 low |
| Quick stop | 0x0002 | Bit 2 low |
| Fault reset | 0x0080 | Bit 7 rising edge |

**Statusword states** (masked values; unmasked bits vary):

| State | Mask | Value |
| --- | --- | --- |
| Not ready to switch on | 0x004F | 0x0000 |
| Switch on disabled | 0x004F | 0x0040 |
| Ready to switch on | 0x006F | 0x0021 |
| Switched on | 0x006F | 0x0023 |
| Operation enabled | 0x006F | 0x0027 |
| Quick stop active | 0x006F | 0x0007 |
| Fault reaction active | 0x004F | 0x000F |
| Fault | 0x004F | 0x0008 |

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown 0x06
    ReadyToSwitchOn --> SwitchedOn: Switch on 0x07
    SwitchedOn --> OperationEnabled: Enable operation 0x0F
    OperationEnabled --> SwitchedOn: Disable operation 0x07
    SwitchedOn --> ReadyToSwitchOn: Shutdown 0x06
    OperationEnabled --> ReadyToSwitchOn: Shutdown 0x06
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage 0x00
    SwitchedOn --> SwitchOnDisabled: Disable voltage 0x00
    OperationEnabled --> SwitchOnDisabled: Disable voltage 0x00
    OperationEnabled --> QuickStopActive: Quick stop 0x02
    QuickStopActive --> SwitchOnDisabled: Disable voltage 0x00
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: Automatic
    Fault --> SwitchOnDisabled: Fault reset bit 7 rising edge
```

**Example**

A compact CiA 402 command sequencer. It reads the statusword, selects the next controlword, and holds Enable operation while the drive runs. The actual stopping behavior on disable depends on the drive's option codes.

```iecst
FUNCTION_BLOCK FB_CiA402Drive
VAR_INPUT
    Enable      : BOOL;     (* TRUE = run *)
    FaultReset  : BOOL;     (* level request; drive acts on the 0 to 1 transition of bit 7 *)
    StatusWord  : WORD;     (* object 0x6041 *)
END_VAR
VAR_OUTPUT
    ControlWord : WORD;     (* object 0x6040 *)
    OpEnabled   : BOOL;
    InFault     : BOOL;
END_VAR

OpEnabled := (StatusWord AND 16#006F) = 16#0027;
InFault   := (StatusWord AND 16#004F) = 16#0008;

IF InFault THEN
    IF FaultReset THEN ControlWord := 16#0080; ELSE ControlWord := 16#0000; END_IF;
ELSIF (StatusWord AND 16#004F) = 16#000F THEN       (* fault reaction active *)
    ControlWord := 16#0000;
ELSIF NOT Enable THEN
    IF (StatusWord AND 16#006F) = 16#0007 THEN       (* quick stop active *)
        ControlWord := 16#0000;
    ELSE
        ControlWord := 16#0006;                      (* shutdown *)
    END_IF;
ELSIF (StatusWord AND 16#004F) = 16#0040 THEN        (* switch on disabled *)
    ControlWord := 16#0006;
ELSIF (StatusWord AND 16#006F) = 16#0021 THEN        (* ready to switch on *)
    ControlWord := 16#0007;
ELSIF (StatusWord AND 16#006F) = 16#0023 THEN        (* switched on *)
    ControlWord := 16#000F;
ELSIF (StatusWord AND 16#006F) = 16#0027 THEN        (* operation enabled *)
    ControlWord := 16#000F;
ELSIF (StatusWord AND 16#006F) = 16#0007 THEN        (* quick stop active *)
    ControlWord := 16#0000;
ELSE
    ControlWord := 16#0000;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Drive State | Controlword Sent | Next State |
| --- | --- | --- |
| Switch on disabled | 0x0006 | Ready to switch on |
| Ready to switch on | 0x0007 | Switched on |
| Switched on | 0x000F | Operation enabled |
| Operation enabled (Enable false) | 0x0006 | Ready to switch on |
| Fault (reset requested) | 0x0080 | Switch on disabled |

#### Timing, Determinism, and Supervision

**Latency.** For a command path, the end-to-end update delay is approximately:

$$t_{cmd,max} \approx t_{scan} + T_{cycle} + t_{drive}$$

where $t_{scan}$ is the PLC scan time, $T_{cycle}$ is the network update interval (RPI or send clock), and $t_{drive}$ is the drive's communication task interval. With illustrative values of $t_{scan}=10$ ms, $T_{cycle}=20$ ms, and $t_{drive}=8$ ms, a command can take up to about 38 ms, plus network jitter. A feedback loop through the PLC takes roughly twice that. Actual values depend on the platform.

**Choosing update rates.** Faster is not always better. An RPI shorter than the drive can service produces connection faults or consumes network bandwidth. Typical drive process data intervals for speed control are in the range of a few milliseconds to tens of milliseconds, and the drive manual states what it supports.

**Communication loss.** The drive monitors the cyclic connection and acts if data stops. Configure the following deliberately:

| Setting | Options | Guidance |
| --- | --- | --- |
| Communication loss action | Fault (coast), stop with ramp, hold last reference, preset speed | Overhauling loads and hazardous machinery need a defined safe response, not coast |
| Communication loss time | Timeout before action | Must be longer than expected network disturbances, shorter than the safety-relevant stopping window |
| PLC idle/program-mode action | Same options | A controller in Program mode can leave the last outputs frozen. Choose the intended response |
| Control source on loss | Revert to terminals, keypad | Reverting to local control on failure can restart a drive unexpectedly |

**Heartbeat.** A PLC watchdog bit toggled at a known period (monitored by the drive where supported, or by an auxiliary check in the PLC) detects a stalled PLC program whose network adapter keeps sending stale data.

#### Network Cabling and Topology

- **Ethernet.** Use industrial shielded Cat5e or better cable, up to 100 m per segment on copper, with a managed switch where multicast or segmentation is required. Keep Ethernet cables away from motor leads.
- **Topology.** Many drives have a two-port embedded switch for line topology, and rings (Device Level Ring, Media Redundancy Protocol) add redundancy. In a line, removing power from one device's embedded switch can cut communication to the devices downstream, depending on the design, so check the drive's behavior when control power is lost.
- **RS-485.** Daisy-chain only, terminate both ends, keep stubs short, bias the line if the master does not, and use twisted shielded pair. Maximum baud rate falls as cable length grows.
- **Addressing.** Use unique IP addresses, station names, or node IDs, and document them. Duplicate addresses and name mismatches are among the most frequent commissioning faults.

#### PLC Logic for Fieldbus Control

**Example**

The following illustrative function block commands a PROFIdrive-style drive using Telegram 1. It builds STW1, scales the setpoint, decodes ZSW1, and supervises run feedback. It is an application-level interface, and it is not a safety function.

```iecst
FUNCTION_BLOCK FB_DriveFieldbus
VAR_INPUT
    RunReq        : BOOL;           (* TRUE = run (ON/OFF1) *)
    CoastReq      : BOOL;           (* TRUE = OFF2, coast to stop *)
    QuickStopReq  : BOOL;           (* TRUE = OFF3, fast stop *)
    FaultReset    : BOOL;           (* rising edge acknowledges fault *)
    SpeedSP_Hz    : REAL;           (* signed; negative = reverse *)
    RefSpeed_Hz   : REAL := 50.0;   (* drive reference frequency equal to 100 percent *)
    NetOK         : BOOL;           (* controller-to-drive connection healthy *)
    ZSW1          : WORD;           (* status word from drive *)
    NIST_A        : INT;            (* actual speed, 16#4000 = 100 percent *)
END_VAR
VAR_OUTPUT
    STW1          : WORD;           (* control word to drive *)
    NSOLL_A       : INT;            (* speed setpoint to drive *)
    ReadyToStart  : BOOL;
    Running       : BOOL;
    Fault         : BOOL;
    Warning       : BOOL;
    ActualSpeed_Hz: REAL;
    Alarm         : INT;            (* 0 none, 200 drive fault, 201 no run feedback, 202 network lost *)
END_VAR
VAR
    rtReset       : R_TRIG;
    tpAck         : TP;
    tRunProve     : TON;
    cmd           : WORD;
    rawSP         : REAL;
END_VAR

(* Decode status *)
ReadyToStart := (ZSW1 AND 16#0001) <> 16#0000;
Running      := ((ZSW1 AND 16#0004) <> 16#0000) AND ((ZSW1 AND 16#0008) = 16#0000);
Fault        := (ZSW1 AND 16#0008) <> 16#0000;
Warning      := (ZSW1 AND 16#0080) <> 16#0000;

IF RefSpeed_Hz > 0.0 THEN
    ActualSpeed_Hz := INT_TO_REAL(NIST_A) / 16384.0 * RefSpeed_Hz;
ELSE
    ActualSpeed_Hz := 0.0;
END_IF;

(* Fault acknowledge: 500 ms pulse on the rising edge of the reset request *)
rtReset(CLK := FaultReset);
tpAck(IN := rtReset.Q, PT := T#500ms);

(* Build control word *)
cmd := 16#0400;                                   (* bit 10: control by PLC *)
IF NOT CoastReq THEN cmd := cmd OR 16#0002; END_IF;       (* OFF2 inactive *)
IF NOT QuickStopReq THEN cmd := cmd OR 16#0004; END_IF;   (* OFF3 inactive *)
cmd := cmd OR 16#0078;                            (* enable operation, RFG enable, RFG unfreeze, setpoint enable *)

IF RunReq AND NetOK AND (NOT Fault) THEN
    cmd := cmd OR 16#0001;                        (* ON/OFF1 *)
END_IF;
IF tpAck.Q THEN
    cmd := (cmd AND 16#FFFE) OR 16#0080;          (* acknowledge with ON/OFF1 low *)
END_IF;
STW1 := cmd;

(* Speed setpoint: 16#4000 = 100 percent, limited to +/- 200 percent *)
IF RunReq AND (RefSpeed_Hz > 0.0) THEN
    rawSP := SpeedSP_Hz / RefSpeed_Hz * 16384.0;
ELSE
    rawSP := 0.0;
END_IF;
NSOLL_A := REAL_TO_INT(LIMIT(-32767.0, rawSP, 32767.0));

(* Supervision *)
tRunProve(IN := RunReq AND NetOK AND (NOT Running) AND (NOT Fault), PT := T#5s);

IF NOT NetOK THEN
    Alarm := 202;
ELSIF Fault THEN
    Alarm := 200;
ELSIF tRunProve.Q THEN
    Alarm := 201;
ELSE
    Alarm := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Situation | STW1 (typical) | Result |
| --- | --- | --- |
| Idle, healthy | 16#047E | Drive ready, no run |
| Run requested | 16#047F | Drive runs at NSOLL_A |
| Coast requested | 16#047D | OFF2 active, drive coasts |
| Quick stop requested | 16#047B | OFF3 active, fast ramp stop |
| Fault acknowledge | 16#04FE | Bit 7 set with ON/OFF1 low |

**Key Points**

- Many drives require ON/OFF1 to be low while acknowledging a fault, and need a rising edge on the acknowledge bit. The block above guarantees both.
- Data-type conversions (`INT_TO_WORD`, `WORD_TO_INT`, `REAL_TO_INT`) and bit access syntax differ among PLC platforms. Adapt to the target environment.
- Keep the drive I/O mapping (raw words) in one place and expose clear Boolean and REAL tags to the rest of the program.

### Hardwired I/O versus Fieldbus

| Aspect | Hardwired I/O | Fieldbus |
| --- | --- | --- |
| Wiring effort | One pair per signal; grows with drive count | One cable per drive or segment |
| Signal count | Limited by terminals | Hundreds of data points |
| Diagnostics | Few relay outputs and analog values | Full status, fault codes, current, torque, temperature, energy |
| Parameter access | Keypad or software tool only | Remote read/write from PLC |
| Reference resolution | Limited by analog converters and noise | Full digital resolution, no drift |
| Noise immunity | Depends on wiring practice | Digital error checking, though still sensitive to EMC and network faults |
| Update behavior | Immediate, no network dependence | Depends on scan, network cycle, drive task |
| Failure modes | Wire break, terminal fault, drift | Network loss, address errors, firmware or profile mismatch |
| Commissioning | Terminal checks with multimeter | Network configuration, device description files, addressing |
| Cost at low count | Low | Higher (option cards, switches, cabling) |
| Cost at high count | Rises with I/O and wiring labor | Typically lower per drive |
| Safety functions | Hardwired STO is the norm | Only certified safety protocols qualify |
| Flexibility to change | Rewiring required | Mostly a configuration change |

```mermaid
flowchart TD
    A["Select drive control interface"] --> B{"Safety function required (STO, E-stop)?"}
    B -- "Yes" --> C["Hardwire STO to a safety relay or safety PLC, or use a certified safety protocol"]
    B -- "No" --> D{"Scope of application"}
    C --> D
    D -- "One or few drives, few signals, existing wiring" --> E["Hardwired I/O: run, reset, 4-20 mA reference, relay status"]
    D -- "Many drives, need diagnostics and remote parameters" --> F["Fieldbus: Ethernet-based network matching the PLC platform"]
    D -- "Need robust fallback plus rich data" --> G["Hybrid: fieldbus for commands, reference, data; hardwired enable, STO, optional local control"]
    F --> H{"Network available on PLC and drive?"}
    H -- "EtherNet/IP" --> I["ODVA drive profile or vendor assemblies"]
    H -- "PROFINET" --> J["PROFIdrive telegram"]
    H -- "Modbus" --> K["Vendor register map; verify scan time"]
    H -- "EtherCAT or CANopen" --> L["CiA 402 objects"]
```

### Hybrid Architectures and Control Source Arbitration

Production systems often combine both methods.

- **Fieldbus for control and data.** The PLC sends the run command, reference, and ramp selections over the network, and reads status, current, torque, and fault codes.
- **Hardwired enable.** A hardware enable input, wired through the safety circuit or the PLC, must be ON for the drive to produce output. It provides a fast, independent shutdown.
- **Hardwired STO.** The dual-channel safe torque off input is wired to a safety relay or safety controller.
- **Hardwired status or fallback.** A healthy/fault relay to the PLC gives a diagnostic path independent of the network. A local/remote selector switch can provide hand operation for maintenance.

**Control source selection.** Drives provide a command source selection and a reference source selection (terminals, fieldbus, keypad, or an automatic mode controlled by a digital input). Common patterns:

| Pattern | Command Source | Reference Source | Use |
| --- | --- | --- | --- |
| Fully networked | Fieldbus | Fieldbus | Automated systems with many drives |
| Hybrid | Terminals | Fieldbus | Operator buttons plus automated speed |
| Hardwired | Terminals | Analog input | Simple, standalone drives |
| Local override | Keypad | Keypad | Maintenance, switched by a Local/Remote input |

**Key Points**

- Define who has control in each mode, and what happens on switching. A drive switched from local to remote while the network run bit is high may start immediately. Many drives avoid this with a "requires new start" setting.
- Do not leave both interfaces able to start the drive unless that is the intended design.
- Keep the hardwired enable independent from the network, so a hung program or a network fault cannot hold the drive enabled.

### Drive Parameter Configuration

Generic parameter groups (names and numbering vary widely):

| Parameter | Purpose | Notes |
| --- | --- | --- |
| Command source select | Terminals, fieldbus, keypad | Must match the intended interface |
| Reference source select | Analog input, fieldbus, preset, keypad | May differ from the command source |
| Fieldbus protocol / profile | Chooses the network and profile | May require a power cycle to take effect |
| Node address / IP / station name | Network identity | Unique on the network |
| Baud rate, parity, stop bits | Serial settings | Must match all nodes |
| Communication loss action and time | Safe response on lost data | Set deliberately |
| PLC idle action | Response when the PLC is in Program mode | Set deliberately |
| Process data mapping | Which parameters are in cyclic data | Keep size and order identical on PLC and drive |
| Digital input function assignment | Run, reset, enable, preset, etc. |  |
| Input type (sink/source) | Matches PLC output type |  |
| Analog input type and range | Voltage or current | Often both a switch and a parameter |
| Analog input min/max scaling | Frequency at minimum and maximum signal | Must match PLC scaling |
| Analog loss action | Response to a signal below live zero |  |
| Relay/digital output function | Running, fault, ready, etc. | Healthy relay is fail-safe |
| Analog output function and scaling | Reported variable and full scale |  |
| STO configuration | Safety input behavior and diagnostics | Follow the drive's safety manual |
| Save to non-volatile memory | Persistent vs RAM-only | Avoid frequent writes to non-volatile storage |

### Safety, Standards, and Cybersecurity

- **Standard fieldbus is not a safety function.** Emergency stop and STO must not depend solely on a standard (non-safety) network or on PLC software. Hardwire the safe torque off input, or use a certified safety protocol such as PROFIsafe, CIP Safety, or Fail Safe over EtherCAT (FSoE) with a safety-rated controller and drive.
- **STO limitations.** STO removes drive torque and does not provide electrical isolation or hold a load. An overhauling load needs a mechanical brake or another independent means of restraint.
- **Relevant standards** (verify the editions and applicability in your region):
  - IEC 61800-5-2: functional safety of adjustable speed electrical power drive systems (STO, SS1, SLS, and others)
  - IEC 60204-1: electrical equipment of machines, including stop categories and emergency stop requirements
  - IEC 61800-7: generic interface and use of profiles for power drive systems (including CiA 402 mapping)
  - IEC 61800-3: EMC requirements for drives
  - IEC 62443: industrial network and control system cybersecurity
- **Cybersecurity.** Many drive protocols (Modbus in particular) have no authentication or encryption. Segment control networks from enterprise IT, restrict access, disable unused services, set passwords on the drive and its web server, and manage firmware updates. Treat remote parameter write access as a controlled capability.
- **Stored energy and lockout.** Follow the manufacturer's instructions for DC bus discharge time and apply lockout/tagout before servicing, regardless of the control method.

### Commissioning Checklist

**Hardwired**

- Confirm the input mode (sink/source), voltage or current signal selection, and terminal assignments against drawings.
- Verify the polarity and level of each digital signal with a meter before connecting the PLC.
- Calibrate the analog chain: apply 4 mA, 12 mA, and 20 mA and confirm 0 Hz, mid-scale, and full-scale readings at the drive, and confirm PLC feedback.
- Test the analog-loss response by disconnecting the reference wire.
- Test the healthy relay by removing drive control power and confirming a fault indication.
- Confirm 3-wire stop and 2-wire restart behavior after simulated power loss.

**Fieldbus**

- Verify addresses, device names, and network settings, and confirm no duplicates.
- Import the correct device description file (EDS, GSDML, or add-on profile) and confirm the cyclic data size and order match the drive configuration.
- Confirm the connection status, update rate, and absence of timeouts under normal load.
- Force each control bit with the drive's local keypad disabled and confirm the state changes.
- Test the communication-loss action by pulling the cable and by putting the PLC into Program mode.
- Test fault acknowledge, quick stop, and coast commands.
- Verify scaling in both directions with known values (for example, command 50% and confirm the displayed frequency).

**Both**

- Confirm the STO path and emergency stop function independently of the standard control path.
- Record the settings and the measured response times.

### Troubleshooting

| Symptom | Likely Causes | Corrective Actions |
| --- | --- | --- |
| Drive does not start (hardwired) | Enable or STO input open; wrong command source; input sink/source mismatch; stop contact open in 3-wire circuit | Check the drive status display, enable and STO terminals, and input mode |
| Drive does not start (fieldbus) | Command source not set to fieldbus; control-by-PLC bit missing; wrong control word sequence; fault active | Check the control source parameter and the control word values, and clear the fault |
| Drive runs but at the wrong speed | Reference source not set to the interface used; scaling mismatch; unit mismatch (Hz, rpm, percent, Hz×10) | Verify the source parameter, min/max scaling, and units |
| Reference jitters or drifts | Electrical noise; ground loop; poor shield termination; voltage signal on a long run | Use 4-20 mA, shielded twisted pair, correct shield termination, signal isolator |
| Reference stuck at one value | Analog input mode mismatch (volts vs mA); open wire | Check the input type switch and parameter, and measure the signal |
| Digital input always ON | Leakage from solid-state or triac outputs; sink/source mismatch | Use a relay or add a bleeder; correct the input mode |
| Fault cannot be reset | Reset is edge-triggered and held high; run command still active; fault condition persists | Pulse the reset, drop run, and clear the root cause |
| Communication fault at start-up | Wrong address, name, or IP; mismatched data size or profile; termination missing; cable fault | Verify the network settings, description file, and wiring |
| Intermittent comm loss | RPI too fast; network congestion; electrical noise; poor connectors | Increase the RPI, review the switch configuration and cabling, and inspect the shield |
| Modbus read returns the wrong data | Off-by-one address; wrong register type; word order error | Confirm the addressing convention and test with a known parameter |
| Reference or command accepted but ignored | Drive in local mode; hand-off-auto selector in the wrong position | Check the control source and the Local/Remote status |
| Drive stops when PLC goes to Program mode | Idle action set to fault or stop | Set the idle action per the intended design |
| Parameter writes stop working or are lost | Non-volatile memory write limit or power-cycle reset of values | Write to RAM-only registers for frequent values; save intentionally |
| Network lost when a drive is powered down | Embedded switch loses power in a line topology | Use external switches, a ring design, or the drive's power-independent port option if available |

**Conclusion**

Hardwired I/O and fieldbus are two ways to carry the same information: commands, references, status, feedback, parameters, and diagnostics. Hardwired signals are simple, fast to troubleshoot, and independent of the network, but they scale poorly and report little. A fieldbus gives full control, status, and diagnostic access over one cable, with resolution and flexibility that analog signals cannot match, in exchange for network design, addressing, profile mapping, and supervision work. Safety functions need hardwired STO or a certified safety protocol in either case. Many installations therefore combine fieldbus for control and data with hardwired enable, STO, and a local fallback. In every design, the PLC program should check feedback, define the response to lost communication or signals, and keep the safety path independent.

**Related Topics**

- Drive profiles in depth: PROFIdrive telegrams, ODVA AC/DC Drive profile, and CiA 402 modes
- Safe torque off, safe stop functions, and safety networks (PROFIsafe, CIP Safety, FSoE)
- Industrial Ethernet design: managed switches, VLANs, IGMP, ring redundancy (DLR, MRP)
- Analog signal conditioning, isolation, and calibration
- EMC and grounding practice for VFD installations
- Drive parameter backup, cloning, and version management
- Using add-on profiles, EDS/GSDML files, and PLC function libraries for drives
- Motor control center (MCC) intelligent starters and networked motor protection
- Industrial cybersecurity (IEC 62443) for drive and PLC networks
- Using drive diagnostics for predictive maintenance and energy monitoring