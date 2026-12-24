## Digital Compensator Design


### Overview

Digital compensator design is the process of synthesizing a discrete-time controller $C(z)$ that shapes closed-loop behavior — stability margin, tracking accuracy, disturbance rejection, transient response — for a plant controlled through a digital-to-analog/analog-to-digital interface. Two broad design philosophies exist: **design in continuous time then discretize** (emulation), and **design directly in discrete time**, and the choice between them, along with the specific discrete compensator structures used, forms the practical core of digital control system implementation.

### Two Design Philosophies

```mermaid
flowchart TD
    A["Digital Compensator Design"] --> B["Emulation: Design in s, then Discretize"]
    A --> C["Direct Digital Design: Design directly in z"]
    B --> B1["Classical continuous design (lead-lag, PID tuning)"]
    B1 --> B2["Discretize via Tustin/ZOH/Euler"]
    C --> C1["Discretize plant first via ZOH"]
    C1 --> C2["Design compensator directly using z-domain root locus, pole placement, or frequency response"]
```

#### Emulation (Design-then-Discretize)

The compensator is designed using familiar continuous-time techniques (lead-lag compensation, PID tuning, frequency-domain loop shaping), then converted to a discrete-time implementation via a discretization method — typically **Tustin's method**, chosen specifically because it preserves stability exactly (a stable continuous compensator maps to a stable discrete one).

**Key Points:**

- This approach is attractive when a satisfactory continuous-time design already exists or when the design engineer's intuition and tooling are more developed for continuous-time methods.
- Emulation accuracy degrades as the sampling rate becomes slower relative to the compensator's and plant's characteristic frequencies, since discretization methods are all approximations (except exact ZOH discretization of the *plant*, which is a distinct step from discretizing a *compensator* designed in continuous time) — a general guideline is to sample fast enough that the emulated discrete compensator's frequency response closely matches the original continuous design across the frequencies of interest, though "closely" and the exact margin required depend on the specific application's tolerance. [Inference — specific sampling-rate multipliers for acceptable emulation accuracy are commonly cited engineering guidelines rather than a single universal formula.]

#### Direct Digital Design

The plant is first discretized exactly (typically via ZOH), and the compensator $C(z)$ is designed directly in the $z$-domain using discrete-time root locus, discrete pole placement, or discrete frequency-response (Bode) methods applied to $G(e^{j\omega T_s})$.

**Key Points:**

- Direct digital design avoids the approximation errors inherent in continuous-to-discrete compensator conversion, since the entire design process accounts for the sampling and ZOH effects from the outset.
- This approach is generally preferred at slower sampling rates relative to plant/desired closed-loop dynamics, where emulation-based approximations would introduce meaningful design error.

### Digital Lead and Lag Compensators

The discrete-time analogues of classical continuous lead/lag compensation take the general first-order form:

$$C(z) = K\frac{z-a}{z-b}$$

**Digital lead compensator** ($|a| < |b| < 1$, zero closer to $z=1$ than the pole): adds phase lead near the frequency of interest, used to improve phase margin and transient response speed, analogous to continuous-time lead compensation.

**Digital lag compensator** ($|b| < |a| < 1$, pole closer to $z=1$ than the zero): improves low-frequency gain (steady-state accuracy) with minimal impact on phase margin near crossover, analogous to continuous-time lag compensation.

**Key Points:**

- Design methods mirror continuous-time lead-lag design (choosing pole/zero locations to achieve a target phase contribution at a target frequency), but performed either via emulation of a continuous design or directly using discrete-time frequency response $C(e^{j\omega T_s})$.
- Placing the compensator pole or zero very close to $z=1$ corresponds to behavior near DC (zero frequency), while placement near $z=-1$ corresponds to behavior near the Nyquist frequency — this geometric intuition, following directly from the $s$-to-$z$ mapping, guides pole/zero placement decisions.

### Direct Digital Pole Placement

Given a discretized plant $G(z) = N_p(z)/D_p(z)$ and a desired closed-loop characteristic polynomial $D_{cl}(z)$ (derived from desired discrete-time pole locations, themselves often chosen via the $s$-to-$z$ mapping from a target damping ratio and natural frequency), a compensator $C(z) = N_c(z)/D_c(z)$ can be designed by solving the **Diophantine equation**:

$$D_p(z)D_c(z) + N_p(z)N_c(z) = D_{cl}(z)$$

for the unknown compensator numerator/denominator coefficients.

**Key Points:**

- This is structurally the same design principle used in the pole-placement self-tuning regulator, but applied here as a one-time offline design rather than a recursively re-solved online adaptation.
- The compensator order required to achieve an arbitrary desired closed-loop polynomial depends on the plant order; ensuring a solution exists (and is unique, if desired) requires the compensator to have sufficient free parameters, which is a standard consideration in Diophantine-equation-based pole-placement design.

### Worked Example: Emulation via Tustin's Method

Design a continuous-time PI controller and discretize it for digital implementation.

