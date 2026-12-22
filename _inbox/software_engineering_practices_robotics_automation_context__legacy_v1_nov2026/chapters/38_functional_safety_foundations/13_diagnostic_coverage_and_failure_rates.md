## Diagnostic Coverage and Failure Rates


### Overview

In functional safety, the probability that a safety function fails is driven by the **failure rates** of its components and by how many of the dangerous failures are caught by **diagnostics** before they can cause harm. Failure rates are classified by their effect on the safety function and by whether diagnostics reveal them. **Diagnostic Coverage (DC)** quantifies the fraction of dangerous failures revealed by automatic diagnostics. Together, these quantities feed the Safe Failure Fraction (SFF), the PFDavg or PFH calculation, and the architectural constraints used to claim a Safety Integrity Level (SIL) or Performance Level (PL).

This topic covers failure rate fundamentals, the failure mode classification, DC and SFF definitions and calculations, FMEDA, diagnostic techniques for robotics and automation hardware and software, the effect of diagnostics on PFD/PFH, and implementation patterns.

### Failure Rate Fundamentals

**Key Points**

- **Failure rate ($\lambda$):** the conditional frequency of failure per unit time for a component that has survived until time $t$. For electronic components in the useful-life period it is usually modeled as constant.
- **Constant failure rate model:** with constant $\lambda$, reliability follows an exponential distribution:

$$R(t) = e^{-\lambda t}$$

- **MTTF (mean time to failure)** for non-repairable items:

$$MTTF = \frac{1}{\lambda}$$

- **FIT (failures in time):** $1\ \text{FIT} = 1$ failure per $10^9$ device-hours, so $\lambda = 10^{-9}\,\text{FIT}\ \text{h}^{-1}$ per FIT.
- **MTBF** applies to repairable items and includes repair time: $MTBF = MTTF + MTTR$.
- **Bathtub curve:** infant mortality (decreasing rate), useful life (approximately constant rate), and wear-out (increasing rate). Constant-rate models are valid only within the useful-life period, so components must be replaced before wear-out. [Inference] Electromechanical parts such as relays, contactors, and brakes are better characterized by cycle-based wear-out models (for example, $B_{10}$ values) than by a constant time-based $\lambda$.

**Sources of failure rate data**

| Source | Notes |
| --- | --- |
| IEC 61709 / IEC TR 62380 | Reference conditions and stress models for electronic components |
| SN 29500 (Siemens) | Widely used component failure rate database |
| MIL-HDBK-217F | Legacy parts-count and parts-stress methods; no longer maintained, results tend to be conservative |
| FIDES | Reliability methodology that includes process and mission-profile factors |
| exida / SERH, OREDA | Compiled field data, common for process and electromechanical components |
| Manufacturer FMEDA reports and datasheets | Preferred for certified safety components |
| ISO 13849-1 Annex C and D | Typical $MTTF_d$ and $B_{10d}$ values for mechanical, pneumatic, hydraulic, and electromechanical components |

Failure rates are strongly temperature, voltage, and environment dependent, so the mission profile used to derive $\lambda$ must match the application. Values from different sources can differ by large factors, and the source must be documented.

### Failure Mode Classification

Each failure of a component is classified by its effect on the safety function and by whether it is detected.

```mermaid
flowchart TD
    L["Total failure rate λ"] --> S["Safe failures λS"]
    L --> D["Dangerous failures λD"]
    L --> NE["No effect failures"]
    S --> SD["Safe detected λSD"]
    S --> SU["Safe undetected λSU"]
    D --> DD["Dangerous detected λDD"]
    D --> DU["Dangerous undetected λDU"]
```

**Definitions**

- **Safe failure ($\lambda_S$):** a failure that does not prevent the safety function from being performed. It either leaves the function unaffected or places the system in the safe state (spurious trip).
- **Dangerous failure ($\lambda_D$):** a failure that has the potential to put the safety function in a failure-to-function state.
- **Detected (D):** revealed by automatic online diagnostics, typically leading to a defined reaction (safe state, alarm, switch to a redundant channel).
- **Undetected (U):** not revealed by online diagnostics. It is revealed only by a proof test, by a real demand, or never.
- **No effect / no part failures:** failures that do not affect the safety function. Under IEC 61508 they are excluded from the SFF calculation.

