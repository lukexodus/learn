## Channel Architectures (1oo1, 1oo2, 2oo3)

### Overview

In functional safety, a **channel** is an independent signal path that performs a safety function from sensing through logic to actuation (for example, one encoder, its input circuit, its processing path, and one shutoff output). A **channel architecture** defines how many channels exist and how many must agree (or are sufficient) for the safety function to be executed. It determines three things:

- **Safety integrity:** how likely a dangerous failure is to go undetected and prevent the safety function.
- **Availability:** how often the system falsely stops the machine (spurious trips).
- **Fault tolerance:** how many faults can be survived before the safety function is lost.

This topic covers the three canonical voting architectures **1oo1**, **1oo2**, and **2oo3**, their quantitative models, the related variants (1oo2D, 2oo2), and their use in robotics and automation safety systems (safety-rated stops, safe torque off, light curtains, safety PLCs, mobile robot scanners).

### Foundational Terminology

**Key Points**

- **MooN ("M out of N"):** a subsystem made of $N$ channels in which $M$ channels must work properly (per IEC 61508 convention) for the safety function to be performed. In a de-energize-to-trip (fail-safe) system, $N$ is the number of channels and the trip vote logic follows from $M$.
- **Hardware Fault Tolerance (HFT):** the number of faults a subsystem can tolerate while still performing the safety function. For MooN, $HFT = N - M$.
- **Dangerous failure ($\lambda_D$):** a failure that can prevent the safety function from executing on demand. It splits into dangerous detected ($\lambda_{DD}$, caught by diagnostics) and dangerous undetected ($\lambda_{DU}$, revealed only by proof test or demand).
- **Safe failure ($\lambda_S$):** a failure that does not prevent the safety function (it typically causes a spurious trip). It splits into safe detected ($\lambda_{SD}$) and safe undetected ($\lambda_{SU}$).
- **Diagnostic Coverage (DC):**

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

- **Safe Failure Fraction (SFF):**

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_{DD} + \lambda_{DU}}$$

- **Common-cause factor ($\beta$):** the fraction of undetected dangerous failures in one channel that also affect the other channel(s) through a shared cause (shared power, EMI, clock, firmware, environment). $\beta_D$ is the analogous fraction for detected failures.
- **Proof test interval ($T_1$):** the time between full functional tests that reveal $\lambda_{DU}$ failures.
- **MTTR:** mean time to restoration after a detected failure.
- **PFDavg:** average probability of failure on demand, used in *low-demand* mode (demands occur no more than once per year).
- **PFH:** average frequency of dangerous failure per hour, used in *high-demand/continuous* mode (typical for robot motion safety).

**SIL target bands (IEC 61508)**

| SIL | PFDavg (low demand) | PFH per hour (high demand/continuous) |
| --- | --- | --- |
| 1 | $10^{-2}$ to $<10^{-1}$ | $10^{-6}$ to $<10^{-5}$ |
| 2 | $10^{-3}$ to $<10^{-2}$ | $10^{-7}$ to $<10^{-6}$ |
| 3 | $10^{-4}$ to $<10^{-3}$ | $10^{-8}$ to $<10^{-7}$ |
| 4 | $10^{-5}$ to $<10^{-4}$ | $10^{-9}$ to $<10^{-8}$ |

### Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" font-family="sans-serif" font-size="13">

<text x="20" y="22" font-size="15" font-weight="bold" fill="currentColor">Channel Architectures Block Diagram (svg_diagram)</text>

<text x="20" y="72" fill="currentColor">1oo1 (HFT 0)</text>

<line x1="120" y1="65" x2="200" y2="65" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="200" y="45" width="100" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="70" fill="currentColor">Channel A</text>

<line x1="300" y1="65" x2="560" y2="65" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<text x="575" y="70" fill="currentColor">Output</text>

<text x="20" y="157" fill="currentColor">1oo2 (HFT 1)</text>

<line x1="120" y1="153" x2="150" y2="153" stroke="currentColor" stroke-width="1.5" />

<line x1="150" y1="128" x2="150" y2="178" stroke="currentColor" stroke-width="1.5" />

<line x1="150" y1="128" x2="200" y2="128" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="150" y1="178" x2="200" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="200" y="110" width="100" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="133" fill="currentColor">Channel A</text>

<rect x="200" y="160" width="100" height="36" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="183" fill="currentColor">Channel B</text>

