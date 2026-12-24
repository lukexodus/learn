## Electronic Gearing and Camming


### Overview

**Synchronized motion** is a control technique in which one axis, the **slave** (follower), continuously derives its position and velocity from another axis, the **master** (leader). It replaces mechanical couplings such as line shafts, gearboxes, and cam-and-follower mechanisms with software-defined relationships that can be changed while the machine runs.

Two coupling methods cover most applications:

- **Electronic gearing** is a linear relationship. The slave position is a constant multiple of the master position.
- **Electronic camming** is a non-linear relationship. The slave position is an arbitrary function of the master position, normally stored as a table or set of curve segments.

Both are standardized in the **PLCopen Motion Control** specification, an IEC 61131-3-based set of function blocks (prefix `MC_`) that operate on axis references (`AXIS_REF`). A PLC cyclically calls these blocks, and a motion kernel in the controller or drive computes the slave setpoints every motion cycle.

**Key Points**

- Gearing: $\theta_s=\frac{N}{D}\theta_m+\theta_{off}$. Camming: $y=f(x)$.
- The master can be a real encoder axis, the commanded (set) position of another axis, or a purely virtual axis.
- Gear ratios should be expressed as integer fractions to prevent cumulative drift.
- Engagement strategy (ramp-in, position-synchronous gearing, cam start modes) matters as much as the steady-state relationship.
- Motion-law selection in a cam sets the peak velocity and acceleration the slave drive and mechanics must deliver.
- Parameter names, units, and behavior vary by vendor, firmware, and library version. Verify against the documentation of the specific platform.

### Fundamentals of Synchronized Motion

#### Master and Slave Roles

| Term | Meaning |
| --- | --- |
| Master (leading axis) | Axis whose position defines the reference for the slave. It can be driven independently or simply observed. |
| Slave (following axis) | Axis whose motion is generated from the master position. |
| Coupling | The mathematical relationship (ratio or cam) linking slave to master. |
| Engagement | The transition from independent motion to synchronized motion. |
| Disengagement | The transition out of synchronized motion (`MC_GearOut`, `MC_CamOut`, or a stop command). |

#### Master Value Sources

| Source | Description | Typical use |
| --- | --- | --- |
| Actual position | Measured feedback (encoder) of the master | Master driven by an external process (conveyor, web). It reflects real speed but carries quantization noise and delay. |
| Set (commanded) position | Setpoint produced by the master's own motion profile | Master is a servo under the same controller. It is noise-free and has no feedback lag. |
| Virtual axis | An axis with no physical hardware, driven only by a profile | Machine-level "line master" or "phase". It allows pause, slow-motion, and smooth speed ramps for the whole machine. |

Many platforms expose this choice through a `MasterValueSource` input or an axis-configuration option.

#### Master Signal Quality

The slave reproduces whatever the master signal contains. A quantized or jittery master encoder becomes slave velocity ripple, and the problem is amplified when the slave follows a cam, because cam acceleration scales with the square of master speed.

Common mitigations are filtering the master actual position, using the set position or a virtual master, extrapolating the master to the slave's compute time, and using distributed-clock-synchronized fieldbuses so that master and slave samples share a timebase.

### Electronic Gearing

#### Mathematical Model

An electronic gear couples slave and master with an integer-fraction ratio of numerator $N$ and denominator $D$:

$$\theta_s(t)=\frac{N}{D}\,\theta_m(t)+\theta_{off}$$



$$\omega_s(t)=\frac{N}{D}\,\omega_m(t)$$

Here $\theta$ is position in axis engineering units (mm, degrees), $\omega$ is velocity, and $\theta_{off}$ is the position offset established at engagement. A negative ratio reverses slave direction.

The ratio is defined between **user units of each axis**. If the master is scaled in millimeters of conveyor travel and the slave in degrees of roller rotation, then:

$$\frac{N}{D}=\frac{\text{slave units per revolution}}{\text{product travel per slave revolution}}$$

#### Why Integer Fractions Matter

A decimal or floating-point ratio that cannot represent the true value exactly produces a constant relative error $\epsilon$. Over distance $L$ of master travel, the accumulated slave error is $\epsilon \cdot L \cdot \frac{N}{D}$.

**Example:** A roller with a 50 mm diameter has circumference $50\pi\approx157.0796$ mm. The ideal ratio is $360/157.0796=2.291831$ deg/mm. Entering the rounded value 2.2918 gives a relative error of about $1.36\times10^{-5}$. Over 100 m of product (100,000 mm), the registration drift is about 1.4 mm.

Remedies:

- Put the exact mechanical factor in the axis scaling (for example, counts per circumference) so the gear ratio is a clean number such as 1:1.
- Use a high-resolution rational approximation.
- Add periodic correction with position-synchronous gearing, registration marks, or phasing blocks.

