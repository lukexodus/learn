## Servo Gun Force Control and Electrode Wear Compensation


### Overview

A **servo spot welding gun** replaces the pneumatic cylinder of a conventional gun with a servo motor, a transmission (ball screw or planetary roller screw, often with a belt or gear reduction), and a position/torque control loop. The motor encoder gives continuous electrode position, and the motor torque (current) gives an estimate of clamp force. Two capabilities build on these signals:

- **Force control:** making the actual electrode force follow a programmed profile (approach, touch, squeeze, weld, forge, release) with repeatable magnitude and timing.
- **Electrode wear compensation:** measuring how much electrode material has been lost (through wear, dressing, or cap change) and correcting the gun's position references so that contact position, stroke, and force remain correct.

Both depend on the same mechanical truth: the encoder measures **motor-side travel**, not the true electrode gap. Elastic deflection of the gun, backlash, thermal growth, and cap wear all separate the encoder reading from the real electrode geometry. Good servo-gun performance comes from modeling and calibrating those differences.

Terms used throughout:

- **TCP (Tool Center Point):** the reference point that the robot controller positions. On a servo gun it is normally at the fixed electrode tip (C-type) or a defined electrode reference point (X-type).
- **Tip-touch (tip-touch calibration):** closing the electrodes together with no workpiece, at a defined low force, and recording the encoder position at which the tips meet. This is the **zero reference** for wear and thickness functions.
- **Soft touch:** a slow approach of the moving electrode onto the sheet stack so that contact does not dent the sheet or shock the mechanism.
- **Equalization:** letting the gun shift along the electrode axis so the fixed electrode does not push the workpiece out of its fixture seat while the moving electrode closes.
- **Electrode (cap) wear:** loss of cap length and growth of face diameter from pressure, heat, and material pickup, reduced periodically by tip dressing and cap changes.

### Why Wear Compensation and Force Control Matter

Electrode force governs the contact resistances in the weld stack, so it directly affects heat generation, nugget size, and expulsion risk. Cap wear changes four things at once:

| Wear effect | Consequence if uncompensated |
| --- | --- |
| Cap length shrinks | Closed-tip position shifts, so the electrode arrives at the stack later; stroke and contact detection are wrong |
| Face diameter grows (mushrooming) | Current density and contact pressure fall at the same current and force |
| Fixed-electrode tip moves | TCP is off the sheet surface along the electrode axis, so the robot places the fixed side at the wrong depth |
| Alignment changes (uneven wear, one-sided pitting) | Current path shifts toward one edge of the face, causing uneven nuggets and expulsion |

The first and third effects are purely geometric and are fixed by position compensation. The second is fixed by process measures (dressing, current stepping). The fourth is a mechanical and dressing issue that compensation alone cannot fix.

### System Architecture

```mermaid
flowchart LR
    RC["Robot controller (motion, tool data, TCP)"] <--> SC["Servo gun axis controller"]
    SC --> DR["Servo drive (current loop)"]
    DR --> MT["Servo motor"]
    MT --> TR["Transmission: belt or gear and screw"]
    TR --> GN["Gun arms and electrodes"]
    MT --> EN["Motor encoder"]
    EN --> SC
    LC["Load cell (calibration only)"] -.-> SC
    WC["Weld controller and power source"] <--> RC
    WC <--> SC
    TD["Tip dresser and cap changer"] --> RC
    SC --> WD["Wear and thickness database"]
    WD --> SC
```

Main loops:

- **Current (torque) loop:** inside the drive, fastest. It regulates motor current, which is proportional to motor torque.
- **Velocity loop:** regulates motor speed during approach and retract.
- **Position loop:** regulates encoder position during approach, touch search, and retract.
- **Force (pressure) mode:** during squeeze and weld the axis is commanded by **torque limit or torque command** derived from the force setpoint, with position monitored as a secondary signal.

Implementations differ by vendor. Some controllers call this "pressure control," others treat the gun as an additional robot axis with a force-command parameter.

### Electrode Force Generation and Conversion

#### Torque-to-Force Model

For a screw-driven gun, motor torque $T$ becomes axial actuator force:

$$F_{act} = \frac{2\pi \, \eta \, i \, T}{p}$$

where $i$ is the motor-to-screw revolution ratio, $p$ is the screw lead (m/rev), and $\eta$ is the overall mechanical efficiency. For a C-type gun the electrode force is approximately $F_e \approx F_{act}$. For an X-type gun the lever ratio applies:

