## Electronic Gearing and Cam Profiles


Electronic gearing and electronic cam profiles are software-defined synchronization methods that make a slave axis follow a master axis according to a mathematical relationship, replacing mechanical line shafts, gear trains, and physical cams. In electronic gearing, the slave position (or velocity) is a fixed ratio of the master. In an electronic cam, the slave position is an arbitrary function of the master position, defined by a table, spline, or polynomial segments. Both are executed by a motion engine in the PLC, motion controller, or servo drive, using real or virtual master axes and a servo drive that tracks the resulting setpoints with its cascaded position, velocity, and current loops.

Instruction names, parameters, and behaviors vary by manufacturer, platform, and firmware. The concepts below are vendor-neutral, with PLCopen Motion Control naming used as the common reference. Confirm exact details in the specific controller and drive documentation.

### Synchronized Motion Architecture

```mermaid
flowchart LR
    A[Master Source: Real Axis, Virtual Axis, or Line Encoder] --> B[Master Conditioning: Filter, Scaling, Offset]
    B --> C{Synchronization Function}
    C --> D[Electronic Gear: Ratio]
    C --> E[Electronic Cam: Table or Function]
    D --> F[Slave Position Setpoint]
    E --> F
    F --> G[Slave Servo Drive: Position, Velocity, Current Loops]
    G --> H[Slave Motor and Mechanism]
    H -.feedback.-> G
    G -.status, in-sync flags.-> I[PLC Program]
```

#### Master Source Options

| Master type | Description | Typical use |
| --- | --- | --- |
| Real servo axis | Physical axis with drive and feedback | Coordinated multi-axis machines |
| Virtual axis | Software-generated master with no hardware | Machine-cycle reference, simulation, decoupling slaves from line disturbances |
| Feedback-only (encoder) axis | Encoder on a conveyor, web, or external shaft | Following an uncontrolled line speed |
| Network or drive-derived master | Master position received over a real-time network | Distributed drives |

#### Actual versus Commanded Master Position

- **Actual master position (feedback):** The slave follows what the master really did. Captures real-world variation but includes measurement noise and quantization, which can transmit jitter to the slave.
- **Commanded master position:** The slave follows the master's setpoint. Smoother and free of measurement noise, but ignores any tracking error of the master.

[Inference] For a line encoder master, actual position with filtering is the usual choice, and for a coordinated servo master, commanded position often gives smoother slave motion.

**Key Points**

- Master and slave must be synchronized in time (same motion task, distributed clocks, or isochronous cycle), otherwise timing skew creates position error proportional to master speed.
- The synchronization error from a cycle-time skew $\Delta t$ at master speed $v_m$ with ratio $R$ is approximately $R \cdot v_m \cdot \Delta t$.

### Electronic Gearing

#### Position and Velocity Relationship

The slave follows the master by a ratio $R = \frac{N_{num}}{N_{den}}$:

$$\theta_{slave}(t) = R \cdot \theta_{master}(t) + \theta_{offset}$$



$$\omega_{slave}(t) = R \cdot \omega_{master}(t)$$

The ratio is expressed as an integer numerator and denominator (or as a real number, depending on platform). A negative ratio reverses direction.

**Example:** To move a slave 3 mm for each 10 mm of master line travel, $R = \frac{3}{10} = 0.3$. At a master speed of 500 mm/s, the slave runs at 150 mm/s.

#### Ratio in Engineering Units and Encoder Counts

To gear axes with different scaling, convert through a common unit:

$$R_{counts} = R_{units} \cdot \frac{C_{slave} / U_{slave}}{C_{master} / U_{master}}$$

Where $C$ is counts per revolution (or per unit) and $U$ is the engineering-unit distance for that axis. If the axis configuration is already scaled in engineering units, the ratio is entered directly in those units.

**Example:** A master conveyor axis has 2000 counts/mm and a slave axis has 5000 counts/mm. For a desired 1:1 relationship in millimeters, the count ratio is $\frac{5000}{2000} = 2.5$ slave counts per master count. If the axes are scaled in mm, the ratio is simply 1:1.

#### Ratio Precision

Non-terminating ratios (for example, $\frac{1}{3}$) accumulate rounding error over long runs if truncated. Use integer numerator and denominator (for example, 1 and 3), or a platform's high-precision ratio representation, to avoid slow drift. Where the physical relationship is irrational (for example, a roll diameter-based ratio), the residual drift is compensated by a phasing or registration function.

#### Gearing Engagement

A slave that is not already synchronized must accelerate to the geared velocity. The catch-up method affects how the slave joins the master.

| Engagement mode | Behavior | Notes |
| --- | --- | --- |
| Immediate (velocity-only) | Slave starts following at the gear ratio from its current position | Position offset is retained; no position lock |
| Ramped (acceleration limited) | Slave accelerates to the geared speed using set acceleration, deceleration, and jerk | Smooth, but position relationship is established after catch-up |
| Position-synchronized (gear-in-position) | Slave engages so that a specified slave position corresponds to a specified master position | Required for registration-critical work |

#### Position-Synchronized Engagement Calculation

To engage a slave to a moving master with the correct positional relationship, the slave must cover a synchronization distance while the master moves through a synchronization distance. If the slave starts at rest, uses a constant-acceleration ramp, and reaches the geared velocity $v_g = R \cdot v_m$ at the end of the ramp:

$$t_{sync} = \frac{2 \, d_{slave}}{v_g}$$

Where $d_{slave}$ is the slave distance covered during the ramp and $t_{sync}$ is the ramp duration (for a constant-acceleration ramp from rest to $v_g$, average velocity is $\frac{v_g}{2}$). The master travels $d_{master} = v_m \cdot t_{sync}$ during the same time. The relationship at the end of engagement is:

$$\theta_{slave,end} = R \cdot \theta_{master,end} + \theta_{offset}$$

