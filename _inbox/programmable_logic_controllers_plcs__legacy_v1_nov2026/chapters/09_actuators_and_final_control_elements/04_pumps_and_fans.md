## Pumps and Fans


### Overview

**Pumps** move liquids and **fans** move gases (usually air). Both are rotating machines driven by a motor (most often an AC induction motor) that add energy to a fluid so it can overcome elevation, pressure, and friction losses. In PLC systems they are among the most common final control elements. The PLC starts and stops them, adjusts their speed through a variable frequency drive (VFD), monitors their health, and protects them from damaging conditions such as dry running, overpressure, and overload.

This topic covers machine types, the physics that govern performance (system curves, pump curves, affinity laws), flow control methods, motor starting and VFD control, PLC interfaces, protection and interlocks, multi-pump sequencing, installation, commissioning, and troubleshooting. Specific ratings, curves, and limits vary by manufacturer and model, so the datasheet and performance curve of the selected machine always govern.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Flow, Pressure, Head, and Power

- **Flow rate ($Q$)** is the volume moved per unit time (for example m³/h, L/s, gpm, or CFM for air).
- **Pressure ($P$)** is force per unit area (kPa, bar, psi). For fans, small pressures are often expressed in Pa or inches of water column.
- **Head ($H$)** is the energy added per unit weight of liquid, expressed as an equivalent height of fluid column (meters or feet). Head is independent of liquid density, while pressure is not:

$$P = \rho \, g \, H$$

where $\rho$ is density (kg/m³), $g$ is 9.81 m/s², and $H$ is in meters, giving $P$ in Pa.

- **Hydraulic power** is the useful power delivered to the fluid:

$$P_{hyd} = \rho \, g \, Q \, H$$

with $Q$ in m³/s, giving watts. For a fan, the equivalent is $P_{air} = Q \cdot \Delta P$ with $\Delta P$ in Pa.

#### Efficiency and Shaft Power

Not all input power becomes useful fluid power. The pump or fan efficiency $\eta$ is

$$\eta = \frac{P_{hyd}}{P_{shaft}}$$

so the shaft power needed is

$$P_{shaft} = \frac{\rho \, g \, Q \, H}{\eta}$$

The motor then draws more electrical power than the shaft power, because of motor (and drive) losses.

#### Motor Speed and Poles

The synchronous speed of an AC induction motor is

$$n_s = \frac{120 \, f}{p}$$

where $f$ is supply frequency in Hz, $p$ is the number of poles, and $n_s$ is in rpm. A 4-pole motor on 50 Hz has $n_s = 1500$ rpm, and on 60 Hz has 1800 rpm. The actual shaft speed is slightly lower because of slip.

#### Variable Frequency Drive (VFD)

A **VFD** (also called an inverter or adjustable frequency drive) converts fixed-frequency AC supply into variable frequency and voltage so motor speed can be adjusted. A PLC typically controls a VFD with a start/stop signal and a speed reference.

**Key Points**

- Head is a height of fluid, pressure depends on density, and power depends on flow, head, and efficiency.
- Motor speed is set by frequency and pole count, which is why a VFD can change pump or fan speed.
- A PLC commands start/stop and speed, while the VFD handles power conversion.

### Machine Types

#### Pump Classification

```mermaid
flowchart TD
    A["Pumps"] --> B["Dynamic (kinetic)"]
    A --> C["Positive displacement"]
    B --> B1["Centrifugal"]
    B --> B2["Axial flow"]
    B --> B3["Mixed flow"]
    C --> C1["Reciprocating"]
    C --> C2["Rotary"]
    C1 --> C1a["Piston / plunger"]
    C1 --> C1b["Diaphragm"]
    C2 --> C2a["Gear"]
    C2 --> C2b["Screw"]
    C2 --> C2c["Progressive cavity"]
    C2 --> C2d["Lobe / vane / peristaltic"]
```

| Pump family | Principle | Flow vs. pressure behavior | Typical use |
| --- | --- | --- | --- |
| **Centrifugal** | Impeller imparts velocity to liquid, converted to pressure in the casing (volute or diffuser) | Flow falls as head rises, flow varies strongly with system resistance | Water supply, HVAC, process transfer, cooling circuits |
| **Axial flow** | Propeller-type impeller pushes liquid along the shaft axis | High flow, low head | Drainage, flood control, circulation |
| **Gear** | Meshing gears trap and carry fluid | Nearly constant flow per revolution | Lubrication oil, viscous fluids, hydraulics |
| **Screw / progressive cavity** | Rotating screw or rotor in a stator moves fluid in sealed cavities | Nearly constant flow per revolution, gentle on shear-sensitive fluids | Viscous fluids, slurries, sludge |
| **Diaphragm** | Flexing diaphragm and check valves | Pulsating flow, dry-run tolerant in many designs | Chemical dosing, abrasive and aggressive fluids |
| **Piston / plunger** | Reciprocating piston | Pulsating flow, high pressure capability | High-pressure cleaning, injection |
| **Peristaltic** | Rollers squeeze a flexible tube | Accurate metering, no contact between fluid and mechanism | Dosing, sterile and abrasive fluids |