The totals are:

$$\lambda_S = \lambda_{SD} + \lambda_{SU}, \qquad \lambda_D = \lambda_{DD} + \lambda_{DU}$$



$$\lambda_{total} = \lambda_S + \lambda_D$$

**Failure mode distribution example (illustrative):** a relay output stage with failure modes "contacts welded" (dangerous for a de-energize-to-trip function), "contacts fail open" (safe), and "contacts fail to close on energize" (safe for a fail-safe trip, but a nuisance fault). Mapping each mode to a safe or dangerous class depends on the safety function, not only on the component, so the same component can have different classifications in different applications.

### Diagnostic Coverage (DC)

**Definition**

$$DC = \frac{\lambda_{DD}}{\lambda_D} = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

From this definition:

$$\lambda_{DD} = DC \cdot \lambda_D, \qquad \lambda_{DU} = (1 - DC)\,\lambda_D$$

DC is a property of the combination of **component, failure modes, and diagnostic measure**. It is not a property of a component alone. The same microcontroller has different DC depending on which diagnostics (lockstep, memory tests, watchdog) are implemented and on the safety function being performed.

**DC levels**

| DC Class (ISO 13849-1) | DC range |
| --- | --- |
| None | < 60% |
| Low | 60% to < 90% |
| Medium | 90% to < 99% |
| High | ≥ 99% |

IEC 61508 and IEC 62061 use the same numerical ranges for low, medium, and high DC, with IEC 61508-2 Annex C and ISO 13849-1 Annex E listing the **maximum DC claimable** for specific measures (for example, up to 99% for some comparison-based methods, and up to 60% for simple plausibility checks). Check the table in the edition applied.

**DCavg (ISO 13849-1):** when a channel contains several parts with different diagnostics, the average DC is weighted by $MTTF_d$:

$$DC_{avg} = \frac{\dfrac{DC_1}{MTTF_{d,1}} + \dfrac{DC_2}{MTTF_{d,2}} + \cdots + \dfrac{DC_N}{MTTF_{d,N}}}{\dfrac{1}{MTTF_{d,1}} + \dfrac{1}{MTTF_{d,2}} + \cdots + \dfrac{1}{MTTF_{d,N}}}$$

Parts with a low $MTTF_d$ (high dangerous failure rate) dominate the average. A high-DC component cannot compensate for an unmonitored, unreliable component.

### Safe Failure Fraction (SFF)

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D} = 1 - \frac{\lambda_{DU}}{\lambda_S + \lambda_D}$$

SFF is the fraction of all relevant failures that either are safe or are detected dangerous failures. It is used with the **Hardware Fault Tolerance (HFT)** and subsystem type (Type A or Type B) to determine the maximum SIL claimable under Route 1H of IEC 61508-2.

**Important consequences**

- SFF can be raised by **increasing the safe failure share** (for example, designing a component so that most of its failures cause a trip), even without any diagnostics. This is legitimate but usually increases spurious trips.
- DC and SFF are different metrics. A subsystem can have a high SFF but low DC if most of its failures are safe by design.
- SFF is a *structural* metric, not a probabilistic one. A high SFF does not by itself prove that the PFD or PFH target is met.

**Maximum SIL (reference, Route 1H)**

| SFF | Type A, HFT 0 | Type A, HFT 1 | Type B, HFT 0 | Type B, HFT 1 |
| --- | --- | --- | --- | --- |
| < 60% | SIL 1 | SIL 2 | Not allowed | SIL 1 |
| 60% to < 90% | SIL 2 | SIL 3 | SIL 1 | SIL 2 |
| 90% to < 99% | SIL 3 | SIL 4 | SIL 2 | SIL 3 |
| ≥ 99% | SIL 3 | SIL 4 | SIL 3 | SIL 4 |

