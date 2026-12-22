## Units, Dimensions, and Numerical Conventions


### Purpose and Scope

Robotics software joins mechanics, electronics, geometry, and estimation. Each discipline has its own habitual units (degrees vs radians, RPM vs rad/s, millimeters vs meters, counts vs engineering units) and its own numerical habits. Most integration failures come from mismatches at interfaces rather than from faulty algorithms. This reference covers the unit systems, dimensional analysis, angle and time conventions, floating-point behavior, fixed-point and encoder arithmetic, numerical robustness patterns, and software techniques for enforcing consistency. Behavior of specific libraries (Eigen, Boost.Units, `pint`, ROS 2 message definitions, etc.) may vary by version.

**Key Points**

- Adopt one canonical unit system internally (SI) and convert only at system boundaries.
- Encode units and frames in types, names, or schemas so that mismatches fail at compile time, test time, or validation time.
- Floating-point arithmetic is approximate; comparisons, accumulation, and angle handling need explicit strategies.
- Angle wrapping, quaternion normalization, and time representation are the most frequent numerical convention bugs in robotics code.
- Numerical conventions must be documented at every interface: unit, frame, handedness, ordering, range, and reference epoch.

---

### Part 1: Unit Systems

#### 1.1 SI as the Canonical System

The International System of Units (SI) is the recommended internal standard. ROS conventions (REP-103) specify SI base units, and many robotics libraries assume them.

| Quantity | SI Unit | Symbol | Notes |
| --- | --- | --- | --- |
| Length | meter | m | Avoid mm in internal interfaces |
| Mass | kilogram | kg |  |
| Time | second | s |  |
| Angle | radian | rad | Dimensionless, but treat as a distinct unit |
| Linear velocity | meter per second | m/s |  |
| Angular velocity | radian per second | rad/s | Not RPM or deg/s |
| Linear acceleration | meter per second squared | m/s² |  |
| Force | newton | N |  |
| Torque | newton-meter | N·m |  |
| Pressure | pascal | Pa |  |
| Current | ampere | A |  |
| Voltage | volt | V |  |
| Frequency | hertz | Hz | Cycles per second, not rad/s |
| Temperature | kelvin (or °C for differences) | K |  |
| Power | watt | W |  |

#### 1.2 Common Non-SI Units Encountered

| Domain | Non-SI Unit | Conversion |
| --- | --- | --- |
| Angles | degree | $\theta_{\text{rad}} = \theta_{\text{deg}}\cdot\pi/180$ |
| Rotation rate | RPM | $\omega = \text{RPM}\cdot 2\pi/60$ rad/s |
| Length | millimeter, inch | 1 in = 0.0254 m (exact) |
| Mass | pound | 1 lb = 0.45359237 kg (exact) |
| Force | pound-force | 1 lbf ≈ 4.448222 N |
| Encoder position | counts / ticks | $\theta = 2\pi\cdot\text{counts}/\text{CPR}$ |
| Motor command | percent duty, DAC counts | Depends on driver scaling |
| Angular accel. | deg/s² | multiply by $\pi/180$ |
| Angular position (industrial) | arcsec, mrad | Vendor-specific |
| Acceleration due to gravity | g | 1 g = 9.80665 m/s² (standard) |
| Vehicle speed | km/h | divide by 3.6 for m/s |
| Flow / pressure (pneumatics) | bar, psi | 1 bar = 100000 Pa |

Vendor datasheets and drive firmware frequently use their own scaling (for example, position in 0.01 degree steps or torque in per-mille of rated torque). Treat every such value as a configuration item with an explicit conversion function.

#### 1.3 Derived Quantities and Sanity Checks

A useful habit is to compute the expected magnitude of a quantity before using it. Approximate ranges for a typical 6-axis industrial arm:

- Joint velocity: roughly 1 to 6 rad/s.
- Tool speed: roughly 0.1 to 2 m/s in collaborative operation, higher in industrial mode.
- Joint torque: roughly 10 to 500 N·m depending on size.

Values far outside such ranges (for example, a joint velocity of 300) often indicate a degree or RPM value entering a rad/s slot.

---

### Part 2: Dimensional Analysis

#### 2.1 Fundamentals

Every physical quantity has a **dimension** expressed in base dimensions: length $L$, mass $M$, time $T$ (plus current $I$, temperature $\Theta$, etc.). Rules:

1. Quantities can be added or compared only if they share dimensions.
2. Multiplication and division combine dimension exponents.
3. Arguments to transcendental functions ($\sin$, $\exp$, $\log$) must be dimensionless.

Example dimensions:

$$[\text{velocity}] = L\,T^{-1}, \qquad [\text{force}] = M\,L\,T^{-2}, \qquad [\text{torque}] = M\,L^{2}\,T^{-2}$$

#### 2.2 Dimensional Analysis of Control Gains

A PID controller with error $e$ and output $u$ yields gain dimensions that follow from the error and output units.

$$u = K_p e + K_i \int e\,dt + K_d\,\dot e$$

| Gain | Dimension | Example: position error (rad) to torque (N·m) |
| --- | --- | --- |
| $K_p$ | $[u]/[e]$ | N·m/rad |
| $K_i$ | $[u]/([e]\cdot T)$ | N·m/(rad·s) |
| $K_d$ | $[u]\cdot T/[e]$ | N·m·s/rad |

Documenting gain units prevents porting a gain tuned for velocity-in-RPM onto a controller expecting rad/s, an error of a factor of about 9.55.

#### 2.3 Angles Are Dimensionless but Not Interchangeable

Radians are formally dimensionless, so a dimensional checker cannot detect a degree/radian mix-up unless angle units are modeled explicitly. Treat angle units as distinct types (see Part 6).

#### 2.4 Worked Example: Wheel Odometry Scaling

A differential-drive robot has wheel radius $r = 0.05$ m, an encoder with $\text{CPR} = 2048$ counts per revolution, and a gearbox ratio $N = 20$ (motor turns per wheel turn). Distance traveled per encoder count:

$$d_{\text{count}} = \frac{2\pi r}{N\cdot\text{CPR}} = \frac{2\pi(0.05)}{20\cdot 2048} \approx 7.67\times10^{-6}\ \text{m}$$

```python
import math

R_WHEEL = 0.05        # m
CPR = 2048            # counts per motor revolution
GEAR_N = 20.0         # motor revs per wheel rev

METERS_PER_COUNT = 2.0 * math.pi * R_WHEEL / (GEAR_N * CPR)

def counts_to_meters(delta_counts: int) -> float:
    return delta_counts * METERS_PER_COUNT

print(f"{METERS_PER_COUNT:.3e} m/count")
```

**Output**



```
7.670e-06 m/count
```

Whether CPR refers to counts per revolution after quadrature decoding (×4) or before it is a frequent ambiguity. Confirm against the encoder datasheet and verify empirically by driving a known distance.

---

### Part 3: Angle Conventions

#### 3.1 Radians as the Internal Standard

Trigonometric functions in essentially all standard math libraries take radians. Convert degrees to radians at the input boundary (UI, config file, vendor protocol) and convert back only for display.

#### 3.2 Angle Wrapping and Ranges

Two common canonical ranges:

- $[-\pi, \pi)$ (or $(-\pi, \pi]$), suited to signed heading errors.
- $[0, 2\pi)$, suited to absolute headings such as compass bearings.

Wrapping formula for $[-\pi,\pi)$:

$$\theta_{\text{wrapped}} = \left((\theta + \pi) \bmod 2\pi\right) - \pi$$

```python
import math

def wrap_pi(theta: float) -> float:
    """Wrap to [-pi, pi)."""
    return (theta + math.pi) % (2.0 * math.pi) - math.pi

def angle_diff(a: float, b: float) -> float:
    """Shortest signed difference a - b, in [-pi, pi)."""
    return wrap_pi(a - b)

print(angle_diff(math.radians(350), math.radians(10)))  # about -0.349 rad (-20 deg)
```

**Output**



```
-0.3490658503988659
```

The exact last digits depend on floating-point rounding.

**Important:** Never compute an angle error as a raw subtraction of two headings; a target of $179^\circ$ and a measurement of $-179^\circ$ have a true error of $-2^\circ$, not $358^\circ$. The modulo operator also differs across languages for negative operands (Python's `%` returns a result with the sign of the divisor; C and C++ `%` on integers and `fmod` follow the dividend's sign). Use language-appropriate implementations and test them on negative inputs.

#### 3.3 Continuous vs Wrapped Joint Angles