**Dynamic (centrifugal)** pumps deliver whatever flow the system resistance allows at the given speed. **Positive displacement (PD)** pumps deliver an almost fixed volume per revolution regardless of pressure, so closing a discharge valve causes pressure to rise until something fails. A PD pump therefore **always needs a relief or pressure protection device**, never a dead-headed discharge.

#### Fan Classification

| Fan family | Airflow direction | Pressure capability | Typical use |
| --- | --- | --- | --- |
| **Axial** | Along the shaft | Low pressure, high flow | Ventilation, cooling towers, ducted exhaust |
| **Centrifugal, forward-curved** | Radial, blades curve forward | Low to medium pressure, compact | HVAC air handlers, small blowers |
| **Centrifugal, backward-curved or airfoil** | Radial, blades curve backward | Medium to high pressure, high efficiency | Large HVAC, industrial air handling |
| **Centrifugal, radial** | Radial blades | High pressure, tolerates dirty air | Dust collection, material handling |
| **Mixed flow and inline** | Between axial and radial | Medium pressure | Inline duct fans |
| **Positive displacement blower (lobe)** | Fixed volume per rev | High pressure, nearly constant flow | Pneumatic conveying, wastewater aeration |

Fans are classified by pressure rise: low-pressure units are generally called fans, higher-pressure units blowers, and the highest compressors. Exact class boundaries vary among standards.

**Key Points**

- Centrifugal machines have flow that depends on system resistance. PD machines have flow that depends mainly on speed.
- A PD pump must never run against a closed discharge without a relief path.
- Fan type is chosen by the needed flow, pressure, efficiency, and air cleanliness.

### Performance Curves and the System Curve

#### Pump Curve

A centrifugal pump's manufacturer publishes a **performance curve** at a given speed, showing head versus flow, along with efficiency, shaft power, and required suction conditions.

```plaintext
 Head (H)
|  \
|   \  pump curve (at speed n1)
|    \          
|     \       . system curve (static + friction)
|      \    .'
|       \ .' <- operating point (intersection)
|      . \
|  . '    \
|_________\______ Flow (Q)
```

The **system curve** shows the head the piping system needs at each flow:

$$H_{sys} = H_{static} + k \, Q^2$$

where $H_{static}$ is the elevation difference plus any constant pressure difference (head that does not depend on flow) and $k Q^2$ is friction loss, which grows with the square of flow in turbulent flow.

The **operating point** is where the pump curve and the system curve intersect. Changing the pump speed moves the pump curve, and changing a throttling valve moves the system curve.

#### Best Efficiency Point (BEP)

Every centrifugal pump has a flow at which efficiency peaks, called the **best efficiency point**. Operating far from BEP causes:

- Lower efficiency and more energy cost.
- Higher radial loads, vibration, and bearing and seal wear.
- At low flow, recirculation, heating, and noise. At very high flow, cavitation risk.

[Unverified] A commonly quoted rule of thumb is to keep continuous operation within roughly 70 % to 120 % of BEP flow, though acceptable ranges differ by pump design and manufacturer.

#### Fan Curve

A fan curve plots pressure rise (static or total) against flow, with power and efficiency curves. Similar to a pump, the operating point is the intersection with the **duct system curve**:

$$\Delta P_{sys} = k \, Q^2$$

Most ducted air systems have little or no static component, so the system curve passes near the origin.

#### Affinity (Fan) Laws

For a centrifugal pump or fan with fixed impeller geometry, changing speed from $n_1$ to $n_2$ changes performance approximately according to:

$$\frac{Q_2}{Q_1} = \frac{n_2}{n_1}$$



$$\frac{H_2}{H_1} = \left(\frac{n_2}{n_1}\right)^2$$



$$\frac{P_2}{P_1} = \left(\frac{n_2}{n_1}\right)^3$$

(For fans, replace $H$ with pressure rise $\Delta P$.) Flow scales with speed, pressure or head with the square of speed, and power with the cube of speed. The laws are good approximations over moderate speed ranges, and deviate where efficiency changes significantly or where the system has a large static head.

**Example:** A fan delivering 10 000 m³/h at 1 450 rpm and drawing 7.5 kW is slowed to 1 160 rpm (80 % speed).

$$Q_2 = 10\,000 \times 0.8 = 8\,000\ \text{m³/h}$$



$$P_2 = 7.5 \times 0.8^3 = 7.5 \times 0.512 \approx 3.84\ \text{kW}$$

A 20 % reduction in flow cuts power by roughly 49 %, which is why variable speed is so effective for energy savings.