#### Gearing Without Position Control: Catch-Up Lag

When `MC_GearIn` engages with the master already moving, the slave accelerates from its present velocity to $\frac{N}{D}\omega_m$ using the commanded acceleration, deceleration, and jerk. Velocities then match, but the position relationship at engagement is not controlled.

For a slave starting at rest with constant acceleration $a$ and target velocity $v_s=\frac{N}{D}v_m$, the catch-up time is $t=v_s/a$. The slave covers $v_s^2/(2a)$, while the ideal geared position would have advanced $v_s^2/a$. A permanent lag remains:

$$\Delta\theta_{lag}=\frac{v_s^2}{2a}$$

**Example:** Master at 1000 mm/s, ratio 9:4 (2.25 deg/mm), so $v_s=2250$ deg/s. With $a=22500$ deg/s², $t=0.1$ s and the lag is $2250^2/(2\cdot22500)=112.5^\circ$. If a specific position relationship is required (labels, cuts, pick points), use position-synchronous gearing or a cam with a defined start mode.

#### Gearing Signal Flow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 250" width="740" height="250" role="img" aria-labelledby="t1">
<title id="t1">Electronic Gearing Signal Flow (svg_diagram)</title>
<rect width="740" height="250" fill="#ffffff" />
<text x="370" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b2631">Electronic Gearing Signal Flow (svg_diagram)</text>
<rect x="10" y="60" width="120" height="70" rx="6" fill="#eaf2f8" stroke="#34495e" stroke-width="1.5" />
<text x="70" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">Master axis</text>
<text x="70" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">real or virtual</text>
<rect x="160" y="60" width="120" height="70" rx="6" fill="#eaf2f8" stroke="#34495e" stroke-width="1.5" />
<text x="220" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">Ratio N / D</text>
<text x="220" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">+ position offset</text>
<rect x="310" y="60" width="120" height="70" rx="6" fill="#eaf2f8" stroke="#34495e" stroke-width="1.5" />
<text x="370" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">Sync ramp</text>
<text x="370" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">accel / decel / jerk</text>
<rect x="460" y="60" width="120" height="70" rx="6" fill="#eaf2f8" stroke="#34495e" stroke-width="1.5" />
<text x="520" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">Slave setpoint</text>
<text x="520" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">+ feed-forward</text>
<rect x="610" y="60" width="120" height="70" rx="6" fill="#eaf2f8" stroke="#34495e" stroke-width="1.5" />
<text x="670" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">Servo drive</text>
<text x="670" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">+ motor</text>
<line x1="130" y1="95" x2="158" y2="95" stroke="#34495e" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="280" y1="95" x2="308" y2="95" stroke="#34495e" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="430" y1="95" x2="458" y2="95" stroke="#34495e" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="580" y1="95" x2="608" y2="95" stroke="#34495e" stroke-width="1.5" marker-end="url(#arr)" />
<path d="M670,130 L670,185 L520,185 L520,132" fill="none" stroke="#34495e" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#arr)" />
<text x="595" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">slave feedback (position, velocity)</text>
<text x="370" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b2631">slave_pos = (N / D) x master_pos + offset</text>
</svg>

#### Gearing Function Blocks (PLCopen)

| Function block | Purpose | Key inputs | Key outputs |
| --- | --- | --- | --- |
| `MC_GearIn` | Couples slave velocity to master with a ratio. Position offset at engagement is uncontrolled. | `Master`, `Slave`, `Execute`, `RatioNumerator`, `RatioDenominator`, `Acceleration`, `Deceleration`, `Jerk`, `BufferMode` | `InGear`, `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID` |
| `MC_GearInPos` | Position-synchronous gearing. The slave reaches the gear relationship at a defined master/slave position pair. | Ratio inputs plus `MasterSyncPosition`, `SlaveSyncPosition`, `SyncMode`, `MasterStartDistance` | `StartSync`, `InSync`, `Busy`, `Error` |
| `MC_GearOut` | Decouples the slave from the master. | `Slave`, `Execute` | `Done`, `Busy`, `Error` |
| `MC_PhasingRelative` / `MC_PhasingAbsolute` | Shifts the slave phase relative to the master while synchronized. | `PhaseShift` (or `Phase`), `Velocity`, `Acceleration`, `Jerk` | `Done`, `Busy`, `Error` |

Some platforms add dynamic gearing blocks that let the ratio change with a defined ramp while engaged. Input data types for the ratio (integer or floating-point) differ between library versions.

#### Gearing Example (Structured Text)

**Example:** A label applicator roller (slave, scaled in degrees, circumference 160 mm) must match the surface speed of a conveyor (master, scaled in mm). The ratio is $360/160=2.25=9/4$.