### Worked Example: Computing DC, SFF, and Rates

**Assumptions (illustrative values, not taken from any datasheet):** a position-sensing subsystem with $\lambda_{total} = 1000$ FIT, where 40% of failures are safe, 60% dangerous, and diagnostics detect 90% of dangerous failures and 50% of safe failures.

Compute:

- $\lambda_S = 400$ FIT, with $\lambda_{SD} = 200$ FIT and $\lambda_{SU} = 200$ FIT
- $\lambda_D = 600$ FIT, with $\lambda_{DD} = 540$ FIT and $\lambda_{DU} = 60$ FIT
- $DC = \dfrac{540}{600} = 90\%$
- $SFF = \dfrac{400 + 540}{1000} = 94\%$

**Example**

```python
from dataclasses import dataclass

FIT = 1e-9  # 1 FIT = 1e-9 failures per hour


@dataclass(frozen=True)
class FailureRates:
    """Failure rates per hour, split by effect and detectability."""
    lam_sd: float
    lam_su: float
    lam_dd: float
    lam_du: float

    @property
    def lam_s(self) -> float:
        return self.lam_sd + self.lam_su

    @property
    def lam_d(self) -> float:
        return self.lam_dd + self.lam_du

    @property
    def lam_total(self) -> float:
        return self.lam_s + self.lam_d

    @property
    def dc(self) -> float:
        return self.lam_dd / self.lam_d if self.lam_d else 0.0

    @property
    def sff(self) -> float:
        return (self.lam_s + self.lam_dd) / self.lam_total


def from_split(total_fit: float, safe_frac: float,
               dc_dangerous: float, dc_safe: float) -> FailureRates:
    total = total_fit * FIT
    lam_s = total * safe_frac
    lam_d = total - lam_s
    return FailureRates(
        lam_sd=lam_s * dc_safe,
        lam_su=lam_s * (1 - dc_safe),
        lam_dd=lam_d * dc_dangerous,
        lam_du=lam_d * (1 - dc_dangerous),
    )


if __name__ == "__main__":
    fr = from_split(total_fit=1000, safe_frac=0.40,
                    dc_dangerous=0.90, dc_safe=0.50)
    print(f"lambda_S  = {fr.lam_s / FIT:7.1f} FIT")
    print(f"lambda_D  = {fr.lam_d / FIT:7.1f} FIT")
    print(f"lambda_DD = {fr.lam_dd / FIT:7.1f} FIT")
    print(f"lambda_DU = {fr.lam_du / FIT:7.1f} FIT")
    print(f"DC  = {fr.dc:.1%}")
    print(f"SFF = {fr.sff:.1%}")
```

**Output**

```text
lambda_S  =   400.0 FIT
lambda_D  =   600.0 FIT
lambda_DD =   540.0 FIT
lambda_DU =    60.0 FIT
DC  = 90.0%
SFF = 94.0%
```

**Interpretation:** the subsystem has $DC = 90\%$ (right at the boundary of "medium" under the ISO 13849-1 ranges, which are lower-bound inclusive, so exactly 90% is classed as medium) and $SFF = 94\%$. If it is a Type B subsystem with HFT 0, Route 1H would permit up to SIL 2; with HFT 1 (for example, a 1oo2 arrangement), up to SIL 3. These are architectural ceilings only, and the PFD or PFH target and systematic capability must also be satisfied.

### FMEDA (Failure Modes, Effects, and Diagnostic Analysis)

FMEDA is the standard method for producing $\lambda_{SD}$, $\lambda_{SU}$, $\lambda_{DD}$, $\lambda_{DU}$, DC, and SFF. It extends FMEA with failure rates and diagnostic effectiveness.

**Procedure**