<line x1="300" y1="128" x2="380" y2="140" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="300" y1="178" x2="380" y2="166" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="380" y="128" width="110" height="50" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="393" y="150" fill="currentColor">Voter: 1oo2</text>

<text x="393" y="167" fill="currentColor">(any trip)</text>

<line x1="490" y1="153" x2="560" y2="153" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<text x="575" y="158" fill="currentColor">Output</text>

<text x="20" y="292" fill="currentColor">2oo3 (HFT 1)</text>

<line x1="120" y1="287" x2="150" y2="287" stroke="currentColor" stroke-width="1.5" />

<line x1="150" y1="242" x2="150" y2="332" stroke="currentColor" stroke-width="1.5" />

<line x1="150" y1="242" x2="200" y2="242" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="150" y1="287" x2="200" y2="287" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="150" y1="332" x2="200" y2="332" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="200" y="225" width="100" height="34" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="247" fill="currentColor">Channel A</text>

<rect x="200" y="270" width="100" height="34" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="292" fill="currentColor">Channel B</text>

<rect x="200" y="315" width="100" height="34" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="228" y="337" fill="currentColor">Channel C</text>

<line x1="300" y1="242" x2="380" y2="267" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="300" y1="287" x2="380" y2="287" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="300" y1="332" x2="380" y2="307" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="380" y="257" width="110" height="60" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="393" y="284" fill="currentColor">Voter: 2oo3</text>

<text x="393" y="302" fill="currentColor">(majority)</text>

<line x1="490" y1="287" x2="560" y2="287" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<text x="575" y="292" fill="currentColor">Output</text>

</svg>

### 1oo1 Architecture

**Structure:** a single channel. If it fails dangerously, the safety function is lost.

- $HFT = 0$ (no fault tolerance).
- Every dangerous undetected failure directly causes loss of the safety function.
- Every safe failure (and every detected dangerous failure that drives the system to the safe state) directly causes a spurious stop.

**Simplified low-demand model:**

$$PFD_{avg,1oo1} \approx \lambda_{DU}\frac{T_1}{2} + \lambda_{DD}\cdot MTTR$$

**High-demand/continuous model (simplified):**

$$PFH_{1oo1} \approx \lambda_{DU}$$

**Spurious trip rate:**

$$STR_{1oo1} \approx \lambda_S \;(+\;\lambda_{DD}\text{ if detected dangerous faults force a trip})$$

**Typical robotics use:** a low-risk interlock, a single-channel safety-rated sensor with high DC, or a component whose reliability is supported by well-tried or proven-in-use evidence. Single-channel structures rely heavily on component quality and on diagnostics. A 1oo1 architecture with internal diagnostics that drive the output to the safe state is often written 1oo1D.

**Strengths:** simplest, cheapest, lowest spurious trip rate for a given component quality.

**Weaknesses:** the highest SIL/PL achievable is limited by the architectural constraints (see below), and any undetected dangerous fault is a single point of failure.

### 1oo2 Architecture

**Structure:** two channels in a logical OR trip arrangement. In a de-energize-to-trip system, either channel can command the safe state. One working channel is sufficient to perform the safety function.

- $HFT = 1$.
- Dangerous failure of the system requires both channels to be dangerously failed, or a common-cause failure.
- Any spurious trip from either channel trips the system, so availability is lower than 1oo1.

**Simplified low-demand model with common cause:**

$$PFD_{avg,1oo2} \approx \frac{\left((1-\beta)\lambda_{DU}T_1\right)^2}{3} + \beta\lambda_{DU}\frac{T_1}{2}$$

**High-demand/continuous model [simplified approximation]:**

$$PFH_{1oo2} \approx \left((1-\beta)\lambda_{DU}\right)^2 T_1 + \beta\lambda_{DU}$$

**Spurious trip rate:**

$$STR_{1oo2} \approx 2\lambda_S$$

The IEC 61508-6 detailed formula for 1oo2 additionally models diagnostics, with equivalent downtimes $t_{CE}$ and $t_{GE}$:

$$PFD_{G,1oo2} = 2\left((1-\beta_D)\lambda_{DD} + (1-\beta)\lambda_{DU}\right)^2 t_{CE}\,t_{GE} + \beta_D\lambda_{DD}MTTR + \beta\lambda_{DU}\left(\frac{T_1}{2} + MTTR\right)$$