The offset is set by choosing the engagement start point in the master's coordinate.

**Example:** Master speed 400 mm/s, ratio 0.5, so $v_g = 200$ mm/s. If the slave ramps from rest with a slave sync distance of 40 mm, then $t_{sync} = \frac{2 \times 40}{200} = 0.4$ s. The master moves $400 \times 0.4 = 160$ mm during this ramp, so the engagement must begin 160 mm of master travel before the point where the two positions should match.

The average acceleration required is $a = \frac{v_g}{t_{sync}} = \frac{200}{0.4} = 500$ mm/s².

#### Gearing Disengagement

- **Immediate:** Slave stops following and holds or decelerates (behavior depends on the platform, and an abrupt stop can cause a large decel demand).
- **Ramped:** Slave decelerates to standstill or a target velocity under acceleration limits.
- **Position-synchronized:** Slave decouples at a defined master position.

**Key Points**

- Avoid engaging at a large speed difference without acceleration limits, since a step in velocity demands high torque and can trip the drive.
- Decoupling a running slave without a controlled deceleration can result in an immediate following-error fault or a stop at the limit of the drive.

#### Gear Ratio Changes On the Fly

Changing the ratio while running (for example, to change product pitch) requires a smooth transition. Options:

- Ramp the ratio linearly over a defined master distance or time.
- Use a phasing or offset function to shift position while maintaining the ratio.
- Use cam profiles for non-linear ratio changes.

Sudden ratio changes cause step changes in slave velocity and are limited by drive acceleration capability.

#### Velocity Gearing and Position Gearing

| Type | Slave follows | Behavior |
| --- | --- | --- |
| Position gearing | Master position times ratio | Position lock is maintained; no cumulative drift |
| Velocity gearing (speed follower) | Master velocity times ratio | Position relationship is not maintained; drift accumulates |

Position gearing is required whenever the slave's position must remain tied to the master, such as in cut-to-length and printing applications.

#### Phasing and Offsets

Phase shift adds an offset to the slave position without breaking the gear relationship:

$$\theta_{slave}(t) = R \cdot \theta_{master}(t) + \theta_{offset}(t)$$

The offset is changed by a phasing function (for example, `MC_Phasing`) using a velocity, acceleration, and jerk profile so the shift is smooth. Uses include registration correction from a touch probe, product position adjustment, and manual trim.

#### Superimposed Motion

Superimposed motion adds an additional relative move to an axis while it is already following a master (for example, `MC_MoveSuperimposed`). The total slave position is the sum of the gearing component and the superimposed component.

### Application Examples for Gearing

| Application | How gearing is used |
| --- | --- |
| Conveyor synchronization | Downstream conveyor follows upstream at a ratio |
| Pack-line infeed | Infeed belt slaved to a master line speed |
| Winder or unwinder | Ratio changes with roll diameter to maintain surface speed |
| Rotary die or labeler | Applicator speed matched to product speed |
| Line shaft replacement | Multiple axes follow a virtual master at fixed ratios |
| Flying shear (constant-speed portion) | Cutter synchronized to the material speed during the cut |

#### Winder Ratio Example

For a winder that must hold surface speed $v_s$ constant as roll diameter $D$ grows, spindle angular velocity must fall:

$$\omega_{spindle} = \frac{2 v_s}{D}$$

The gear ratio relative to the line master (with line speed $v_{line}$) is:

$$R = \frac{2 v_s}{D \cdot \omega_{master}}$$

**Example:** A line speed of 2 m/s, spindle at a 0.2 m diameter roll: $\omega = \frac{2 \times 2}{0.2} = 20$ rad/s (about 191 RPM). At a 0.6 m roll diameter, $\omega = \frac{2 \times 2}{0.6} \approx 6.67$ rad/s (about 64 RPM). The ratio is updated continuously from a diameter calculation or a tension feedback loop.

### Electronic Cam Profiles

#### Concept

An electronic cam defines the slave position as a function of the master position:

$$\theta_{slave} = f(\theta_{master})$$

Unlike a fixed ratio, the relationship is nonlinear and can include dwells, rises, returns, and reversals. The master is typically a cyclic (modulo) axis, such as a machine cycle that wraps from 0 to 360°, or a linear axis such as a product position with a defined cam period.

```mermaid
flowchart TD
    A[Define motion requirement: slave positions at master positions] --> B[Choose master axis and cam period]
    B --> C[Divide cycle into segments: rise, dwell, return, dwell]
    C --> D[Select segment functions: cycloidal, polynomial, modified sine, spline]
    D --> E[Check continuity: position, velocity, acceleration at junctions]
    E --> F[Compute table or coefficients]
    F --> G[Verify slave velocity, acceleration, and torque at max master speed]
    G --> H{Within motor, drive, and mechanical limits?}
    H -- No --> I[Change profile shape, timing, or reduce master speed]
    I --> D
    H -- Yes --> J[Download cam and commission at low master speed]
```

#### Cam Table Structure

A cam table typically contains points $(m_i, s_i)$ where $m_i$ is a master position and $s_i$ is the slave position, with an interpolation rule between points.

| Table feature | Description |
| --- | --- |
| Points | Discrete master-slave pairs |
| Segments | Ranges with a defined function or polynomial |
| Interpolation | Linear, cubic spline, or polynomial between points |
| Master range | Start and end master positions for one cycle |
| Slave range | Slave position span across the cycle |
| Periodic flag | Whether the table repeats each master cycle |
| Scaling | Multipliers applied to master and slave axes to reuse a table in different units or strokes |
| Offset | Master and slave offsets for alignment |

#### Cam Scaling and Offsets

A single table normalized to a 0–1 range can be reused with scale factors:

$$s(m) = S_{scale} \cdot f\left(\frac{m - m_{offset}}{M_{scale}}\right) + s_{offset}$$