$$F_e = F_{act} \, \frac{a}{b}$$

with $a$ the pivot-to-actuator distance and $b$ the pivot-to-electrode distance (cosine corrections apply at large arm angles).

Motor torque comes from current via the torque constant:

$$T = K_t \, I_q$$

Efficiency $\eta$ is not constant. It differs between **closing** (motor drives load) and **opening** (load back-drives the screw), with temperature, lubrication, and force level. A single lumped value is an approximation, and the calibration below is what makes the conversion trustworthy.

#### Static Force Calibration

Force is measured with a load cell (or calibrated force gauge) between the electrodes at several commanded values. A linear fit is common:

$$F_{meas} = a \, F_{cmd} + b$$

Where friction is significant, calibrate the closing direction separately, since the weld happens while the gun is pressing:

$$F_{meas}^{close} = a_c \, F_{cmd} + b_c$$

The controller then inverts the relation so that the commanded torque produces the desired measured force:

$$F_{cmd} = \frac{F_{target} - b_c}{a_c}$$

**Example**

A calibration run gives the following at five commanded forces (closing direction):

| Commanded (N) | Measured (N) |
| --- | --- |
| 1000 | 940 |
| 2000 | 1930 |
| 3000 | 2920 |
| 4000 | 3905 |
| 5000 | 4890 |

A least-squares fit yields approximately $a_c = 0.9875$ and $b_c = -45$ N. To obtain a measured force of 3500 N:

$$F_{cmd} = \frac{3500 - (-45)}{0.9875} \approx 3590\ \text{N}$$

**Conclusion:** the controller must command about 3.59 kN to develop 3.5 kN at the electrodes. Skipping this correction would leave a systematic force error of roughly 2.5% here, and larger errors appear when friction grows with wear or cold lubricant.

Acceptance tolerances (commonly a few percent to about ten percent of setpoint) come from the customer or process specification [Inference]. Recalibrate after any mechanical service, collision, transmission replacement, or drift in monitored force.

#### Gun Stiffness and Elastic Deflection

Under load the arms, frame, joints, and adapters deflect. With overall stiffness $k_{gun}$ at the electrodes:

$$\delta(F) = \frac{F}{k_{gun}}$$

Real guns are not perfectly linear. Joints seat and preload changes the slope at low force, so a two-term model is often used:

$$\delta(F) = \frac{F}{k_1} + \frac{F^2}{k_2}$$

[Inference: the quadratic term is a common empirical correction; whether it is needed depends on the gun design and required accuracy.]

**Stiffness measurement procedure**

1. Close the electrodes with no workpiece, starting from tip-touch.
2. Step the commanded force through a range (for example 500 N to 5000 N), holding each level until position settles.
3. Record encoder travel beyond first contact at each level.
4. Fit $\delta$ versus $F$. The slope of the linear portion gives $k_{gun}$.

Typical gun stiffness is of the order of a few kN/mm to several kN/mm, which is a few hundred micrometers of deflection at working force [Inference: varies widely by gun size and type]. Measured values should be stored per gun, and re-measured after mechanical repair.

### Force Control Profile and Cycle

#### Typical Phases

| Phase | Control mode | Key parameters |
| --- | --- | --- |
| Fast approach | Position/velocity | Speed, acceleration, end-of-approach position (pre-contact clearance) |
| Soft touch | Velocity with force or torque threshold | Touch speed, touch force |
| Squeeze | Force ramp | Squeeze force, ramp time, squeeze time |
| Weld | Force hold (or profiled) | Weld force, current schedule, optional force modulation |
| Hold (forge) | Force hold | Forge force (often higher), hold time |
| Retract | Position/velocity | Open gap, retract speed |

```mermaid
flowchart TD
    A["Robot at weld pose, gun open"] --> B["Fast approach to pre-contact position"]
    B --> C["Soft touch: low speed until contact threshold"]
    C --> D["Record contact position"]
    D --> E["Ramp to squeeze force"]
    E --> F{"Force within window at weld start?"}
    F -- "No" --> G["Wait up to timeout, then raise fault"]
    F -- "Yes" --> H["Enable weld current"]
    H --> I["Hold weld force, monitor displacement and force"]
    I --> J["Current off, apply forge force if scheduled"]
    J --> K["Hold until solidified"]
    K --> L["Retract to transfer gap"]
    G --> L
    L --> M["Robot moves to next spot"]
```