**Typical robotics use:** dual-channel emergency stops, dual-channel safe torque off (STO) inputs on servo drives, two-OSSD outputs of safety laser scanners and light curtains, dual-channel guard door switches.

### 1oo2D Architecture

1oo2D is a 1oo2 structure with **diagnostics** that distinguish a failed channel from a healthy one.

- Under normal operation, either channel can trigger the safe state (1oo2 behavior).
- When diagnostics detect a fault in one channel, the system can continue with the healthy channel (as 1oo1) or move to the safe state, depending on the design.
- This improves availability because a detected single-channel fault does not necessarily cause a spurious trip.
- It is commonly implemented with two microcontrollers or dual-core lockstep processors that cross-check each other.

### 2oo2 Architecture

Two channels in a logical AND trip arrangement: both channels must command a trip for the system to trip.

- $HFT = 0$ for the safety function (a dangerous failure of either channel prevents the trip).
- High availability (spurious trips in one channel are masked), but lower safety than 1oo1:

$$PFD_{avg,2oo2} \approx \lambda_{DU}T_1$$

- It is generally used only where availability dominates and the safety integrity requirement is low, or as part of a combined arrangement.

### 2oo3 Architecture

**Structure:** three channels with majority voting. The safety function executes when at least two channels agree on a demand. One channel can fail in either direction (dangerous or safe) without defeating the system or causing a spurious trip.

- $HFT = 1$.
- It combines the safety of 1oo2 (tolerates one dangerous failure) with the availability of 2oo2 (tolerates one spurious failure).
- It costs three channels plus a voter.

**Simplified low-demand model with common cause:**

$$PFD_{avg,2oo3} \approx \left((1-\beta)\lambda_{DU}T_1\right)^2 + \beta\lambda_{DU}\frac{T_1}{2}$$

**Detailed IEC 61508-6 form (with diagnostics):**

$$PFD_{G,2oo3} = 6\left((1-\beta_D)\lambda_{DD} + (1-\beta)\lambda_{DU}\right)^2 t_{CE}\,t_{GE} + \beta_D\lambda_{DD}MTTR + \beta\lambda_{DU}\left(\frac{T_1}{2} + MTTR\right)$$

**High-demand/continuous model [simplified approximation]:**

$$PFH_{2oo3} \approx 3\left((1-\beta)\lambda_{DU}\right)^2 T_1 + \beta\lambda_{DU}$$

**Spurious trip rate [simplified approximation]:**

$$STR_{2oo3} \approx 6\lambda_S^2\cdot MTTR$$

This ignores common-cause contributions to spurious trips, which in practice typically dominate. The effective $\beta$ for a 2oo3 group is usually higher than for a 1oo2 group of the same channels, because IEC 61508-6 applies a MooN modification factor to $\beta$; verify the factors against the edition in use.

**Typical robotics use:** high-integrity sensing where both false stops and missed stops are costly, such as triple-redundant speed or position sensing, critical process cells, and teleoperated or medical robots with redundant sensor voting.

### Comparison

| Architecture | HFT | Dangerous failure needs | Spurious trip behavior | Relative PFD (same channels) | Relative availability | Relative cost |
| --- | --- | --- | --- | --- | --- | --- |
| 1oo1 | 0 | 1 channel | Any safe fault trips | Highest | Highest | Lowest |
| 1oo2 | 1 | 2 channels (or CCF) | Any safe fault trips | Low | Lower than 1oo1 | Medium |
| 2oo2 | 0 | 1 channel | Needs both channels to trip | Higher than 1oo1 | Highest | Medium |
| 1oo2D | 1 | 2 channels (or CCF) | Detected fault may not trip | Low | Better than 1oo2 | Medium-high |
| 2oo3 | 1 | 2 of 3 channels (or CCF) | Needs 2 channels to trip | Low (slightly higher than 1oo2) | High | Highest |

### State Transitions Under Fault (Degradation Strategies)

When diagnostics detect a failed channel in a voted architecture, the design must define how the voting degrades. Two conservative-versus-available choices exist:

- **Treat the failed channel as having voted trip:** this is safer, but increases spurious trips (2oo3 becomes 1oo2).
- **Bypass the failed channel:** this keeps availability, but reduces safety (2oo3 becomes 2oo2), so repair time limits and compensating measures are normally required.