Where $S_{scale}$ is slave stroke, $M_{scale}$ is master period, and offsets define alignment. This allows product-length or stroke changes without regenerating the table.

**Example:** A normalized rise-dwell-return table defined on 0 to 1 with a slave rise of 1.0. To produce a 60 mm stroke over a 360° master cycle, $S_{scale} = 60$ mm and $M_{scale} = 360°$.

### Segment Motion Laws

Each cam segment uses a motion law that determines the smoothness and peak dynamics. Let a rise of height $h$ occur over a master interval $\beta$ with normalized master variable $x = \frac{m - m_0}{\beta}$ (from 0 to 1).

#### Common Rise Functions

| Motion law | Normalized displacement $y(x)$ | Notes |
| --- | --- | --- |
| Constant velocity (linear) | $y = x$ | Infinite acceleration at ends; rarely used alone |
| Parabolic (constant acceleration) | $y = 2x^2$ for $x \le 0.5$, and $y = 1 - 2(1-x)^2$ for $x > 0.5$ | Finite acceleration but jerk spikes; lowest peak acceleration |
| Harmonic (simple sine) | $y = \frac{1}{2}\left(1 - \cos \pi x\right)$ | Smooth velocity; acceleration discontinuous at endpoints for certain dwell combinations |
| Cycloidal | $y = x - \frac{1}{2\pi}\sin(2\pi x)$ | Continuous acceleration; zero acceleration at ends |
| Modified trapezoid | Combination of sine and constant-acceleration segments | Lower peak acceleration than cycloidal, continuous acceleration |
| Modified sine | Combination of sine segments | Lower peak velocity than modified trapezoid |
| 3-4-5 polynomial | $y = 10x^3 - 15x^4 + 6x^5$ | Continuous position, velocity, acceleration |
| 4-5-6-7 polynomial | $y = 35x^4 - 84x^5 + 70x^6 - 20x^7$ | Adds continuous jerk at ends |

#### Dynamics of Cycloidal and 3-4-5 Profiles

For a rise $h$ over master interval $\beta$ at constant master angular velocity $\omega_m$ (so time for the rise is $T = \frac{\beta}{\omega_m}$):

**Cycloidal:**

$$v_{peak} = \frac{2h}{T}, \qquad a_{peak} = \frac{2\pi h}{T^2}$$

**3-4-5 polynomial:**

$$v_{peak} = \frac{15h}{8T} \approx 1.875\,\frac{h}{T}, \qquad a_{peak} = \frac{10h}{\sqrt{3}\,T^2} \approx 5.77\,\frac{h}{T^2}$$

**Parabolic (constant acceleration):**

$$v_{peak} = \frac{2h}{T}, \qquad a_{peak} = \frac{4h}{T^2}$$

**Example:** A 60 mm rise over 0.5 s ($h = 60$ mm, $T = 0.5$ s):

| Law | Peak velocity | Peak acceleration |
| --- | --- | --- |
| Parabolic | $\frac{2 \times 60}{0.5} = 240$ mm/s | $\frac{4 \times 60}{0.25} = 960$ mm/s² |
| Cycloidal | 240 mm/s | $\frac{2\pi \times 60}{0.25} \approx 1508$ mm/s² |
| 3-4-5 polynomial | $\frac{15 \times 60}{8 \times 0.5} = 225$ mm/s | $\frac{10 \times 60}{1.732 \times 0.25} \approx 1386$ mm/s² |

The parabolic law minimizes peak acceleration but produces discontinuous acceleration (infinite jerk at the corners), while cycloidal and 3-4-5 laws are smoother at the cost of higher peak acceleration.

#### Selecting a Motion Law

| Priority | Suitable choice |
| --- | --- |
| Minimum peak torque | Parabolic or modified trapezoid |
| Low vibration and residual oscillation | Cycloidal, polynomial, modified sine |
| Low peak velocity (for velocity-limited drives) | Modified sine, polynomial |
| Continuity through dwell junctions | Cycloidal, 3-4-5 or higher polynomials |
| Simple implementation | Linear or harmonic with careful junction handling |

### Continuity Requirements

At each segment junction, the following should match to avoid mechanical shock:

| Continuity | Consequence if violated |
| --- | --- |
| Position ($C^0$) | Position jump, not physically possible without a fault |
| Velocity ($C^1$) | Velocity step causes large acceleration spike (theoretically infinite) |
| Acceleration ($C^2$) | Acceleration step gives jerk spike, exciting resonances |
| Jerk ($C^3$) | Minor effect on most systems, matters for very flexible or high-speed loads |

For a cyclic cam, the end of the last segment must match the start of the first segment in position, velocity, and acceleration (periodic boundary conditions), otherwise a discontinuity occurs once per cycle.

**Key Points**

- Dwell segments (constant slave position) adjacent to rises need matching zero velocity and zero acceleration at the boundary for smooth transitions.
- Cubic spline interpolation gives $C^2$ continuity across supplied points, but spline overshoot between sparse points can produce unintended excursions, so verify the interpolated curve.

### Cam Design Calculations

#### Slave Velocity and Acceleration from Master Speed

Using the chain rule, slave velocity and acceleration depend on the cam derivatives and master speed:

$$v_s = \frac{ds}{dm} \cdot \omega_m$$



$$a_s = \frac{d^2 s}{dm^2} \cdot \omega_m^2 + \frac{ds}{dm} \cdot \alpha_m$$

Where $\omega_m$ and $\alpha_m$ are the master velocity and acceleration. For constant master speed ($\alpha_m = 0$), slave acceleration scales with the *square* of master speed.

**Example:** If master speed doubles, slave velocity doubles but slave acceleration (and inertial torque) quadruples, since $a_s \propto \omega_m^2$.

This is a key limit: a cam that is comfortable at 60 cycles/min may exceed motor torque at 120 cycles/min.

