## Selecting Actuators for Torque, Speed, and Duty Cycle


### Overview

**Actuator sizing** is the engineering process of matching a motor, drive, or other final control element to the mechanical load it must move. In a PLC-controlled machine, the actuator receives a command (a digital output, an analog setpoint, or a fieldbus motion command) and converts electrical, pneumatic, or hydraulic energy into motion. If the actuator is undersized, the machine stalls, overheats, or fails to meet cycle time. If it is oversized, cost, energy use, panel space, and inertia mismatch grow, and control quality can suffer.

Selection rests on three linked quantities:

- **Torque (or force):** how hard the actuator must push or twist, both continuously and at peak.
- **Speed:** how fast the load must move, including acceleration and deceleration profiles.
- **Duty cycle:** how the load is distributed over time, which determines heating and therefore the continuous rating needed.

The result of sizing is a set of verified margins: peak torque below the actuator's peak capability, RMS torque below its continuous rating, speed within the operating range, and thermal limits respected over the worst-case duty cycle.

**Key Points**

- Always size from the **load side** (the machine) back to the **motor side**, passing through every transmission element (gearbox, belt, lead screw).
- Torque and speed requirements must be evaluated over the **entire motion profile**, not at a single operating point.
- **Peak torque** governs whether the move can be performed at all. **RMS torque** governs whether the actuator overheats.
- **Inertia ratio** (load inertia reflected to the motor shaft versus motor rotor inertia) governs control quality in servo systems.
- Environmental conditions (temperature, altitude, enclosure rating) and supply voltage reduce usable capability, and these derating factors are applied before the final margin check.
- Datasheet values, thermal behavior, and efficiency vary by manufacturer and product, so final selection must be confirmed with the manufacturer's sizing tools or application engineers.

### Actuator Families and Their Selection Parameters

| Actuator Type | Primary Output | Typical Strengths | Key Selection Parameters |
| --- | --- | --- | --- |
| AC induction motor (fixed speed or VFD-fed) | Rotary torque | Robust, low cost, high power | Rated power, rated torque, synchronous speed, service factor, thermal class, cooling at low speed |
| Servo motor (permanent magnet synchronous) | Rotary torque | High dynamics, precise positioning | Continuous stall torque, peak torque, rated speed, rotor inertia, torque constant, thermal limits |
| Stepper motor | Rotary torque | Open-loop positioning, simple control | Holding torque, torque-speed curve, step angle, resonance, supply voltage |
| Brushless DC motor | Rotary torque | Efficient, compact | Torque constant, continuous and peak current, speed constant |
| Brushed DC motor | Rotary torque | Simple drive | Stall torque, no-load speed, brush life, duty limits |
| Pneumatic cylinder | Linear force | Fast, simple, low cost | Bore, rod diameter, supply pressure, stroke, cycle rate, air consumption |
| Hydraulic cylinder or motor | Linear force or torque | Very high force density | Pressure, flow, bore, pump sizing, heat generation |
| Electric linear actuator (screw-driven) | Linear force | Clean, controllable | Dynamic and static load rating, speed, duty cycle percentage, stroke |
| Linear motor | Linear force | High speed, no transmission | Continuous and peak force, thermal constant, magnet track length |
| Solenoid | Short-stroke linear force | Compact, simple on/off | Force at stroke position, duty cycle, coil temperature rise |
| Valve actuator (quarter-turn or multi-turn) | Rotary torque | Process control | Seating and unseating torque, operating time, duty class |

### Sizing Workflow

```mermaid
flowchart TD
    A[Define motion task: distance, time, payload, positioning accuracy] --> B[Build motion profile: accel, constant speed, decel, dwell]
    B --> C[Calculate load-side force and torque: friction, gravity, process loads, inertia]
    C --> D[Reflect through transmission: ratio, efficiency, inertia]
    D --> E[Compute peak and RMS torque and required speed at the motor]
    E --> F[Select candidate actuator and drive]
    F --> G{Peak torque, RMS torque, speed, and inertia ratio within limits?}
    G -- No --> H[Adjust gear ratio, profile, or actuator size]
    H --> D
    G -- Yes --> I[Apply derating: temperature, altitude, voltage, aging]
    I --> J{Margins still adequate?}
    J -- No --> H
    J -- Yes --> K[Verify thermal behavior and braking or regeneration needs]
    K --> L[Confirm with manufacturer sizing tool and commission with measurement]
```

### Step 1: Define the Application and Motion Profile

Collect the data that fixes the load:

| Data | Examples |
| --- | --- |
| Moved mass or inertia | Payload, carriage, belt, rollers, tooling |
| Travel and time | Stroke or angle, move time, cycle time, dwell |
| Orientation | Horizontal, vertical, inclined (gravity assist or opposition) |
| Process forces | Cutting force, pressing force, spring force, fluid pressure |
| Friction | Linear guides, bearings, seals, belt tension |
| Accuracy | Positioning tolerance, speed regulation, settling time |
| Environment | Ambient temperature, altitude, dust, washdown, hazardous area |
| Supply | Voltage, frequency, available air or hydraulic pressure |

#### Trapezoidal and Triangular Motion Profiles

A **trapezoidal** profile accelerates at a constant rate, cruises at constant speed, and decelerates at a constant rate. A **triangular** profile has no cruise phase.

For a move of distance $d$ in total time $t_{total}$ with equal acceleration and deceleration times $t_a$, the cruise speed is:

$$v_{max}=\frac{d}{t_{total}-t_a}$$

and the acceleration is:

$$a=\frac{v_{max}}{t_a}$$

The distance covered in the acceleration and deceleration phases is $v_{max}t_a$, and the cruise time is $t_c=t_{total}-2t_a$.

**Example:** A carriage moves $d=0.6$ m in $t_{total}=0.8$ s using $t_a=0.2$ s for both acceleration and deceleration.

$$v_{max}=\frac{0.6}{0.8-0.2}=1.0\ \text{m/s}$$



$$a=\frac{1.0}{0.2}=5\ \text{m/s}^2$$