```mermaid
flowchart TD
    A["Full 2oo3 (3 healthy channels)"] -->|"Detected fault, channel treated as trip vote"| B["Degraded 1oo2 (safer, more spurious trips)"]
    A -->|"Detected fault, channel bypassed"| C["Degraded 2oo2 (available, less safe)"]
    B -->|"Second detected fault"| D["Safe state (trip)"]
    C -->|"Second detected fault"| D
    B -->|"Repair within MTTR"| A
    C -->|"Repair within MTTR"| A
    C -->|"Bypass time limit exceeded"| D
```

For a 1oo2 or 1oo2D group, a detected fault similarly leads either to a trip (fail-safe) or to continued operation as 1oo1 for a limited time.

### Worked Example: PFDavg Comparison

**Assumptions (illustrative values, not from any datasheet):** $\lambda_{DU} = 1\times10^{-6}\,\text{h}^{-1}$, $T_1 = 8760$ h (1 year), $\beta = 5\%$, detected-failure contributions neglected for simplicity.

**Example**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class SafetyParams:
    lam_du: float   # dangerous undetected failure rate [1/h]
    t1: float       # proof test interval [h]
    beta: float     # common-cause factor (undetected failures)


def pfd_1oo1(p: SafetyParams) -> float:
    return p.lam_du * p.t1 / 2


def pfd_1oo2(p: SafetyParams) -> float:
    independent = ((1 - p.beta) * p.lam_du * p.t1) ** 2 / 3
    common_cause = p.beta * p.lam_du * p.t1 / 2
    return independent + common_cause


def pfd_2oo2(p: SafetyParams) -> float:
    return p.lam_du * p.t1


def pfd_2oo3(p: SafetyParams) -> float:
    independent = ((1 - p.beta) * p.lam_du * p.t1) ** 2
    common_cause = p.beta * p.lam_du * p.t1 / 2
    return independent + common_cause


def sil_band(pfd: float) -> str:
    if 1e-5 <= pfd < 1e-4:
        return "SIL 4 band"
    if 1e-4 <= pfd < 1e-3:
        return "SIL 3 band"
    if 1e-3 <= pfd < 1e-2:
        return "SIL 2 band"
    if 1e-2 <= pfd < 1e-1:
        return "SIL 1 band"
    return "outside SIL 1-4 bands"


if __name__ == "__main__":
    params = SafetyParams(lam_du=1e-6, t1=8760.0, beta=0.05)
    for name, fn in [("1oo1", pfd_1oo1), ("1oo2", pfd_1oo2),
                     ("2oo2", pfd_2oo2), ("2oo3", pfd_2oo3)]:
        v = fn(params)
        print(f"{name}: PFDavg = {v:.3e}  RRF = {1 / v:,.0f}  ({sil_band(v)})")