**Important limitation for pumps with high static head:** If most of the head is static (for example, lifting water to a high tank), reducing speed lowers the pump curve and may bring flow to zero while the pump still turns. Below a certain speed the pump can no longer overcome the static head, so there is a **minimum useful speed**. The affinity laws give a power cube law only along a pure friction system curve.

#### Pump Cavitation and NPSH

**Cavitation** happens when local pressure inside the pump falls below the liquid's vapor pressure, forming vapor bubbles that collapse violently as pressure recovers, causing noise, vibration, pitting, and loss of performance.

Two quantities are compared:

- **NPSH available (NPSHa):** the suction-side pressure energy above vapor pressure provided by the system.
- **NPSH required (NPSHr):** the minimum value the pump needs, published on the pump curve.

$$NPSH_a = \frac{P_{atm} + P_{surface,gauge} - P_{vapor}}{\rho g} + z_{s} - h_{f,suction}$$

where $z_s$ is the static height of the liquid surface above (positive) or below (negative) the pump centerline, and $h_{f,suction}$ is friction loss in the suction piping. To avoid cavitation, require

$$NPSH_a > NPSH_r$$

with a safety margin (commonly 0.5 m or more, or a ratio such as 1.1 to 1.3, depending on the application and standard).

**Example:** An open tank of 20 °C water sits 2 m above the pump centerline. Take atmospheric pressure as 101.3 kPa, vapor pressure as 2.34 kPa, density 998 kg/m³, and suction friction loss of 0.5 m.

$$NPSH_a = \frac{101\,300 - 2\,340}{998 \times 9.81} + 2 - 0.5 \approx 10.11 + 1.5 \approx 11.6\ \text{m}$$

If the pump requires 4 m, there is ample margin. If the same tank were 4 m **below** the pump with a long suction line, $NPSH_a$ would fall to about 5.6 m or less and the margin would shrink.

Hot liquids have high vapor pressure, and higher altitude lowers atmospheric pressure. Both reduce NPSHa.

**Key Points**

- The operating point is the intersection of the pump or fan curve with the system curve.
- Run centrifugal pumps near BEP for efficiency and reliability.
- Affinity laws: $Q \propto n$, $H \propto n^2$, $P \propto n^3$, with limits when static head is large.
- Keep NPSHa comfortably above NPSHr to prevent cavitation.

### Flow Control Methods

| Method | How it works | Energy effect | Typical use |
| --- | --- | --- | --- |
| **On/off (bang-bang)** | Machine runs fully or stops, controlled by level, pressure, or temperature | Efficient while running, but frequent starts stress motor and equipment | Sump pumps, small circulation, tanks with hysteresis |
| **Throttling valve (discharge)** | A control valve adds system resistance, moving the operating point left | Wastes energy as extra pressure drop, but simple | Legacy systems, small machines |
| **Damper or inlet guide vanes (fans)** | Restricts or pre-swirls airflow | Some saving with vanes, little with simple dampers | Legacy HVAC and process air |
| **Bypass / recirculation** | Excess flow returned to the suction | Energy is wasted, but protects pumps from low-flow operation | Minimum-flow protection, PD pumps |
| **Variable speed (VFD)** | Changes machine speed to move the pump curve | Large savings in friction-dominated systems | Modern pressure, flow, level, and temperature control |
| **Staging multiple units** | Add or remove machines to match demand | Good efficiency over wide demand range | Booster stations, chiller plants, large ventilation |
| **Impeller trimming** | Reduces impeller diameter permanently | One-time adjustment for oversized pumps | Correcting oversizing |

Throttling raises head at the pump without changing delivered work, so the extra energy is dissipated as heat in the valve. A VFD reduces the energy input itself.

[Inference] Because friction losses dominate in many HVAC and water distribution systems, VFD speed control often gives large energy savings there, while in systems with a high static head the saving is smaller. Actual savings depend on the load profile and system curve and should be estimated for the specific application.

### Motor Starting and Drives

#### Starting Methods

| Method | Description | Characteristics |
| --- | --- | --- |
| **Direct-on-line (DOL)** | Full voltage via a contactor | Simple and cheap, but high starting current and mechanical shock |
| **Star-delta** | Starts connected in star, then switches to delta | Lower starting current, but torque is also reduced, with a transient at changeover |
| **Soft starter** | Thyristors ramp up voltage | Smooth start and stop, limits current, no speed control while running |
| **VFD** | Ramps frequency and voltage | Controlled start and stop, speed control, best protection and diagnostics |

**Pump stop behavior:** A fast stop of a pump in a long liquid line can cause **water hammer**. A soft starter or VFD with a controlled ramp-down, or a slow-closing check valve, reduces this risk.

**Fan starting:** Large fans have high inertia and may take a long time to accelerate, so check motor thermal limits (number of starts per hour, allowed acceleration time) and starter settings.