The cruise time is $0.8-2(0.2)=0.4$ s. Shortening $t_a$ lowers $v_{max}$ but raises $a$, and therefore the peak force. The best $t_a$ is a trade-off explored during sizing.

If there is no cruise phase (triangular), the peak speed is $v_{max}=2d/t_{total}$, and the acceleration is $a=4d/t_{total}^2$. This is the minimum peak speed for a given move but requires the highest acceleration.

### Step 2: Load Force and Torque Calculations

#### Rotary Motion Fundamentals

Torque required to accelerate an inertia $J$ at angular acceleration $\alpha$:

$$T_{acc}=J\alpha$$

Angular speed relates to rotational speed in rev/min by:

$$\omega=\frac{2\pi N}{60}$$

Mechanical power:

$$P=T\omega=\frac{T\,N\,2\pi}{60}$$

Total motor-side torque during a phase is the sum of accelerating, friction, gravity, and process terms:

$$T_{total}=T_{acc}+T_{fric}+T_{grav}+T_{process}$$

#### Linear Motion Fundamentals

Force to accelerate a mass $m$:

$$F_{acc}=m\,a$$

Friction force on a horizontal support with coefficient $\mu$:

$$F_{fric}=\mu\,m\,g\cos\theta$$

Gravity component on an incline of angle $\theta$ (with $\theta=90^\circ$ for a vertical axis):

$$F_{grav}=m\,g\sin\theta$$

Total force:

$$F_{total}=F_{acc}+F_{fric}+F_{grav}+F_{process}$$

For a vertical axis, the gravity term is positive when lifting and negative (assisting the motion) when lowering, and the sign must be tracked in each phase.

#### Inertia of Common Shapes

| Shape | Axis | Moment of Inertia |
| --- | --- | --- |
| Solid cylinder (mass $m$, radius $r$) | Central axis | $J=\frac{1}{2}mr^2$ |
| Hollow cylinder (inner radius $r_i$, outer radius $r_o$) | Central axis | $J=\frac{1}{2}m(r_o^2+r_i^2)$ |
| Point mass at radius $r$ | Rotation axis | $J=mr^2$ |
| Rectangular block (dimensions $a$, $b$ in the rotation plane, mass $m$) | Central axis | $J=\frac{1}{12}m(a^2+b^2)$ |
| Parallel-axis shift (offset $d$) | Any | $J=J_{cm}+md^2$ |

Check the units. $J$ is in $\text{kg}\cdot\text{m}^2$ when mass is in kg and lengths are in meters.

### Step 3: Reflecting Loads Through Transmissions

Every transmission element changes the torque, speed, and inertia seen at the motor shaft. Work in a consistent set of SI units.

#### Gearbox or Gear Ratio

For a gear ratio $i$ (motor speed divided by load speed, so $i>1$ reduces speed) and efficiency $\eta$:

$$N_{motor}=i\,N_{load}$$



$$T_{motor}=\frac{T_{load}}{i\,\eta}\quad\text{(motoring, driving the load)}$$



$$J_{reflected}=\frac{J_{load}}{i^2}$$

When the load drives the motor (regenerating or overhauling), the efficiency term changes to $T_{motor}=\frac{T_{load}\,\eta}{i}$, which gives a smaller torque and can reveal braking needs.

#### Lead Screw or Ball Screw

For a screw of lead $p$ (linear travel per revolution, in meters) and efficiency $\eta$, the motor torque to produce a linear force $F$ is:

$$T=\frac{F\,p}{2\pi\,\eta}$$

The screw speed from a linear speed $v$ is:

$$N=\frac{60\,v}{p}\ \text{rev/min}$$

The reflected inertia of a linearly moved mass $m$ is:

$$J_{reflected}=m\left(\frac{p}{2\pi}\right)^2$$

The total inertia at the screw includes the screw's own inertia, the coupling, and any moving mass. Screw inertia can be computed from the cylinder formula or taken from the manufacturer's data. For a vertical screw with a non-backdrivable lead (for example, a trapezoidal thread with low efficiency), the load holds without a brake. Ball screws are typically backdrivable, so a holding brake is normally required for vertical axes [verify with the screw manufacturer].

#### Belt and Pulley or Rack and Pinion

For a pulley (or pinion) of pitch radius $r$ and efficiency $\eta$:

$$T=\frac{F\,r}{\eta}$$



$$N=\frac{60\,v}{2\pi r}\ \text{rev/min}$$



$$J_{reflected}=m\,r^2$$

Add the inertia of the pulleys, the belt, and the idler, and use the correct radius for each.

#### Conveyor Drive

For a conveyor moving a total mass $m$ (belt and product) with a drive roller of radius $r$, running friction coefficient $\mu$, and incline angle $\theta$:

$$F=\mu\,m\,g\cos\theta+m\,g\sin\theta$$



$$T_{roller}=F\,r$$

Then reflect through the gearbox using the gear equations above.

#### Summary of Reflected Quantities