```

**Output**

```text
1oo1: PFDavg = 4.380e-03  RRF = 228  (SIL 2 band)
1oo2: PFDavg = 2.421e-04  RRF = 4,130  (SIL 3 band)
2oo2: PFDavg = 8.760e-03  RRF = 114  (SIL 2 band)
2oo3: PFDavg = 2.883e-04  RRF = 3,469  (SIL 3 band)
```

(RRF is the risk reduction factor, $1/PFD_{avg}$. Values are rounded; exact printed digits may differ slightly by floating-point formatting.)

**Interpretation**

- Both redundant architectures improve PFDavg by roughly a factor of 15 over 1oo1 in this example.
- With $\beta = 5\%$, the common-cause term $\beta\lambda_{DU}T_1/2 = 2.19\times10^{-4}$ dominates both redundant results. The independent-failure term is only about $2.3\times10^{-5}$ for 1oo2 and $6.9\times10^{-5}$ for 2oo3.
- With $\beta = 0$, the results would be about $2.56\times10^{-5}$ (1oo2) and $7.67\times10^{-5}$ (2oo3). This shows that redundancy benefits are limited by common-cause failures, not by the number of channels.
- The PFDavg band alone does not grant a SIL claim. Architectural constraints (SFF/HFT), systematic capability, and the sensor, logic, and final element subsystems all have to be assessed together.

### Architectural Constraints (IEC 61508-2, Route 1H)

Beyond probabilistic targets, IEC 61508 limits the maximum SIL claimable by a subsystem based on its **HFT**, **SFF**, and **type**:

- **Type A:** simple components with well-defined failure modes, fully known behavior, and sufficient field-failure data.
- **Type B:** complex components (for example, microcontrollers, ASICs) where failure behavior is not fully known.

**Maximum SIL claimable, Type A subsystem**

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | SIL 3 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 4 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 4 |
| ≥ 99% | SIL 3 | SIL 4 | SIL 4 |

**Maximum SIL claimable, Type B subsystem**

| SFF | HFT 0 | HFT 1 | HFT 2 |
| --- | --- | --- | --- |
| < 60% | Not allowed | SIL 1 | SIL 2 |
| 60% to < 90% | SIL 1 | SIL 2 | SIL 3 |
| 90% to < 99% | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99% | SIL 3 | SIL 4 | SIL 4 |

**Key consequences**

- A 1oo1 Type B subsystem (for example, a single microcontroller) needs high SFF (high diagnostic coverage) to reach SIL 2 or SIL 3.
- 1oo2 and 2oo3 raise the architectural ceiling by one step because $HFT = 1$ in both.
- Route 2H is an alternative in IEC 61508-2 that uses proven-in-use failure data and allows a reduced HFT under defined conditions. It requires substantial statistical evidence and is not a shortcut.

### Mapping to Machinery Safety Standards

Machinery and robot safety standards express the same ideas with different vocabulary.

**ISO 13849-1 (Performance Level, PL a to e)**

| Category | Structure | Closest MooN analogue | Key attributes |
| --- | --- | --- | --- |
| B / 1 | Single channel, basic or well-tried components | 1oo1 | Relies on component quality |
| 2 | Single functional channel plus a periodic test channel | 1oo1 with test (1oo1D-like) | Test rate and test reliability matter |
| 3 | Dual channel, single fault does not lose the safety function | 1oo2 with diagnostics | Some faults may go undetected (accumulation possible) |
| 4 | Dual channel, high DC, accumulation of faults does not lose the function | 1oo2 with high-coverage diagnostics | Very high DC (≥ 99% DCavg) |

PL is determined from category, $MTTF_d$ per channel (low: 3 to <10 years, medium: 10 to <30 years, high: 30 to 100 years), $DC_{avg}$ (none <60%, low 60% to <90%, medium 90% to <99%, high ≥99%), and common-cause failure measures (the standard requires a minimum score of 65 points on its CCF checklist for Categories 2, 3, 4).

| PL | PFH per hour |
| --- | --- |
| a | $\ge10^{-5}$ to $<10^{-4}$ |
| b | $\ge3\times10^{-6}$ to $<10^{-5}$ |
| c | $\ge10^{-6}$ to $<3\times10^{-6}$ |
| d | $\ge10^{-7}$ to $<10^{-6}$ |
| e | $\ge10^{-8}$ to $<10^{-7}$ |

**IEC 62061:** basic subsystem architectures A (1oo1 without diagnostics), B (1oo2 without diagnostics), C (1oo1 with diagnostics), and D (1oo2 with diagnostics). Later editions generalize this vocabulary, so confirm against the edition applied.

**Industrial robot standards:** ISO 10218-1 and ISO 10218-2 (and ISO 13849-1 as referenced) typically require safety-related control functions of robots to meet PL d with Category 3 architecture, unless a risk assessment justifies otherwise. Verify against the edition in force for your product.

### Robotics and Automation Applications

```mermaid
flowchart LR
    E1["E-stop contact 1"] --> SC["Safety controller (dual-channel, cross-monitoring)"]
    E2["E-stop contact 2"] --> SC
    SC -->|"STO channel 1"| D1["Drive gate driver 1"]
    SC -->|"STO channel 2"| D2["Drive gate driver 2"]
    D1 --> M["Motor torque removed"]
    D2 --> M
```

Typical patterns:

- **Safe torque off (STO, IEC 61800-5-2):** most servo drives expose two independent STO inputs. Both must be de-energized to enable torque, and removing either removes torque. The drive therefore implements a 1oo2 trip structure for STO.
- **Dual-channel emergency stop:** two contacts with cross-monitoring and test pulses detect short circuits and stuck contacts. This is a 1oo2 structure with diagnostics.
- **Safety laser scanners and light curtains:** two redundant output signal switching devices (OSSDs) with internal cross-checking are standard, a 1oo2D-like internal structure.
- **Safety PLCs and controllers:** dual-processor or dual-core lockstep architectures with mutual comparison (1oo2D). Some vendors offer 2oo3 triple modular redundancy (TMR) CPUs for high-availability critical processes.
- **Safe encoders and joint position or speed monitoring:** two independent measurement principles (for example, resolver plus optical encoder) compared by the safety controller to detect drift or failure.
- **High-availability scenarios:** 2oo3 is used where nuisance stops are very costly (continuous production lines, hazardous process cells, redundant sensing in teleoperated or surgical robots) and where cost and complexity of a third channel are justified.

### Software Implementation Patterns

**Example: 2oo3 Boolean voter with disagreement flags and analog mid-value select (C++)**

```cpp
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>