```iecst
TYPE E_Step : (S_IDLE, S_COUPLE, S_RUNNING, S_DECOUPLE, S_FAULT); END_TYPE

PROGRAM Prg_RollerGear
VAR
    axMaster    : AXIS_REF;      // conveyor axis, units: mm
    axSlave     : AXIS_REF;      // roller axis, units: degrees

    fbPowerM    : MC_Power;
    fbPowerS    : MC_Power;
    fbGearIn    : MC_GearIn;
    fbGearOut   : MC_GearOut;

    eStep       : E_Step := E_Step.S_IDLE;
    xEnable     : BOOL;          // axis enable from HMI/sequence
    xStart      : BOOL;          // request synchronized operation
    xStop       : BOOL;          // request decoupling
    xGearExec   : BOOL;
    xOutExec    : BOOL;
    uiErrorId   : UDINT;
END_VAR

// Axes are powered cyclically
fbPowerM(Axis := axMaster, Enable := xEnable, Enable_Positive := TRUE, Enable_Negative := TRUE);
fbPowerS(Axis := axSlave,  Enable := xEnable, Enable_Positive := TRUE, Enable_Negative := TRUE);

// Gear blocks are called every cycle; Execute is edge-triggered
fbGearIn(Master := axMaster, Slave := axSlave, Execute := xGearExec,
         RatioNumerator := 9, RatioDenominator := 4,
         Acceleration := 22500.0, Deceleration := 22500.0, Jerk := 450000.0);
fbGearOut(Slave := axSlave, Execute := xOutExec);

CASE eStep OF
    S_IDLE:
        xGearExec := FALSE;
        xOutExec  := FALSE;
        IF xStart AND fbPowerM.Status AND fbPowerS.Status THEN
            xGearExec := TRUE;               // rising edge starts the gear
            eStep := S_COUPLE;
        END_IF

    S_COUPLE:
        IF fbGearIn.InGear THEN
            eStep := S_RUNNING;
        ELSIF fbGearIn.Error THEN
            uiErrorId := fbGearIn.ErrorID;
            eStep := S_FAULT;
        END_IF

    S_RUNNING:
        IF fbGearIn.Error OR fbPowerM.Error OR fbPowerS.Error THEN
            uiErrorId := fbGearIn.ErrorID;
            eStep := S_FAULT;
        ELSIF xStop THEN
            xGearExec := FALSE;              // release the command
            xOutExec  := TRUE;
            eStep := S_DECOUPLE;
        END_IF

    S_DECOUPLE:
        IF fbGearOut.Done THEN
            xOutExec := FALSE;
            xStart   := FALSE;
            xStop    := FALSE;
            eStep := S_IDLE;
        ELSIF fbGearOut.Error THEN
            uiErrorId := fbGearOut.ErrorID;
            eStep := S_FAULT;
        END_IF

    S_FAULT:
        xGearExec := FALSE;
        xOutExec  := FALSE;
        // Fault handling and reset logic (for example MC_Reset) belongs here
END_CASE
```

**Output**

- The roller stays at rest until `xStart` is set while both axes are powered.
- After engagement the roller surface speed tracks the conveyor speed through the ratio 9:4, and `InGear` goes TRUE once the slave velocity matches.
- Decoupling occurs on `xStop`. Whether the slave then continues at its last velocity or stops depends on the platform, so verify the documented behavior.

### Electronic Camming

#### Concept

An **electronic cam** defines slave position as a function of master position, $y=f(x)$, replacing a mechanical cam and follower. Unlike a mechanical cam, the profile can be edited, scaled, offset, or switched during operation.

#### Cam Table Structure

| Property | Options | Effect |
| --- | --- | --- |
| Representation | Point table (master/slave pairs) or segment definitions (`MC_CamStructure`-style, polynomial or analytic segments) | Points rely on interpolation. Segments carry exact motion laws. |
| Interpolation | Linear, cubic spline, polynomial | Linear interpolation creates velocity steps at each point, so dense point spacing or spline interpolation is needed for smooth motion. |
| Periodicity | Periodic (repeats every master period) or non-periodic (one-shot) | A periodic cam requires slave end value consistent with the start value, or a defined shift per cycle. |
| Slave value basis | Absolute or relative | Relative: the slave position at cycle start is the offset for the whole cam. |
| Master range | Usually 0 to the master period (360 deg, one product length) | Master values must be strictly increasing. |

#### Kinematic Relationships

With master position $x$ and slave position $y=f(x)$, the chain rule gives slave velocity and acceleration:

$$\dot{y}=\frac{dy}{dx}\,\dot{x}$$