1. **Define the safety function and safe state.** Failure classification depends on this.
2. **Decompose** the subsystem into components (or functional blocks, where permitted).
3. **List failure modes per component** (for example, resistor: open, short, drift; capacitor: short, open; MCU: stuck-at in registers, RAM bit flips, clock failure, ADC error).
4. **Assign a failure rate** per component from an accepted source, and a **failure mode distribution** (percentages that sum to 100% per component).
5. **Classify each mode:** safe or dangerous, and no-effect where justified.
6. **Assign diagnostics and their coverage** for each dangerous (and safe) mode, with justification from a standard table or from test evidence.
7. **Sum** into $\lambda_{SD}$, $\lambda_{SU}$, $\lambda_{DD}$, $\lambda_{DU}$.
8. **Compute** DC, SFF, and feed results into the PFD/PFH model.

```mermaid
flowchart LR
    A["Safety function and safe state"] --> B["Component and failure mode list"]
    B --> C["Failure rate and mode distribution"]
    C --> D["Classify: safe or dangerous"]
    D --> E["Assign diagnostics and coverage"]
    E --> F["Aggregate λSD, λSU, λDD, λDU"]
    F --> G["DC, SFF, PFD or PFH"]
```

**FMEDA table example (illustrative):**

| Component | $\lambda$ (FIT) | Failure mode | Mode share | Class | Diagnostic | Coverage | $\lambda_{DD}$ (FIT) | $\lambda_{DU}$ (FIT) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Sense resistor | 10 | Open | 40% | Dangerous | ADC range check | 90% | 3.6 | 0.4 |
| Sense resistor | 10 | Drift | 60% | Dangerous | Cross-comparison | 99% | 5.94 | 0.06 |
| ADC | 50 | Stuck output | 50% | Dangerous | Dual-channel compare | 99% | 24.75 | 0.25 |
| ADC | 50 | Gain error | 50% | Dangerous | Reference check | 60% | 15.0 | 10.0 |

**Notes**

- Component-level FMEDA is the most rigorous. Block-level (functional) analysis is acceptable in specific cases such as complex ICs when vendor data is available.
- The failure mode distribution is as important as the failure rate itself. Optimistic distributions inflate SFF.
- Diagnostic coverage claims must be traceable to a standard table (such as IEC 61508-2 Annex A tables or ISO 13849-1 Annex E) or to fault injection evidence.
- Modern tools (for example, commercial FMEDA tools, and spreadsheets under version control) automate the roll-up. Whatever the tool, the inputs and assumptions are part of the safety case.

### Diagnostic Techniques

Diagnostics are classified by what they test and when.

**Coverage dimensions**

- **Online (runtime) diagnostics:** run during normal operation, continuously or periodically. They contribute to DC.
- **Startup (power-on) diagnostics:** run once at boot or at defined restart points.
- **Offline diagnostics and proof tests:** run when the function is taken out of service. They address $\lambda_{DU}$ (via the proof test interval) and are not counted as DC.

**Diagnostic test interval** ($T_2$): the interval between online tests. It must be short enough that a detected fault leads to the safe state within the **process safety time** (the time in which a hazard can develop). A diagnostic that runs too infrequently does not provide meaningful coverage for fast hazards.

**Techniques by subsystem (robotics and automation context)**