```python
import numpy as np
from scipy.signal import cont2discrete, dlti, dstep
import matplotlib
matplotlib.use('Agg')

# Continuous-time PI controller: C(s) = Kp + Ki/s
Kp, Ki = 2.0, 5.0

# Represent as continuous transfer function: C(s) = (Kp*s + Ki) / s
num_c = [Kp, Ki]
den_c = [1, 0]

Ts = 0.05  # sampling period

# Discretize via Tustin's method (bilinear transform)
num_d, den_d, dt = cont2discrete((num_c, den_c), Ts, method='bilinear')
print("Discretized PI controller C(z):")
print(f"Numerator coefficients: {num_d.flatten()}")
print(f"Denominator coefficients: {den_d.flatten()}")

# This yields C(z) = (q0 + q1*z^-1) / (1 - z^-1), the standard digital PI velocity form
sys_d = dlti(num_d.flatten(), den_d.flatten(), dt=Ts)

t, y = dstep(sys_d, n=50)
print(f"\nStep response (first 10 samples of controller output for unit step error):")
print(np.array(y).flatten()[:10])
```

**Output** [specific coefficient values depend on $K_p$, $K_i$, and $T_s$]: Tustin's method produces a discrete PI controller whose difference-equation form (derivable from `num_d`, `den_d`) directly matches the standard incremental digital PI implementation structure; because Tustin's method preserves stability exactly, this discretized controller retains the stability characteristics of the original continuous-time PI design, subject to the frequency-warping effect discussed in the discretization methods reference.

### Worked Example: Direct Digital Pole Placement

```python
import numpy as np

# Discretized plant: G(z) = 0.5 / (z - 0.8), single pole at z=0.8
# Desired closed-loop pole: z = 0.5 (faster, well-damped response)

# For a simple first-order plant and first-order compensator C(z) = K,
# closed-loop characteristic equation: (z - 0.8) + 0.5*K = 0  =>  z = 0.8 - 0.5*K
# Solve for K such that desired closed-loop pole z_d = 0.5:

z_desired = 0.5
a_plant = 0.8
b_plant = 0.5

K = (a_plant - z_desired) / b_plant
print(f"Required proportional gain K = {K:.4f}")

# Verify
z_closed_loop = a_plant - b_plant * K
print(f"Resulting closed-loop pole: z = {z_closed_loop:.4f}")
print(f"Stable (|z| < 1): {abs(z_closed_loop) < 1.0}")
```

**Output**: solving directly for the gain that places the closed-loop pole at the desired location $z=0.5$ yields $K=0.6$, and substituting back confirms the closed-loop pole lands exactly at the target location, illustrating the basic mechanics of direct digital pole placement for a simple case before extending to the general Diophantine-equation approach for higher-order plants and compensators.

### Digital PID Implementation Forms

Digital PID controllers, as a specific and especially common compensator structure, are typically implemented in one of two standard forms:

**Positional form** (computes the absolute control output each cycle):

$$u[k] = K_pe[k] + K_iT_s\sum_{j=0}^{k}e[j] + K_d\frac{e[k]-e[k-1]}{T_s}$$

**Velocity (incremental) form** (computes only the change in control output):

$$\Delta u[k] = u[k]-u[k-1] = q_0e[k]+q_1e[k-1]+q_2e[k-2]$$

where $q_0=K_p+K_iT_s+K_d/T_s$, $q_1=-K_p-2K_d/T_s$, $q_2=K_d/T_s$ (derived from a standard discretization of the PID terms).

**Key Points:**

- The velocity form is generally preferred in embedded implementations because it naturally handles actuator saturation (simply clamping the incremental update rather than needing separate anti-windup logic for an absolute accumulated integral term) and smoothly supports bumpless transfer between manual and automatic control modes.
- Both forms are mathematically equivalent representations of the same underlying discretized PID controller — the choice between them is an implementation consideration, not a difference in the underlying control law's frequency response or stability characteristics.

### Anti-Windup in Digital Compensators

**Key Points:**

- Digital compensators with integral action (PI, PID, or lag compensators) are subject to the same **integral windup** phenomenon as continuous-time controllers when the actuator saturates: the discrete integral/summation term continues accumulating error while the actuator cannot respond, leading to significant overshoot once saturation ends.
- Standard digital anti-windup techniques include **conditional integration** (freezing the summation term when the actuator is saturated) and **back-calculation** (feeding back the difference between the commanded and actually-applied saturated control signal to correct the integral term), both of which are natural to implement in a discrete-time recursive computation since the controller already explicitly tracks its own state (accumulated sum, previous output) between cycles.

### Comparison of Digital Compensator Design Approaches

| Approach | Design Domain | Best Suited For | Key Limitation |
| --- | --- | --- | --- |
| Emulation (design in $s$, discretize) | Continuous, then converted | Fast sampling relative to dynamics; reuse of existing continuous designs | Approximation error grows at slower sampling rates |
| Direct digital design | Discrete ($z$-domain) throughout | Slower/moderate sampling rates; when exact discrete behavior matters | Requires discrete-time-specific design tools/intuition |
| Digital pole placement (Diophantine) | Discrete, algebraic | Precise closed-loop pole specification | Compensator order must be sufficient for the desired polynomial |
| Digital PID (positional/velocity) | Discrete, structured | Most common single-loop industrial/robotics control | Limited to PID's inherent structure; may not meet demanding specs |

### Related Topics

- Discrete Transfer Functions and Difference Equations
- Mapping Between S-Plane and Z-Plane
- Discrete-Time Stability Analysis
- Zero-Order Hold and Discretization Methods
- Self-Tuning Regulators (shared Diophantine pole-placement structure)
- PID Anti-Windup Techniques
- Discrete-Time Root Locus and Frequency Response Design
- Digital Filter Design (Tustin/Bilinear Transform)