#### VFD Control Parameters Relevant to Pumps and Fans

| Parameter | Typical role |
| --- | --- |
| Minimum frequency | Prevents running below a speed where lubrication, cooling, or flow is inadequate |
| Maximum frequency | Limits speed to the machine's mechanical rating |
| Acceleration and deceleration ramps | Control current and prevent water hammer or mechanical shock |
| Skip (jump) frequencies | Avoid resonant speeds that cause vibration |
| V/f curve (quadratic) | Matches voltage to the squared torque load of centrifugal machines for efficiency (drive-dependent feature) |
| Motor overload protection | Electronic thermal model of the motor |
| Auto-restart and flying start | Restart after power dip, or catch a fan that is still spinning |
| Sleep (boost) function | Stops the pump at very low demand, restarts on pressure drop |

**Motor cooling at low speed:** A motor with a shaft-mounted fan cools less effectively at low speed. Operating a standard motor at reduced speed under constant high torque can cause overheating. Centrifugal loads have low torque at low speed (torque falls roughly with speed squared), so this is less of a concern, but the motor and drive manufacturer's guidance on minimum speed and forced cooling should be followed.

**Windmilling fans:** Fans in parallel ducts or exposed to wind can rotate backward when stopped. Starting a VFD into a backward-spinning fan can trip the drive unless it has a flying start (speed search) function.

### PLC Interfaces

#### Signals Between PLC and Drive or Starter

| Signal | Direction | Typical form |
| --- | --- | --- |
| Run/Stop command | PLC to drive/starter | Digital output or fieldbus bit |
| Direction (if applicable) | PLC to drive | Digital output |
| Speed reference | PLC to drive | 4–20 mA, 0–10 V, or fieldbus word |
| Run feedback | Drive/starter to PLC | Digital input from auxiliary contact or drive relay |
| Fault status | Drive/starter to PLC | Digital input or fieldbus status |
| Actual speed or frequency | Drive to PLC | Analog input or fieldbus word |
| Motor current / power / energy | Drive to PLC | Analog input or fieldbus word |
| Ready / local-remote status | Drive to PLC | Digital input |

**Hardwired vs. fieldbus:** A small installation may use a digital output for start and an analog output for speed. Larger plants commonly connect drives over PROFINET, EtherNet/IP, Modbus TCP, or PROFIBUS, which reduces wiring and exposes rich diagnostics. Communication-loss behavior (stop, hold last speed, or go to a safe speed) must be configured deliberately.

#### Speed Reference Scaling

For a 4–20 mA speed reference over the range $f_{min}$ to $f_{max}$:

$$f_{ref} = f_{min} + \frac{I - 4}{16}\,(f_{max} - f_{min})$$

**Example:** With $f_{min} = 20$ Hz and $f_{max} = 50$ Hz, a 12 mA reference gives

$$f_{ref} = 20 + \frac{12 - 4}{16}\times 30 = 35\ \text{Hz}$$

For percent-based PID output, the PLC scales to the analog module's raw range per its manual.

#### Typical Control Loops

| Application | Process variable | Control action |
| --- | --- | --- |
| Constant-pressure water supply | Discharge pressure | PID adjusts pump speed to hold pressure |
| Tank level control | Level | PID adjusts inflow pump speed (or outflow) to hold level |
| Flow control | Flow transmitter | PID adjusts speed to hold flow |
| Chilled water or heating circulation | Differential pressure across the loop | PID holds differential pressure at the setpoint |
| Ventilation | Duct static pressure or CO₂ | PID adjusts fan speed |
| Cleanroom or room pressurization | Room differential pressure | PID adjusts supply or exhaust fan speed |

Tuning notes: pressure loops are fast and often need modest gain with short integral time. Level loops with large tanks are slow and integrating. Fan loops on duct pressure respond quickly, so overly aggressive tuning causes hunting. Tune from the actual response rather than relying on typical values.

```mermaid
flowchart LR
    SP["Setpoint"] --> PID["PLC PID block"]
    PT["Pressure transmitter"] --> PID
    PID --> AO["Analog output: speed reference"]
    AO --> VFD["VFD"]
    PLCDO["PLC digital output: run command"] --> VFD
    VFD --> MOT["Motor"]
    MOT --> PUMP["Pump or fan"]
    PUMP --> PIPE["Piping or duct system"]
    PIPE --> PT
    VFD -. "fault, run status, speed, current" .-> PLCIN["PLC inputs"]
```

### Protection and Interlocks

#### Common Protections