$$\ddot{y}=\frac{d^2y}{dx^2}\,\dot{x}^2+\frac{dy}{dx}\,\ddot{x}$$

At constant master speed, slave acceleration scales with the **square** of master speed. Doubling machine speed quadruples the slave acceleration demand.

With master scaling $k_x$, slave scaling $k_y$, and offsets, the effective relation is:

$$y=k_y\,f\!\left(\frac{x-x_{off}}{k_x}\right)+y_{off}$$

#### Motion Laws for Rise Segments

For a rise of height $h$ over master angle $\beta$ with normalized coordinate $\xi=\theta/\beta$ (0 to 1):

| Motion law | $s(\xi)$ | Remarks |
| --- | --- | --- |
| Constant velocity | $h\xi$ | Velocity steps at both ends, so it is unsuitable alone at high speed. |
| Simple harmonic | $\frac{h}{2}(1-\cos\pi\xi)$ | Acceleration steps at the ends when adjacent to dwells. |
| Cycloidal | $h\left(\xi-\frac{\sin 2\pi\xi}{2\pi}\right)$ | Zero velocity and acceleration at the ends. Good smoothness, higher peak acceleration. |
| 3-4-5 polynomial | $h(10\xi^3-15\xi^4+6\xi^5)$ | Zero velocity and acceleration at the ends. |
| Modified trapezoid | Piecewise sine and constant-acceleration segments | Low peak acceleration with continuous acceleration. |
| Modified sine | Piecewise sine segments | Low peak velocity and moderate acceleration. |

Peak coefficients for a rise between two dwells, normalized so that

$$v_{max}=C_v\,\frac{h}{\beta}\,\omega_m \qquad a_{max}=C_a\,\frac{h}{\beta^2}\,\omega_m^2$$

(typical textbook values):

| Motion law | $C_v$ | $C_a$ |
| --- | --- | --- |
| Simple harmonic | 1.571 | 4.935 |
| Cycloidal | 2.000 | 6.283 |
| 3-4-5 polynomial | 1.875 | 5.777 |
| Modified trapezoid | 2.000 | 4.888 |
| Modified sine | 1.760 | 5.528 |

The derivatives of the cycloidal law are:

$$s'(\xi)=\frac{h}{\beta}\left(1-\cos 2\pi\xi\right) \qquad s''(\xi)=\frac{2\pi h}{\beta^2}\sin 2\pi\xi$$

#### Worked Example: Rise-Dwell-Return-Dwell Cam

**Example:** A crimping jaw (slave, mm) follows a master rotating at 100 rpm ($\omega_m=600$ deg/s). The cam is defined over a 360-degree master period:

| Master range | Slave motion |
| --- | --- |
| 0° to 120° | Rise 0 to 100 mm (cycloidal) |
| 120° to 180° | Dwell at 100 mm |
| 180° to 300° | Return 100 to 0 mm (cycloidal) |
| 300° to 360° | Dwell at 0 mm |

Every second table point of the rise and return (20-degree steps, $h=100$ mm):

| Master (deg) | 0 | 20 | 40 | 60 | 80 | 100 | 120 | 180 | 200 | 220 | 240 | 260 | 280 | 300 | 360 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Slave (mm) | 0 | 2.88 | 19.55 | 50.00 | 80.45 | 97.12 | 100 | 100 | 97.12 | 80.45 | 50.00 | 19.55 | 2.88 | 0 | 0 |

Drive requirements for the rise ($h=100$ mm, $\beta=120^\circ$, $\omega_m=600$ deg/s):

$$v_{max}=2.000\cdot\frac{100}{120}\cdot600=1000\ \text{mm/s}$$



$$a_{max}=6.283\cdot\frac{100}{120^2}\cdot600^2\approx15{,}708\ \text{mm/s}^2$$