- **Revolute joints with limits** (for example, $\pm 170^\circ$): keep unwrapped values; wrapping would create false discontinuities.
- **Continuous joints** (unlimited rotation, such as wheels or a turntable): store unwrapped accumulations if multi-turn tracking matters; otherwise wrap for control error computation.
- **Angle unwrapping** for logged signals: remove $2\pi$ jumps by tracking cumulative offsets.

```python
import numpy as np

wrapped = np.array([3.0, 3.1, -3.1, -3.0])
unwrapped = np.unwrap(wrapped)
print(unwrapped)   # approx [3.0, 3.1, 3.183, 3.283]
```

#### 3.4 Euler Angle Conventions

Euler angle sets are ambiguous unless the following are stated: axis order (for example, ZYX vs XYZ), intrinsic vs extrinsic rotation, and range. ROS uses fixed-axis roll-pitch-yaw (equivalent to intrinsic ZYX yaw-pitch-roll). Pitch near $\pm 90^\circ$ produces gimbal lock, where roll and yaw become coupled and the conversion from a rotation matrix becomes ill-conditioned. Store orientation internally as quaternions or rotation matrices and convert to Euler angles only for human display or specific interfaces.

#### 3.5 Quaternion Numerical Conventions

- **Ordering:** $(w,x,y,z)$ vs $(x,y,z,w)$ varies by library; document and wrap at boundaries.
- **Normalization:** renormalize after integration or repeated multiplication to counter drift: $q \leftarrow q / \lVert q \rVert$.
- **Double cover:** $q$ and $-q$ encode the same rotation. For interpolation or error metrics, choose the sign that gives a non-negative dot product with the reference.
- **Hamilton vs JPL convention:** the multiplication order and handedness of the imaginary units differ; mixing them silently yields inverted rotations.

```python
import numpy as np

def quat_normalize(q):
    n = np.linalg.norm(q)
    if n < 1e-12:
        raise ValueError("Degenerate quaternion")
    return q / n

def quat_align(q, q_ref):
    """Flip sign so q is on the same hemisphere as q_ref."""
    return q if np.dot(q, q_ref) >= 0.0 else -q
```

---

### Part 4: Time Conventions

#### 4.1 Clocks

| Clock | Property | Use |
| --- | --- | --- |
| Monotonic (steady) | Never jumps backward; unrelated to wall time | Control loop periods, timeouts, profiling |
| Wall clock (system/real-time) | Can jump due to NTP or manual adjustment | Logging, human-readable timestamps |
| Simulation time | Advances under simulator control, can pause or run faster than real time | Simulation, replaying logs |
| Hardware/device timestamps | Sensor-native counters | Sensor fusion after clock-offset estimation |
| GPS/PTP-synchronized time | Shared across machines | Multi-robot and multi-sensor synchronization |

Use a monotonic clock for durations. A control loop based on wall-clock differences may see negative or huge $\Delta t$ values when the clock is adjusted.

#### 4.2 Timestamp Representation

Representing time as a double-precision count of seconds since the Unix epoch loses resolution: a 64-bit float has 53 bits of mantissa, and with a magnitude near $1.7\times10^{9}$ seconds the spacing between representable values is on the order of $2.4\times10^{-7}$ s (a few hundred nanoseconds). This is often adequate for millisecond control but can be a problem for nanosecond-level synchronization. Common alternatives:

- Integer nanoseconds in a signed 64-bit integer (range about ±292 years).
- Split seconds and nanoseconds fields (as in ROS `builtin_interfaces/Time`, using a 32-bit seconds and 32-bit nanoseconds representation).
- Durations as integers or as a dedicated duration type.

```python
# Prefer integer nanoseconds for stamps; convert to float only for math on small durations
t_ns_a = 1_700_000_000_123_456_789
t_ns_b = 1_700_000_000_123_956_789
dt_s = (t_ns_b - t_ns_a) * 1e-9   # subtract in integers first, then convert
print(dt_s)   # 0.0005
```

**Key Points**

- Subtract large timestamps as integers before converting to floating point.
- Never use a sample time constant $T_s$ in a discrete controller without checking that the actual period matches; measure jitter or use the measured $\Delta t$ where appropriate.
- Guard against $\Delta t \le 0$ (duplicate or out-of-order stamps) before dividing by it for derivatives.

#### 4.3 Frequency vs Angular Frequency

Hertz is cycles per second; angular frequency is $\omega = 2\pi f$ rad/s. Filter cutoff frequencies in libraries are stated in one or the other; confirm before configuring. A first-order low-pass filter discretized with sample time $T_s$ and cutoff $f_c$:

$$\alpha = \frac{T_s}{\tau + T_s}, \qquad \tau = \frac{1}{2\pi f_c}$$



---

### Part 5: Floating-Point and Numerical Behavior

#### 5.1 IEEE 754 Essentials

| Type | Bits | Significand bits | Approx. decimal digits | Machine epsilon |
| --- | --- | --- | --- | --- |
| `float` (binary32) | 32 | 24 | 6 to 7 | $\approx 1.19\times10^{-7}$ |
| `double` (binary64) | 64 | 53 | 15 to 16 | $\approx 2.22\times10^{-16}$ |

Special values: $\pm\infty$, NaN (not a number), signed zero, and subnormal numbers. NaN propagates through arithmetic and compares unequal to everything, including itself.

**Consequences for robotics:**

- Float32 is common on GPUs, embedded targets, and in point-cloud and image data; float64 is typical for kinematics, estimation, and optimization. Choose per module and convert deliberately.
- A float32 position of 1000 m has a resolution of roughly $6\times10^{-5}$ m, which may be too coarse for precise local motion. Use local frames with small coordinates (for example, an `odom` frame near the robot) instead of large global coordinates.
- Map coordinates in UTM or ECEF (millions of meters) should be stored in double precision; subtract a reference origin before casting to float.

#### 5.2 Comparing Floating-Point Values

Direct equality tests on computed values are unreliable. Use combined absolute and relative tolerances:

```python
import math

def close(a: float, b: float, rel: float = 1e-9, abs_tol: float = 1e-12) -> bool:
    return math.isclose(a, b, rel_tol=rel, abs_tol=abs_tol)

print(0.1 + 0.2 == 0.3)        # False
print(close(0.1 + 0.2, 0.3))   # True
```

**Output**



```
False
True
```

Pick tolerances relative to the physical scale of the problem (for example, 1 micrometer for a positioning task, not machine epsilon).

#### 5.3 Accumulation Error and Drift

Repeatedly adding small values to a large accumulator loses low-order bits. Mitigations:

- Compensated (Kahan) summation for long sums.
- Integrate in small local frames and periodically re-anchor.
- Re-orthonormalize rotation matrices and renormalize quaternions during long integration.

```python
def kahan_sum(values):
    s = 0.0
    c = 0.0
    for x in values:
        y = x - c
        t = s + y
        c = (t - s) - y
        s = t
    return s
```

Aggressive compiler optimizations (such as fast-math flags) may reassociate operations and defeat compensated summation; check the compiler documentation for your toolchain.

#### 5.4 Conditioning and Singularities

- **Ill-conditioned matrices:** the condition number $\kappa(A) = \sigma_{\max}/\sigma_{\min}$ estimates sensitivity to perturbation. A Jacobian near a singularity has a large $\kappa$, so small measurement errors produce large joint-velocity commands.
- **Prefer stable factorizations:** use QR, SVD, or Cholesky-based solvers instead of explicitly inverting matrices. Use `solve(A, b)` rather than `inv(A) @ b`.
- **Covariance matrices** must remain symmetric positive semi-definite; numerical drift in Kalman filters may break this. Symmetrize ($P \leftarrow \tfrac{1}{2}(P+P^T)$) or use square-root / Joseph-form updates.

```python
import numpy as np

A = np.array([[1.0, 2.0], [3.0, 4.0]])
b = np.array([5.0, 6.0])
x = np.linalg.solve(A, b)        # preferred over np.linalg.inv(A) @ b
print(x)
print(np.linalg.cond(A))         # about 14.93
```

#### 5.5 Safe Elementary Operations

| Hazard | Unsafe | Safer |
| --- | --- | --- |
| Domain error in $\arccos$/$\arcsin$ | `acos(x)` with $x = 1.0000001$ | `acos(clip(x, -1, 1))` after verifying the deviation is tiny |
| Division by zero or near-zero | `v / norm` | Check `norm > eps` or use a guarded normalize |
| Quadrant loss in angles | `atan(y/x)` | `atan2(y, x)` |
| Catastrophic cancellation | $\sqrt{x^2+1} - x$ for large $x$ | Algebraic rearrangement: $1/(\sqrt{x^2+1}+x)$ |
| Norm overflow | $\sqrt{x^2+y^2}$ | `hypot(x, y)` |
| Small-angle Rodrigues | $\sin\theta/\theta$ at $\theta\approx0$ | Series expansion for $\lvert\theta\rvert < \epsilon$ |

