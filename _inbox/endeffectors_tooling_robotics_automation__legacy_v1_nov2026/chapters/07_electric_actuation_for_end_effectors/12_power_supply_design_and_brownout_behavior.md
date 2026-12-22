## Power supply design and brownout behavior


### Overview and Scope

Electric end effectors (parallel grippers, rotary tools, screwdriving heads, tool-changer locks, force/torque sensors, vision modules and electro-permanent magnets) sit at the far end of the longest, most flexed and most contact-laden power path in a robot cell. They combine a few high-current events (closing a gripper, stalling against a part, fastening a screw) with sensitive electronics (microcontrollers, encoders, fieldbus transceivers) that must keep working correctly when the supply is not.

A **brownout** is a sustained reduction of supply voltage below the specified operating range that does not reach zero. It differs from a **blackout** (clean loss of power) because the electronics keep running in an undefined region where logic, gate drivers and actuators behave unpredictably. For an end effector the consequences are physical: a dropped payload, a crushed part, a tool-changer that half-unlocks, or a gripper that re-enables and moves unexpectedly.

**Key Points**

- Design the power path for the voltage at the tool connector under peak load, not for the voltage at the supply terminals.
- Define the safe state (hold, release, or disable) for every actuator architecture before choosing thresholds or components.
- Separate the logic power domain from the actuator power domain so that control, diagnostics and communication survive a sag that the power stage cannot.
- Detect undervoltage in layers: hardware supervisor and gate-driver UVLO (fast), firmware thresholds with hysteresis (graded), and host-level reporting (system).
- Provide hold-up energy sized for detection latency plus safe-state transition, including capacitor tolerance, aging and temperature.
- Never auto-resume motion after a brownout. Require voltage recovery, dwell time and explicit acknowledgement.
- Validate with slow ramps, dips, interruptions, hot-plug and degraded-cable tests, because behavior varies with components, firmware and wiring.

### Electrical Load Characterization

#### Load Types and Duty Cycles

End-effector loads are strongly intermittent. The table gives representative ranges for orientation only; datasheet values always govern.

| Load | Typical rail | Peak current | Hold / idle current | Notes |
| --- | --- | --- | --- | --- |
| Parallel electric gripper (servo/BLDC + gearing) | 24 V | 2–8 A during close and stall | ~0 to 0.5 A | Hold current is near zero if the drive is self-locking |
| Electric screwdriver / nutrunner head | 24–48 V | 5–20 A | < 0.5 A | Torque transients at fastening completion |
| Motorized tool-changer lock | 24 V | 1–3 A for under 1 s | ~0 A | Position/lock sensors stay powered |
| Solenoid / latching lock | 24 V | 0.5–2 A pull-in | 30–50 % of pull-in with a PWM economizer | Pull-in needs minimum voltage |
| Electro-permanent magnet | 24 V | Short multi-ampere pulse | 0 W | Pulse energy must be fully delivered |
| Electric vacuum pump | 12/24 V | 2–6 A at start | 1–3 A | Start-up current is much higher than running current |
| F/T sensor, tactile array, camera, illumination | 5–24 V | 0.1–1 A | Constant | Often ratiometric to supply |

#### Motor-Level Relationships

For a brushed or BLDC-based gripper axis, the electrical and torque relationships are:

$$V_{m}=IR+k_e\omega+L\frac{di}{dt}$$



$$\tau=k_tI$$

When the current controller saturates at the available voltage ($D_{max}$ is the maximum PWM duty), the stall current and torque are limited by bus voltage:

$$I_{stall}\approx\frac{D_{max}V_{bus}}{R}$$

For a lead-screw gripper with motor torque $\tau$, gear ratio $G$, screw lead $p$ (m/rev) and overall efficiency $\eta$, the axial gripping force is:

$$F_{grip}=\frac{2\pi\eta G\tau}{p}$$

With $\tau=0.04\,N\cdot m$, $G=4$, $p=3\,mm$ and $\eta=0.3$, $F_{grip}\approx100\,N$. If the bus sags enough that the current controller can no longer deliver the commanded current, torque and force fall roughly in proportion. A 15 % voltage deficit at saturation gives roughly 85 N in this example.

Two further effects of low voltage matter. No-load speed is limited to about $D_{max}V_{bus}/k_e$, so the gripper closes more slowly. Regenerative braking capability also changes, because the bus headroom for back-EMF changes.

#### Average, RMS and Peak Current

Three different current values size three different components:

- **Peak current** $I_{pk}$ sets the supply current limit, fuse/eFuse trip behavior and the voltage drop budget.
- **RMS current** $I_{rms}=\sqrt{\frac{1}{T}\int_0^T i^2\,dt}$ sets heating in cables, connectors, tool-changer contacts and the supply's thermal rating.
- **Average current** $I_{avg}$ sets average power and, for battery systems, energy consumption.

### Power Architecture