The key interlock: **weld current must not start until measured or estimated force has reached the setpoint window.** Starting current at low force gives high, unstable contact resistance and expulsion.

#### Contact Detection

During soft touch the electrode advances at low velocity. Contact is declared when either:

- motor torque (current) rises above a threshold above the free-motion friction level, or
- the following error (commanded minus actual position) exceeds a threshold, or
- velocity drops below a fraction of the commanded speed.

Approach-speed selection is a trade-off. A very low speed gives gentle contact but adds cycle time. A high speed risks overshoot and impact marks. The approach velocity at contact relates to impact energy:

$$E_{impact} \approx \tfrac{1}{2} \, m_{eq} \, v_{touch}^2$$

where $m_{eq}$ is the equivalent moving mass reflected to the electrode (moving electrode plus reflected motor and screw inertia). Halving the touch speed cuts the impact energy to one quarter.

**Example**

For $m_{eq} = 6\ \text{kg}$:

- At $v = 100\ \text{mm/s}$: $E = 0.5 \times 6 \times 0.1^2 = 0.030\ \text{J}$.
- At $v = 30\ \text{mm/s}$: $E = 0.5 \times 6 \times 0.03^2 = 0.0027\ \text{J}$.

**Conclusion:** reducing touch speed from 100 to 30 mm/s lowers impact energy by about 91%, which is why soft-touch speeds are typically tens of mm/s.

#### Force Ramp and Overshoot

A step force command excites the mechanical compliance and produces overshoot. A ramp (or S-curve) limits this:

$$F(t) = F_0 + (F_{sq} - F_0)\,\frac{t}{t_r}, \qquad 0 \le t \le t_r$$

The ramp time $t_r$ must fit inside the squeeze time. Overshoot above the target by more than the tolerance can mark the sheet and shorten cap life, while undershoot at current start risks expulsion.

#### Force Changes During the Weld

Some schedules **modulate force** within the weld (for example higher force during a pre-pulse, lower during the main pulse, then forge at the end). When force is modulated while current flows, changes in electrode position from thermal expansion of the nugget interact with the force loop. A compliant force loop (torque-controlled, limited bandwidth) follows nugget expansion smoothly. A stiff position loop would instead let force rise as the nugget grows, so weld-phase control is normally torque-based.

### Wear Mechanisms and Their Signatures

| Mechanism | Description | Effect on positions |
| --- | --- | --- |
| Plastic deformation (mushrooming) | Face flattens and widens at temperature under force | Slow, small length loss; large change in face area |
| Material pickup (alloying/sticking) | Coating (zinc, aluminum) builds up on the face | Possible tip-length increase, rough face, sticking |
| Pitting / erosion | Localized melting and arcing | Uneven face; small length change |
| Dressing | Milling removes face material | Step change in length; face restored |
| Cap change | New cap installed | Large step change; face and length reset |
| Thermal growth | Caps and arms expand when hot | Reversible drift in tip-touch reading during production |

Face growth is approximately related to welds as a slow, process-dependent function. A common engineering model for diameter growth between dressings is:

$$d(n) = d_0 + g \, n$$

with $d_0$ the new or dressed face diameter, $n$ the weld count on this cap, and $g$ a growth rate (mm per weld) found empirically for a given stack and schedule [Inference: real growth is often nonlinear and accelerates with pickup].

Length is lost mainly through **dressing** and, to a lesser degree, deformation. After each dressing pass the removed thickness depends on the cutter and dressing time, so measuring the actual length change after each dressing is more reliable than inferring it.

### Electrode Wear Compensation: Principle

Define encoder travel $x$ as the motor-side electrode displacement from the open home position, positive in the closing direction. The **tip-touch position** $x_{tt}$ is the travel at which the closed tips meet under a defined calibration force $F_{cal}$.

When caps shorten by total length loss $\Delta L$ (both caps combined), the tips meet later:

$$x_{tt}(\text{now}) = x_{tt}(\text{ref}) + \Delta L$$

so, if both measurements use the same calibration force:

$$\Delta L = x_{tt}(\text{now}) - x_{tt}(\text{ref})$$

The ideal correction splits $\Delta L$ into the contributions of the moving and fixed electrodes, because they affect different things:

- **Moving-electrode loss ($\Delta L_m$):** the moving tip starts farther from the sheet, so the approach end-position and stroke must be extended.
- **Fixed-electrode loss ($\Delta L_f$):** the fixed tip surface moves away from the workpiece, so the **robot TCP** (or the robot's gun-to-sheet offset) must be moved along the electrode axis to bring the fixed tip back to the sheet surface.

The tip-touch measurement sees only the sum $\Delta L = \Delta L_m + \Delta L_f$. How the controller separates them depends on the method:

1. **Fixed-tip reference by contact:** the robot moves the fixed electrode against a reference surface (for example a dresser plate or a flat reference) and records robot position, which reveals $\Delta L_f$ directly. Then $\Delta L_m = \Delta L - \Delta L_f$.
2. **Dressing-based split:** when dressing is symmetric, compensation assigns $\Delta L_m = \Delta L_f = \Delta L/2$ as an approximation. This is only accurate if both caps wear equally.
3. **Workpiece contact method:** while welding, the moving electrode pushes the sheets against the fixed electrode. The position at which the stack is first detected under the equalization mechanism reveals the combined geometry.

The default 50/50 split is an assumption. Its error is half the wear asymmetry, so track moving and fixed cap lengths separately when the process gives strongly asymmetric wear (for example one-sided coating pickup).

### Tip-Touch Calibration Procedure

1. **Preconditions:** electrodes clean, caps seated, no workpiece between tips, cooling on, gun at working temperature (or document the temperature at which the reference was taken).
2. **Move to pre-touch:** close at moderate speed to a safe position short of expected contact.
3. **Soft-close:** continue at touch speed until the contact threshold is detected.
4. **Apply calibration force:** ramp to $F_{cal}$ (a defined low-to-moderate force), hold briefly for settling.
5. **Record:** store $x_{tt}$ and the corresponding force or torque.
6. **Repeat** two or three times and average to reduce scatter.
7. **Apply deflection correction** so the stored reference represents geometric contact:

$$x_{tt}^{geo} = x_{tt} - \delta(F_{cal})$$

8. **Store as reference** (after cap change) or as the current value (after dressing or periodic check).

Because the recorded contact position includes deflection at $F_{cal}$, use the same $F_{cal}$ every time, or convert each reading to geometric position using the stiffness model. If forces differ between readings, the wear estimate will be wrong by $\delta(F_1) - \delta(F_2)$.

**Example**

Reference after cap change: $x_{tt}^{ref} = 80.000\ \text{mm}$ at $F_{cal} = 500\ \text{N}$. After 300 welds and dressing: $x_{tt}^{now} = 80.840\ \text{mm}$ at the same force.

$$\Delta L = 80.840 - 80.000 = 0.840\ \text{mm}$$

With a 50/50 assumption: $\Delta L_m = \Delta L_f = 0.420\ \text{mm}$.

**Conclusion:** the approach end-position and stroke extend by 0.42 mm for the moving side, and the robot TCP shifts 0.42 mm toward the workpiece (along the electrode axis) for the fixed side. If the fixed-tip reference method finds $\Delta L_f = 0.55\ \text{mm}$, then $\Delta L_m = 0.29\ \text{mm}$ and the 50/50 split would have mis-set each side by 0.13 mm.

### Applying the Compensation

#### Moving-Electrode Side (Gun Axis)

The contact position of the moving electrode on a stack of thickness $t_s$, expressed in encoder travel from open, is:

$$x_{contact} = x_{tt}^{geo} - t_s + \delta_{touch}$$

where $\delta_{touch}$ is the deflection at the force present at contact detection (small at touch force). When cap wear increases $x_{tt}^{geo}$ by $\Delta L$, every contact position moves by the same amount if the fixed tip is correspondingly repositioned by the robot. The controller therefore recomputes:

- the **pre-contact end-of-approach position** (must stay a safe clearance short of contact),
- the **weld-force position** expected at the target force (for monitoring, not control),
- the **open (retract) position**, if it is defined relative to the tips.

#### Fixed-Electrode Side (Robot TCP)

If the fixed cap shortens by $\Delta L_f$, the robot must move the gun toward the workpiece along the electrode axis by $\Delta L_f$ so the fixed tip lands on the sheet. In practice there are two styles:

- **TCP update:** the TCP along the electrode axis is shortened so the same taught points bring the tip to the sheet. The robot path is unchanged in the program.
- **Offset update:** the program adds an axial offset to each weld pose. This is less common and more tedious.

If the fixed tip is not compensated, the moving electrode pushes the sheets toward a fixed electrode that is out of position, and equalization must take up the difference. Large uncorrected fixed-side error distorts the workpiece and can leave the moving side to do the full closing.

#### Coordinated Motion and Equalization

During closing, the robot may move the gun by the moving-electrode stroke (or by a fraction of it) to keep the fixed electrode in contact without excessive force. Equalization parameters (compliance, maximum displacement, closing force ramp) should be reviewed after compensation updates, because the required displacement range changes as caps shorten.

### Thickness Detection from Position

With both tip-touch and stack contact positions known, stack thickness is estimated:

$$t_{est} = x_{tt}^{geo} - x_{contact}^{geo}$$

where each position is corrected to geometric by subtracting its deflection term:

$$x^{geo} = x - \delta(F)$$

The estimate is compared with a nominal thickness and tolerance band:

$$\left| t_{est} - t_{nom} \right| \le \Delta t_{tol}$$

Outside the band the controller may stop, warn, or choose an alternative weld schedule. The measurement can detect:

- a **missing sheet** (estimated thickness too small),
- a **doubled sheet** or a sealer or foreign object (too large),
- a **gap** between sheets (excess travel before firm contact at squeeze force).

The accuracy of $t_{est}$ is limited by the stiffness model, backlash, contact-detection repeatability, and thermal drift. A typical achievable accuracy is a fraction of a millimeter [Inference: depends strongly on gun and calibration quality]. Validate against known shims.

**Example**

A shim test with known thickness 3.40 mm is run with $k_{gun} = 2.0\ \text{kN/mm}$ (so $\delta(500\,\text{N}) = 0.25$ mm and $\delta(300\,\text{N}) = 0.15$ mm). The measured values are $x_{tt} = 80.000$ mm at 500 N and $x_{contact} = 76.750$ mm at 300 N.

$$t_{est} = (80.000 - 0.25) - (76.750 - 0.15) = 79.750 - 76.600 = 3.15\ \text{mm}$$

**Conclusion:** the estimate is 0.25 mm below the known 3.40 mm, which reveals an error in the stiffness model or contact detection. Note that the uncorrected difference $80.000 - 76.750 = 3.25$ mm is also wrong. Repeating the shim test at several thicknesses and forces allows the stiffness and any offset to be fitted so that both cases are within tolerance.

### Reference Implementation

The following Python model implements force calibration, deflection, tip-touch wear tracking (with a moving/fixed split), and stack-thickness estimation. All values are illustrative.

**Example**

```python
import math
import numpy as np
from dataclasses import dataclass, field

@dataclass
class ForceCal:
    """Linear closing-direction calibration: F_meas = a * F_cmd + b."""
    a: float = 1.0
    b: float = 0.0

    @staticmethod
    def fit(f_cmd, f_meas):
        A = np.vstack([f_cmd, np.ones(len(f_cmd))]).T
        (a, b), *_ = np.linalg.lstsq(A, np.asarray(f_meas, float), rcond=None)
        return ForceCal(a=float(a), b=float(b))

    def command_for(self, f_target):
        return (f_target - self.b) / self.a

@dataclass
class ServoGun:
    lead_m: float
    ratio: float
    eta: float
    lever: float = 1.0          # 1.0 for C-type, a/b for X-type
    k1: float = 2.0e6           # linear stiffness [N/m]
    k2: float = float("inf")    # quadratic term [N^2/m]; inf disables
    cal: ForceCal = field(default_factory=ForceCal)

    def torque_for_force(self, f_elec):
        f_act = f_elec / self.lever
        return f_act * self.lead_m / (2 * math.pi * self.eta * self.ratio)

    def deflection(self, f):
        return f / self.k1 + (0.0 if math.isinf(self.k2) else f * f / self.k2)

    def to_geometric(self, x_enc_m, f_n):
        return x_enc_m - self.deflection(f_n)

@dataclass
class WearState:
    x_tt_ref_geo: float          # geometric tip-touch reference [m]
    dL_fixed: float = 0.0        # cumulative fixed-cap loss [m]
    dL_moving: float = 0.0       # cumulative moving-cap loss [m]

def update_wear(gun: ServoGun, ws: WearState, x_tt_now_enc, f_cal,
                fixed_loss_measured=None):
    """Update compensation after a tip-touch. Returns (dL_total, dL_m, dL_f)."""
    x_geo = gun.to_geometric(x_tt_now_enc, f_cal)
    d_total = x_geo - ws.x_tt_ref_geo
    d_fixed = fixed_loss_measured if fixed_loss_measured is not None else d_total / 2.0
    ws.dL_fixed, ws.dL_moving = d_fixed, d_total - d_fixed
    return d_total, ws.dL_moving, ws.dL_fixed

def stack_thickness(gun, ws, x_contact_enc, f_touch, x_tt_now_enc, f_cal):
    x_tt_geo = gun.to_geometric(x_tt_now_enc, f_cal)
    x_c_geo = gun.to_geometric(x_contact_enc, f_touch)
    return x_tt_geo - x_c_geo

# --- Demonstration ---
f_cmd = np.array([1000, 2000, 3000, 4000, 5000.0])
f_meas = np.array([940, 1930, 2920, 3905, 4890.0])
cal = ForceCal.fit(f_cmd, f_meas)

gun = ServoGun(lead_m=0.010, ratio=2.0, eta=0.85, k1=2.0e6, cal=cal)
print(f"Cal fit: a={cal.a:.4f}, b={cal.b:.1f} N")
print(f"Command for 3500 N measured: {cal.command_for(3500):.0f} N")
print(f"Motor torque for that command: {gun.torque_for_force(cal.command_for(3500)):.2f} N·m")

ws = WearState(x_tt_ref_geo=0.080000 - gun.deflection(500))
d_tot, d_m, d_f = update_wear(gun, ws, x_tt_now_enc=0.080840, f_cal=500)
print(f"Total wear: {d_tot*1000:.3f} mm (moving {d_m*1000:.3f}, fixed {d_f*1000:.3f})")

d_tot2, d_m2, d_f2 = update_wear(gun, ws, 0.080840, 500, fixed_loss_measured=0.00055)
print(f"With fixed-tip measurement: moving {d_m2*1000:.3f}, fixed {d_f2*1000:.3f}")

t = stack_thickness(gun, ws, x_contact_enc=0.076750, f_touch=300,
                    x_tt_now_enc=0.080000, f_cal=500)
print(f"Thickness estimate: {t*1000:.2f} mm")
```

**Output**



```
Cal fit: a=0.9875, b=-45.0 N
Command for 3500 N measured: 3590 N
Motor torque for that command: 3.36 N·m
Total wear: 0.840 mm (moving 0.420, fixed 0.420)
With fixed-tip measurement: moving 0.290, fixed 0.550
Thickness estimate: 3.15 mm
```

**Conclusion:** the fit reproduces the calibration, the torque for 3590 N at $\eta = 0.85$ is 3.36 N·m, the 0.840 mm total wear splits into 0.420/0.420 mm under the default assumption and into 0.290/0.550 mm when the fixed cap is measured directly, and the thickness estimate of 3.15 mm matches the shim example above, where the 0.25 mm shortfall against the true 3.40 mm shows a stiffness or contact-detection error.

### Dressing and Cap-Change Integration

```mermaid
flowchart TD
    W["Weld counter reaches dress interval"] --> D["Robot moves gun to tip dresser"]
    D --> DR["Dress both electrodes with cutter"]
    DR --> TT["Tip-touch calibration at F_cal"]
    TT --> U["Compute dL, split moving and fixed, update TCP and gun references"]
    U --> L{"Total loss or cap count at limit?"}
    L -- "No" --> R["Reset stepper to start value, resume production"]
    L -- "Yes" --> CC["Cap changer removes and installs caps"]
    CC --> NR["New reference tip-touch, clear wear state and counters"]
    NR --> R
```

Sequence rules that prevent most wear-compensation errors:

1. **Always re-measure tip-touch after dressing and after a cap change**, not just at scheduled intervals. Dressing removes an amount that cannot be predicted precisely.
2. **Set a new reference at cap change.** Treat the first measurement with new caps as the zero point for cumulative length loss.
3. **Check the loss per dressing against limits.** A measured loss that is much larger than expected points to a sticking cap, wrong dressing cutter, or a mechanical issue. A loss near zero after a dress cycle suggests the dresser failed to cut.
4. **Reset the current stepper** after dressing or cap change according to the process rules.
5. **Verify the TCP** after compensation updates, especially the fixed-electrode axis offset.

### Combining with Current Stepping and Process Adaptation

Position compensation corrects geometry. The process loss from face growth still needs current or time changes, typically a stepper:

$$I_n = I_0 \left(1 + n\,s\right)$$

Face growth can also be linked to force. Holding pressure constant as the face grows requires rising force:

$$P = \frac{F}{A} = \frac{4F}{\pi d^2}, \qquad F_{const\text{-}P}(d) = P_0 \, \frac{\pi d^2}{4}$$

**Example**

A new cap has $d_0 = 6\ \text{mm}$ at $F_0 = 3000\ \text{N}$, so $P_0 = 106\ \text{MPa}$. After wear to $d = 7\ \text{mm}$:

$$F = 106 \times \frac{\pi \times 7^2}{4} = 106 \times 38.5 \approx 4080\ \text{N}$$

**Conclusion:** holding pressure constant would require 36% more force, which is often impractical because force is usually kept fixed and the current stepper compensates for falling current density. Some specifications allow a force stepper as well, within gun capacity and sheet-marking limits.

Adaptive controllers may use **electrode displacement** and **dynamic resistance** signals to adjust current during the weld. Displacement signals from a servo gun depend on stiffness and on force-loop behavior, so the interpretation rules differ by vendor and stack [Inference].

### Diagnostics and Monitoring

| Signal | Normal behavior | Abnormal indication |
| --- | --- | --- |
| Motor current at squeeze | Stable for a given force | Rising trend suggests friction increase or screw wear |
| Following error at contact | Consistent | Growth suggests backlash or mechanical looseness |
| Tip-touch position trend | Steps at dress, slow drift between | Jumps without a dress, or large drift suggest slipping caps or loose hardware |
| Force ramp time (actual) | Close to programmed | Longer times suggest drive limit, binding, or low supply voltage |
| Loss per dressing | Consistent within a band | Sudden change suggests cutter wear or cap-material change |
| Approach cycle time | Stable | Growth suggests lubrication or transmission wear |
| Thickness estimates on known parts | Within band | Bias suggests stale reference or stiffness change |
| Force-verification (periodic) | Within tolerance | Drift demands recalibration |

Trend logging per gun, per cap, and per weld schedule supports predictive maintenance. An abnormally fast rise in cumulative $\Delta L$ indicates that the caps are wearing or being removed faster than the process assumes.

### Commissioning Checklist

1. Verify mechanical condition: screw, belt, bearings, arm bushings, insulation.
2. Configure motor, encoder, brake, limits, and homing; verify motion at low speed.
3. Enter robot tool data (mass, center of gravity, inertia) and define the TCP.
4. Measure gun stiffness and store $k_{gun}$ (and the nonlinear term if used).
5. Perform load-cell force calibration in the closing direction at several force levels.
6. Set soft-touch speed, contact threshold, and ramp times; verify no sheet marking.
7. Perform the first tip-touch after a clean dress or new caps and store the reference.
8. Validate the moving/fixed split with a fixed-tip reference method if the gun supports it.
9. Test thickness detection on shims of known thickness and set tolerance bands.
10. Run a dry cycle, then coupon welds, and determine the weld lobe.
11. Configure dressing interval, cap-change limit, and stepper; verify the post-dressing update chain.
12. Document all calibration data, reference values, and acceptance results.

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Force reads correct at calibration but welds show expulsion | Force not at setpoint at current start, ramp too long, friction drift | Extend squeeze, check actual force timing, recalibrate |
| Approach stops short of sheet after dressing | Reference not updated, dressing removed more than assumed | Redo tip-touch, update wear state |
| Sheet dented or marked at contact | Touch speed too high, contact threshold too high, overshoot on ramp | Lower touch speed, tune threshold and ramp |
| Fixed electrode does not reach sheet; part pushed | Fixed-side wear not applied to TCP, equalization range exceeded | Update TCP or offset with $\Delta L_f$, verify equalizer travel |
| Thickness estimate biased | Wrong stiffness, reference force mismatch, thermal drift | Re-measure $k_{gun}$, keep $F_{cal}$ constant, take tip-touch at steady temperature |
| Tip-touch readings scatter | Loose cap, dirty faces, backlash, contact detection noise | Reseat caps, clean faces, inspect transmission, average repeats |
| Wear appears to be negative (caps "grow") | Different $F_{cal}$ used, thermal difference, material pickup | Use consistent force and temperature, dress faces, check for pickup |
| Force oscillation during squeeze | Loop gains too high, mechanical resonance | Retune velocity and current loops, use ramp shaping |
| Motor overload during weld hold | Forge force too high, binding, friction rise | Verify force setpoints, inspect mechanics, reduce profile aggressiveness |
| Unequal electrode wear | Misalignment, stack asymmetry, cooling imbalance | Realign arms, check flow on each side, adjust dressing |
| Cap falls off or slips after service | Improper fit, worn taper | Replace holders or caps, verify seating and cleanliness |

### Safety Considerations

- Servo guns can produce several kilonewtons quickly. Teach-mode and manual jogging must use reduced speed and limited force to avoid crushing hands.
- **Stored energy and back-driving:** a brake failure or de-energized drive on a gun that has external load can move unexpectedly. Follow lockout and verify brakes before maintenance.
- Tip-touch and force calibration with a load cell place hands near the electrodes. Use procedures that keep hands clear and limit force during setup.
- High welding current and high-voltage primary supplies require electrical lockout.
- Hot electrodes and expelled metal present burn hazards.
- Compensation errors (for example a wrong TCP) can cause collisions between gun and fixture. Verify after every wear update in the commissioning phase and periodically thereafter.
- Standards that apply include ISO 10218-1/-2 (robots and robot systems), IEC 62135-1 (resistance welding equipment safety), and ISO 13849-1 when the gun's force or motion has a safety role. Requirements depend on jurisdiction and application, so confirm with a qualified safety assessor.

Behavior, parameter names, and calibration procedures vary by robot and weld-controller manufacturer. Consult the vendor documentation for exact implementations.

### Common Pitfalls

- Using a lumped torque-to-force efficiency without load-cell calibration in the closing direction.
- Ignoring elastic deflection when converting encoder travel to geometric position.
- Comparing tip-touch readings taken at different forces or temperatures.
- Splitting wear 50/50 between moving and fixed electrodes when wear is asymmetric.
- Forgetting to apply the fixed-electrode component to the robot TCP.
- Not re-measuring tip-touch after every dressing and cap change.
- Letting the current start before force reaches the setpoint window.
- Relying on thickness detection without validating against known shims.
- Using a high touch speed that marks sheets and shortens cap life.
- Raising current or force to mask a geometry or alignment problem.
- Treating the wear model as linear across all materials and coatings.

**Key Points**

- A servo gun infers clamp force from motor torque, so force accuracy depends on load-cell calibration of the closing direction and is not guaranteed by the torque-to-force formula alone.
- Electrode force follows $F_{act} = 2\pi\,\eta\,i\,T/p$ for the screw, with $F_e = F_{act}(a/b)$ for X-type guns.
- Encoder travel differs from true electrode position by elastic deflection $\delta = F/k_{gun}$, so position-based functions need a measured stiffness and a constant calibration force.
- Tip-touch calibration gives the cumulative cap length loss $\Delta L = x_{tt}^{now} - x_{tt}^{ref}$ when taken at the same force and temperature.
- The moving-electrode portion extends the gun approach and stroke. The fixed-electrode portion must be applied to the robot TCP. A 50/50 split is only an approximation.
- Re-measure tip-touch after every dressing and cap change, and reset the reference at each new cap.
- Weld current must start only after force reaches its setpoint window. Soft touch and ramp shaping protect sheet surfaces and cap life.
- Geometric compensation does not fix face growth. Dressing, cap changes, and current steppers handle the process side.
- Thickness detection from position is a useful check but requires validation against known shims and is limited by stiffness and contact-detection accuracy.

**Related Topics**

- Spot welding gun configurations (C-type, X-type) and structural stiffness
- Tip dressers and automatic cap changers
- Resistance welding controllers and MFDC power sources
- Weld lobe determination and nugget quality evaluation
- Equalization methods and coordinated robot-gun motion
- Current stepper and adaptive weld control strategies
- Dynamic resistance and electrode displacement monitoring
- Servo motor tuning and drive parameter optimization
- Robot TCP calibration and tool data identification
- Predictive maintenance for welding guns and dress packs