| Hazard | Typical protection | PLC role |
| --- | --- | --- |
| **Dry running** (pump without liquid) | Level switch in suction tank, low suction pressure switch, flow switch, motor power monitor | Block start and trip if the condition appears |
| **Dead-heading** (closed discharge) | Pressure relief valve, minimum-flow recirculation, high-pressure switch, motor current or temperature monitor | Trip on high discharge pressure or low flow |
| **Cavitation** | Adequate NPSHa, low suction pressure alarm, vibration monitoring | Alarm and reduce speed or stop |
| **Motor overload** | Thermal overload relay or VFD electronic thermal protection | Read fault status, inhibit restart until reset |
| **Motor winding overtemperature** | PTC thermistors or RTDs in windings | Trip on signal |
| **Bearing overheating or vibration** | RTDs, vibration switches or transmitters | Alarm and trip on high levels |
| **Loss of phase or undervoltage** | Phase monitoring relay or VFD protection | Fault handling |
| **Fan blocked airflow** | Differential pressure switch across the fan or filter, airflow switch | Detect belt break, damper closed, filter blocked |
| **Belt failure (belt-driven fans)** | Speed sensor or airflow proving | Compare commanded and actual speed |
| **Backflow and reverse rotation** | Check valve on pumps, damper interlocks on fans | Confirm valve or damper position before starting |
| **Seal leakage** | Leak detection, seal flush monitoring | Alarm |

**Proving flow:** Do not rely on "motor running" alone. A running motor with a broken coupling, broken belt, or closed valve does not move fluid. Use a flow switch, pressure switch, or differential pressure switch to confirm real delivery.

#### Start Permissives and Trips

A typical pump start sequence in PLC logic:

```plaintext
|--[ Auto_Mode ]--[ Run_Request ]--[ Suction_Level_OK ]--[ /Overload_Fault ]--[ /Drive_Fault ]--[ Discharge_Valve_Open_Or_NotRequired ]--( Run_Cmd )--|

|--[ Run_Cmd ]--[ /Run_Feedback ]--[ TON T_Run PT=3s ]--|
|--[ T_Run.DN ]-------------------------------------( Fault_NoRunFeedback )--|

|--[ Run_Feedback ]--[ /Flow_Proven ]--[ TON T_Flow PT=10s ]--|
|--[ T_Flow.DN ]------------------------------------------( Fault_NoFlow )--|
```

The permissives block unsafe starts, and the timers detect failure to run or failure to move fluid. The timer presets depend on the process: allow for acceleration, valve travel, and line fill time.

#### Alarm Handling and Reset

Latch faults, require a manual reset after conditions clear, and limit **restarts per hour** to protect the motor. For unattended stations, an automatic retry with a limited number of attempts can help with transient conditions, but repeated retries on a real fault cause damage.

### Multi-Pump and Multi-Fan Control

#### Duty, Standby, and Lead-Lag

| Scheme | Description |
| --- | --- |
| **Duty / standby** | One unit runs, a second takes over on failure. Often alternated to equalize wear |
| **Lead / lag (staging)** | Lead unit runs first, lag units start as demand increases and stop as it falls |
| **Alternation** | Lead role rotates by run hours, by cycle, or by schedule so wear is shared |
| **Parallel with VFDs** | Several units share the load at matched speeds, which keeps each near its efficient range |

#### Staging Logic

Typical rules for a constant-pressure booster station with one VFD pump (lead) and fixed-speed or VFD lag pumps:

1. Start the lead pump and allow its speed to rise under PID control.
2. If the lead is at or near maximum speed and pressure remains below setpoint for a delay time, start the next pump.
3. If demand falls and the running pumps drop to a low speed for a delay time, stop a lag pump.
4. Include hysteresis and time delays on both stage-up and stage-down to prevent short cycling.

**Parallel pump caution:** Pumps in parallel with different curves or speeds can run one unit against the other's higher head, giving very low flow through the weaker pump. Operating a pump in parallel at too low a speed relative to its partner leads to **dead-heading of the slower pump** while it still consumes power. Matched speeds for identical pumps and minimum speed limits help avoid this.

Staging by flow is a good practice. The flow at which an additional pump should start is where the combined efficiency improves, based on the combined pump curves, and this is best determined from manufacturer data.

#### Anti-Cycling and Run-Hour Balancing