A robust end-effector power chain separates protection, transmission, local conditioning and supervision.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Electric end-effector power path (svg_diagram)</title>
<rect width="900" height="300" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Electric end-effector power path (svg_diagram)</text>
<rect x="10" y="105" width="140" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="80" y="128" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">24 V PSU</text>
<text x="80" y="144" text-anchor="middle" font-size="11" fill="#111111">constant-current limit</text>
<text x="80" y="160" text-anchor="middle" font-size="11" fill="#111111">DC-OK signal</text>
<rect x="185" y="105" width="140" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="255" y="128" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Branch eFuse</text>
<text x="255" y="144" text-anchor="middle" font-size="11" fill="#111111">UVLO, dV/dt,</text>
<text x="255" y="160" text-anchor="middle" font-size="11" fill="#111111">current limit</text>
<rect x="360" y="105" width="140" height="70" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="430" y="128" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Dress pack +</text>
<text x="430" y="144" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">tool changer</text>
<text x="430" y="160" text-anchor="middle" font-size="11" fill="#111111">R_cable, R_contact</text>
<rect x="535" y="105" width="150" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="610" y="128" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tool input stage</text>
<text x="610" y="144" text-anchor="middle" font-size="11" fill="#111111">TVS, ideal diode,</text>
<text x="610" y="160" text-anchor="middle" font-size="11" fill="#111111">hold-up capacitor</text>
<rect x="720" y="40" width="170" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="805" y="63" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Motor driver</text>
<text x="805" y="79" text-anchor="middle" font-size="11" fill="#111111">gate UVLO, STO,</text>
<text x="805" y="95" text-anchor="middle" font-size="11" fill="#111111">current limit</text>
<rect x="720" y="170" width="170" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="805" y="193" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Wide-input DC/DC</text>
<text x="805" y="209" text-anchor="middle" font-size="11" fill="#111111">MCU, sensors,</text>
<text x="805" y="225" text-anchor="middle" font-size="11" fill="#111111">fieldbus</text>
<rect x="535" y="235" width="150" height="50" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="610" y="256" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Bus V monitor</text>
<text x="610" y="272" text-anchor="middle" font-size="11" fill="#111111">ADC + comparator</text>
<line x1="150" y1="140" x2="183" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="325" y1="140" x2="358" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="500" y1="140" x2="533" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="685" y1="140" x2="718" y2="75" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="685" y1="140" x2="718" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="610" y1="175" x2="610" y2="233" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="685" y1="260" x2="790" y2="242" stroke="#991b1b" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
</svg>

#### Separate Power Domains

The motor stage needs high current and tolerates only a limited voltage range. The logic, sensor and communication stage needs little power but must keep running as long as possible. A wide-input DC/DC converter (for example, a 9–36 V input range feeding a 24 V nominal rail) lets the controller outlive the power stage during a sag, so it can detect the event, command the safe state, log the fault and report it.

Industrial interfaces formalize this separation. IO-Link (a point-to-point sensor/actuator communication standard) offers Class B ports with a separate actuator supply in addition to the sensor/logic supply. Many fieldbus M12/M8 power connectors likewise separate a system/sensor supply ($U_S$) from an actuator supply ($U_A$) so the actuator supply can be switched off while communication stays alive. Verify exact current limits against the specific interface specification.

#### Dedicated Versus Shared Supply

| Option | Advantages | Risks |
| --- | --- | --- |
| Tool power from the robot flange/controller | Simple wiring, fewer cables | Flange supplies are often limited to the order of a few hundred milliamps to about 1 A (for example, roughly 600 mA continuous on some cobot flanges; check the arm manual), so gripper peak current can cause a sag |
| Dedicated cabinet supply through the dress pack | Sized for the tool, isolated from other loads | Longer cable and contact path; a fault takes down the tool only |
| Shared cell 24 V rail | Fewer supplies | A gripper stall or short can brown out PLCs, safety devices and other tools |
| Battery (mobile manipulator) | Autonomy | Voltage sag with current, temperature and state of charge; BMS cutoffs cause hard blackouts |

### Source Selection and Sizing

#### Supply Selection Criteria

- **Rating and margin.** Size continuous output for $I_{rms}$ with a 20–30 % margin and consider temperature derating (many supplies derate above roughly 50–60 °C; check the datasheet).
- **Overload behavior.** This is the most important property for motor-type loads.
  - *Constant-current limiting* holds the current at the limit and lets voltage fall. This is the most predictable for gripper starts.
  - *Hiccup (retry) mode* shuts the output down and retries periodically. It can cause repeated brownout/restart cycles during a motor start, and can fail to start loads with large capacitance or stall current.
  - *Fold-back limiting* reduces current as voltage falls and can fail to start loads that draw high current at low voltage.
  - *Short-term power boost* (for example, 150 % for a few seconds) suits gripper peaks, subject to the datasheet duration and duty limits.
- **Capacitive load limit.** Tool-side bulk capacitance and drive DC-link capacitors act as a large capacitive load at start-up. Check the supply's maximum capacitive load or use a soft-start eFuse.
- **Regulation and transient response.** Check load regulation, output impedance and recovery time after a load step.
- **Tolerance window.** A commonly used 24 V DC industrial convention (IEC 61131-2) is −15 %/+20 % (20.4–28.8 V) with limited ripple allowance. Verify against the applicable edition.
- **Safety extra-low voltage.** Use SELV/PELV supplies (Class 2 / limited power where applicable) so the tool circuit is touch-safe and isolated.
- **Diagnostics.** A DC-OK relay or signal lets the controller know the supply is in range.
- **Redundancy.** Where availability matters, use redundancy modules (diode or MOSFET OR-ing) so one supply failure does not cause a sag.