#### Torque and Power Requirements

Slave motor torque during the cycle:

$$T_{motor}(m) = \frac{J_{total} \cdot \alpha_{motor}(m) + T_{friction} + T_{load}(m)}{\eta}$$

With load-side acceleration reflected through the transmission. The RMS torque over one cycle is then checked against the motor continuous rating:

$$T_{RMS} = \sqrt{\frac{1}{T_{cycle}}\int_0^{T_{cycle}} T_{motor}(t)^2 \, dt}$$

In discrete form:

$$T_{RMS} \approx \sqrt{\frac{\sum_i T_i^2 \Delta t_i}{\sum_i \Delta t_i}}$$

**Example:** A cycle split into four intervals: 5 N·m for 0.1 s, 1 N·m for 0.3 s, −4 N·m for 0.1 s, 0.5 N·m for 0.5 s (total 1.0 s):

$$T_{RMS} = \sqrt{25(0.1) + 1(0.3) + 16(0.1) + 0.25(0.5)} = \sqrt{2.5 + 0.3 + 1.6 + 0.125} = \sqrt{4.525} \approx 2.13\ \text{N·m}$$

Peak torque must also remain below the motor and drive peak capability, and the regenerated energy during deceleration must fit within the braking capacity.

#### Peak Speed Check

The maximum slave velocity across the cycle, multiplied by the transmission ratio, must remain within the motor's rated speed (and below the voltage-limited speed):

$$N_{motor,max} = \max\left(|v_s|\right) \cdot \frac{60 \cdot N_{gear}}{\text{lead}}$$

Where "lead" is the linear travel per output revolution and $N_{gear}$ is the motor-turns-per-output-turn ratio.

### Cam Table Generation

#### Sampled Table Generation Example (Cycloidal Rise-Dwell-Return)

A table with $n$ points per segment is computed offline (or at startup) and downloaded to the controller.

```iecst
// Generate a normalized cam table: rise (0-120 deg), dwell (120-180), return (180-300), dwell (300-360)
// Table holds slave position in mm for 1-degree master increments
VAR CONSTANT
    STROKE_MM : REAL := 60.0;
    PI        : REAL := 3.14159265;
END_VAR

VAR
    CamTable : ARRAY[0..360] OF REAL;
    i        : INT;
    x        : REAL;
END_VAR

FOR i := 0 TO 360 DO
    IF i <= 120 THEN
        // Rise: cycloidal
        x := INT_TO_REAL(i) / 120.0;
        CamTable[i] := STROKE_MM * (x - SIN(2.0 * PI * x) / (2.0 * PI));
    ELSIF i <= 180 THEN
        // Dwell at top
        CamTable[i] := STROKE_MM;
    ELSIF i <= 300 THEN
        // Return: cycloidal
        x := INT_TO_REAL(i - 180) / 120.0;
        CamTable[i] := STROKE_MM * (1.0 - (x - SIN(2.0 * PI * x) / (2.0 * PI)));
    ELSE
        // Dwell at bottom
        CamTable[i] := 0.0;
    END_IF;
END_FOR;
```

**Output:** The array holds 361 points in which the slave rises 60 mm over 0–120°, holds for 60°, returns over 180–300°, and dwells at zero for 60°, with continuous velocity and acceleration at every junction because the cycloidal law has zero velocity and acceleration at its endpoints. Table size limits, data types, and download methods depend on the platform.

#### Sampling Resolution

Coarse tables with linear interpolation produce velocity discontinuities at each point. The velocity error from linear interpolation depends on point spacing $\Delta m$ and the local curvature. Design guidance:

- Use enough points that the interpolated curve stays within the required position tolerance.
- Prefer spline interpolation or polynomial segments for smooth acceleration.
- Increase resolution at high-curvature regions (start and end of rises).

The interpolation error bound for linear interpolation is approximately:

$$\epsilon_{max} \approx \frac{\Delta m^2}{8} \max\left|\frac{d^2 s}{dm^2}\right|$$

**Example:** With $\Delta m = 1°$ (0.01745 rad) and a peak curvature of $\left|\frac{d^2 s}{dm^2}\right| = 1500$ mm/rad²: $\epsilon_{max} \approx \frac{(0.01745)^2}{8} \times 1500 \approx 0.057$ mm.

### PLCopen Cam Function Blocks

| Block | Function |
| --- | --- |
| `MC_CamTableSelect` | Selects the cam table (master and slave axes, table, periodicity, absolute/relative mode) |
| `MC_CamIn` | Engages the slave with the master using the selected cam |
| `MC_CamOut` | Disengages the slave from the cam |
| `MC_GearIn` | Engages electronic gearing |
| `MC_GearInPos` | Gearing with synchronization at defined master and slave positions |
| `MC_GearOut` | Disengages gearing |
| `MC_Phasing` | Applies a phase shift to the master position used by the slave |
| `MC_CombineAxes` | Combines master positions (sum or difference) into a composite master |
| `MC_SetOverride` | Scales velocity, acceleration, and jerk as a percent |
| `MC_TouchProbe` | Captures position on an external trigger for registration |

Block availability and parameter details depend on the PLC platform. Some platforms use proprietary instructions for the same functions.

#### Key Cam Engagement Inputs

| Input | Meaning |
| --- | --- |
| `MasterOffset`, `SlaveOffset` | Alignment between the master and slave coordinate systems and the cam table |
| `MasterScaling`, `SlaveScaling` | Multipliers applied to the table |
| `StartMode` | Absolute (table positions are slave coordinates) or relative (table positions are offsets from current slave position) |
| `MasterSyncPosition` | Master position at which synchronization is complete |
| `MasterStartDistance` | Master travel over which the slave synchronizes to the cam |
| `CamID` / `CamTableID` | Identifier for the selected table |
| `Periodic` | Table repeats each master cycle |