| Transmission | Motor Torque | Motor Speed | Reflected Inertia |
| --- | --- | --- | --- |
| Gear ratio $i$ | $T_L/(i\eta)$ | $i\,N_L$ | $J_L/i^2$ |
| Ball or lead screw (lead $p$) | $Fp/(2\pi\eta)$ | $60v/p$ | $m(p/2\pi)^2$ |
| Belt, pulley, or pinion (radius $r$) | $Fr/\eta$ | $60v/(2\pi r)$ | $mr^2$ |
| Direct drive | $T_L$ | $N_L$ | $J_L$ |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, Helvetica, sans-serif">
<title>Load Reflection Through a Drive Train (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Load Reflection Through a Drive Train (svg_diagram)</text>
<rect x="30" y="100" width="120" height="80" fill="#e3f2fd" stroke="#222222" stroke-width="2" />
<text x="90" y="135" text-anchor="middle" font-size="14" fill="#222222">Motor</text>
<text x="90" y="155" text-anchor="middle" font-size="11" fill="#222222">J_m, T_m, N_m</text>
<line x1="150" y1="140" x2="205" y2="140" stroke="#222222" stroke-width="2" marker-end="url(#arr1)" />
<rect x="210" y="100" width="120" height="80" fill="#fff8e1" stroke="#222222" stroke-width="2" />
<text x="270" y="135" text-anchor="middle" font-size="14" fill="#222222">Gearbox</text>
<text x="270" y="155" text-anchor="middle" font-size="11" fill="#222222">ratio i, eff. eta</text>
<line x1="330" y1="140" x2="385" y2="140" stroke="#222222" stroke-width="2" marker-end="url(#arr1)" />
<rect x="390" y="100" width="120" height="80" fill="#f1f8e9" stroke="#222222" stroke-width="2" />
<text x="450" y="135" text-anchor="middle" font-size="14" fill="#222222">Screw / Pulley</text>
<text x="450" y="155" text-anchor="middle" font-size="11" fill="#222222">lead p or radius r</text>
<line x1="510" y1="140" x2="565" y2="140" stroke="#222222" stroke-width="2" marker-end="url(#arr1)" />
<rect x="570" y="100" width="105" height="80" fill="#fce4ec" stroke="#222222" stroke-width="2" />
<text x="622" y="135" text-anchor="middle" font-size="14" fill="#222222">Load</text>
<text x="622" y="155" text-anchor="middle" font-size="11" fill="#222222">m, F, v</text>
<text x="350" y="235" text-anchor="middle" font-size="12" fill="#222222">Sizing direction: load F, v, m → screw or pulley → gearbox → motor T, N, J</text>
<text x="350" y="257" text-anchor="middle" font-size="12" fill="#222222">Torque divides by ratio and efficiency; speed multiplies by ratio; inertia divides by ratio squared.</text>
<text x="350" y="300" text-anchor="middle" font-size="11" fill="#555555">Sign and efficiency conventions change when the load drives the motor (overhauling).</text>
</svg>

### Step 4: Peak, RMS, and Average Torque

#### Peak Torque

Peak torque is the largest torque required during any phase of the profile, typically the acceleration phase while lifting or pushing against the load. It must remain below the actuator's (and the drive's) peak torque capability at the corresponding speed.

#### RMS Torque (Thermal Equivalent)

Motor heating is dominated by copper losses proportional to the square of current. Because torque is proportional to current for most servo and brushless motors, the **RMS torque** over a full cycle represents thermal loading:

$$T_{rms}=\sqrt{\frac{\sum_{k=1}^{n}T_k^2\,t_k}{\sum_{k=1}^{n}t_k}}$$

where $T_k$ is the torque during phase $k$ and $t_k$ is its duration. The sum of durations includes **dwell time**, during which the torque may be zero or a holding value. The cycle's RMS torque must remain below the motor's continuous torque rating (corrected for the operating environment).

**Example:** A vertical axis cycle with the following phases, all torques expressed at the motor shaft:

| Phase | Torque (N·m) | Time (s) |
| --- | --- | --- |
| Accelerate up | 6.0 | 0.20 |
| Constant speed up | 2.5 | 0.40 |
| Decelerate up | 0.5 | 0.20 |
| Dwell (holding by brake) | 0.0 | 0.30 |
| Accelerate down | 0.5 | 0.20 |
| Constant speed down | 1.0 | 0.40 |
| Decelerate down | 3.5 | 0.20 |
| Dwell (idle, brake on) | 0.0 | 0.60 |

The sum of squared torque multiplied by time:

$$\sum T_k^2t_k=(36)(0.2)+(6.25)(0.4)+(0.25)(0.2)+0+(0.25)(0.2)+(1.0)(0.4)+(12.25)(0.2)+0$$



$$=7.2+2.5+0.05+0.05+0.4+2.45=12.65$$

The total cycle time is $0.2+0.4+0.2+0.3+0.2+0.4+0.2+0.6=2.5$ s, so:

$$T_{rms}=\sqrt{\frac{12.65}{2.5}}=\sqrt{5.06}\approx2.25\ \text{N·m}$$

The peak torque is $6.0$ N·m. A servo motor candidate must therefore offer a continuous torque comfortably above $2.25$ N·m (after derating) and a peak torque above $6.0$ N·m at the speeds where the peak occurs.

If the brake holds the load during the dwell, the motor current is near zero. If the motor must hold the vertical load electrically, the holding torque contributes to RMS heating and must be included as a nonzero $T_k$ for those intervals. For rotation at low speed or standstill with high torque, many motors cool poorly (for example, self-cooled induction motors), so the stall torque rating, not just RMS, matters.

#### Average Torque for Fan-Cooled and Self-Cooled Machines

For standard induction motors on a VFD, cooling capacity falls with speed because the shaft-mounted fan slows down. Manufacturers publish a **derating curve** versus speed for constant-torque operation. A constant-torque load at low speed may need an oversized motor or a separately powered cooling fan (forced ventilation) [varies by motor design and thermal class].

### Step 5: Speed Requirements and the Torque-Speed Envelope

Each motor has a **torque-speed curve** that bounds the usable operating region:

- A **continuous operating region** where torque and speed can be sustained indefinitely.
- An **intermittent (peak) region** with higher torque available for short durations.
- A **voltage-limited region** where available torque falls as speed approaches the maximum, because back-EMF reduces the voltage available to drive current.

The required (speed, torque) points from the motion profile must fall inside the envelope with margin. Check the **corner points** (end of acceleration, start of deceleration) separately, because they often combine high speed and high torque.

**Power check:**

$$P_{peak}=T\,\omega$$

Verify that peak mechanical power, plus losses, does not exceed the drive's and supply's capability. Use the motor's rated speed and the drive's maximum voltage, since a supply voltage lower than the rated value reduces the usable speed range.

**Example:** A load requires 4 N·m at 3000 rev/min at the motor shaft:

$$\omega=\frac{2\pi(3000)}{60}=314.2\ \text{rad/s}$$



$$P=4\times314.2\approx1257\ \text{W}$$