#### Cable and Contact Voltage Budget

The loop resistance of a cable of length $L$ and cross-section $A$ is:

$$R_{loop}=\rho\frac{2L}{A}$$

with $\rho_{Cu}\approx1.68\times10^{-8}\,\Omega\cdot m$ at 20 °C. Copper resistance rises about 0.39 % per °C, so a cable at 80 °C has roughly 23 % higher resistance than at 20 °C. Small-gauge high-flex cable in a dress pack often has higher resistance than a solid conductor of the same nominal area. Tool-changer power contacts add milliohm-level resistance that increases with wear, contamination and fretting.

The minimum voltage at the tool, under peak load, is:

$$V_{tool,min}=V_{set}(1-\epsilon_{reg})-I_{pk}\left(R_{loop}+\sum R_{contact}\right)-\Delta V_{transient}$$

For a 3 m, 0.5 mm² cable: $R_{loop}=1.68\times10^{-8}\times6/(0.5\times10^{-6})=0.2016\,\Omega$. With 40 mΩ of total contact resistance and a 4.75 A peak, the drop is about 1.15 V. Practical mitigations include a higher supply setpoint within the allowed window (for example 24.5 V), larger conductors, parallel conductors or contacts, and local hold-up capacitance. Remote sensing at the tool connector is rarely available through a tool changer, so budget margin explicitly.

#### Battery-Powered Sources

A battery's terminal voltage is:

$$V_{term}=V_{oc}(SoC)-IR_{int}(T,SoC)$$

Internal resistance rises at low temperature and low state of charge, so a pack that sags only slightly at 25 °C can brown out the tool when cold. Pack voltage also varies widely over the discharge curve. Pick a tool power stage with an input range that covers the whole pack range, and coordinate thresholds with the BMS low-voltage and over-current cutoffs, because a BMS trip is a blackout rather than a sag.

### Transients, Inrush and Regeneration

#### Inrush and Hot-Plug

Charging a capacitance $C$ with a voltage ramp requires a current:

$$I_{inrush}=C\frac{dV}{dt}$$

Without limiting, inrush is bounded only by wiring resistance and capacitor ESR, which can trip the supply or eFuse and cause a sag for every other load on the branch. Use an eFuse or hot-swap controller with a dV/dt (soft-start) setting, or an NTC/pre-charge circuit. A 3300 µF tool-side capacitance charged over 50 ms draws about 1.6 A, which is easy for a supply to deliver.

Tool changers should de-energize power contacts before mating or unmating, because hot-mating can arc contacts and cause bounce-induced microinterruptions. Sequence contacts so protective earth and ground mate first and signal/power mate last (where the connector design allows).

#### Regeneration and Bus Pumping

When a motor decelerates or is back-driven, kinetic energy returns to the bus. A typical AC/DC supply cannot absorb current, so the bus voltage rises. The rotor's kinetic energy bounds the worst case:

$$E_{kin}=\tfrac{1}{2}J\omega^2$$

The capacitance needed to absorb this energy without exceeding $V_{max}$ is:

$$C_{min}\ge\frac{2E_{regen}}{V_{max}^2-V_{nom}^2}$$

For $J=2\times10^{-5}\,kg\cdot m^2$ and $\omega=300\,rad/s$, $E_{kin}=0.9\,J$. Absorbing this entirely between 24 V and 30 V would need about 5.6 mF. In practice only part of the energy returns (friction and copper losses consume the rest), but the example shows why designs use deceleration limits, TVS clamps, brake choppers with a braking resistor, or larger capacitance. Overvoltage is a hazard to the same electronics that brownouts threaten.

#### Inductive Loads and Ripple

Solenoids, brakes and motor windings produce voltage spikes at turn-off. A flyback diode alone is simple but slows current decay and so slows brake or lock release; a diode with a series Zener or a TVS clamp decays faster. PWM switching injects ripple and common-mode noise onto the supply; use local decoupling, common-mode chokes where needed, and short, tightly coupled power/return paths.

### Brownout Fundamentals

#### Terminology

| Term | Meaning | Typical cause |
| --- | --- | --- |
| Transient dip / sag | Brief undervoltage (microseconds to hundreds of milliseconds) | Load step, other axis accelerating, inrush |
| Brownout | Sustained undervoltage, not zero | Overloaded or current-limited supply, high cable/contact resistance, cold or depleted battery |
| Blackout / interruption | Voltage falls to zero | Breaker/eFuse trip, BMS cutoff, unplugged connector, e-stop power removal |
| Overvoltage | Voltage above the maximum rating | Regeneration, load dump, supply fault |

#### Effects on Subsystems