| Subsystem | Technique | Typical purpose | Typical claimable coverage class |
| --- | --- | --- | --- |
| Digital inputs | Test pulses on switch lines | Detect cross-faults, shorts to supply | Medium to high |
| Digital inputs | Two-channel comparison (discrepancy time) | Detect stuck contacts, welded contacts | High |
| Digital outputs | Readback of output state | Detect stuck output, shorted switch | Medium to high |
| Digital outputs | Dynamic switch-off test of safety relay or contactor feedback | Detect welded contacts | High |
| Analog inputs | Plausibility and range checks | Detect open or short | Low to medium |
| Analog inputs | Redundant measurement, cross-comparison | Detect drift, offset, gain error | High |
| Encoders / resolvers | Sin²+cos² amplitude monitoring | Detect signal degradation and wire break | Medium |
| Encoders / resolvers | Dual diverse sensors (for example, resolver plus optical) with comparison | Detect single-sensor faults | High |
| CPU | Lockstep cores with comparator | Detect transient and permanent CPU faults | High |
| CPU | Software self-test (instruction set and register tests) | Detect permanent CPU faults | Low to medium |
| Volatile memory | ECC (SEC-DED) | Detect and correct bit errors | High (for single-bit and multi-bit detection) |
| Volatile memory | Periodic March tests | Detect stuck-at and coupling faults | Medium to high |
| Non-volatile memory | CRC over program image at startup and periodically | Detect corruption | High |
| Clock | Independent clock monitor, window watchdog | Detect frequency drift and stop | Medium to high |
| Program flow | Window watchdog with sequence (logical) monitoring | Detect timing and sequence errors | Medium to high |
| Power supply | Over- and under-voltage monitors | Detect supply faults | Medium to high |
| Communication | CRC, sequence number, timeout, and authentication (safety protocol) | Detect corruption, repetition, loss, delay, insertion, masquerade | High (via black-channel protocol) |
| Actuators / brakes | Brake test (motor torque against engaged brake) | Detect brake wear or failure | Medium to high |
| Final element (STO) | Feedback signal monitoring of both channels | Detect stuck STO path | Medium to high |

The "claimable coverage class" column is a general guide. The actual maximum claim comes from the standard's table for the technique and requires evidence that the diagnostic has the effectiveness assumed.

### Effect of Diagnostics on PFD and PFH

Diagnostics convert $\lambda_{DU}$ into $\lambda_{DD}$, and each detected dangerous failure is handled by a reaction (typically trip or repair). The contribution to PFD or PFH differs between the two.

**Low-demand mode (PFDavg), 1oo1 simplified:**

$$PFD_{avg} \approx \lambda_{DU}\frac{T_1}{2} + \lambda_{DD}\cdot MTTR$$

The first term is the undetected failure contribution (revealed by the proof test at interval $T_1$). The second term is the unavailability while a detected failure is being repaired, which applies only if the system does not go to a safe state on detection.

**High-demand and continuous mode (PFH), 1oo1 simplified:**

$$PFH \approx \lambda_{DU}$$

Detected failures do not contribute to PFH in a 1oo1 system when the reaction to a detection reaches the safe state within the process safety time. If the diagnostic reaction is too slow, detected failures may still contribute, and the system must be analyzed with the diagnostic test interval and reaction time included.

**Effect of DC on the dangerous undetected rate:**

$$\lambda_{DU} = (1 - DC)\,\lambda_D$$

Because of this multiplicative structure, DC improvements show diminishing returns in absolute terms but large returns in relative terms near the top of the range:

| DC | $\lambda_{DU}$ as a share of $\lambda_D$ |
| --- | --- |
| 60% | 40% |
| 90% | 10% |
| 99% | 1% |
| 99.9% | 0.1% |

Going from 90% to 99% DC reduces $\lambda_{DU}$ by a factor of 10, which is typically a greater safety gain than doubling the proof test frequency.

**Illustrative comparison:** for $\lambda_D = 600\ \text{FIT}$ and $T_1 = 8760\ \text{h}$ in a 1oo1 low-demand estimate (MTTR term neglected):

| DC | $\lambda_{DU}$ (FIT) | $PFD_{avg} \approx \lambda_{DU} T_1 / 2$ |
| --- | --- | --- |
| 0% | 600 | $2.63\times10^{-3}$ |
| 60% | 240 | $1.05\times10^{-3}$ |
| 90% | 60 | $2.63\times10^{-4}$ |
| 99% | 6 | $2.63\times10^{-5}$ |

**ISO 13849-1 view:** PL depends on the combination of category, $MTTF_d$ per channel, $DC_{avg}$, and common-cause measures. Higher DC allows a lower $MTTF_d$ or a simpler structure to reach the same PL, which is why dual-channel Category 3 and 4 structures with test pulses and cross-monitoring are standard in robot safety circuits.

### Dangerous Detected Failures and Reaction