#### Absolute versus Relative Cam Mode

| Mode | Behavior | Use |
| --- | --- | --- |
| Absolute | Slave position equals table value plus offset, regardless of where the slave started | Cam-defined home position, for example a fixed pick and place stroke |
| Relative | Slave position equals starting slave position plus table value | Repeated incremental motion, for example indexing a conveyor forward by a fixed pitch each cycle |

#### Engagement Methods

A slave not already on the cam curve must join it smoothly. Options include:

- **Immediate engagement:** Only valid if the slave is already at the cam's current position; otherwise a position jump occurs (usually faulted).
- **Catch-up by ramp:** The slave accelerates and moves toward the curve over a master distance, using set acceleration and jerk.
- **Engage at a defined master position:** The slave waits until the master reaches a specified position, then engages synchronously (for example, at the start of a dwell where the slave position is known).
- **Engage during a dwell:** Because the slave velocity is zero during dwell, entering the cam there avoids a velocity step.

```mermaid
stateDiagram-v2
    [*] --> Standstill
    Standstill --> CamSelected: MC_CamTableSelect Done
    CamSelected --> Synchronizing: MC_CamIn Execute
    Synchronizing --> InSync: Master reaches sync position, InSync = TRUE
    InSync --> InSync: Cam cycles repeat when periodic
    InSync --> Decoupling: MC_CamOut Execute
    Decoupling --> Standstill: Decoupled
    InSync --> ErrorStop: Axis error or following error
    Synchronizing --> ErrorStop: Axis error
    ErrorStop --> Standstill: MC_Reset
```

**Key Points**

- Verify the engagement position with the master slow or stopped before running at production speed.
- The `InSync` or `InGear` output indicates that the synchronization transition is complete, and it should gate downstream process logic such as cutting or gluing.
- A cam that starts from an incorrect slave position must be corrected through a homing or repositioning step before engagement.

### Flying Shear and Registration Examples

#### Flying Shear (Cut-to-Length on a Moving Web)

The cutter must match the material speed during the cut, cut at the specified product length, then return to start position before the next cut.

```mermaid
flowchart LR
    A[Material Line Encoder: Master] --> B[Length Accumulator]
    B --> C[Cam Master Position: Product Length as Master Cycle]
    C --> D[Cam Table: Sync to Line Speed During Cut, Return, Wait]
    D --> E[Cutter Slave Servo]
    E --> F[Knife]
    G[Registration Sensor] -.touch probe.-> B
```

**Design relationships**

- The cam master cycle equals one product length $L_p$.
- During the cut window, the cutter velocity must equal the line velocity: $v_{cutter} = v_{line}$.
- The cutter travels a distance in its stroke $S$ during the synchronized cut window of master travel $L_{cut}$, so the stroke must satisfy $S \ge L_{cut} + \text{accel and decel distances}$.
- If the product length is shorter than the distance the cutter needs to return and accelerate, the cycle cannot be completed at a given line speed.

The average return speed requirement in a simplified estimate: the cutter must cover the stroke $S$ during the time the line advances by $L_p$, so on average:

$$v_{return,avg} \approx \frac{S}{L_p} \cdot v_{line} \cdot \text{(fraction of cycle used for return)}^{-1}$$

Detailed dimensioning needs a full profile calculation, since acceleration limits usually dominate.

**Example:** $L_p = 500$ mm, line speed 1000 mm/s, so the cycle time is 0.5 s. If the synchronized cut occupies 0.1 s (100 mm of material) and the cutter stroke is 300 mm, the remaining 0.4 s must accommodate deceleration, return, and reacceleration back to line speed. The acceleration requirement is checked using cycloidal or polynomial segment formulas and the motor's torque limits.

#### Registration Correction with Touch Probe

Printed marks or product edges detected by a sensor are latched by the touch probe. The controller compares the measured position with the expected position, computes an error, and applies a phase correction to the slave:

$$\theta_{correction} = \theta_{expected} - \theta_{measured}$$

The correction is applied smoothly through a phasing function, typically spread over a master distance, and often limited per cycle or filtered to reject false detections.

Position uncertainty due to signal delay $t_d$ at line speed $v$:

$$\Delta x = v \cdot t_d$$

**Example:** With $v = 2000$ mm/s and a 50 µs sensor input delay, $\Delta x = 0.1$ mm. Hardware latching in the drive makes this delay repeatable, so it can be compensated by a fixed offset.

### Rotary Knife, Indexing, and Pick-and-Place

| Application | Cam design approach |
| --- | --- |
| Rotary knife | Blade tip velocity matched to web speed during contact; slave speed varied in the remainder of the rotation to set cut length |
| Indexing table | Rise-dwell profiles with cycloidal or modified sine motion for low vibration; dwell time provides process time |
| Pick-and-place | Multi-segment cam with vertical and horizontal axes coordinated to a shared master |
| Filling or dosing | Slave follows product during fill, then returns |
| Intermittent motion (film advance, feeders) | Relative cam mode advancing a fixed pitch per master cycle |

#### Rotary Knife Speed-Matching Example

The knife circumference speed must equal the material speed at cut:

$$\omega_{knife} = \frac{v_{web}}{r_{knife}}$$

If the cut length $L_c$ differs from the knife circumference $C = 2\pi r_{knife}$, the knife speed outside the cut zone must vary. The average knife angular speed over one cut cycle is:

$$\bar{\omega}_{knife} = \frac{2\pi}{L_c / v_{web}} = \frac{2\pi v_{web}}{L_c}$$

**Example:** Web speed 1.0 m/s, knife radius 0.05 m ($C = 0.314$ m), and cut length 0.5 m. Speed matching at the cut requires $\omega = \frac{1.0}{0.05} = 20$ rad/s. The average speed for a 0.5 m cut is $\bar{\omega} = \frac{2\pi \times 1.0}{0.5} \approx 12.57$ rad/s, so the knife must run slower than 20 rad/s between cuts and speed up to 20 rad/s at the cut, which a cam profile defines.