Replacing the cycloidal law with the modified trapezoid ($C_a=4.888$) lowers peak acceleration to about 12,220 mm/s², roughly 22 percent less, at the same peak velocity. At 120 rpm the acceleration demand rises by a factor of $1.2^2=1.44$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 340" width="620" height="340" role="img" aria-labelledby="t2">
<title id="t2">Cam Profile: Rise-Dwell-Return-Dwell (svg_diagram)</title>
<rect width="620" height="340" fill="#ffffff" />
<text x="310" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b2631">Cam Profile: Rise-Dwell-Return-Dwell (svg_diagram)</text>
<g stroke="#d5dbdb" stroke-width="1">
<line x1="60" y1="40" x2="540" y2="40" />
<line x1="60" y1="95" x2="540" y2="95" />
<line x1="60" y1="150" x2="540" y2="150" />
<line x1="60" y1="205" x2="540" y2="205" />
<line x1="180" y1="40" x2="180" y2="260" />
<line x1="300" y1="40" x2="300" y2="260" />
<line x1="420" y1="40" x2="420" y2="260" />
<line x1="540" y1="40" x2="540" y2="260" />
</g>
<line x1="60" y1="260" x2="540" y2="260" stroke="#1b2631" stroke-width="2" />
<line x1="60" y1="40" x2="60" y2="260" stroke="#1b2631" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="11" fill="#1b2631" text-anchor="middle">
<text x="60" y="278">0</text>
<text x="180" y="278">90</text>
<text x="300" y="278">180</text>
<text x="420" y="278">270</text>
<text x="540" y="278">360</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#1b2631" text-anchor="end">
<text x="52" y="264">0</text>
<text x="52" y="209">25</text>
<text x="52" y="154">50</text>
<text x="52" y="99">75</text>
<text x="52" y="44">100</text>
</g>
<text x="300" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b2631">Master position (deg)</text>
<text x="18" y="150" text-anchor="middle" transform="rotate(-90 18 150)" font-family="Arial, sans-serif" font-size="12" fill="#1b2631">Slave position (mm)</text>
<polyline fill="none" stroke="#c0392b" stroke-width="2.5" points="60,260 86.67,253.66 113.33,216.99 140,150 166.67,83.01 193.33,46.34 220,40 300,40 326.67,46.34 353.33,83.01 380,150 406.67,216.99 433.33,253.66 460,260 540,260" />
<g fill="#c0392b">
<circle cx="60" cy="260" r="3" />
<circle cx="86.67" cy="253.66" r="3" />
<circle cx="113.33" cy="216.99" r="3" />
<circle cx="140" cy="150" r="3" />
<circle cx="166.67" cy="83.01" r="3" />
<circle cx="193.33" cy="46.34" r="3" />
<circle cx="220" cy="40" r="3" />
<circle cx="300" cy="40" r="3" />
<circle cx="326.67" cy="46.34" r="3" />
<circle cx="353.33" cy="83.01" r="3" />
<circle cx="380" cy="150" r="3" />
<circle cx="406.67" cy="216.99" r="3" />
<circle cx="433.33" cy="253.66" r="3" />
<circle cx="460" cy="260" r="3" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#1b2631" text-anchor="middle">
<text x="100" y="75">Rise</text>
<text x="260" y="62">Dwell</text>
<text x="490" y="95">Return</text>
<text x="500" y="248">Dwell</text>
</g>
<text x="310" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2631">Cycloidal rise and return, h = 100 mm, 120 deg each, 60 deg dwells</text>
</svg>

#### Cam Function Blocks (PLCopen)

| Function block | Purpose | Key inputs | Key outputs |
| --- | --- | --- | --- |
| `MC_CamTableSelect` | Selects (and links) a cam table for a master/slave pair. | `Master`, `Slave`, `CamTable`, `Execute`, `Periodic`, `MasterAbsolute`, `SlaveAbsolute` | `Done`, `Busy`, `Error`, `CamTableID` |
| `MC_CamIn` | Engages the slave on the selected cam. | `Master`, `Slave`, `Execute`, `MasterOffset`, `SlaveOffset`, `MasterScaling`, `SlaveScaling`, `StartMode`, `CamTableID` | `InSync`, `EndOfProfile`, `Busy`, `Active`, `CommandAborted`, `Error`, `ErrorID` |
| `MC_CamOut` | Disengages the slave from the cam. | `Slave`, `Execute` | `Done`, `Busy`, `Error` |
| `MC_PhasingRelative` / `MC_PhasingAbsolute` | Shifts the master phase seen by the slave while on the cam. | `PhaseShift`, `Velocity`, `Acceleration`, `Jerk` | `Done`, `Busy`, `Error` |

**Start modes** (names vary by vendor):

| Start mode | Behavior |
| --- | --- |
| Absolute | Slave setpoint jumps to the cam value at the current master position. This is only safe when the slave is already near the profile. |
| Relative | The cam value at engagement is treated as the slave's current position, so the whole profile is shifted. |
| Ramp-in | The slave catches up to the profile using a synchronization ramp, then transitions into the cam smoothly. |

Cam engagement with an abrupt start mode is a common source of drive faults. Prefer ramp-in or position-synchronous start unless the slave is already on the profile.

#### Cam Table Generation and Engagement (Structured Text)

**Example:** Generate the rise-dwell-return-dwell table from the cycloidal formula, then select and engage it. The data type `ST_CamPoint` and the table-loading step are vendor-specific placeholders.