struct VoteResult {
    bool trip;                      // majority decision (true = demand safe state)
    std::array<bool, 3> dissenter;  // true if that channel disagrees with the majority
};

// 2oo3 majority vote for a de-energize-to-trip (fail-safe) function.
constexpr VoteResult vote2oo3(bool a, bool b, bool c) noexcept {
    const bool trip = (a && b) || (a && c) || (b && c);
    return {trip, {a != trip, b != trip, c != trip}};
}

// Mid-value (median) select for three analog channels.
inline float midValueSelect(float a, float b, float c) noexcept {
    return std::max(std::min(a, b), std::min(std::max(a, b), c));
}

// Tracks persistent deviation of each analog channel from the median.
class AnalogChannelMonitor {
public:
    AnalogChannelMonitor(float tolerance, uint32_t maxMismatchCycles)
        : tol_(tolerance), maxCycles_(maxMismatchCycles) {}

    // Returns the voted value and updates per-channel fault flags.
    float update(const std::array<float, 3>& in) {
        const float mid = midValueSelect(in[0], in[1], in[2]);
        for (size_t i = 0; i < 3; ++i) {
            if (std::fabs(in[i] - mid) > tol_) {
                if (++mismatch_[i] >= maxCycles_) faulty_[i] = true;
            } else {
                mismatch_[i] = 0;
            }
        }
        return mid;
    }

    bool channelFaulty(size_t i) const noexcept { return faulty_[i]; }

private:
    float tol_;
    uint32_t maxCycles_;
    std::array<uint32_t, 3> mismatch_{};
    std::array<bool, 3> faulty_{};
};
```

**Example: 1oo2 cross-comparison monitor (C++)**

```cpp
#include <cmath>
#include <cstdint>

enum class SafetyAction { Continue, SafeState };

class CrossCompare1oo2 {
public:
    CrossCompare1oo2(float tolerance, uint32_t maxMismatchCycles)
        : tol_(tolerance), maxCycles_(maxMismatchCycles) {}