- Set **minimum run time** and **minimum off time** so motors do not start too often (check the motor's maximum starts per hour).
- Record **run hours** and **starts** per unit, then choose the lead unit by lowest run hours to even wear.
- Provide **automatic changeover** on fault, with an alarm so the failure is not silently masked by the standby unit.

### Installation and Piping Considerations

#### Pump Installation

- Keep suction piping **short, straight, and at least as large as the pump suction port**, avoiding air traps and sharp bends near the inlet.
- Use an **eccentric reducer** on the suction (flat side up) to avoid air pockets.
- Install **isolation valves** on suction and discharge, and a **check valve** on the discharge to prevent backflow.
- **Prime** the pump before starting, unless it is self-priming. Dry running damages seals within a short time.
- Provide **vent and drain** connections for priming and maintenance.
- Align the **pump and motor shafts** accurately (laser or dial indicator), because misalignment causes vibration and bearing and seal failures. Support piping independently so its weight does not load the pump casing.
- Install a **pressure gauge** on suction and discharge for commissioning and troubleshooting.
- Consider **expansion joints or flexible connectors** to isolate vibration and thermal movement.

#### Fan Installation

- Allow **straight duct length** or flow conditioning at the inlet and outlet. Poor inlet conditions (elbows right at the fan inlet) cause the "system effect," which reduces delivered performance.
- Use **flexible connections** to isolate vibration from the ductwork.
- Mount on **vibration isolators** and a rigid base.
- Install **access doors** and **guarding** on rotating parts and inlets.
- Check **rotation direction** before connecting the drive train, because a reversed fan still moves air but at much lower performance.
- Verify **belt tension and alignment** on belt-driven fans.

### Commissioning

1. **Mechanical checks:** alignment, bolts, guards, lubrication, free rotation by hand, and piping or duct connections complete.
2. **Electrical checks:** insulation resistance of motor, correct supply voltage, protection settings, and earth continuity.
3. **Rotation direction:** briefly bump the motor with coupling disconnected (or confirm by marking and observing the fan or pump arrow) and correct if reversed.
4. **Priming and venting (pumps):** fill the pump and suction line, vent air, and open suction valve fully.
5. **First start:** start with the discharge valve in the manufacturer's recommended position (typically slightly open or closed for centrifugal pumps, only briefly, and **never closed for PD pumps**), then open to the working point.
6. **Check parameters:** compare flow, pressure, motor current, and vibration against the datasheet curve.
7. **Verify controls:** step the PLC speed reference, check scaling and feedback, and test each alarm and interlock (low level, high pressure, drive fault, no flow).
8. **Tune PID** with the actual process in operation.
9. **Record baselines:** current, pressure, flow, vibration, and temperatures for future comparison.

### Condition Monitoring and Energy

| Measurement | What it reveals |
| --- | --- |
| **Motor current and power** | Load level, blockage, dry run (power drops), seal or bearing drag |
| **Vibration** | Misalignment, imbalance, bearing wear, cavitation |
| **Bearing temperature** | Lubrication and bearing problems |
| **Discharge pressure and flow** | Pump wear (reduced head at given flow), system changes |
| **Run hours and starts** | Maintenance scheduling and wear balancing |
| **Specific energy** | Energy per unit volume moved, a good efficiency indicator |

A drop in power with normal speed often indicates **loss of load** (dry run or broken coupling or belt). An increase in power with reduced flow may indicate blockage or wear.

**Specific energy:**

$$E_{spec} = \frac{P_{elec}}{Q}$$

in kWh per m³ (or per 1 000 m³). Trending this value highlights efficiency decline and the benefit of speed control.

**Energy cost estimate:**

$$E_{annual} = P_{elec} \times t_{operating}$$

and cost = energy × tariff. The cube-law saving from speed reduction can be quantified from the load profile.

### Worked Examples

#### Example 1: Pump Shaft Power

**Requirement:** A pump moves 36 m³/h of water (998 kg/m³) against a total head of 25 m with a pump efficiency of 65 %.

$$Q = \frac{36}{3600} = 0.01\ \text{m³/s}$$



$$P_{hyd} = 998 \times 9.81 \times 0.01 \times 25 \approx 2\,448\ \text{W}$$



$$P_{shaft} = \frac{2\,448}{0.65} \approx 3\,766\ \text{W} \approx 3.77\ \text{kW}$$

With a margin for motor selection, a 4 kW motor would be the next common size, subject to the motor service factor, the NPSH and curve end-of-curve power, and the manufacturer's guidance.

#### Example 2: Affinity Laws for a Pump

**Requirement:** A pump delivers 50 m³/h at 30 m head at 2 900 rpm. A VFD reduces it to 2 320 rpm (80 %). Estimate the new flow and head, assuming a friction-dominated system.

$$Q_2 = 50 \times 0.8 = 40\ \text{m³/h}$$



$$H_2 = 30 \times 0.8^2 = 19.2\ \text{m}$$

If the original shaft power was 6 kW,

$$P_2 = 6 \times 0.8^3 = 3.07\ \text{kW}$$

[Inference] Real efficiency typically shifts slightly with speed, so measured power is usually a little different from the ideal cube-law value.

#### Example 3: Minimum Speed for a Static Head

**Requirement:** A pump lifts water to a tank 20 m above it (static head 20 m). At full speed of 50 Hz the pump's shut-off head (zero flow) is 35 m. Estimate the speed below which flow stops.

At zero flow, head scales with speed squared:

$$H_{shutoff}(n) = 35\left(\frac{n}{n_{full}}\right)^2$$

Flow stops when this equals the static head:

$$35\left(\frac{n}{n_{full}}\right)^2 = 20 \;\Rightarrow\; \frac{n}{n_{full}} = \sqrt{\frac{20}{35}} \approx 0.756$$

Frequency $\approx 0.756 \times 50 \approx 37.8$ Hz. Below about 38 Hz, the pump runs without delivering flow, wasting power and heating the liquid. The VFD's **minimum frequency** should therefore be set above this value, with a margin, for example 40 Hz or higher (confirm against the actual pump curve).

#### Example 4: Constant-Pressure Booster with Staging

**Requirement:** Two identical VFD pumps maintain 4 bar. Each can deliver 30 m³/h at 4 bar at full speed.

**Logic:**

1. Pump 1 starts and PID ramps speed to hold 4 bar.
2. When Pump 1 is above 95 % speed and pressure is below setpoint by more than 0.2 bar for 20 seconds, start Pump 2 and run both at the same PID output.
3. When both pumps run below 45 % speed for 60 seconds, stop Pump 2.
4. Alternate which pump leads at each stop-start cycle.

The start threshold, stop threshold, and delays prevent short cycling. Setting the stop threshold at roughly half the start threshold takes into account the fact that a single pump handles the flow that two pumps shared. Exact thresholds should be derived from the pump curves.

#### Example 5: Dry-Run Detection by Motor Power

**Observation:** A pump normally draws 3.2 kW at its operating point. The VFD reports 1.4 kW and the pressure falls.

**Reasoning:** A large power drop at constant speed indicates the pump is unloaded: possible loss of prime, empty suction tank, or broken coupling.

**PLC logic (concept):**

```plaintext
|--[ Run_Feedback ]--[ Power_kW < 0.6 * Power_Normal_kW ]--[ TON T_Dry PT=5s ]--|
|--[ T_Dry.DN ]----------------------------------------------( Trip_DryRun )--|
```

The threshold and delay must allow for start-up transients and normal operating variation. The normal power baseline should be established during commissioning and at several operating points, because power legitimately changes with flow and speed.

#### Example 6: Fan Speed Reference Scaling

**Requirement:** A duct static-pressure loop outputs 0–100 %. The VFD speed range is 20 to 50 Hz over 4–20 mA. The PID output is 40 %.

$$I = 4 + 16 \times 0.40 = 10.4\ \text{mA}$$



$$f_{ref} = 20 + 0.40 \times 30 = 32\ \text{Hz}$$

The drive receives a 32 Hz reference, or 64 % of full speed.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Pump runs but no flow | Lost prime, closed valve, blocked suction, wrong rotation, broken coupling or shaft, air leak in suction | Check priming, valve positions, rotation, coupling, suction pressure gauge |
| Low flow or pressure | Worn impeller, partially closed valve, clogged strainer, low speed, high system resistance, air entrainment | Compare to pump curve, check speed and screens |
| Noise like gravel, vibration (pump) | Cavitation, low NPSHa, off-BEP operation, misalignment | Check suction conditions, vapor pressure, operating point |
| Motor overload trip | Fluid denser or more viscous than designed, flow too high (end of curve), mechanical drag, low voltage, blocked rotor | Check current versus nameplate, curve position, voltage |
| Pump overheats | Running near dead-head, low flow, bearing issue | Check minimum flow, bypass, bearing temperature |
| Seal leaks | Dry running, misalignment, wear, wrong seal materials | Inspect seal, flush arrangement, alignment |
| Fan delivers low airflow | Wrong rotation, blocked filter or duct, dampers closed, belt slip, dirty blades, system effect | Check rotation direction, differential pressure, belts, filters |
| Fan vibration | Imbalance (dirt buildup), loose mounting, bearing wear, resonance | Clean blades, check bolts and bearings, review skip frequencies |
| Motor runs, no airflow (fan) | Broken belt, slipped coupling, damper closed | Check drive train and damper |
| VFD trips on overcurrent at start | Short ramp, high inertia, backward-spinning load, locked rotor | Lengthen ramp, enable flying start, inspect load |
| Hunting (speed oscillates) | PID too aggressive, noisy transmitter, deadband in valve or damper, sample time mismatch | Retune, filter signal, check transmitter wiring |
| Frequent starts and stops | Narrow hysteresis, undersized tank, short cycling setpoints | Increase hysteresis, minimum run and off times |
| Communication loss alarm | Cabling, termination, address conflict, configuration error | Check network diagnostics and drive parameters |
| Both pumps fighting each other | Mismatched speeds or curves in parallel operation | Match speeds, set minimum speed, verify check valves |

### Maintenance

| Task | Reason |
| --- | --- |
| Lubricate bearings per schedule | Prevents bearing failure |
| Inspect seals and packing | Early leak detection |
| Check alignment periodically | Misalignment shortens life |
| Clean strainers, filters, and fan blades | Keeps performance and balance |
| Check belt tension and wear | Prevents slip and breakage |
| Test standby units regularly | Confirms they start when needed |
| Review vibration and temperature trends | Predictive maintenance |
| Verify protection and interlock function | Ensures trips operate |
| Inspect check valves and dampers | Prevents backflow and ensures proper airflow control |
| Review PLC alarms and run-hour data | Plan overhauls and rotate duty |

### Safety Considerations

- **Lockout/tagout:** isolate electrical supply and the process (including pressure and stored energy in lines), and secure against remote or automatic starts before any work. A VFD or soft starter can retain a dangerous charge in capacitors for some time after disconnection, so follow the drive manual's discharge wait time.
- **Rotating parts:** keep guards fitted on couplings, belts, and fan inlets and outlets.
- **Pressure and temperature:** relief valves protect PD pumps and closed systems from overpressure. Hot or hazardous fluids need containment of leaks.
- **Hazardous fluids and atmospheres:** pumps and fans handling flammable or toxic media may need sealed or magnetic-drive pumps, leak detection, and certified equipment for explosive atmospheres (ATEX, IECEx, or NEC classifications).
- **Automatic restart:** auto-restart after power loss can start equipment unexpectedly, so assess it and warn personnel where it is enabled.
- **Safety functions:** a standard PLC and drive is not automatically a safety function. Where a pump or fan stop is a safety function (for example, ventilation stop on fire), use certified safety components and architecture meeting the required SIL or performance level (IEC 61511, IEC 61508, ISO 13849-1). Many drives offer a Safe Torque Off (STO) input for this purpose.
- **Emergency stop:** wire in line with the machine's risk assessment, independent of the standard PLC program where required.

### Checkpoint

Try these before moving on. Answers follow.

1. A fan's speed is reduced to 70 % of its original value. Approximately what fraction of the original power does it draw?
2. Why must a positive displacement pump never run against a closed discharge?
3. What condition must hold to avoid cavitation?
4. Why is "motor running" not enough proof that a pump is delivering flow?
5. Why can reducing a pump's VFD speed too far be harmful when the system has a large static head?
6. What does the intersection of the pump curve and system curve represent?

**Answers**

1. $0.7^3 \approx 0.343$, so about 34 % of the original power.
2. It delivers a nearly fixed volume per revolution, so pressure rises until the pump, motor, or piping fails. A relief path is needed.
3. $NPSH_a$ must exceed $NPSH_r$ with a safety margin.
4. A broken coupling, lost prime, closed valve, or broken belt lets the motor run without moving fluid. A flow, pressure, or differential pressure switch confirms real delivery.
5. Below a certain speed the pump head cannot overcome the static head, so flow stops while the pump continues to consume power and heat the liquid.
6. The operating point: the flow and head at which the pump delivers exactly what the system requires.

### Practical Selection Checklist

- **Duty:** required flow range, head or pressure, fluid properties (density, viscosity, temperature, solids), and operating hours.
- **Machine type:** centrifugal, axial, or positive displacement for pumps. Fan type by pressure, efficiency, and air cleanliness.
- **Curves:** operating point near BEP across the expected range, NPSHa margin over NPSHr, and end-of-curve power within motor rating.
- **Motor and drive:** power with margin, starting method, VFD sizing and minimum/maximum speeds, motor insulation and cooling suited to inverter use.
- **Control:** control variable and loop strategy, staging and alternation, communication method, and loss-of-signal behavior.
- **Protection:** dry-run, dead-head, overload, overtemperature, vibration, and flow proving.
- **Materials and sealing:** wetted materials, seal type, and compatibility with the fluid and temperature.
- **Installation:** suction conditions, piping layout, check and isolation valves, alignment, and access for maintenance.
- **Environment:** ingress protection, ambient temperature, corrosion, and hazardous area certification.
- **Safety:** lockout provisions, guarding, relief devices, and safety-rated functions where needed.
- **Lifecycle:** spares, efficiency over time, condition monitoring, and energy cost.

**Conclusion**

Pumps and fans turn electrical energy into fluid movement, and their behavior is governed by the intersection of the machine curve and the system curve. Reliable, efficient PLC control depends on choosing a machine that operates near its best efficiency point, applying the affinity laws with their limits (especially against static head), keeping NPSH margins, and using VFDs to match output to demand. Protection against dry running, dead-heading, overload, and loss of delivery, proven by real flow or pressure signals rather than motor status alone, together with sound staging logic, commissioning baselines, and condition monitoring, keep these final control elements dependable and energy efficient.

**Related Topics**

- Variable frequency drives and motor control
- Motor starters, soft starters, and protection relays
- PID control and loop tuning
- Pressure, flow, and level transmitters
- Control valves and valve positioners
- Water hammer and surge analysis
- Compressed air systems and compressors
- HVAC control and ventilation strategies
- Condition monitoring and predictive maintenance
- Safety instrumented systems and Safe Torque Off