```iecst
FUNCTION F_Cycloid : LREAL
VAR_INPUT
    xi : LREAL;    // normalized coordinate 0..1
END_VAR
VAR CONSTANT
    cPi : LREAL := 3.14159265358979;
END_VAR
    F_Cycloid := xi - SIN(2.0 * cPi * xi) / (2.0 * cPi);
END_FUNCTION

PROGRAM Prg_CrimpCam
VAR CONSTANT
    cH : LREAL := 100.0;        // stroke in mm
END_VAR
VAR
    CamPts       : ARRAY[0..26] OF ST_CamPoint;   // vendor-specific point type
    i            : INT;
    xi           : LREAL;
    xBuilt       : BOOL;
    fbCamSelect  : MC_CamTableSelect;
    fbCamIn      : MC_CamIn;
    fbCamOut     : MC_CamOut;
    xSelectExec, xCamExec, xCamOutExec : BOOL;
END_VAR

// Build points once
IF NOT xBuilt THEN
    FOR i := 0 TO 12 DO                     // rise 0..120 deg (indices 0..12)
        xi := INT_TO_LREAL(i) / 12.0;
        CamPts[i].Master := 120.0 * xi;
        CamPts[i].Slave  := cH * F_Cycloid(xi);
    END_FOR
    CamPts[13].Master := 180.0;             // end of dwell / start of return
    CamPts[13].Slave  := cH;
    FOR i := 1 TO 12 DO                     // return 180..300 deg (indices 14..25)
        xi := INT_TO_LREAL(i) / 12.0;
        CamPts[13 + i].Master := 180.0 + 120.0 * xi;
        CamPts[13 + i].Slave  := cH * (1.0 - F_Cycloid(xi));
    END_FOR
    CamPts[26].Master := 360.0;             // end of final dwell
    CamPts[26].Slave  := 0.0;
    // Vendor-specific: copy CamPts into the cam table object here
    xBuilt := TRUE;
END_IF

fbCamSelect(Master := axMaster, Slave := axSlave, CamTable := CamTbl_Crimp,
            Execute := xSelectExec, Periodic := TRUE,
            MasterAbsolute := TRUE, SlaveAbsolute := TRUE);

fbCamIn(Master := axMaster, Slave := axSlave, Execute := xCamExec,
        MasterOffset := 0.0, SlaveOffset := 0.0,
        MasterScaling := 1.0, SlaveScaling := 1.0,
        StartMode := MC_StartMode_RampIn,   // naming varies by library
        CamTableID := fbCamSelect.CamTableID);

fbCamOut(Slave := axSlave, Execute := xCamOutExec);
```

**Output**

- The table contains 27 points with strictly increasing master values (0 to 360 degrees) and a slave range of 0 to 100 mm.
- After `fbCamSelect.Done`, setting `xCamExec` engages the cam. `InSync` indicates the slave has joined the profile, and `EndOfProfile` pulses each master period for a periodic cam.
- Master scaling, slave scaling, and offsets can be changed on the next engagement to adapt stroke or timing without regenerating the table.

#### Changing Cams During Operation

- **Cam switching:** Issuing a new `MC_CamIn` on an engaged slave with a different `CamTableID` transitions to the new profile. Buffer modes or the switch-over point (for example, at the end of the master period) control when the change takes effect.
- **Scaling and offsets:** Changing `SlaveScaling` changes stroke, and changing `MasterOffset` or using phasing blocks changes timing, all without reloading the table.
- **Runtime editing:** Some platforms allow cam table updates while the system runs. Updating an active table at an arbitrary master position can cause a discontinuity, so update only inactive tables or at a defined dwell point.

### Synchronization and Engagement Strategies

#### Flying Shear / Cut-to-Length Pattern

A common machine pattern, in which a tool must move with moving material during an operation (cut, seal, print), combines three phases:

1. **Synchronize:** The slave accelerates from its home position to material speed over a defined master distance.
2. **Work window:** The slave moves at material speed (zero relative velocity) while the operation occurs.
3. **Return:** The slave decelerates and returns to home before the next cycle.

**Example:** Material at $v=1000$ mm/s, slave acceleration $a=10{,}000$ mm/s². Catch-up takes $t=v/a=0.1$ s. The tool travels $v^2/(2a)=50$ mm, while the material moves $v^2/a=100$ mm. At least 100 mm of material travel must be reserved before the cut window for the tool to reach speed and position. If the material length per cycle is shorter than the sum of synchronization, work, and return distances at that speed, the profile is infeasible and either speed must drop or acceleration must rise.

Implementation options:

- **Cam:** Master period equals product length. The cam includes ramp-up, synchronous window (slave velocity equals master velocity), and return.
- **Position-synchronous gearing:** The slave catches up to a ratio at a specific master/slave position pair (`MC_GearInPos`), then is decoupled and returned by a point-to-point move.

#### Registration and Phase Correction