A diagnostic is only effective if the **reaction** is correct and timely.

- The **reaction** is typically transition to the safe state (STO, safe stop category 1 or 2, de-energize outputs), signaling, and latching until a deliberate reset.
- The **fault reaction time** is the interval from fault occurrence to safe state. It equals the worst-case diagnostic test interval plus the detection and reaction latency:

$$T_{FRT} \le T_{PST}$$

where $T_{PST}$ is the process safety time.

- For channels operating in **degraded redundancy**, the system may continue with reduced diagnostics for a bounded time. The permitted duration is derived from the target PFH and is not arbitrary.
- The reaction path (the logic that turns detection into the safe state) is itself safety-related and must be included in the analysis.

```mermaid
flowchart TD
    F["Dangerous fault occurs"] --> W["Diagnostic test interval T2"]
    W --> DET{"Fault detected?"}
    DET -->|"Yes: lambda DD"| R["Reaction: safe state within process safety time"]
    DET -->|"No: lambda DU"| U["Fault remains latent"]
    U --> PT["Revealed by proof test T1 or by real demand"]
    R --> L["Latch fault, require repair and reset"]
```

### Systematic Capability, Common Cause, and Limits of Diagnostics

- **Diagnostics address random hardware failures.** They do not remove systematic faults (design, specification, or software errors), which are handled by process and development measures (for example, IEC 61508-3 for software and IEC 61508-2 for hardware design).
- **Common-cause failures** can defeat a diagnostic that shares a resource with the function it monitors (shared clock, shared supply, shared reference). A monitor should be independent of the monitored element or diverse from it.
- **Diagnostic failures:** the diagnostic circuit or software can itself fail. If it fails silently, claimed DC is lost. Techniques include self-testing of the monitor, redundancy of the monitor, or analysis of failures of the diagnostic as part of the FMEDA.
- **Diagnostic scope limits:** a diagnostic covers only the failure modes it can observe. For example, a CRC over a memory image does not detect a fault in the CRC calculation unit unless that unit is covered separately, and a watchdog does not detect wrong computation results that still arrive on time.
- **Latent faults in safety mechanisms** are a recognized issue in automotive-derived standards (ISO 26262 uses a *latent fault metric* alongside SPFM). It is worth borrowing as a concept for robotics even when the governing standard is IEC 61508 or ISO 13849-1. [Inference] Mobile and collaborative robots built on automotive-grade components may encounter safety manuals that report metrics in ISO 26262 terms (SPFM, LFM, PMHF), whose definitions differ from SFF and DC.

### Software Implementation Patterns

**Example: Online diagnostic scheduler with fault latching and reaction (C++)**

```cpp
#include <array>
#include <cstdint>
#include <functional>

enum class DiagResult : uint8_t { Pass, Fail };
enum class SafetyState : uint8_t { Run, SafeStateLatched };

struct DiagTest {
    const char* name;
    std::function<DiagResult()> run;   // bounded-time test
    uint32_t periodCycles;             // run every N safety cycles
    uint32_t failThreshold;            // consecutive failures before reaction
    uint32_t cycleCounter = 0;
    uint32_t failCounter = 0;
};

template <size_t N>
class DiagnosticScheduler {
public:
    explicit DiagnosticScheduler(std::array<DiagTest, N> tests,
                                 std::function<void()> enterSafeState)
        : tests_(std::move(tests)), enterSafeState_(std::move(enterSafeState)) {}

    // Call once per safety cycle from the safety task.
    SafetyState tick() {
        if (state_ == SafetyState::SafeStateLatched) return state_;

        for (auto& t : tests_) {
            if (++t.cycleCounter < t.periodCycles) continue;
            t.cycleCounter = 0;

            if (t.run() == DiagResult::Fail) {
                if (++t.failCounter >= t.failThreshold) {
                    state_ = SafetyState::SafeStateLatched;  // latch
                    enterSafeState_();                       // e.g., assert STO
                    break;
                }
            } else {
                t.failCounter = 0;
            }
        }
        return state_;
    }

    // Reset is permitted only through a deliberate, authorized action.
    void manualReset() { state_ = SafetyState::Run; }

private:
    std::array<DiagTest, N> tests_;
    std::function<void()> enterSafeState_;
    SafetyState state_ = SafetyState::Run;
};
```