### Multi-Axis and Coordinated Cams

- **Shared master:** Several slaves follow the same master with their own cams (for example, horizontal and vertical axes of a pick-and-place).
- **Cascaded gearing and cams:** A slave can be geared to a master, and a second axis cammed to that slave.
- **Composite master:** Combine axes using `MC_CombineAxes` (sum or difference), for example, a line encoder plus a phasing correction.
- **Cam switching:** Switch tables on the fly between cycles for product changeovers. Switch during a dwell or at a cycle boundary where all derivatives match, or use a transition segment.

#### Cam Switching Considerations

| Condition | Consequence |
| --- | --- |
| Different tables with matching boundary values | Seamless switch at cycle boundary |
| Different boundary position or velocity | Step in setpoint, causing a following error fault |
| Switch during motion segment | Discontinuity unless the platform provides blending |

### Master Signal Conditioning

The quality of the master signal affects the slave motion, especially with gearing and cams (a cam magnifies master noise by its slope).

| Technique | Purpose |
| --- | --- |
| Low-pass or moving-average filter | Reduces encoder quantization and noise |
| Velocity estimation with prediction | Compensates for network or filter delay |
| Master extrapolation | Compensates for sampling delay between master measurement and slave update |
| Deadband or noise gate | Prevents slave motion from noise at standstill |
| Backlash-free master mounting | Avoids master jitter from mechanical play |

Master filtering introduces delay. The synchronization error caused by a filter delay $t_f$ at master speed $v_m$ is:

$$\Delta x_{sync} = R \cdot v_m \cdot t_f$$

Delay compensation (predictive lead) can remove most of this at constant speed. [Inference] Compensation quality degrades with rapid master acceleration.

**Example:** With a 2 ms filter delay, a ratio of 1.0, and a master speed of 1500 mm/s, $\Delta x_{sync} = 1.0 \times 1500 \times 0.002 = 3$ mm if uncompensated.

### Drive-Based versus Controller-Based Synchronization

| Aspect | Controller-based (PLC/motion controller) | Drive-based (embedded gearing or cam in drive) |
| --- | --- | --- |
| Master data path | Master read by controller and distributed | Master signal wired or networked directly to the drive |
| Cam/gear execution | Controller motion engine | Drive internal function |
| Network dependence | High; needs deterministic cyclic communication | Lower for the synchronization loop |
| Coordination across many axes | Strong | More limited |
| Flexibility | High; complex logic possible | Depends on drive feature set |
| Typical use | Multi-axis machines | Simple follower or dedicated single-axis cam |

Some machines use a hybrid approach in which the drive receives the master encoder signal directly for tight synchronization while the PLC handles sequencing and parameters.

### Performance, Limits, and Sizing

#### Determinants of Synchronization Accuracy

| Factor | Effect |
| --- | --- |
| Motion task and network cycle time | Update resolution and jitter |
| Distributed clock or isochronous synchronization | Removes timing skew between axes |
| Feedback resolution on master and slave | Quantization and velocity noise |
| Slave position loop tuning and feed-forward | Following error during acceleration |
| Mechanical compliance and backlash | Errors inside the load path |
| Master noise and filtering | Transmission of noise into slave motion |

The steady-state slave following error at constant velocity $v_s$ with position loop gain $K_{pp}$, without feed-forward:

$$e_{ss} = \frac{v_s}{K_{pp}}$$

With velocity feed-forward this error is largely removed. During the cam's acceleration phases, acceleration feed-forward reduces the remaining error.

**Example:** At slave velocity 300 mm/s and $K_{pp} = 60$ s⁻¹, the error is $\frac{300}{60} = 5$ mm without feed-forward.

#### Following Error and Synchronization Quality

Position following error of the slave relative to the *commanded* cam position is not the same as synchronization error relative to the *actual* master. If the slave lags its setpoint by $e_f$, the process error equals $e_f$ (assuming the master is accurately measured). Set a following error limit to fault the axis if synchronization is lost.

### Commissioning Procedure

```mermaid
flowchart TD
    A[Verify axis scaling, direction, and limits for master and slave] --> B[Tune slave axis with feed-forward]
    B --> C[Verify master signal: scaling, noise, direction, filtering]
    C --> D[Test gearing at low master speed and small ratio]
    D --> E[Verify sync engagement and disengagement behaviors]
    E --> F[Download cam table; verify plot of position, velocity, acceleration]
    F --> G[Run cam with master stationary or jogged slowly by hand]
    G --> H[Verify engagement position, direction, and stroke]
    H --> I[Increase master speed in steps while recording following error and torque]
    I --> J[Check RMS and peak torque, temperatures, regeneration]
    J --> K[Test fault behavior: master loss, E-stop, drive fault, cam-out]
    K --> L[Back up cam tables, parameters, and PLC project]
```

| Step | Check |
| --- | --- |
| 1 | Confirm both axes move in the expected directions and scaling matches physical distances |
| 2 | Verify master signal continuity and noise level at standstill and at speed |
| 3 | Verify ratio direction and value using a jog of the master |
| 4 | Confirm the cam table plots correctly and matches the mechanical requirements |
| 5 | Test with software and hardware limits set to conservative values |
| 6 | Run at low master speed first; record slave following error and torque traces |
| 7 | Increase master speed gradually to the maximum, watching peak torque and thermal loading |
| 8 | Test engagement from all likely starting conditions (slave at home, mid-stroke after fault) |
| 9 | Test master loss and stop conditions to verify that the slave halts safely |
| 10 | Validate registration and phasing behavior, if used |
| 11 | Document ratios, table versions, offsets, and tuning |