A candidate motor that has a 4 N·m continuous torque rating at 3000 rev/min is rated near 1.26 kW. With margin, a motor that supports the point comfortably inside its continuous region is preferred.

#### Choosing the Gear Ratio

Gear ratio choice shifts the operating point along the motor's torque-speed curve. For a load requiring torque $T_L$ and speed $N_L$, the motor operates at $T_L/(i\eta)$ and $iN_L$. A larger ratio lowers motor torque and raises motor speed, and it reduces reflected load inertia by $1/i^2$.

The ratio that minimizes the peak torque needed for acceleration (for a purely inertial load) is the **inertia-matched** ratio, where reflected load inertia equals the motor rotor inertia:

$$i_{opt}=\sqrt{\frac{J_L}{J_m}}$$

This minimizes the acceleration torque of the motor-plus-load system for a given load acceleration [ideal case, ignoring gearbox inertia and efficiency; practical designs often use higher ratios because of speed limits and servo tuning preferences]. In practice, check that the motor speed at the chosen ratio remains under its maximum, and that the gearbox input speed and backlash are acceptable.

### Step 6: Inertia Ratio and Control Quality

The **inertia ratio** is:

$$R_J=\frac{J_{L,reflected}}{J_m}$$

where $J_m$ is the motor's rotor inertia (including a brake or encoder if listed on the datasheet).

| Application Type | Commonly Quoted Inertia Ratio Guideline |
| --- | --- |
| High-performance positioning, fast settling | About 1:1 to 3:1 |
| General motion control | About 5:1 to 10:1 |
| Low-dynamics or smooth, slowly varying loads | Higher ratios may be acceptable, depending on drive features |

These ranges are common rules of thumb that depend strongly on the drive's tuning features, the encoder resolution, and the mechanical stiffness of the coupling [vendor guidance varies; confirm in the drive and motor manufacturer's application notes]. A high ratio with a compliant coupling (belt, long shaft) can cause oscillation or poor settling, because the load and motor behave as two masses connected by a spring.

**Example:** A motor with $J_m=0.8\times10^{-4}\ \text{kg}\cdot\text{m}^2$ drives a screw axis whose reflected inertia (carriage, screw, and coupling) is $J_L=2.4\times10^{-4}\ \text{kg}\cdot\text{m}^2$.

$$R_J=\frac{2.4\times10^{-4}}{0.8\times10^{-4}}=3.0$$

This is within the general-purpose range, and a gearbox is not required for inertia matching.

### Step 7: Duty Cycle and Thermal Considerations

#### Defining Duty Cycle

The **duty cycle** is the fraction of a repeating period that an actuator is energized or loaded:

$$D=\frac{t_{on}}{t_{on}+t_{off}}\times100\%$$

The **duty type** classification (for rotating machines, IEC 60034-1 defines S1 through S10) describes the load pattern.

| Duty Type | Description |
| --- | --- |
| S1 | Continuous running at constant load |
| S2 | Short-time duty; the motor runs for a limited time and then rests until it returns to ambient temperature |
| S3 | Intermittent periodic duty with no significant starting effect on temperature |
| S4 | Intermittent periodic duty including starting |
| S5 | Intermittent periodic duty including starting and electric braking |
| S6 | Continuous operation with intermittent load |
| S7 | Continuous operation with starting and electric braking |
| S8 | Continuous operation with periodic speed and load changes |
| S9 | Non-periodic load and speed variations |
| S10 | Discrete constant loads and speeds |

A motor with an S3 rating (for example, S3 40%) may deliver more than its S1 continuous power during the stated on-time, provided the period is within the rated cycle time. The data plate gives the rating and the permitted cycle time.

#### Thermal Model

A motor's winding temperature rise follows a first-order response to dissipated power:

$$\Delta\vartheta(t)=\Delta\vartheta_{ss}\left(1-e^{-t/\tau_{th}}\right)$$

where $\Delta\vartheta_{ss}$ is the steady-state rise (proportional to losses) and $\tau_{th}$ is the thermal time constant. Small motors may have thermal time constants of minutes, while large motors have tens of minutes to hours [highly dependent on construction]. Short high-torque bursts shorter than $\tau_{th}$ produce less temperature rise than the same torque sustained, which is why peak ratings exist. This also explains why RMS torque over a cycle shorter than $\tau_{th}$ is a valid thermal estimate.

For a sequence of operating intervals, the **equivalent continuous power** for thermal comparison is:

$$P_{eq}=\sqrt{\frac{\sum P_k^2t_k}{\sum t_k}}$$

#### Duty Rating of Linear Electric Actuators and Solenoids

Many linear actuators and solenoids carry a **duty cycle rating** (for example, 25% at a stated load and ambient temperature). The rating means the device may run for a fraction of any period before it must rest to cool. Exceeding it leads to overheating, accelerated wear, or thermal trips.

**Example:** A DC linear actuator rated for 25% duty cycle with a maximum 2-minute continuous on-time and a 6-minute rest. If the process needs 30 s of motion every 60 s, the duty is:

$$D=\frac{30}{60}=50\%$$

This exceeds the 25% rating, so a larger actuator or a lower force requirement is needed.

Solenoids have a rated duty cycle and a hot-coil force reduction, because coil resistance increases with temperature and reduces current (and force) at constant voltage. Holding force and pull-in force differ, and pull-in current (at start of stroke) is typically much higher than holding current. Select using the force at the correct stroke position and at the hot-coil condition.

#### Stepper and Servo Holding

At standstill with holding torque applied, a stepper's winding current continues to flow unless reduced by the drive's idle-current setting, producing heat even with no motion. Servo motors holding a vertical load electrically produce heat proportional to the square of the holding current, so brakes are normally used for long holds.

### Step 8: Derating and Safety Margins

Before comparing the load requirement against the datasheet rating, adjust the rating downward for conditions that differ from the rated conditions:

| Factor | Effect | Common Treatment |
| --- | --- | --- |
| Ambient temperature above rating (often 40 °C for motors) | Reduces allowable temperature rise | Apply the manufacturer's derating curve |
| Altitude above about 1000 m | Reduced cooling from thinner air | Apply derating per the manufacturer |
| Supply voltage below nominal | Reduced torque at high speed | Use the actual minimum supply voltage in the torque-speed check |
| Enclosed or poorly ventilated mounting | Reduced heat dissipation | Increase the ambient used in the calculation |
| Motor aging, wear, and friction increase | Higher torque required over life | Include a safety factor on friction and load |
| Load uncertainty | Unmodeled friction or process variation | Apply an overall safety factor |
| Drive efficiency and switching frequency | Lower usable output current | Use the drive's derated current at the actual switching frequency |

Typical safety factors on peak torque range from about 1.2 to 2.0 depending on how well the load is known [common engineering practice; set by project standards]. Peak margins in the range of 20–30% with a well-characterized load are frequently used.

**Example:** The RMS torque requirement is 2.25 N·m and the peak is 6.0 N·m. Apply a 1.25 safety factor to both: required continuous $\approx2.8$ N·m and required peak $\approx7.5$ N·m. If the ambient temperature derating factor is 0.92, the candidate's catalog continuous torque must be at least:

$$T_{cont,cat}\ge\frac{2.8}{0.92}\approx3.05\ \text{N·m}$$

The candidate's peak torque must exceed $7.5$ N·m (also checked at the speed where the peak occurs and at the lowest expected supply voltage).

### Step 9: Braking, Regeneration, and Holding

#### Holding Brakes

A **holding brake** keeps the load stationary when the actuator is not energized. Size the static holding torque of the brake above the maximum static load torque with a safety factor. A brake on a vertical axis is typically spring-applied and released electrically (fail-safe). A holding brake is not a dynamic stopping device unless specifically rated for dynamic braking, and using it as one reduces its life.

#### Regeneration

A load can drive the motor during deceleration or when lowering a vertical load. The drive then receives energy.

The kinetic energy to remove from a rotating inertia is:

$$E_k=\frac{1}{2}J\omega^2$$

For a linear mass:

$$E_k=\frac{1}{2}mv^2$$

Lowering a mass $m$ through a height $h$ also returns potential energy:

$$E_p=m\,g\,h$$

The drive's DC bus capacitors can absorb a limited amount of energy. Beyond that, a **braking resistor** (dynamic braking), a regenerative front end, or a shared DC bus is needed. Estimate the braking resistor's average power:

$$P_{avg}=\frac{E_{regen}}{t_{cycle}}$$

and its peak power from the energy delivered during the deceleration interval. Verify the drive's braking chopper current and the resistor's pulse rating from the drive manual.

**Example:** A 15 kg vertical load descends 0.5 m per cycle, with a total cycle time of 4 s.

$$E_p=15\times9.81\times0.5\approx73.6\ \text{J}$$

Add the kinetic energy at the end of the move if it is stopped by the drive. Friction and mechanical losses reduce the energy returned to the drive, so this is a conservative estimate.

$$P_{avg}\approx\frac{73.6}{4}\approx18.4\ \text{W}$$

### Step 10: Sizing Pneumatic and Hydraulic Actuators

#### Pneumatic Cylinder Force

Theoretical extend force of a cylinder with bore diameter $D$ and gauge pressure $p$:

$$F_{ext}=p\,\frac{\pi D^2}{4}$$

Retract force on the rod side, with rod diameter $d$:

$$F_{ret}=p\,\frac{\pi (D^2-d^2)}{4}$$

Actual available force is lower because of seal friction, back pressure, and supply pressure drop. Cylinders are commonly sized so that the required force is no more than about 50–70% of the theoretical force, depending on how quickly the stroke must be completed [common guideline; manufacturers provide load-ratio recommendations].

**Example:** A 40 mm bore cylinder at 6 bar (0.6 MPa) gauge:

$$F_{ext}=0.6\times10^6\times\frac{\pi(0.040)^2}{4}\approx754\ \text{N}$$

At 65% usable force, about 490 N is available for the load. For a vertical lift of 25 kg, the weight is $25\times9.81\approx245$ N, which leaves force for acceleration and friction.

#### Pneumatic Speed and Air Consumption

Speed depends on the flow capacity of the valves, tubing, and fittings, not just the force. Average speed is approximately stroke divided by stroke time. Free-air consumption per cycle is approximately:

$$V_{free}\approx\frac{\pi D^2}{4}\,L\,\frac{p_{abs}}{p_{atm}}$$

per stroke, where $L$ is the stroke and $p_{abs}$ is the absolute supply pressure. Doubling the number of strokes (extend and retract) and including the rod-side volume gives total consumption per cycle. Flow controls on the exhaust (meter-out) improve speed control, and cushioning limits impact at the stroke ends.

#### Hydraulic Cylinder and Motor

Cylinder force is pressure times area, as for pneumatics, but at much higher pressures (typically 100–350 bar and above). Speed depends on flow:

$$v=\frac{Q}{A}$$

where $Q$ is volumetric flow and $A$ is the effective piston area. Hydraulic power is:

$$P_{hyd}=p\,Q$$

with $p$ in pascals and $Q$ in $\text{m}^3/\text{s}$ giving power in watts. Required pump flow and pressure set the prime mover size, and the system's heat load (from throttling losses) determines cooling needs. Continuous duty at high pressure drop generates substantial heat.

### Step 11: Sizing Specific Actuator Types

#### Induction Motor on a Fixed Line or VFD

1. Compute the steady running torque and power at the load.
2. Reflect through the transmission to find motor-shaft torque and speed.
3. Check the **starting (breakaway) torque** requirement against the motor's locked-rotor and pull-up torque when started direct-on-line, or against the drive's current limit when VFD-fed.
4. Check acceleration time using the net accelerating torque:

$$t_{acc}=\frac{J_{total}\,\Delta\omega}{T_{motor,avg}-T_{load,avg}}$$