| Subsystem | Brownout effect | Consequence | Mitigation |
| --- | --- | --- | --- |
| Microcontroller | Operation near or below minimum supply, erratic execution, repeated resets | Undefined outputs, corrupted state | Brown-out reset (BOR), external supervisor, wide-input regulator |
| Gate driver / power stage | Insufficient gate drive leaves MOSFETs partially enhanced | Heating, torque loss, in poor designs shoot-through | Driver UVLO, disable the stage before UVLO is reached |
| Motor torque and speed | Voltage-limited current | Reduced grip force and speed | Foldback of motion, early detection |
| Brake / solenoid / lock | Pull-in or release voltage not reached | Partial release, drag, incomplete unlock | Voltage monitoring, economizer with adequate headroom, separate supply |
| Sensors | Ratiometric outputs scale with supply; reference shifts | False grip/no-grip detection | Regulated reference, ADC-referenced measurement |
| Fieldbus transceiver | Frame errors, link loss | Watchdog trips, stale commands | Defined safe defaults, command-validity checks |
| Non-volatile memory | Interrupted write | Corrupted parameters or calibration | Journaled/atomic writes, FRAM, write only when voltage is good |

#### Power-Loss Behavior by Gripper Architecture

| Architecture | Behavior on power loss | Brownout risk | Notes |
| --- | --- | --- | --- |
| Spring-closed (electrically opened) | Retains grip | May fail to open, pinch or release failure | Opening needs adequate voltage |
| Self-locking drive (lead screw, worm) | Usually retains grip through friction | Creep under vibration or shock; unintended motion if commanded during brownout | Do not issue open commands under low voltage |
| Backdrivable drive (voice coil, low-ratio gearing) | Releases | Highest payload-drop risk | Add a mechanical latch or power-off brake |
| Power-off holding brake | Brake engages when de-energized | Voltage between release and drop-out can cause partial drag | Sequence motor hold and brake engagement |
| Electro-permanent magnet | Retains state | Interrupted switching pulse leaves partial magnetization | Do not start a pulse unless enough energy is guaranteed |
| Electromagnet (holds only when powered) | Releases | Payload drop | Needs backup energy |
| Electric vacuum pump | Vacuum decays | Reduced vacuum under sag | Check valve, accumulator, vacuum sensing |
| Electroadhesive | Residual hold decays | Hold weakens | Needs a continuous high-voltage supply |

### Hold-Up and Ride-Through Design

Hold-up capacitance keeps the downstream circuitry alive long enough to detect the event, move to the safe state and save critical data. For a constant-power load such as a DC/DC converter:

$$t_{hold}=\frac{C\left(V_{1}^{2}-V_{2}^{2}\right)}{2P}$$

For a constant-current load:

$$t_{hold}=\frac{C\left(V_{1}-V_{2}\right)}{I}$$

Solving for the required capacitance:

$$C\ge\frac{2Pt_{hold}}{V_1^2-V_2^2}$$

where $V_1$ is the voltage at the start of the event and $V_2$ the minimum voltage at which the downstream stage still works. The design constraint is:

$$t_{detect}+t_{respond}+t_{save}<t_{hold}$$

Design practices:

- **Isolate the hold-up capacitor.** Use an ideal-diode (MOSFET) or reverse-blocking stage so the capacitor feeds only the logic and safe-state loads, instead of discharging back into a faulted upstream rail.
- **Derate the capacitor.** Allow for tolerance (±20 % is common for electrolytics), aging (end-of-life capacitance and ESR), and low temperature (ESR rises, effective capacitance falls). As a rule of thumb, electrolytic capacitor life roughly doubles for every 10 °C of reduction in operating temperature.
- **Include converter efficiency.** The upstream power is the load power divided by the DC/DC efficiency.
- **Consider supercapacitors or small batteries** where the safe-state transition needs substantially more energy (for example, to switch an electro-permanent magnet or to release a brake), subject to their own ESR and leakage.

### Brownout Detection and Response

#### Layered Supervision

1. **Hardware UVLO** in the gate driver and DC/DC converter protects the power stage independently of firmware. It acts in microseconds but its threshold is fixed and usually low.
2. **Comparator or supervisor IC** on the bus triggers an interrupt or disables the driver directly at a defined threshold. This is the fast path.
3. **MCU brown-out reset and programmable voltage detector** protect the MCU itself. Pick a BOR level high enough that flash and peripherals are valid.
4. **Firmware ADC monitoring** with debounce, hysteresis and graded states produces diagnostics, derating and controlled shutdown.
5. **Host reporting** over the fieldbus or IO-Link events lets the robot controller stop the program and log the cause.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Brownout threshold ladder for a 24 V tool rail (svg_diagram)</title>
<rect width="760" height="350" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Brownout threshold ladder for a 24 V tool rail (svg_diagram)</text>
<rect x="130" y="50" width="220" height="20" fill="#f8d7da" stroke="#555555" />
<rect x="130" y="70" width="220" height="142" fill="#d4edda" stroke="#555555" />
<rect x="130" y="212" width="220" height="15" fill="#fff3cd" stroke="#555555" />
<rect x="130" y="227" width="220" height="25" fill="#ffe0b2" stroke="#555555" />
<rect x="130" y="252" width="220" height="34" fill="#f5c6cb" stroke="#555555" />
<rect x="130" y="286" width="220" height="34" fill="#d9d9d9" stroke="#555555" />
<line x1="130" y1="151" x2="350" y2="151" stroke="#166534" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="124" y="74" text-anchor="end" font-size="11" fill="#111111">28.8 V</text>
<text x="124" y="155" text-anchor="end" font-size="11" fill="#111111">24 V nominal</text>
<text x="124" y="210" text-anchor="end" font-size="11" fill="#111111">20.4 V</text>
<text x="124" y="228" text-anchor="end" font-size="11" fill="#111111">19.5 V</text>
<text x="124" y="256" text-anchor="end" font-size="11" fill="#111111">18.0 V</text>
<text x="124" y="290" text-anchor="end" font-size="11" fill="#111111">16.0 V</text>
<text x="360" y="64" font-size="11" fill="#111111">Over-range: TVS / overvoltage clamp</text>
<text x="360" y="124" font-size="11" fill="#111111">Normal operation (20.4 V to 28.8 V window)</text>
<text x="360" y="223" font-size="11" fill="#111111">Warning: log and notify host (entry below 20.4 V, exit above 21.4 V)</text>
<text x="360" y="244" font-size="11" fill="#111111">Derated: limit motion, hold current exempt (entry below 19.5 V)</text>
<text x="360" y="266" font-size="11" fill="#111111">Safe-hold: stop motion, save state, latch fault (below 18.0 V)</text>
<text x="360" y="282" font-size="11" fill="#111111">Recovery needs above 22.0 V for 500 ms plus host acknowledgement</text>
<text x="360" y="307" font-size="11" fill="#111111">Hardware UVLO: power stage off (about 16 V, vendor dependent)</text>
</svg>