Real materials slip and stretch. When a registration sensor captures master position at a mark, the difference between measured and expected mark position is applied through a phasing block (`MC_PhasingRelative`) or a cam master offset. The correction should be applied with limited rate (velocity, acceleration, jerk) so the slave does not jerk, and with filtering so a single bad reading does not shift the process.

### Master Signal Handling, Timing, and Accuracy

#### Latency and Position Error

Any delay $t_d$ between measuring the master position and applying the slave setpoint produces a phase error proportional to master speed:

$$e=v_m\,t_d$$

**Example:** At 1 m/s with 2 ms of total delay, the position error is 2 mm. Reducing it requires shorter cycle times, deterministic fieldbus (distributed clocks, isochronous cycles), master position extrapolation, or using a set-position master that is known one cycle ahead.

#### Contributing Factors

| Factor | Effect | Mitigation |
| --- | --- | --- |
| Motion cycle time | Coarse sampling of master and cam | Short isochronous cycle (typically 1 ms or below on high-performance systems) |
| Fieldbus jitter | Variable timestamp between master and slave samples | Distributed clocks / time-synchronized buses |
| Encoder quantization | Velocity ripple on slave | Filtering, higher-resolution feedback, virtual master |
| Following error | Slave lags its setpoint | Velocity and acceleration feed-forward, tuned servo loop |
| Mechanical compliance, backlash | Phase error under load, position error at reversal | Stiffer coupling, dual-feedback control, avoid reversal within cam |
| Cam interpolation | Velocity or acceleration steps from coarse points | Dense tables or spline/polynomial segments |

#### Modulo (Rotary) Axes

A **modulo axis** has position that wraps at a fixed period (for example 0 to 360 degrees). For periodic cams and continuous rotary gearing, the master should be a modulo axis so that the position value does not grow without bound and lose floating-point resolution. Correct modulo configuration ensures the cam and the gear offset handle wrap-around correctly, so test engagement across the wrap point.

### Practical Design Procedure

1. **Define the coupling:** Identify master, slave, and required relationship (constant ratio, or a position profile over a master period).
2. **Establish units and scaling:** Scale both axes in meaningful engineering units. Derive the ratio as an integer fraction or place the exact factor in the axis scaling.
3. **Choose the motion law:** For cams, select laws that keep acceleration continuous at dwell boundaries (for example cycloidal or modified trapezoid) unless the process dictates otherwise.
4. **Check dynamics at maximum master speed:** Compute $v_{max}$ and $a_{max}$, then verify the motor, drive, and mechanics can deliver them with margin, including load inertia and friction. Peak torque scales with peak acceleration, and thermal (RMS) torque must be checked over the full cycle.
5. **Choose the master source:** Real actual position, set position, or virtual. Plan filtering and latency compensation.
6. **Plan engagement and disengagement:** Decide start mode, synchronization distance, and what happens on stop, fault, or master loss.
7. **Add phasing and registration** if the product requires position correction.
8. **Commission incrementally:** Test the profile at low master speed, then increase, watching following error and drive load.

### Commissioning and Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| Slave jerks or faults at engagement | Absolute start with slave far from profile; ramp limits too aggressive | Use ramp-in or position-synchronous engagement; reduce acceleration or jerk; lengthen synchronization distance |
| Position drift over many cycles | Rounded ratio, master resolution, slip | Use integer fractions or exact axis scaling; add registration and phasing |
| Vibration or noise at high master speed | Master quantization noise, abrupt cam acceleration, low servo bandwidth | Filter master or use virtual master; choose smoother motion law; retune servo and enable feed-forward |
| Following-error fault inside cam | Peak acceleration exceeds drive or motor capability | Lower master speed, change motion law, lengthen the move in master angle, check scaling factors |
| Cam will not select or engage | Master values not strictly increasing, table not loaded, range mismatch, periodic flag inconsistent with end values | Validate table data and units; check `Periodic` and absolute/relative flags |
| Constant phase offset after speed changes | Latency, missing velocity feed-forward, unsynchronized clocks | Enable feed-forward; use set-position master; verify distributed clock configuration |
| Slave lost sync after master stop and restart | Master source and stop behavior inconsistent; decoupling or restart logic missing | Define explicit behavior for master stop, E-stop, and restart in the sequence |

### Vendor Implementations

The following instruction names are commonly associated with each platform. Availability and names depend on firmware and library version.