5. Check that the thermal load at the actual starting frequency remains acceptable. Frequent starts heat the rotor significantly, and manufacturers specify a maximum number of starts per hour.
6. For VFD operation, confirm the drive's continuous and overload current ratings against the motor's full-load current and the load type (constant torque or variable torque).

#### Servo Motor and Drive

1. Build the full motion profile and compute torque at the motor shaft for each phase.
2. Compute peak torque, RMS torque, maximum speed, and inertia ratio.
3. Confirm that the peak torque is within the motor's peak limit and the drive's peak current.
4. Confirm that RMS torque is below the continuous rating after derating.
5. Verify the torque-speed envelope at the actual bus voltage.
6. Check brake and regeneration requirements.
7. Match encoder type, feedback resolution, and fieldbus interface to the PLC motion architecture.

#### Stepper Motor

1. Use the manufacturer's **dynamic torque-speed curve** at the actual supply voltage and drive current. Holding torque alone overstates what is available at speed, because torque falls sharply as speed rises.
2. Select with a margin on required torque, commonly in the range of 2 times or higher, to avoid lost steps [typical practice; no feedback to detect a stall in open-loop operation].
3. Check for mid-band resonance and apply microstepping or damping where needed.
4. Consider closed-loop steppers or servo systems if lost steps are not acceptable.

#### Electric Linear Actuator

1. Determine the required dynamic force and the static holding force.
2. Verify the speed at that load from the manufacturer's load-speed chart, since speed generally decreases with load.
3. Confirm the duty cycle rating at the actual load and ambient temperature.
4. Verify the stroke, mounting style, and side-load capability.
5. Check the screw's critical speed and column buckling limit for long strokes under compressive load [per the manufacturer's data].

#### Valve Actuators

1. Determine the valve's required **seating** and **unseating** torque at the maximum differential pressure and add a safety factor, since these values come from the valve manufacturer.
2. Check that the actuator's output torque curve (which may vary through the stroke, as in spring-return pneumatic actuators) meets the valve's torque curve at every position.
3. Confirm operating time requirements, duty class (on/off or modulating), and fail-safe action (spring return, fail-open, fail-closed).
4. For modulating service, check the actuator's starts-per-hour rating and positioning resolution.

### Matching the Actuator to the PLC Control Architecture

| Actuator | Typical PLC Interface | Selection Considerations |
| --- | --- | --- |
| Fixed-speed AC motor | Digital output to a contactor or motor starter | Starts per hour, contactor rating, overload protection |
| VFD-driven induction motor | Fieldbus, or digital/analog I/O to the drive | Speed range, torque at low speed, ramps, braking |
| Servo drive | Motion fieldbus (for example, EtherCAT, PROFINET IRT, SERCOS, or CIP Motion, depending on platform) | Cycle time, supported motion profiles, safety functions, feedback |
| Stepper drive | Pulse and direction outputs or fieldbus | Maximum pulse frequency, output type compatibility |
| Pneumatic cylinder | Digital output to a solenoid valve | Valve flow, response time, sensing for end positions |
| Proportional valve or hydraulic servo | Analog output or fieldbus | Resolution, bandwidth, closed-loop feedback |
| Valve actuator | Digital or analog I/O, or fieldbus | Position feedback, open/close time, fail-safe action |

### Worked Example: Belt-Driven Linear Axis with a Servo Motor

**Given (assumed values for illustration):**

| Parameter | Value |
| --- | --- |
| Moved mass (carriage and payload) | $m=12$ kg |
| Axis orientation | Horizontal |
| Friction coefficient | $\mu=0.02$ |
| Move distance | $d=0.5$ m |
| Move time | $t_{total}=0.6$ s with $t_a=0.15$ s for each of accelerate and decelerate |
| Dwell between moves | 0.8 s |
| Pulley pitch radius | $r=0.02$ m |
| Pulley and belt inertia (at the pulley) | $J_{p}=0.4\times10^{-4}\ \text{kg}\cdot\text{m}^2$ |
| Gearbox | Planetary, ratio $i=5$, efficiency $\eta=0.95$, input-referred inertia $J_{gb}=0.1\times10^{-4}\ \text{kg}\cdot\text{m}^2$ |
| Belt/pulley efficiency | $0.97$ (combined with the gearbox below) |

**1. Motion profile**

$$v_{max}=\frac{0.5}{0.6-0.15}=1.111\ \text{m/s}$$



$$a=\frac{1.111}{0.15}=7.41\ \text{m/s}^2$$

**2. Linear forces at the carriage**

$$F_{acc}=m\,a=12\times7.41=88.9\ \text{N}$$



$$F_{fric}=\mu\,m\,g=0.02\times12\times9.81=2.35\ \text{N}$$

Acceleration phase: $F=88.9+2.35=91.3$ N. Cruise phase: $F=2.35$ N. Deceleration phase: $F=-88.9+2.35=-86.5$ N (the carriage decelerates, and the motor provides braking torque).

**3. Load speed at the pulley**

$$N_{pulley}=\frac{60\times1.111}{2\pi\times0.02}=530.5\ \text{rev/min}$$

**4. Motor speed**

$$N_{motor}=i\,N_{pulley}=5\times530.5=2653\ \text{rev/min}$$

**5. Reflected inertia at the motor shaft**

Carriage and payload at the pulley: $m r^2=12\times(0.02)^2=4.8\times10^{-3}\ \text{kg}\cdot\text{m}^2$.

Add the pulley and belt: $4.8\times10^{-3}+0.4\times10^{-4}=4.84\times10^{-3}$.

Reflect through the gearbox:

$$J_{L,refl}=\frac{4.84\times10^{-3}}{5^2}=1.936\times10^{-4}\ \text{kg}\cdot\text{m}^2$$

Add the gearbox input-referred inertia: $J_{total,load}=1.936\times10^{-4}+0.1\times10^{-4}=2.036\times10^{-4}\ \text{kg}\cdot\text{m}^2$.

**6. Torque at the motor shaft (using a combined efficiency $\eta_{tot}=0.95\times0.97\approx0.92$ for motoring phases)**