The thresholds are an example for a driver rated 18–30 V with a 16 V hardware UVLO; derive real values from the driver, regulator and sensor datasheets. The firmware acts above the hardware UVLO so the controlled response happens first.

#### Voltage-Based Foldback

Instead of a single step derate, a linear foldback reduces the motion current limit smoothly between $V_{hi}$ and $V_{lo}$:

$$f(V)=\min\!\left(1,\max\!\left(0,\frac{V-V_{lo}}{V_{hi}-V_{lo}}\right)\right),\qquad I_{lim}=f(V)\,I_{max}$$

With $V_{lo}=18.0\,V$ and $V_{hi}=20.4\,V$, a bus at 19.5 V gives $f=0.625$. Foldback should reduce speed, acceleration and opening motion first. For architectures that depend on motor current to hold the payload, holding torque should be the last quantity reduced, because lowering it can itself drop the part.

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> INIT: power-on, BOR released
    INIT --> NORMAL: self-test OK and V above restart threshold
    NORMAL --> WARNING: V below 20.4 V (debounced)
    WARNING --> NORMAL: V above 21.4 V
    WARNING --> DERATED: V below 19.5 V
    DERATED --> WARNING: V above 20.5 V
    DERATED --> SAFE_HOLD: V below 18.0 V
    NORMAL --> SAFE_HOLD: V below 18.0 V
    WARNING --> SAFE_HOLD: V below 18.0 V
    SAFE_HOLD --> NORMAL: V above 22.0 V for 500 ms and host acknowledge
    SAFE_HOLD --> INIT: reset by BOR or watchdog
```

#### Firmware Supervisor

The following C module is an illustrative sketch; the hardware-abstraction functions are platform-specific and the timing assumes a 1 kHz call rate.

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum { PWR_NORMAL = 0, PWR_WARNING, PWR_DERATED, PWR_SAFE_HOLD } pwr_state_t;

/* Falling (entry) thresholds in millivolts, indexed by pwr_state_t */
static const uint32_t k_entry_mv[4] = { 0u, 20400u, 19500u, 18000u };

#define HYST_MV             1000u   /* added to an entry threshold to leave that level */
#define RESTART_MV         22000u   /* required to leave SAFE_HOLD */
#define RESTART_DWELL_MS     500u
#define FALL_DEBOUNCE_MS       3u   /* consecutive 1 ms samples below a threshold */

#define FAULT_UV_WARN      0x0101u
#define FAULT_UV_SAFE_HOLD 0x0102u

typedef struct {
    pwr_state_t state;
    uint16_t    fall_cnt_ms;
    uint16_t    dwell_ms;
    bool        ack_pending;
} pwr_sup_t;

/* Platform hooks */
extern void motor_set_motion_limit_pct(uint8_t pct); /* speed/peak current; holding current exempt */
extern void motor_enter_safe_state(void);            /* hold or disable per gripper architecture;
                                                        stays disabled until explicit host enable */
extern void nv_save_critical_state(void);            /* journaled, CRC-protected, brownout-safe */
extern void fault_latch(uint16_t code);
extern void fault_log(uint16_t code);

static void enter_state(pwr_sup_t *s, pwr_state_t next)
{
    s->state = next;
    switch (next) {
    case PWR_NORMAL:
        motor_set_motion_limit_pct(100u);
        break;
    case PWR_WARNING:
        motor_set_motion_limit_pct(100u);
        fault_log(FAULT_UV_WARN);
        break;
    case PWR_DERATED:
        motor_set_motion_limit_pct(60u);
        break;
    case PWR_SAFE_HOLD:
        motor_enter_safe_state();
        nv_save_critical_state();
        fault_latch(FAULT_UV_SAFE_HOLD);
        s->ack_pending = true;
        break;
    }
}

void pwr_sup_step_1ms(pwr_sup_t *s, uint32_t v_mv)
{
    /* Worst level whose entry threshold this sample violates */
    pwr_state_t worst = PWR_NORMAL;
    for (int k = PWR_SAFE_HOLD; k >= PWR_WARNING; --k) {
        if (v_mv < k_entry_mv[k]) { worst = (pwr_state_t)k; break; }
    }

    if (worst > s->state) {                     /* escalate, debounced */
        if (++s->fall_cnt_ms >= FALL_DEBOUNCE_MS) {
            enter_state(s, worst);
            s->fall_cnt_ms = 0u;
            s->dwell_ms = 0u;
        }
        return;
    }
    s->fall_cnt_ms = 0u;

    if (s->state == PWR_SAFE_HOLD) {            /* latched recovery path */
        if (v_mv > RESTART_MV) {
            if (s->dwell_ms < RESTART_DWELL_MS) { s->dwell_ms++; }
        } else {
            s->dwell_ms = 0u;
        }
        if (s->dwell_ms >= RESTART_DWELL_MS && !s->ack_pending) {
            enter_state(s, PWR_NORMAL);
            s->dwell_ms = 0u;
        }
    } else if (s->state > PWR_NORMAL &&
               v_mv > k_entry_mv[s->state] + HYST_MV) {  /* de-escalate one level */
        enter_state(s, (pwr_state_t)(s->state - 1));
    }
}

void pwr_sup_host_ack(pwr_sup_t *s) { s->ack_pending = false; }
```