**Example: CRC check of a program image region (C++)**

```cpp
#include <cstddef>
#include <cstdint>

// CRC-32 (IEEE 802.3 polynomial 0xEDB88320, reflected), bitwise implementation.
// A table-driven or hardware CRC unit is typically used in production.
uint32_t crc32(const uint8_t* data, size_t len, uint32_t crc = 0xFFFFFFFFu) {
    for (size_t i = 0; i < len; ++i) {
        crc ^= data[i];
        for (int b = 0; b < 8; ++b) {
            crc = (crc >> 1) ^ (0xEDB88320u & (~(crc & 1u) + 1u));
        }
    }
    return ~crc;
}

// Incremental check: verify one block per call to bound execution time.
struct FlashCrcChecker {
    const uint8_t* base;
    size_t totalLen;
    size_t blockLen;
    uint32_t expectedCrc;

    size_t offset = 0;
    uint32_t running = 0xFFFFFFFFu;

    // Returns true while healthy. Returns false when a full pass mismatches.
    bool stepOnce() {
        const size_t n = (offset + blockLen <= totalLen) ? blockLen : (totalLen - offset);
        running = ~crc32(base + offset, n, running);   // continue running CRC
        running = ~running;
        offset += n;
        if (offset < totalLen) return true;

        const bool ok = (~running == expectedCrc);
        offset = 0;
        running = 0xFFFFFFFFu;
        return ok;
    }
};
```

**Implementation guidance**

- Each diagnostic must have a **bounded worst-case execution time**, so the safety task meets its deadline.
- Diagnostic tests that read memory under test (for example, March tests) must preserve or restore memory content, and must not corrupt live safety data. Many designs run destructive tests only at startup.
- The diagnostic cycle must complete the full set of tests within the interval assumed by the DC claim. Document the **diagnostic test interval** and verify it with timing measurements on the target.
- Write the reaction path (for example, de-asserting STO signals) to be independent of the failed function wherever possible.
- Use **fault injection** (hardware-in-the-loop, software-implemented fault injection, or debugger-based register and memory corruption) to demonstrate that each diagnostic detects the faults it claims to cover.
- The example code is illustrative. Safety-critical software requires a controlled development process, static analysis, and target-based verification, and behavior and timing depend on compiler, hardware, and real-time platform.

### Proof Tests and Residual Undetected Failures

Diagnostics do not remove all dangerous failures. The remaining $\lambda_{DU}$ must be handled by **proof tests**.

- **Proof test coverage ($PTC$):** the fraction of $\lambda_{DU}$ that the proof test reveals. A perfect proof test has $PTC = 100\%$. Real tests are imperfect.
- **Imperfect proof test model (simplified):** the portion $(1 - PTC)\lambda_{DU}$ remains undetected over the mission time $T_M$, which increases the effective PFD:

$$PFD_{avg} \approx PTC\cdot\lambda_{DU}\frac{T_1}{2} + (1 - PTC)\cdot\lambda_{DU}\frac{T_M}{2}$$

- Where $T_M$ is the mission time or the time to complete replacement. [Inference] The formula is a first-order model, and more detailed treatments use Markov models.
- In robotics, proof tests include brake torque tests, safety input and output functional checks, STO path verification, safety scanner test objects, and comparison of redundant encoder readings across the full travel range.

### Verification and Validation Checklist