Load torque at the pulley during acceleration: $T_p=F\,r=91.3\times0.02=1.826$ N·m. Motor-side torque from the load:

$$T_{load,acc}=\frac{1.826}{5\times0.92}=0.397\ \text{N·m}$$

The motor's own rotor inertia also needs torque to accelerate. Suppose the candidate motor has $J_m=0.5\times10^{-4}\ \text{kg}\cdot\text{m}^2$. The angular acceleration at the motor shaft is:

$$\alpha_m=\frac{a}{r}\times i=\frac{7.41}{0.02}\times5=1852.5\ \text{rad/s}^2$$



$$T_{rotor}=J_m\alpha_m=0.5\times10^{-4}\times1852.5=0.0926\ \text{N·m}$$

Gearbox input inertia, as given, is already included in the reflected total above, so the load-side inertia torque is already part of $T_{load,acc}$ except for the gearbox input term, which adds $J_{gb}\alpha_m=0.1\times10^{-4}\times1852.5\approx0.0185$ N·m. Total acceleration-phase motor torque:

$$T_{acc,phase}=0.397+0.0926+0.0185\approx0.508\ \text{N·m}$$

Cruise: load force 2.35 N gives $T_p=0.047$ N·m and $T_{cruise}=\frac{0.047}{5\times0.92}\approx0.010$ N·m.

Deceleration (the load drives the motor; use the overhauling efficiency form). Load-side force $-86.5$ N gives $T_p=-1.73$ N·m, and:

$$T_{load,dec}=\frac{-1.73\times0.92}{5}\approx-0.318\ \text{N·m}$$

The rotor and gearbox input inertia terms also act in the decelerating direction, adding $-0.0926-0.0185=-0.1111$ N·m:

$$T_{dec,phase}\approx-0.318-0.111=-0.429\ \text{N·m}$$

**7. RMS torque over the cycle (move time 0.6 s plus dwell 0.8 s = 1.4 s)**

| Phase | Torque (N·m) | Time (s) |
| --- | --- | --- |
| Accelerate | 0.508 | 0.15 |
| Cruise | 0.010 | 0.30 |
| Decelerate | −0.429 | 0.15 |
| Dwell | 0.0 | 0.80 |

$$\sum T_k^2t_k=(0.258)(0.15)+(0.0001)(0.30)+(0.184)(0.15)+0=0.0387+0.00003+0.0276=0.0663$$



$$T_{rms}=\sqrt{\frac{0.0663}{1.4}}=\sqrt{0.04736}\approx0.218\ \text{N·m}$$

**8. Requirements with margin (safety factor 1.3)**

| Quantity | Calculated | With Margin |
| --- | --- | --- |
| Peak torque | 0.508 N·m | 0.66 N·m |
| RMS torque | 0.218 N·m | 0.28 N·m |
| Maximum speed | 2653 rev/min | Pick a motor rated above this, with torque available at this speed |
| Inertia ratio | $J_{total,load}/J_m=2.036/0.5\approx4.1$ | Within general-motion range |

**9. Candidate check:** A servo motor with continuous torque about 0.5 N·m, peak torque about 1.5 N·m, rated speed 3000 rev/min, and rotor inertia $0.5\times10^{-4}\ \text{kg}\cdot\text{m}^2$ satisfies all four items with substantial margin. Verify at the lowest bus voltage that torque remains available at 2653 rev/min, and that the drive's peak current covers the 0.66 N·m requirement. Because the carriage is horizontal, no holding brake is required for gravity, though one may be selected for stop-on-power-loss behavior.

The inertia ratio of about 4.1 sits in the general-motion region. The values above are illustrative, and a manufacturer's sizing tool should be used for the final selection.

### Example: Pneumatic Cylinder Selection for a Press-Fit Station

**Given:** A cylinder must apply a press-fit force of 800 N and retract with negligible load. Supply pressure is 6 bar gauge at the cylinder after line drops. Use a 65% load ratio for reliable motion.

**Required theoretical force:**

$$F_{theor}\ge\frac{800}{0.65}=1231\ \text{N}$$

**Required bore:**

$$D\ge\sqrt{\frac{4F_{theor}}{\pi p}}=\sqrt{\frac{4\times1231}{\pi\times0.6\times10^6}}=\sqrt{2.612\times10^{-3}}=0.0511\ \text{m}$$

The next standard bore above 51 mm is 63 mm (a 50 mm bore gives only about 1178 N theoretical, below the requirement). Check a 63 mm bore:

$$F_{ext}=0.6\times10^6\times\frac{\pi(0.063)^2}{4}\approx1870\ \text{N}$$

The load ratio is $800/1870\approx43\%$, which is comfortable. If the supply pressure is only 4.5 bar at the cylinder, the force becomes $1870\times\frac{4.5}{6}\approx1403$ N and the load ratio is about 57%, which is still acceptable.

### Selection Checklist

| Check | Criterion |
| --- | --- |
| Peak torque or force | Required peak (with margin) below the actuator's and drive's peak capability at that speed |
| Continuous or RMS torque | Required RMS (with margin and derating) below the continuous rating |
| Speed | Maximum speed within the rated speed, with torque available at the operating point on the actual supply voltage |
| Inertia ratio | Within the guideline for the control quality required |
| Duty cycle | Within the duty rating (S-type or percent duty) at actual load and ambient |
| Starts per hour | Within the allowable starts for motors, contactors, and drives |
| Holding and braking | Brake sized for static load and used as designed; regeneration handled |
| Transmission limits | Gearbox torque and speed ratings, screw critical speed, belt tension and tooth load |
| Environment | Temperature, altitude, ingress protection, hazardous-area certification |
| Feedback and interface | Encoder, resolver, or limit switches matched to the PLC and drive |
| Safety | Safe torque off, safe stop functions, and brake behavior per the risk assessment |
| Lifecycle | Bearing life, seal life, maintenance access, spares |

### Common Pitfalls

**Key Points**