```python
import math

def safe_acos(x: float, tol: float = 1e-6) -> float:
    if x > 1.0 + tol or x < -1.0 - tol:
        raise ValueError(f"acos domain violation: {x}")
    return math.acos(max(-1.0, min(1.0, x)))

def sinc_ratio(theta: float) -> float:
    """sin(theta)/theta with stable small-angle handling."""
    if abs(theta) < 1e-6:
        return 1.0 - theta * theta / 6.0
    return math.sin(theta) / theta
```

#### 5.6 NaN and Infinity Handling

- Validate inputs at module boundaries (sensor drivers, network messages, planner outputs).
- Fail fast in debug builds by enabling floating-point exceptions where the platform supports it; in production, guard outputs of controllers so that NaN never reaches actuators (fall back to a safe command).
- A common defensive pattern is a final "command sanitizer" that rejects non-finite values, clamps to limits, and triggers a fault.

```python
import math

def sanitize_command(u: float, u_min: float, u_max: float, fallback: float = 0.0) -> float:
    if not math.isfinite(u):
        return fallback
    return max(u_min, min(u_max, u))
```

---

### Part 6: Fixed-Point, Encoders, and Embedded Numerics

#### 6.1 Encoder Counts and Wraparound

Encoder counters have finite width (for example, 16-bit). Position deltas must be computed with wraparound-aware integer arithmetic.

```python
def delta_counts_u16(new: int, old: int) -> int:
    """Signed delta for a 16-bit free-running counter."""
    d = (new - old) & 0xFFFF
    return d - 0x10000 if d >= 0x8000 else d

print(delta_counts_u16(5, 65530))   # 11
print(delta_counts_u16(65530, 5))   # -11
```

**Output**



```
11
-11
```

This works as long as the true change between samples is less than half the counter range; sample fast enough or use a wider counter.

#### 6.2 Fixed-Point Arithmetic

Microcontrollers without an FPU may use fixed-point formats such as Q15 or Q16.16. A value $x$ is stored as an integer $X = \text{round}(x\cdot 2^{f})$ where $f$ is the number of fractional bits.

| Format | Range (signed) | Resolution |
| --- | --- | --- |
| Q15 (16-bit) | $[-1, 1)$ | $2^{-15}\approx 3.05\times10^{-5}$ |
| Q16.16 (32-bit) | $[-32768, 32768)$ | $2^{-16}\approx 1.53\times10^{-5}$ |

Multiplication of two Q$m.n$ numbers yields Q$2m.2n$, so shift right by $n$ and handle saturation. Overflow behavior (wrap vs saturate) should be an explicit design choice, because silent wrap in a control loop can cause a large sign-flipped command.

#### 6.3 Scaling Between Physical and Raw Units

Represent scaling as gain and offset:

$$x_{\text{phys}} = g\cdot X_{\text{raw}} + b$$

Keep calibration constants (gain, offset, deadband, sign) in configuration with units documented. Examples include ADC-to-current conversion, potentiometer-to-angle mapping, and load-cell-to-force calibration.

#### 6.4 Quantization Effects

Quantization from encoders and ADCs introduces noise in numerically differentiated velocities. With an encoder resolution of $\Delta\theta$ and sample time $T_s$, the velocity resolution is about $\Delta\theta/T_s$. Mitigations include lower-rate velocity estimation, timestamped edge measurement (period-based), observers, and low-pass filtering with an appropriate cutoff.

---

### Part 7: Conventions Beyond Units

#### 7.1 Interface Convention Checklist

Every message, API, and file format that carries a numeric value should document:

| Attribute | Question |
| --- | --- |
| Unit | SI unit or vendor-specific scale? |
| Frame | Which coordinate frame is it expressed in? |
| Reference point | Which point on the body (for example, `base_link` origin, center of mass)? |
| Handedness | Right- or left-handed axes? |
| Sign convention | Positive rotation direction; positive force direction (applied by whom on whom)? |
| Ordering | Quaternion order, row-major vs column-major matrices, joint order |
| Range | Valid min/max, wrap range |
| Epoch/time base | Clock source and reference |
| Precision | float32 vs float64, quantization |
| Covariance ordering | Order of state variables in covariance matrices |

#### 7.2 Matrix Storage and Layout