| Platform | Gearing | Camming |
| --- | --- | --- |
| PLCopen (generic) | `MC_GearIn`, `MC_GearInPos`, `MC_GearOut` | `MC_CamTableSelect`, `MC_CamIn`, `MC_CamOut` |
| Rockwell Logix | `MAG` (Motion Axis Gear) | `MAPC` (position cam), `MATC` (time cam), `MCCP` (calculate cam profile), `MCSV` (calculate slave values) |
| Siemens S7-1500 | `MC_GearIn`, `MC_GearInPos` | `MC_CamIn`, `MC_CamOut`, cam technology object, `MC_InterpolateCam` |
| Beckhoff TwinCAT | `MC_GearIn`, `MC_GearInDyn`, `MC_GearInPos`, `MC_GearOut` | `MC_CamTableSelect`, `MC_CamIn`, `MC_CamScaling`, `MC_CamOut` |
| Omron Sysmac | `MC_GearIn`, `MC_GearInPos`, `MC_GearOut` | `MC_CamIn`, `MC_CamOut` |

### Safety and Reliability Considerations

- **Master failure:** Define the slave response to loss of the master signal (encoder fault, communication loss). The slave must not keep following a frozen or erratic master. Monitor master validity, and stop the slave under a controlled deceleration or safe state.
- **Controlled stop vs. decoupling:** On a fault or stop, decide explicitly whether the slave decouples and stops, or ramps down while following. Behavior after `MC_GearOut` or `MC_CamOut` (continue at last velocity or stop) is vendor-dependent, so verify and design the sequence for it.
- **Safety functions:** Safe Torque Off, Safe Stop, and Safely Limited Speed are implemented in the drive or safety controller independently of the synchronized-motion logic, which should never be relied on for personnel protection.
- **Software limits and following-error limits:** Keep position limits, velocity limits, and following-error monitoring active during synchronized motion, since a cam or ratio entry error can command motion beyond mechanical limits.
- **Profile validation:** Validate cam tables (monotonic master, range, end-to-start continuity, peak velocity and acceleration) before engagement, especially when tables are generated or edited at runtime.
- **Bandwidth margin:** [Inference] A common engineering practice is to keep the servo loop bandwidth several times higher than the highest significant frequency content of the cam. Confirm the actual requirement by measurement on the machine.

### Engagement Sequence

```mermaid
flowchart TD
    A["Power master and slave axes"] --> B["Home slave axis"]
    B --> C["Select and validate cam table"]
    C --> D{"Master running?"}
    D -- No --> E["Wait for master or start virtual master"]
    E --> D
    D -- Yes --> F["Engage with ramp-in or position-synchronous start"]
    F --> G{"InSync?"}
    G -- No --> H{"Timeout or error?"}
    H -- Yes --> L["Fault handling: stop slave and report ErrorID"]
    H -- No --> G
    G -- Yes --> I["Synchronous production cycle"]
    I --> J{"Stop request or master fault?"}
    J -- No --> I
    J -- Yes --> K["Disengage then halt or stop slave"]
```

### Applications

| Application | Master | Slave | Coupling |
| --- | --- | --- | --- |
| Electronic line shaft (printing, converting) | Line master (virtual or real) | Multiple drive axes | Gear with phasing for register |
| Flying shear / cross-cutter | Material encoder | Cutter carriage | Cam or position-synchronous gear |
| Rotary knife / labeler | Product conveyor | Knife or applicator roller | Cam with velocity-matched window |
| Form-fill-seal packaging | Film feed | Sealing jaws, cutters | Cam, with registration correction |
| Pick-and-place on moving conveyor | Conveyor | Robot or gantry axis | Gear (tracking) plus cam or point moves |
| Winding / traverse | Spindle | Traverse axis | Gear with ratio set by wire or yarn diameter |
| Press feed, stamping | Press crank angle | Feeder axis | Cam over crank angle |

**Conclusion**

Electronic gearing provides continuous, ratio-based coupling, while electronic camming provides an arbitrary, editable master-to-slave function. In both, the engineering effort lies in correct scaling (exact ratios), a master signal of adequate quality and timing, a motion law whose peak velocity and acceleration the drive can actually deliver at maximum speed, and a deliberate engagement and fault strategy. Using PLCopen function blocks makes the logic portable in structure, but parameters, data types, and decoupling behavior still need to be verified against the documentation of the target platform.

**Related Topics**

- Point-to-point and velocity motion function blocks (`MC_MoveAbsolute`, `MC_MoveVelocity`)
- PLCopen axis state model and error handling
- Servo loop tuning and feed-forward (velocity, acceleration, friction)
- Distributed clocks and isochronous fieldbuses (EtherCAT, Sercos III, PROFINET IRT)
- Registration and touch-probe functions
- Digital cam switches and output cams (`MC_DigitalCamSwitch`)
- Multi-axis coordinated motion and interpolation (CNC and robotics function blocks)
- Dual-loop (load-side) feedback and compliance compensation
- Motion profile design: S-curve and jerk-limited trajectories
- Motor and drive sizing from cam profiles (torque, RMS thermal rating)