- Sizing only for the average or steady-state load and ignoring acceleration torque.
- Comparing the load to the **peak** rating only and forgetting the RMS (thermal) check, or comparing to the **continuous** rating only and rejecting suitable motors.
- Ignoring dwell time or holding torque in the RMS calculation.
- Forgetting gearbox efficiency, or applying it in the wrong direction when the load drives the motor.
- Using a motor's rated torque at base speed while operating at high speed in the field-weakening or voltage-limited region.
- Ignoring the inertia of the gearbox, coupling, pulleys, and screw.
- Mixing units (for example rev/min with rad/s, or mm with m) in torque and inertia calculations.
- Using stepper holding torque as if it were available at speed.
- Neglecting derating for ambient temperature, altitude, and low supply voltage.
- Treating a holding brake as a dynamic braking device.
- Omitting regeneration energy, causing drive over-voltage faults on deceleration or lowering.
- Applying pneumatic force at the nominal supply pressure instead of the pressure actually reaching the cylinder.

### Verification and Commissioning

1. **Compare calculations against the manufacturer's sizing software** and datasheets for the exact motor, drive, and gearbox combination.
2. **Measure actual torque** during commissioning. Drives typically report motor current or torque as a percentage of rated, which can be trended in the PLC.
3. **Log RMS and peak values** over a representative production cycle, including worst-case product and ambient conditions.
4. **Check temperature** of the motor housing and drive heat sink after sustained operation, compared with allowable limits.
5. **Test fault and stop scenarios**: emergency stop, power loss with a vertical load, overload, and regeneration at maximum load.
6. **Confirm cycle time and positioning accuracy** against the requirements, and revisit acceleration limits if the machine falls short.

#### Using PLC Data for Verification

A simple function block in IEC 61131-3 Structured Text can compute a running RMS torque from the drive's torque feedback, helping confirm the sizing calculations on the real machine. The example below assumes the drive provides torque in percent of rated motor torque as a REAL value on the fieldbus. Timer, sampling, and numeric details vary by platform, so adapt it to the target controller.

```pascal
FUNCTION_BLOCK FB_TorqueRMSMonitor
VAR_INPUT
    iTorquePct    : REAL;        // Drive torque feedback, percent of rated torque (signed)
    iEnable       : BOOL;        // Enable monitoring (for example, while the machine runs)
    iWindowSec    : REAL := 60.0; // Averaging time constant in seconds
    iSamplePeriod : REAL := 0.01; // Task period in seconds (must match the task cycle)
    iWarnPct      : REAL := 85.0; // Warning level in percent of rated continuous torque
    iAlarmPct     : REAL := 100.0;// Alarm level in percent of rated continuous torque
    iContTorquePct: REAL := 100.0;// Continuous torque limit in the same percent scale
    iReset        : BOOL;
END_VAR
VAR_OUTPUT
    qRmsPct       : REAL;        // Running RMS torque, percent of rated
    qPeakPct      : REAL;        // Highest absolute torque seen since reset
    qWarn         : BOOL;
    qAlarm        : BOOL;
END_VAR
VAR
    msq           : REAL;        // Mean-square state (exponentially weighted)
    alpha         : REAL;        // Filter coefficient
END_VAR

IF iReset THEN
    msq := 0.0;
    qPeakPct := 0.0;
END_IF;

IF iEnable AND iWindowSec > 0.0 THEN
    alpha := iSamplePeriod / (iWindowSec + iSamplePeriod);
    // Exponentially weighted mean of the squared torque
    msq := msq + alpha * ((iTorquePct * iTorquePct) - msq);

    IF ABS(iTorquePct) > qPeakPct THEN
        qPeakPct := ABS(iTorquePct);
    END_IF;
END_IF;

qRmsPct := SQRT(msq);
qWarn   := qRmsPct >= iWarnPct  * iContTorquePct / 100.0;
qAlarm  := qRmsPct >= iAlarmPct * iContTorquePct / 100.0;
END_FUNCTION_BLOCK
```

**Output**

| Condition | qRmsPct | qWarn | qAlarm |
| --- | --- | --- | --- |
| Light load, torque near 30% | About 30 | FALSE | FALSE |
| Sustained torque at 90% of continuous rating | Approaches 90 | TRUE | FALSE |
| Sustained torque at or above the continuous rating | Approaches or exceeds 100 | TRUE | TRUE |
| Brief peak (for example, 250% for 100 ms) | Rises slightly, with qPeakPct recording 250 | Usually FALSE | Usually FALSE |

The exponentially weighted estimate approximates the RMS over a window set by the time constant. It does not replace the motor's own thermal protection (for example, the drive's I²t model or winding temperature sensor), and the window should be chosen near the motor's thermal time constant. Use the drive manufacturer's supplied thermal monitoring as the primary protection.

**Conclusion**

Selecting actuators for torque, speed, and duty cycle is a structured calculation that works from the load back to the motor: define the motion profile, compute forces and torques in every phase, reflect them through the transmission, and compare peak torque, RMS torque, speed, inertia ratio, and thermal duty against the actuator's ratings after derating. Pneumatic, hydraulic, linear, and valve actuators follow the same logic with force, pressure, flow, and duty class in place of motor torque curves. Calculated results should be verified with manufacturer sizing tools and then confirmed by measuring torque, temperature, and cycle performance on the commissioned machine, because efficiency, friction, thermal behavior, and supply conditions in the field differ from catalog assumptions.

**Related Topics**

- Motion profiles, S-curve acceleration, and jerk limiting
- Servo drive tuning: current, velocity, and position loops
- Variable frequency drive selection and motor protection
- Gearbox types, backlash, and torsional stiffness
- Ball screw, belt, and rack-and-pinion mechanical design
- Braking resistors, regenerative drives, and shared DC bus design
- Motor thermal protection: I²t models, PTC thermistors, and winding temperature sensors
- Pneumatic circuit design: valves, flow controls, and air consumption
- Hydraulic power unit sizing and heat management
- Valve actuator torque and fail-safe configurations
- Safe torque off (STO) and safety-rated motion functions
- Energy efficiency and IE motor efficiency classes