A comparator at about 18 V should additionally drive an interrupt or directly disable the driver, so the safe-state transition does not depend on the 1 ms polling loop.

#### Persistent State Under Brownout

- Write only when the supervisor reports adequate voltage. Never start a flash erase during a sag; flash erase and program operations can take milliseconds to tens of milliseconds (device dependent), which may exceed the hold-up time.
- Prefer FRAM or an append-only journal with per-record CRC and a commit marker so an interrupted write leaves the previous valid record intact.
- Keep the amount of data saved during the event minimal (grip state, fault code, minimum voltage seen) and keep calibration writes out of the brownout path.

#### Restart Policy and Brownout Loops

A brownout loop occurs when starting a motor causes a sag, the sag resets the controller, and the restart repeats the motor start. Prevent it with soft-start and acceleration limits, staged enabling (logic first, then power stage), a restart threshold above the entry threshold, and a dwell time before re-enabling. Resume motion only after an explicit acknowledgement, and re-verify the grip state with sensors rather than assuming it.

#### Communications and Safe Defaults

After any reset, outputs must default to the safe state, not to the last commanded state. A buffered "open" command replayed after a brownout is a hazard. Use a fieldbus watchdog with defined fail-safe behavior (for example, hold position and report) and require a fresh valid command and an explicit enable after recovery. Report faults through the interface's native mechanism (for example, IO-Link events, CAN emergency messages, EtherCAT emergency/diagnosis objects or latched status registers).

### Protection Circuits

- **Reverse polarity.** A P-channel MOSFET or ideal-diode controller has much less loss than a Schottky diode at multi-ampere currents.
- **Electronic fuse (eFuse).** A hot-swap/eFuse device provides current limiting, dV/dt soft-start, undervoltage lockout, overvoltage cutoff and reverse blocking. Examples include industrial eFuse and UV/OV protection controller families from several vendors; verify current datasheets.
- **TVS diode.** For a 24 V rail, choose a unidirectional TVS with a stand-off voltage above the maximum operating voltage (for example, a 26–28 V stand-off class) and a clamp voltage below the lowest absolute maximum rating downstream. Size its pulse power for inductive and regenerative energy.
- **Fusing and cable protection.** A fuse or eFuse must protect the wire. Pick the trip current so the cable and contacts survive a fault until the protection acts.
- **Selective branch protection.** Use electronic circuit breakers or active current-limited distribution modules per branch so a short or stall on the end-effector branch does not drop the shared rail below the PLC, safety-relay or neighboring-tool minimum.
- **Overvoltage clamp or brake chopper** for regeneration, with the dissipation rating matched to the worst deceleration.

### Grounding, EMC and Isolation

- Use a star or single-point reference between power and logic returns so motor return current does not shift the logic ground, which would show up as measurement error or communication faults.
- Keep power loops small and decouple at the driver and the DC/DC input.
- Terminate cable shields according to the cell's EMC strategy, typically at the cabinet end with a low-impedance 360° connection and, where needed, a high-frequency path at the tool.
- Isolate the fieldbus and, where appropriate, the sensor supply from the power stage, particularly with long cables and tool changers where ground potential differences exist.

### Safety Standards and Functional Safety Considerations

The following standards bear on power-loss and undervoltage behavior. Check the applicable edition and clause numbers before citing them.

- **IEC 60204-1** (electrical equipment of machines) requires protection against supply interruption or voltage reduction, and that restoration does not create a hazardous situation (clause 7.5 in common editions).
- **ISO 10218-1/-2** and **ISO/TS 15066** (industrial and collaborative robots) require the end-effector hazards to be assessed, including power loss and payload retention.
- **ISO 13849-1/-2** and **IEC 62061** address safety-related control system design, and fault lists commonly include loss or fluctuation of supply.
- **IEC 61800-5-2** defines Safe Torque Off (STO), a safety function that removes the energy able to produce motor torque. Its dedicated 24 V supply and supervision need their own undervoltage design.
- **IEC 61131-2** gives the common 24 V DC supply tolerance convention, and **IEC 61000-4-29** and **IEC 61000-6-2** cover DC dip/interruption immunity testing and industrial immunity.