- **Row-major** (C, NumPy default) vs **column-major** (Fortran, MATLAB, Eigen default) affect serialization and interop. Flattened 3×3 or 4×4 arrays sent over a network must state the layout.
- Homogeneous transform matrices may be stored as $T$ or as its transpose in graphics APIs (row-vector vs column-vector convention). Robotics typically uses the column-vector convention $p' = Tp$.

#### 7.3 Signs, Directions, and Handedness

- Positive yaw is counter-clockwise when viewed from +z in a right-handed frame with z up (ROS convention). Aviation and marine conventions (North-East-Down) differ, with z pointing down and yaw measured clockwise from North.
- **ENU vs NED:** East-North-Up (used in ROS `map`/`odom` conventions) versus North-East-Down (common in aerospace, PX4, and many IMU datasheets). Converting between them is a fixed rotation plus axis swap and sign flips.
- Wrench sign: state whether the force is the force applied *to* the robot or *by* the robot on the environment.

#### 7.4 Naming Conventions

Encode unit and frame in variable names, especially in C-like or untyped code:

```python
# Good: unit and frame are visible at every use site
timeout_s = 0.5
wheel_radius_m = 0.05
joint_velocity_rad_s = 1.2
p_base_m = np.array([0.4, 0.0, 0.3])   # point expressed in base frame
T_base_tool = np.eye(4)               # transform: tool pose in base frame

# Poor: ambiguous
timeout = 0.5
radius = 50
vel = 1.2
```

ROS 2 message documentation, for example `geometry_msgs/Twist`, states linear velocity in m/s and angular velocity in rad/s; still, individual drivers may deviate, so verify with measurement.

---

### Part 8: Enforcing Consistency in Software

#### 8.1 Strategy Overview

| Technique | Catches Errors At | Cost |
| --- | --- | --- |
| Naming conventions | Review time | Low |
| Runtime unit libraries (for example, `pint`) | Runtime | Moderate overhead |
| Compile-time unit types (for example, Boost.Units, `mp-units`, `units` in C++) | Compile time | Low runtime, higher complexity |
| Strong typedefs / wrapper structs | Compile time | Low |
| Schema validation and range checks | Runtime at boundaries | Low |
| Property and unit tests | Test time | Moderate |
| Simulation with known ground truth | Integration test | Moderate |

#### 8.2 Runtime Units with `pint`

```python
import pint

ureg = pint.UnitRegistry()
Q_ = ureg.Quantity

speed = Q_(3600, "rpm")
print(speed.to("rad/s"))            # about 376.99 radian / second

length = Q_(250, "mm")
print(length.to("m"))               # 0.25 meter

try:
    print(Q_(1, "m") + Q_(1, "s"))
except pint.DimensionalityError as e:
    print("Caught:", e)
```

Runtime unit libraries add overhead and are typically used in configuration, tooling, and offline analysis rather than in hard real-time loops. Exact output formatting varies by library version.

#### 8.3 Compile-Time Strong Types in C++

```cpp
#include <cmath>

struct Radians { double v; };
struct Degrees { double v; };

constexpr Radians to_rad(Degrees d) { return Radians{d.v * M_PI / 180.0}; }

struct MetersPerSecond { double v; };
struct RadiansPerSecond { double v; };

// The controller only accepts radians; passing Degrees is a compile error.
double proportional(Radians error, double kp) { return kp * error.v; }

// proportional(Degrees{90}, 1.0);        // does not compile
// proportional(to_rad(Degrees{90}), 1.0); // OK
```

#### 8.4 Boundary Validation Pattern

Convert and validate as soon as data enters the system; the rest of the code base then works only with canonical units.

```python
from dataclasses import dataclass
import math

@dataclass(frozen=True)
class JointLimits:
    pos_min_rad: float
    pos_max_rad: float
    vel_max_rad_s: float

def load_limits_from_vendor(cfg: dict) -> JointLimits:
    """Vendor config gives degrees and deg/s; convert once."""
    lim = JointLimits(
        pos_min_rad=math.radians(cfg["pos_min_deg"]),
        pos_max_rad=math.radians(cfg["pos_max_deg"]),
        vel_max_rad_s=math.radians(cfg["vel_max_deg_s"]),
    )
    if not (lim.pos_min_rad < lim.pos_max_rad):
        raise ValueError("Invalid position limits")
    if not (0.0 < lim.vel_max_rad_s < 50.0):    # plausibility bound
        raise ValueError("Implausible velocity limit")
    return lim
```