- Confirm the failure rate source, environmental conditions, and temperature profile used.
- Review the failure mode distribution for each component against the datasheet or manufacturer FMEDA.
- Trace every DC claim to a standard table entry or to documented test evidence.
- Verify that each diagnostic test interval is shorter than the allowable interval derived from the process safety time.
- Run fault injection campaigns that cover each claimed diagnostic and measure detection latency and reaction.
- Check that the diagnostic and reaction paths are independent enough to avoid common-cause defeat.
- Include the failure rates of the diagnostic elements themselves.
- Perform sensitivity analysis on $\lambda$, DC, and $\beta$, to show the margin to the target SIL or PL.
- Document proof test procedures with their assumed coverage and intervals.
- Obtain independent assessment appropriate to the target integrity level.

### Common Pitfalls

- **Treating DC as a property of the component alone:** it depends on the safety function, the failure modes considered, and the diagnostics implemented.
- **Claiming high DC on partial diagnostics:** a range check does not provide 99% DC on an analog input.
- **Inflating SFF through safe failure assumptions:** classifying a large share of failures as safe without justification overstates SFF.
- **Ignoring the diagnostic test interval:** a perfect diagnostic that runs once per hour does not protect against a hazard that develops in 100 ms.
- **Mixing units:** FIT versus per-hour rates, and time-based $MTTF_d$ (years) versus cycle-based $B_{10d}$ for electromechanical parts.
- **Counting diagnostics that share a failure with the function:** a watchdog fed from the same faulty clock cannot detect a clock failure.
- **Assuming proof tests are perfect:** unaddressed residual $\lambda_{DU}$ accumulates over the mission time.
- **Using generic failure rates for components under harsh conditions:** actual thermal and vibration environments in robot joints and mobile platforms can differ significantly from reference conditions.
- **Treating hardware metrics as proof of software integrity:** DC and SFF address random hardware faults, not software systematic faults.

**Key Points**

- Failures are classified as safe or dangerous and detected or undetected, giving $\lambda_{SD}$, $\lambda_{SU}$, $\lambda_{DD}$, and $\lambda_{DU}$.
- $DC = \lambda_{DD}/\lambda_D$ measures how many dangerous failures diagnostics reveal, and $\lambda_{DU} = (1 - DC)\lambda_D$.
- $SFF = (\lambda_S + \lambda_{DD})/(\lambda_S + \lambda_D)$ is a structural metric used with HFT and subsystem type to bound the claimable SIL.
- FMEDA is the standard method for producing these quantities, and its credibility depends on the accuracy of failure rates, mode distributions, and diagnostic coverage claims.
- Diagnostics are effective only if their test interval and reaction time fit within the process safety time.
- Diagnostics address random hardware faults. Systematic faults, common-cause failures, and failures of the diagnostics themselves need separate measures.
- Higher DC reduces $\lambda_{DU}$ multiplicatively, so moving from 90% to 99% DC has a large effect on PFD or PFH.

**Conclusion**

Diagnostic coverage and failure rates form the quantitative backbone of hardware safety integrity analysis. Accurate failure rates, a well-justified failure mode distribution, and diagnostics that are demonstrably effective and timely together determine $\lambda_{DU}$, which drives PFDavg or PFH and bounds the claimable SIL or PL through SFF and HFT. In robotics and automation, this translates into dual-channel inputs with test pulses, redundant encoders with cross-comparison, lockstep or self-tested processors, memory protection, monitored STO paths, and periodic brake tests, all backed by FMEDA records and fault injection evidence.

**Related Topics**

- Failure Modes, Effects, and Diagnostic Analysis (FMEDA) tooling and workflow
- Hardware Fault Tolerance (HFT) and architectural constraints (Route 1H and Route 2H)
- PFDavg and PFH calculation methods, including Markov models
- Common-cause failure modeling and the beta-factor
- Proof test design and imperfect proof test coverage
- ISO 13849-1 $MTTF_d$, $B_{10d}$, and $DC_{avg}$ calculation
- ISO 26262 hardware metrics (SPFM, LFM, PMHF) and their relation to SFF
- Process safety time and fault reaction time analysis
- Fault injection and safety verification on target hardware
- Safety-related software self-tests and lockstep architectures
- Safety communication protocols and black-channel diagnostics
- Reliability prediction standards (SN 29500, IEC TR 62380, FIDES)