The risk assessment should record, per actuator architecture, what happens at blackout, at brownout and at restoration, and which hazards (payload drop, crush, unexpected motion, failure to release) remain.

### Worked Design Example

**Example**

Specification: a 24 V self-locking electric parallel gripper with a force/torque sensor and a tool-mounted light, connected through a 3 m, 0.5 mm² dress-pack cable and a tool changer. The grip cycle is 3 s: 0.3 s of close/stall at peak current and 2.7 s of hold and idle.

| Load | Peak | Hold / idle |
| --- | --- | --- |
| Gripper motor driver | 4.00 A | 0.40 A |
| F/T sensor | 0.15 A | 0.15 A |
| Illumination | 0.50 A | 0.50 A |
| Tool logic | 0.10 A | 0.10 A |
| **Total** | **4.75 A** | **1.15 A** |

Design steps:

1. **Currents.** $I_{pk}=4.75\,A$, $I_{avg}=1.51\,A$ and $I_{rms}=1.86\,A$ from the duty profile.
2. **Supply.** A dedicated 24 V / 5 A supply with constant-current limiting (no hiccup) and a short-term boost rating. Peak is 95 % of the rated current for only 0.3 s per 3 s, and average loading is about 30 %. Adjust the setpoint to 24.5 V, within the allowed window.
3. **Voltage budget.** With 40 mΩ of contact resistance, the loop resistance is 0.2416 Ω, giving a 1.15 V drop at peak and a worst-case tool voltage of about 23.1 V (setpoint tolerance −1 %). This is well above the driver's 18 V minimum, with margin for cable aging.
4. **Domains.** Tool logic, sensors and communication run from a wide-input DC/DC converter behind an ideal diode and hold-up capacitor; the motor driver connects to the protected rail directly.
5. **Hold-up.** The essential logic and hold loads are about 15 W. For 20 ms from 24 V to 16 V, the required capacitance is 1875 µF. Allowing −20 % tolerance and aging, select 3300 µF (35.2 ms nominal, 28.2 ms at −20 %), ignoring converter efficiency, which a real design must include.
6. **Inrush.** An eFuse with a 50 ms soft-start into 3300 µF draws about 1.6 A.
7. **Thresholds.** Use the threshold ladder (warning below 20.4 V, derate below 19.5 V, safe-hold below 18.0 V, hardware UVLO about 16 V) with the supervisor shown earlier. Because the drive is self-locking, safe-hold disables the motor stage without commanding any motion, and the gripper keeps its grip mechanically.
8. **Protection and reporting.** Use a 26–28 V stand-off TVS, an eFuse branch with undervoltage lockout, a fieldbus fault report on safe-hold, and a minimum-voltage register for maintenance diagnostics.

The following script reproduces the numbers used above.

```python
import math

RHO_CU = 1.68e-8  # ohm*m at 20 C

def duty_currents(profile):
    """profile: list of (current_A, duration_s)."""
    total = sum(t for _, t in profile)
    i_avg = sum(i * t for i, t in profile) / total
    i_rms = math.sqrt(sum(i * i * t for i, t in profile) / total)
    return i_avg, i_rms

def loop_resistance(length_m, area_mm2, contacts_mohm=0.0):
    r_cable = RHO_CU * (2 * length_m) / (area_mm2 * 1e-6)
    return r_cable, r_cable + contacts_mohm * 1e-3

def holdup_const_power(c_f, v1, v2, p_w):
    return c_f * (v1**2 - v2**2) / (2 * p_w)

def required_c(p_w, t_s, v1, v2):
    return 2 * p_w * t_s / (v1**2 - v2**2)

profile = [(4.75, 0.3), (1.15, 2.7)]
i_avg, i_rms = duty_currents(profile)
print(f"I_avg = {i_avg:.2f} A, I_rms = {i_rms:.2f} A")

r_cable, r_total = loop_resistance(3.0, 0.5, contacts_mohm=40.0)
print(f"Cable: R_cable = {r_cable:.4f} ohm, R_total = {r_total:.4f} ohm")

v_set, i_pk = 24.5, 4.75
drop = i_pk * r_total
v_worst = v_set * 0.99 - drop
print(f"Drop at {i_pk} A = {drop:.3f} V ({drop / v_set * 100:.2f} % of {v_set} V); "
      f"V_tool(worst) = {v_worst:.2f} V")

c = 3300e-6
t = holdup_const_power(c, 24.0, 16.0, 15.0)
print(f"Hold-up, constant power (15 W, 24 V -> 16 V, 3300 uF): {t * 1e3:.1f} ms")
print(f"Hold-up with -20 % capacitance: {t * 0.8 * 1e3:.1f} ms")
print(f"Required C for 20 ms at 15 W: {required_c(15.0, 0.020, 24.0, 16.0) * 1e6:.0f} uF")

inrush = c * (24.0 / 0.050)
print(f"Inrush with 50 ms soft-start into 3300 uF: {inrush:.2f} A")
```

**Output**