#### 8.5 Data Flow Across Unit Boundaries

```mermaid
flowchart LR
    A[Vendor Drive: counts, deg, per-mille] --> B[Boundary Adapter: convert + validate]
    C[Operator UI: mm, deg, km/h] --> B
    D[Config Files: documented units] --> B
    B --> E[Core Software: SI, radians, float64, canonical frames]
    E --> F[Output Adapter: scale + saturate + sanitize]
    F --> G[Motor Driver: counts, DAC, PWM]
    F --> H[HMI / Logs: display units]
```

#### 8.6 Testing Numerical Conventions

```python
import math
import numpy as np

def test_wrap_pi_range():
    for x in np.linspace(-100, 100, 10001):
        w = wrap_pi(x)
        assert -math.pi <= w < math.pi
        # Wrapped angle must equal original modulo 2*pi
        assert math.isclose(math.cos(w), math.cos(x), abs_tol=1e-9)
        assert math.isclose(math.sin(w), math.sin(x), abs_tol=1e-9)

def test_angle_diff_shortest_path():
    a, b = math.radians(179), math.radians(-179)
    assert math.isclose(angle_diff(a, b), math.radians(-2), abs_tol=1e-9)

def test_counter_wrap():
    assert delta_counts_u16(5, 65530) == 11
    assert delta_counts_u16(65530, 5) == -11

def test_rpm_conversion():
    assert math.isclose(3000 * 2 * math.pi / 60, 314.159265, rel_tol=1e-6)
```

Additional test ideas: round-trip conversions (raw to physical to raw), invariants such as $R^TR=I$ after long integration, tolerance sweeps to see whether results depend on arbitrary thresholds, and fuzz tests injecting NaN, infinity, and out-of-range values.

---

### Part 9: Common Pitfalls and Diagnostics

| Symptom | Likely Cause | Diagnostic |
| --- | --- | --- |
| Joint moves about 57 times too far or too little | Degrees vs radians confusion | Check magnitudes; $180/\pi \approx 57.3$ |
| Speed off by about 9.55 | RPM vs rad/s | $60/2\pi \approx 9.549$ |
| Robot rotates the long way around | Missing angle wrap in error computation | Log signed error across the $\pm\pi$ boundary |
| Sudden jump in derivative term | $\Delta t$ near zero or wall-clock adjustment | Log $\Delta t$; use monotonic clock |
| Controller unstable only at high speed | Velocity quantization or filter cutoff in Hz vs rad/s mix-up | Inspect filter parameters and units |
| Precision degrades far from origin | float32 with large coordinates | Use local frames or float64 |
| Pose slowly becomes skewed | Rotation drift without re-orthonormalization | Monitor $\lVert R^TR - I\rVert$ |
| Orientation flips randomly | Quaternion sign ambiguity or order mismatch | Align hemisphere; verify ordering at API boundaries |
| Occasional huge actuator command | NaN, overflow, or fixed-point wrap | Add sanitizer and saturation logging |
| Position off by exactly a factor of 4 or 1000 | Quadrature decoding ×4 or mm vs m | Verify encoder CPR semantics and prefixes |
| Sensor readings mirrored | Handedness or ENU/NED mismatch | Compare against a known motion using a simple manual test |

---

### Conclusion

Units, dimensions, and numerical conventions form the shared contract that lets independently developed components (drivers, estimators, planners, controllers) interoperate safely. A disciplined approach is to standardize on SI internally, convert and validate at the boundaries, encode units and frames in names or types, treat floating-point behavior as a design concern, and automate checks with tests and runtime guards. Because physical systems execute the results of numerical mistakes, boundary validation and command sanitization are safety-relevant practices.

**Related Topics**

- Coordinate frames, transforms, and REP-103/REP-105 conventions
- Lie groups (SO(3), SE(3)) and numerically stable rotation handling
- Time synchronization (NTP, PTP, hardware timestamping) and clock estimation
- Sensor calibration and scale-factor identification
- Sampling theory, aliasing, and discrete-time control implementation
- Kalman filter numerical stability (square-root and Joseph forms)
- Real-time programming and deterministic numerics on embedded targets
- Unit libraries: Boost.Units, `mp-units`, `pint`, `astropy.units`
- Functional safety and input validation practices in industrial standards
- Serialization formats and schemas (ROS 2 IDL, Protocol Buffers) with unit annotations