### Fault Handling and Recovery

| Event | Recommended behavior |
| --- | --- |
| Master axis fault or communications loss | Slave performs a controlled decoupling or stop (not a jump to zero speed if avoidable); flag for operator |
| Slave following error fault | Stop production, decouple, then re-home or reposition before re-engaging |
| E-stop or safety stop | Stop by safe stop function (for example SS1) per the safety concept; re-synchronize after reset |
| Product jam | Detect through torque or following error, stop, and recover using a defined sequence |
| Power loss with absolute feedback | Verify position validity on restart; re-synchronize using position-based engagement |
| Cam table corruption or mismatch | Verify table checksum or version at startup and block start if invalid |

Recovery typically involves a controlled procedure: clear errors, confirm the slave is at a safe position, move to the engagement position (often the cam's home or a dwell), then re-engage.

### PLC Programming Examples

#### Structured Text: Gearing with Ratio Change and Phasing

```iecst
VAR
    Master        : AXIS_REF;
    Slave         : AXIS_REF;
    fbGearIn      : MC_GearIn;
    fbGearOut     : MC_GearOut;
    fbPhasing     : MC_Phasing;

    Cmd_Sync      : BOOL;
    Cmd_Unsync    : BOOL;
    Cmd_Phase     : BOOL;
    Phase_Shift   : LREAL := 5.0;     // mm shift on slave-referenced master
    Ratio_Num     : DINT := 3;
    Ratio_Den     : DINT := 10;
END_VAR

// Engage gearing with limited acceleration
fbGearIn(
    Master           := Master,
    Slave            := Slave,
    Execute          := Cmd_Sync,
    RatioNumerator   := Ratio_Num,
    RatioDenominator := Ratio_Den,
    Acceleration     := 5000.0,
    Deceleration     := 5000.0,
    Jerk             := 50000.0
);

// Phase shift while synchronized (registration correction)
fbPhasing(
    Master       := Master,
    Slave        := Slave,
    Execute      := Cmd_Phase AND fbGearIn.InGear,
    PhaseShift   := Phase_Shift,
    Velocity     := 100.0,
    Acceleration := 1000.0,
    Deceleration := 1000.0,
    Jerk         := 10000.0
);

// Disengage
fbGearOut(Slave := Slave, Execute := Cmd_Unsync);
```

**Output:** When `Cmd_Sync` rises, the slave accelerates to follow the master at a 3:10 ratio, and `InGear` becomes TRUE when synchronized. While in gear, a rising edge on `Cmd_Phase` shifts the slave by 5 mm using the phasing motion parameters without breaking the gear relationship. Block interfaces and parameter names vary by platform.

#### Structured Text: Cam Engagement

```iecst
VAR
    Master        : AXIS_REF;
    Slave         : AXIS_REF;
    fbCamSelect   : MC_CamTableSelect;
    fbCamIn       : MC_CamIn;
    fbCamOut      : MC_CamOut;

    CamTable      : MC_CAM_REF;       // Reference to a downloaded cam table
    Cmd_Select    : BOOL;
    Cmd_CamIn     : BOOL;
    Cmd_CamOut    : BOOL;
    Stroke_Scale  : LREAL := 1.0;
END_VAR

// Select cam table (periodic, absolute mode)
fbCamSelect(
    Master     := Master,
    Slave      := Slave,
    CamTable   := CamTable,
    Execute    := Cmd_Select,
    Periodic   := TRUE,
    MasterAbsolute := TRUE,
    SlaveAbsolute  := TRUE
);

// Engage the cam
fbCamIn(
    Master          := Master,
    Slave           := Slave,
    Execute         := Cmd_CamIn AND fbCamSelect.Done,
    MasterOffset    := 0.0,
    SlaveOffset     := 0.0,
    MasterScaling   := 1.0,
    SlaveScaling    := Stroke_Scale,
    StartMode       := 0,              // Absolute (platform-specific enumeration)
    CamTableID      := fbCamSelect.CamTableID
);

// Disengage
fbCamOut(Slave := Slave, Execute := Cmd_CamOut);
```

**Output:** After the cam table is selected, a rising edge on `Cmd_CamIn` engages the slave to follow the cam table as the master moves. `InSync` indicates that synchronization is complete. Enumerations, block parameters, and table references differ across platforms.

#### Structured Text: Sync-Gated Process Enable

```iecst
VAR
    InSync         : BOOL;
    Knife_Enable   : BOOL;
    Master_Speed   : LREAL;
    Min_Speed      : LREAL := 50.0;      // mm/s
    Fault_Any      : BOOL;
END_VAR

// Allow the process (for example, cutting) only when synchronized and healthy
Knife_Enable := InSync AND NOT Fault_Any AND (Master_Speed >= Min_Speed);
```

**Output:** The process output is enabled only when the slave reports synchronization, no fault is active, and the master speed is above a minimum threshold.

### Vendor Implementations

| Platform family | Typical implementation |
| --- | --- |
| PLCopen-based controllers (CODESYS, Beckhoff TwinCAT, Omron Sysmac, and others) | `MC_GearIn`, `MC_GearInPos`, `MC_CamTableSelect`, `MC_CamIn`, `MC_Phasing`, `MC_CombineAxes` |
| Rockwell Automation Logix | Motion instructions such as MAG (Motion Axis Gear), MAPC (Motion Axis Position Cam), MATC (Motion Axis Time Cam), MAOC (Output Cam), and cam profile tags |
| Siemens S7-1500 | Technology objects with `MC_GearIn`, `MC_GearInPos`, `MC_CamIn`, and cam objects; Motion Control functions for synchronous operation |
| Drive-embedded functions | Electronic gear or electronic cam in the servo drive, parameterized over the network |

Feature sets differ in table size, interpolation, ratio precision, and engagement modes. Verify capabilities in the vendor's motion documentation.

### Output Cams (Programmable Limit Switch Function)

An output cam (or position switch) turns a digital output on or off at specific master positions, independent of a slave motion axis.

| Feature | Description |
| --- | --- |
| Position-based switching | Output state depends on master position windows |
| Time compensation | Advances the switching point to offset actuator or valve delay |
| Hardware execution | Executed in drive or module hardware for microsecond-class timing (hardware dependent) |
| Applications | Glue guns, print heads, rejectors, ultrasonic sealers |

Time compensation shifts the switching position by the actuator delay $t_a$ at master speed $v_m$:

$$x_{advance} = v_m \cdot t_a$$

**Example:** A glue gun with 8 ms response at 1.5 m/s line speed must be triggered $1500 \times 0.008 = 12$ mm early.

### Safety Considerations

- Synchronized axes can move suddenly when a master starts. Apply safe motion functions (STO, SS1, SLS, SBC) implemented in certified safety hardware, not through standard motion instructions.
- Verify behavior if the master stops or faults: the slave must not continue at a speed that creates a hazard, or it must stop under a defined safe stop.
- Guarding and access-control procedures must account for automatic start of slaves triggered by master movement.
- Vertical or gravity-loaded slaves need holding brakes and load-drop risk assessment.
- Cutting and high-speed mechanisms require validated safety interlocks and safe stopping distances, established through a risk assessment.
- Set hardware and software travel limits on slave axes independent of the cam or gear logic.

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Slave jerks at engagement | Velocity or position mismatch at start, insufficient catch-up distance | Increase synchronization distance, engage during dwell, reduce master speed for engagement |
| Position drift between master and slave | Velocity gearing rather than position gearing, ratio truncation, scaling error | Use position gearing, integer ratio, verify scaling |
| Noise or jitter in slave motion | Master encoder quantization, noisy signal, cam slope amplifying noise | Filter master, improve shielding, increase encoder resolution |
| Slave lags master at higher speeds | Insufficient feed-forward, torque limit, network delay | Enable feed-forward, check torque capability, compensate delay |
| Following error fault during cam | Cam accelerations exceed torque capability at line speed | Reduce master speed, use gentler motion law, resize motor or gearbox |
| Vibration after a cam rise | Discontinuity in acceleration, mechanical resonance | Use cycloidal or higher-order polynomial, add notch filter |
| Cam does not repeat correctly | Periodic flag not set, table boundary mismatch, master modulo setup error | Verify periodicity and matching boundary conditions |
| Slave engages at wrong position | Offset error, wrong absolute or relative mode | Verify offsets, mode, and slave start position |
| Registration corrections oscillate | Correction gain too high, false trigger detection, filter delay | Limit correction per cycle, add validity checks, reduce gain |
| Slave overshoots at cam-out | Abrupt decoupling at high velocity | Use controlled decoupling with deceleration limits |
| Multi-axis timing inconsistency | Unsynchronized tasks or clocks, network jitter | Use distributed clocks or isochronous mode, match task and network cycle |
| Sync lost after power cycle | Incremental feedback not rehomed, absolute encoder invalid | Re-home, verify absolute data validity, re-establish engagement sequence |
| Output cam fires late or early | Actuator delay not compensated, wrong speed assumption | Set time compensation, verify direction and master scaling |

### Best Practices

1. **Choose position gearing** whenever the slave-to-master position relationship matters, and use integer ratios to prevent drift.
2. **Use a virtual master** when the line speed can be commanded, so all slaves follow a clean, smooth reference.
3. **Condition the master signal** and compensate filter delay when following a measured line encoder.
4. **Select a motion law for the application:** cycloidal or polynomial for smooth motion, modified trapezoid or parabolic when peak torque dominates.
5. **Enforce continuity** of position, velocity, and acceleration at every cam junction, including the cycle wrap-around.
6. **Check dynamics at maximum master speed,** remembering slave acceleration scales with the square of master speed.
7. **Engage synchronization in a controlled manner:** use ramps, dwell points, or position-based engagement to avoid velocity or position steps.
8. **Use feed-forward** on the slave axis to minimize following error during cam motion.
9. **Design recovery procedures** for faults so the machine can re-synchronize safely.
10. **Validate tables and parameters** with plots and low-speed trials before running at full speed.
11. **Version-control cam tables** and record ratios, scaling, and offsets along with drive and PLC firmware.
12. **Keep safety independent:** rely on certified safety functions and validated safe stop behavior rather than standard motion instructions.

### Conclusion

Electronic gearing and cam profiles replace mechanical linkages with software-defined relationships between a master and one or more slave axes. Gearing establishes a constant (adjustable) ratio in position or velocity, supported by phasing for registration and controlled engagement for smooth synchronization. Electronic cams generalize the relationship into an arbitrary function of master position, built from motion laws such as cycloidal, polynomial, and modified trapezoid segments with continuous position, velocity, and acceleration at junctions. Successful implementation depends on accurate scaling, a clean master signal, matched timing between axes, careful cam design against motor torque, speed, and thermal limits (recalling that slave acceleration scales with master speed squared), well-planned engagement and recovery, and independent safety functions. Because instruction names, block parameters, table formats, and behaviors differ between manufacturers and firmware versions, the controller and drive documentation are the authoritative sources for exact usage.

**Related Topics**

- Motion control instructions and motion profiles
- Closed-loop positioning and feedback
- Servo motor and drive fundamentals
- PLCopen Motion Control function blocks and axis state machines
- Flying shear, rotary knife, and cut-to-length applications
- Registration control and touch probe capture
- Cam design, motion laws, and polynomial synthesis
- Virtual axes and master generation
- Multi-axis interpolation and coordinated motion
- Real-time motion networks (EtherCAT, PROFINET IRT, SERCOS III, CIP Motion)
- Winder and tension control
- Output cams and position-based switching