```
I_avg = 1.51 A, I_rms = 1.86 A
Cable: R_cable = 0.2016 ohm, R_total = 0.2416 ohm
Drop at 4.75 A = 1.148 V (4.68 % of 24.5 V); V_tool(worst) = 23.11 V
Hold-up, constant power (15 W, 24 V -> 16 V, 3300 uF): 35.2 ms
Hold-up with -20 % capacitance: 28.2 ms
Required C for 20 ms at 15 W: 1875 uF
Inrush with 50 ms soft-start into 3300 uF: 1.58 A
```

These are first-order estimates. Real behavior varies with converter efficiency, capacitor ESR and aging, temperature, wiring and supply dynamics, so confirm by measurement.

### Validation and Test Plan

Measure at the tool connector (not at the supply) with a differential voltage probe, a current probe and a programmable DC source with arbitrary waveform capability.

| Test | Method | Pass criteria |
| --- | --- | --- |
| Steady-state limits | Run full grip cycles at 20.4, 24 and 28.8 V at the tool | No faults, specified force and speed |
| Load step | Scope the bus during close and stall, and during screw completion | Minimum voltage stays above the warning threshold with margin |
| Slow ramp down/up | 24 V to 0 V and back at roughly 0.1, 1 and 10 V/s | No spurious motion, no reset oscillation, deterministic state |
| Dips and interruptions | Depth/duration matrix in the style of IEC 61000-4-29, classified by performance criteria A/B/C | Behavior matches the declared criterion for each case |
| Payload retention | Hold a worst-case payload and remove or ramp power at several rates | No drop, no unintended release |
| Repetitive power cycling | Thousands of cycles, including cycling during writes | No NV corruption, consistent recovery |
| Hot-plug / tool change | Mate and unmate under power and unpowered | Inrush within limits, no latch-up, no contact damage |
| Degraded path | Add 0.5–1 Ω series resistance to emulate aged cable/contacts | Diagnostics trigger, safe state reached, no unsafe motion |
| Thermal extremes | Cold start and hot soak | Hold-up time and thresholds still meet the requirement |
| Fault injection | Short the tool branch | Branch protection trips; neighbouring loads stay above their minimum |
| Comms loss in brownout | Remove fieldbus during a sag | Safe defaults and watchdog behavior as specified |

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Gripper resets when closing on a part | Supply hiccup mode, current limit too low, or excess cable drop | Use constant-current limiting, raise the limit, enlarge conductors, add local capacitance |
| Grip force drifts low at long cable runs | Voltage-limited current at the tool | Raise setpoint within the allowed window, reduce loop resistance, review contact wear |
| Intermittent faults only after tool changes | Contact contamination or fretting | Clean or replace contacts, parallel contacts, monitor tool-side voltage |
| Controller reboots in a loop at start-up | Inrush trips the supply or a brownout loop | Soft-start, staged enable, restart hysteresis and dwell |
| Parameters corrupted after a sag | Write interrupted by power loss | FRAM or journaled writes, write only when voltage is good |
| Payload released on power loss | Backdrivable drive without a latch or brake | Add a mechanical latch or power-off brake; revisit the risk assessment |
| Overvoltage fault on deceleration | Regenerative energy with no sink | Limit deceleration, add a clamp or braking resistor, increase capacitance |
| Neighbouring devices reset when the tool faults | Shared rail without selective protection | Add per-branch electronic protection |

### Design Checklist

- The safe state is defined for blackout, brownout and restoration for each actuator.
- A voltage budget exists at the tool connector under peak load, aged cable and low-tolerance supply.
- The supply uses constant-current limiting and can start the tool-side capacitance.
- Logic power uses a wide-input regulator with hold-up energy sized by $t_{detect}+t_{respond}+t_{save}<t_{hold}$ with derating.
- Thresholds have hysteresis and debounce, and firmware acts above the hardware UVLO.
- Holding force is the last quantity reduced under foldback.
- Outputs default to the safe state after any reset, and restart needs voltage recovery, dwell and acknowledgement.
- Non-volatile writes are brownout-safe.
- Branch protection is selective, and a TVS or clamp covers regeneration and inductive spikes.
- Tests cover slow ramps, dips, hot-plug, degraded cable and payload retention.

**Conclusion**

Power supply design for electric end effectors is mainly about what happens when the supply is imperfect. Sizing the supply for peak and RMS current, budgeting voltage drop through the dress pack and tool changer, and isolating the logic domain give the controller the chance to act. Layered undervoltage detection, graded firmware responses, hold-up energy and a defined safe state turn a brownout from an unpredictable fault into a controlled event. Because real behavior depends on the supply, wiring, components and firmware, validation under degraded and transient conditions is part of the design, not an afterthought.

**Related Topics**

- Safe Torque Off (STO) and safety-rated power removal for grippers
- Power-off brakes and holding mechanisms for electric end effectors
- Tool changer electrical interfaces and contact design
- IO-Link and fieldbus power domains for tooling (Class A/B, $U_S$/$U_A$)
- Motor drive selection and current limiting for gripper actuators
- Regenerative energy handling and braking resistors
- eFuse, hot-swap and ideal-diode circuit design
- Battery management for mobile manipulators
- EMC and grounding for end-effector cabling
- Condition monitoring and predictive maintenance of tool power paths
- DC immunity testing (dips, interruptions, variations)