    // Called every safety cycle with both channels' measurements.
    SafetyAction step(float ch1, float ch2) {
        if (latched_) return SafetyAction::SafeState;
        if (std::fabs(ch1 - ch2) > tol_) {
            if (++mismatch_ >= maxCycles_) latched_ = true;  // latch, require manual reset
        } else {
            mismatch_ = 0;
        }
        return latched_ ? SafetyAction::SafeState : SafetyAction::Continue;
    }

private:
    float tol_;
    uint32_t maxCycles_;
    uint32_t mismatch_ = 0;
    bool latched_ = false;
};
```

**Implementation guidance**

- The **voter and comparator are themselves single points of failure.** Their failure rates and diagnostics must be included in the analysis, and they are frequently implemented in hardware or with independent diagnostic measures.
- Evaluate comparison tolerance and debounce time against sensor noise, sampling skew between channels, and the process safety time (the time within which the safe state must be reached).
- Latch detected faults and require a deliberate reset, so intermittent faults cannot silently mask themselves.
- Run the safety functions in a separately partitioned execution context with its own watchdog and memory protection. Safety certification of the code (for example, to IEC 61508-3 or ISO 13849-1 software requirements) requires a controlled development process beyond this illustration.
- The example code is illustrative. Behavior and timing guarantees depend on the real-time platform, compiler, and hardware, and safety-critical code must be verified on the target.

### Common-Cause and Systematic Failures

Redundancy primarily addresses **random hardware failures**. It does not by itself address **systematic failures** (specification errors, software bugs, design flaws), which affect identical channels simultaneously.

**Common-cause sources**

- Shared power supply or ground reference.
- Shared clock source or shared firmware image.
- Same-cable routing and connectors, common EMI exposure.
- Same environment (temperature, vibration, contamination).
- Same maintenance or calibration error applied to all channels.

**Mitigation strategies**

- **Diversity:** use different hardware, different suppliers, different sensing principles, or different software implementations (diverse programming or N-version programming where justified).
- **Physical and electrical separation:** separate cable routes, separate power rails with independent monitoring, independent watchdogs.
- **Staggered testing and maintenance:** avoid performing identical actions on all channels simultaneously.
- **Environmental and EMC robustness:** design margins, shielding, derating.
- **Scoring for $\beta$:** IEC 61508-6 Annex D provides a checklist-based method; ISO 13849-1 provides a points-based CCF measure. Values chosen without justification are a frequent audit finding.

### Design Pitfalls

- **Counting redundant channels without independence:** two identical channels on one board with a shared clock and supply may deserve a high $\beta$ and are not a true 1oo2.
- **Ignoring the voter:** system PFD includes the voter, input stage, and output stage. The sensor, logic solver, and final element are each analyzed separately and combined.
- **Neglecting proof test coverage:** the formulas above assume proof tests reveal all $\lambda_{DU}$ failures. Imperfect proof tests leave residual undetected failures that accumulate over the mission time.
- **Unlimited bypass time in degraded modes:** a 2oo3 system running as 2oo2 for months silently loses its safety advantage.
- **Underestimating spurious trips:** a 1oo2 architecture for safety may double the nuisance stop rate, which in turn can drive operators to defeat safety devices.
- **Confusing notation:** conventions for MooN differ across industries (some texts use $M$ for the number needed to trip). Always state whether the voting is expressed in terms of the safety function or trip action, and write the vote logic explicitly.
- **Using the SIL band from PFD alone:** the architectural constraints, systematic capability, and diagnostics must all support the claimed SIL/PL.

### Verification and Validation Checklist

- Failure Modes, Effects, and Diagnostic Analysis (FMEDA) per channel to produce $\lambda_{DU}$, $\lambda_{DD}$, $\lambda_S$ and DC.
- Calculation of PFDavg or PFH for the chosen architecture, with documented assumptions for $\beta$, $T_1$, MTTR, and proof test coverage.
- Fault injection tests: stuck-at, open and short circuits, drift, loss of communication, and loss of power on each channel, verifying the system reaches the safe state within the process safety time.
- Voter tests: all input combinations for the truth table, including disagreement and degradation transitions.
- Periodic proof test procedure that exercises every dangerous failure mode not covered by online diagnostics.
- Independent assessment appropriate to the target SIL/PL.

**Key Points**

- A channel is an independent safety signal path. MooN notation expresses how many channels are needed for the safety function, and $HFT = N - M$.
- 1oo1 is simplest but has no fault tolerance. 1oo2 improves safety and tolerates one dangerous fault but doubles spurious trips. 2oo3 tolerates one dangerous or one safe fault, combining safety and availability at higher cost.
- With realistic common-cause factors, the $\beta$ term, not the number of channels, usually dominates the achieved PFD or PFH.
- SIL and PL claims require agreement of probabilistic targets, architectural constraints (SFF and HFT), systematic capability, and diagnostics.
- Redundancy mitigates random hardware faults, not systematic faults. Diversity and independence are needed to address common-cause and systematic failures.
- The voter, comparator, and shared resources are single points of failure and must be explicitly analyzed.

**Conclusion**

Choosing between 1oo1, 1oo2, and 2oo3 is a trade-off among safety integrity, availability, complexity, and cost. In robotics, 1oo2 (often with diagnostics, 1oo2D) is the dominant pattern for safe torque off, emergency stops, and sensing devices, while 2oo3 is reserved for situations where both missed demands and nuisance stops are expensive. In all cases, the credibility of the architecture rests on demonstrated channel independence, diagnostic coverage, realistic common-cause assessment, and tested degradation behavior.

**Related Topics**

- Failure Modes, Effects, and Diagnostic Analysis (FMEDA)
- Diagnostic Coverage (DC) and Safe Failure Fraction (SFF) calculation
- Common-cause failure (CCF) modeling and the beta-factor
- Safety Integrity Level (SIL) and Performance Level (PL) determination
- Proof testing strategies and imperfect proof test coverage
- Safe torque off (STO) and safety-rated monitored stop implementation
- Lockstep processors and dual-core safety MCU architectures
- Triple Modular Redundancy (TMR) and N-version programming
- Markov models for MooN reliability and availability analysis
- Safety PLC and safety bus protocols (for example, PROFIsafe, CIP Safety, FSoE)
- Process safety time and safe-state timing analysis
- Systematic capability and safety software development lifecycle (IEC 61508-3)