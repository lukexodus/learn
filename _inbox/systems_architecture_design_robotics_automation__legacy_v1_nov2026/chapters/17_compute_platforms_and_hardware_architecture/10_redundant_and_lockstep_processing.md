## Redundant and Lockstep Processing


### Overview

Robots and automated machines increasingly operate near people, at high speed, with high stored energy. A single undetected computational fault (a flipped register bit, a stuck output, a corrupted sensor sample) can command an unsafe motion. **Redundancy** adds resources beyond the minimum needed for nominal function (hardware, information, time, or software) so that faults can be *detected*, *masked*, or *tolerated*. **Lockstep processing** is the most common hardware form for processors: two or more identical cores execute the same instruction stream in cycle-synchronized fashion, and a comparator checks their outputs every cycle.

This topic covers fault models, redundancy taxonomies, modular redundancy mathematics, lockstep microarchitecture, diversity, MooN architectures, software-implemented techniques, sensor voting, redundant communication, failover, quantitative safety metrics, and validation.

### Foundational Concepts

**Fault, error, failure.** A *fault* is a physical or design defect. An *error* is the incorrect internal state it causes. A *failure* is a deviation of the delivered service from the specification. Redundancy interrupts the chain *fault → error → failure* by detecting or masking the error before it propagates to the system boundary.

**Fault classes**

| Class | Nature | Typical cause | Primary countermeasure |
| --- | --- | --- | --- |
| Transient | Temporary, self-clearing | Single-event upsets (SEU) from radiation, EMI, voltage noise | Lockstep, ECC, re-execution |
| Intermittent | Recurring, unstable | Marginal timing, connector wear, thermal cycling | Lockstep, online diagnostics |
| Permanent | Persistent | Wear-out, electromigration, latch-up damage | Replication with isolation/reconfiguration |
| Systematic | Reproducible under given conditions | Specification, design, or software bugs | Diversity, process rigor (not plain replication) |
| Common-cause | One root cause affects multiple channels | Shared power, clock, reset, temperature, EMI, design flaw | Diversity, separation, independent monitors |

**Failure rate units.** $1\ \text{FIT} = 1$ failure per $10^9$ device-hours, so $\lambda = \text{FIT}\times10^{-9}\ \text{h}^{-1}$.

**Sphere of replication.** The set of components duplicated and compared. Faults inside the sphere are detectable by the comparison. Faults outside it (shared memory, peripherals, buses, clocks, power) are not, unless separately protected.

**Key safety metrics**

- Diagnostic coverage: $DC = \dfrac{\lambda_{DD}}{\lambda_{D}}$, where $\lambda_{DD}$ is the dangerous detected rate and $\lambda_D = \lambda_{DD}+\lambda_{DU}$ is the total dangerous rate.
- Residual dangerous undetected rate: $\lambda_{DU} = \lambda_D\,(1-DC)$.
- Safe failure fraction: $SFF = \dfrac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}$.
- Fault Tolerant Time Interval (FTTI): the maximum time between fault occurrence and a hazardous event. The detection plus reaction time budget is $T_{detect} + T_{react} \le FTTI$.

### Standards and Integrity Levels

| Standard | Domain | Integrity scale | Notes |
| --- | --- | --- | --- |
| IEC 61508 | Generic functional safety | SIL 1–4 | Defines HFT, SFF, architectural constraints, PFH/PFD |
| ISO 26262 | Road vehicles (autonomous mobile robots often borrow it) | ASIL A–D | Defines SPFM, LFM, PMHF |
| ISO 13849-1 | Safety of machinery control | PL a–e, Categories B, 1–4 | Category 3/4 require single-fault tolerance |
| IEC 62061 | Safety of machinery | SIL CL 1–3 | Sector standard derived from IEC 61508 |
| ISO 10218-1/-2, ISO/TS 15066 | Industrial and collaborative robots | References PL d / Cat 3 typically | Safety functions such as protective stop and speed and separation monitoring |
| IEC 61800-5-2 | Adjustable-speed drives | SIL | Defines Safe Torque Off (STO) and related functions |

**ISO 26262 hardware architectural metrics (random hardware faults)**

| ASIL | SPFM | LFM | PMHF |
| --- | --- | --- | --- |
| B | ≥ 90 % | ≥ 60 % | < 100 FIT |
| C | ≥ 97 % | ≥ 80 % | < 100 FIT |
| D | ≥ 99 % | ≥ 90 % | < 10 FIT |

SPFM is the single-point fault metric, LFM the latent fault metric, and PMHF the probabilistic metric for random hardware failures.

**PFH (probability of dangerous failure per hour, high-demand/continuous mode)**

| SIL | PFH range (h⁻¹) |
| --- | --- |
| 1 | $10^{-6}$ to $<10^{-5}$ |
| 2 | $10^{-7}$ to $<10^{-6}$ |
| 3 | $10^{-8}$ to $<10^{-7}$ |
| 4 | $10^{-9}$ to $<10^{-8}$ |

Robotic motion control is usually continuous/high-demand mode, so PFH is the governing metric.

### Redundancy Taxonomy

| Type | Mechanism | Examples |
| --- | --- | --- |
| Hardware (spatial) | Duplicate or triplicate physical units | Dual-core lockstep, TMR controllers, dual encoders |
| Information | Extra bits or checks on data | Parity, ECC/SECDED, CRC, inverted shadow copies, ABFT checksums |
| Time | Repeat the computation or transmission | Re-execution, retransmission, multi-sample confirmation |
| Software | Additional or diverse code paths | N-version programming, recovery blocks, plausibility monitors |
| Analytical | Model-based redundancy | Observers comparing a model against a sensor, parity-space residuals |

**By operating strategy**

- **Static (masking) redundancy:** Faults are masked without reconfiguration (TMR with voter, NMR).
- **Dynamic redundancy:** Faults are detected, then the system reconfigures (standby sparing, failover, degraded mode).
- **Hybrid redundancy:** Masking plus spare units (TMR with spares, 2oo3 that degrades to 1oo2).

**Detect vs. mask vs. tolerate.** Dual redundancy (DMR) can *detect* a disagreement but cannot determine which channel is right. Triple redundancy can *mask*. For robots, detection plus a safe state (power-off, brake, STO) is often sufficient and far cheaper than masking, because a safe state usually exists. When no safe state is available (flight control, continuous life-critical operation), *fail-operational* designs with masking are required.

### Modular Redundancy

#### Dual Modular Redundancy (DMR)

Two replicas compute the same function and a comparator checks the results. A mismatch triggers an error reaction. Fault detection is high but no masking occurs, and a persistent fault yields a safe-state transition (fail-safe).

#### Triple Modular Redundancy (TMR)

Three replicas feed a majority voter. One faulty replica is outvoted (fail-operational for one fault).

For single-bit signals, the voter is:

$$Y = (A \wedge B) \vee (B \wedge C) \vee (A \wedge C)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 280" width="660" height="280" font-family="sans-serif" font-size="12">
<rect width="100%" height="100%" fill="#ffffff" />
<text x="330" y="22" text-anchor="middle" font-weight="bold" fill="#000000">TMR with Majority Voter (svg_diagram)</text>
<rect x="20" y="105" width="90" height="50" rx="6" fill="#eef3fb" stroke="#333333" />
<text x="65" y="135" text-anchor="middle" fill="#000000">Input / Sensor</text>
<line x1="110" y1="130" x2="160" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="160" y1="60" x2="160" y2="200" stroke="#333333" stroke-width="1.5" />
<line x1="160" y1="60" x2="208" y2="60" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="130" x2="208" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="200" x2="208" y2="200" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="210" y="40" width="120" height="40" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="270" y="65" text-anchor="middle" fill="#000000">Module A</text>
<rect x="210" y="110" width="120" height="40" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="270" y="135" text-anchor="middle" fill="#000000">Module B</text>
<rect x="210" y="180" width="120" height="40" rx="6" fill="#f2f2f2" stroke="#333333" />
<text x="270" y="205" text-anchor="middle" fill="#000000">Module C</text>
<line x1="330" y1="60" x2="408" y2="108" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="130" x2="408" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="200" x2="408" y2="152" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="410" y="90" width="110" height="80" rx="6" fill="#fdf1e3" stroke="#333333" />
<text x="465" y="127" text-anchor="middle" fill="#000000">Majority</text>
<text x="465" y="144" text-anchor="middle" fill="#000000">Voter</text>
<line x1="520" y1="130" x2="568" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="570" y="105" width="70" height="50" rx="6" fill="#e9f6ea" stroke="#333333" />
<text x="605" y="135" text-anchor="middle" fill="#000000">Output</text>
<text x="330" y="252" text-anchor="middle" fill="#000000">Y = (A AND B) OR (B AND C) OR (A AND C)</text>
<text x="330" y="270" text-anchor="middle" fill="#555555">Single voter is a single point of failure unless it is also replicated</text>
</svg>

#### Reliability Mathematics

Assume independent, exponentially distributed failures with constant rate $\lambda$, so a single module has reliability $R(t)=e^{-\lambda t}$.

TMR with a perfect voter:

$$R_{TMR}(t) = 3R^2 - 2R^3$$

With voter reliability $R_v$:

$$R_{sys}(t) = R_v\,(3R^2 - 2R^3)$$

General NMR with $N = 2m+1$ modules, tolerating $m$ failures:

$$R_{NMR} = \sum_{i=m+1}^{N} \binom{N}{i} R^i (1-R)^{N-i}$$

**Crossover point.** TMR is better than a simplex module only when module reliability exceeds 0.5:

$$R_{TMR} - R = R\,(2R-1)(1-R) > 0 \iff \tfrac12 < R < 1$$

For exponential failure, this means TMR is worse than simplex for missions longer than $t^* = \ln 2/\lambda$.

**MTTF without repair:**

$$MTTF_{simplex} = \frac{1}{\lambda}, \qquad MTTF_{TMR} = \int_0^\infty (3e^{-2\lambda t}-2e^{-3\lambda t})\,dt = \frac{5}{6\lambda}$$

TMR has *lower* MTTF than simplex when no repair occurs, yet far higher reliability for missions much shorter than $1/\lambda$. Robots benefit because missions are short relative to component lifetimes, and because faults are cleared by reset or scrubbing between missions.

**Undetected-fault probability for DMR.** With diagnostic coverage $DC$ in the comparison, the dangerous undetected rate for a dual-channel lockstep pair is approximately $\lambda_{DU} = \lambda_D(1-DC)$. A small fraction $\beta$ of faults affect both channels identically (common cause), so this fraction bypasses the comparator.

**Simplified 1oo2 PFD approximation (IEC 61508-6 style, low-demand, ignoring detected-fault repair):**

$$PFD_{avg} \approx \frac{\left[(1-\beta)\lambda_{DU}T_1\right]^2}{3} + \frac{\beta\,\lambda_{DU}T_1}{2}$$

where $T_1$ is the proof-test interval. The second term usually dominates, which is why the common-cause fraction $\beta$ controls the achievable integrity more than the raw failure rates.

### Lockstep Processing

#### Concept

In **lockstep**, two (dual-core lockstep, DCLS) or three (triple-core lockstep, TCLS) identical cores receive identical inputs and execute the same instructions cycle by cycle. A **comparator** checks the externally visible outputs (address, data, control, and sometimes selected internal signals) every cycle. A mismatch raises an error signal within a few clock cycles, far faster than software-based checking.

Cores are deterministic state machines, so identical inputs and initial state imply identical outputs. Any divergence indicates a fault (or a violation of determinism).

#### Architecture

```mermaid
flowchart LR
    MEM["Memory and Peripherals"] -->|"read data, interrupts"| IN["Input Replication"]
    IN --> CA["Main Core"]
    IN --> DI["Input Delay Line, d cycles"]
    DI --> CB["Checker Core"]
    CA -->|"outputs"| DO["Output Delay Line, d cycles"]
    DO --> CMP{"Comparator"}
    CB -->|"outputs"| CMP
    CA -->|"bus master, only main drives the bus"| BUS["System Bus"]
    CMP -->|"match"| OK["Continue"]
    CMP -->|"mismatch"| AGG["Error Aggregator - SMU or ESM"]
    AGG --> SAFE["Safe-State Reaction"]
```

**Key elements**

- **Main (primary) core:** Drives the bus and peripherals.
- **Checker (shadow) core:** Receives the same inputs, but its outputs only feed the comparator and are not driven onto the bus.
- **Delay lines (delayed lockstep):** The checker's inputs are delayed by $d$ cycles (commonly 2, but implementation-dependent), and the main core's outputs are delayed by the same amount before comparison. This *time diversity* prevents a short transient (clock glitch, voltage droop, particle strike burst) from corrupting both cores identically in the same cycle.
- **Comparator:** Must itself be protected (self-tested, sometimes duplicated), because a stuck-at-match comparator is a latent fault that silently removes all protection.
- **Error aggregator:** A central unit (for example a Safety Management Unit or Error Signaling Module, depending on the vendor) collects lockstep, ECC, clock-monitor, and voltage-monitor errors and drives an error pin and/or interrupt.

**Detection latency.** With delay $d$ and clock frequency $f$, the added detection latency is approximately $d/f$ plus comparator pipeline cycles. At $f = 300$ MHz with $d = 2$, this is about 6.7 ns, typically negligible relative to the FTTI. The reaction (reset, safe-state transition, STO assertion) dominates the budget.

#### Delayed Lockstep vs. Cycle-Exact Lockstep

| Property | Cycle-exact (no delay) | Delayed lockstep |
| --- | --- | --- |
| Transient common-mode rejection | Low | Higher |
| Area/complexity | Lower | Higher (delay registers) |
| Physical correlated-fault exposure | Higher | Reduced |
| Detection latency | Minimal | + $d$ cycles |

#### Split-Lock and Configurable Lockstep

Some cores (for example Arm Cortex-R52, among others) support **split-lock**: at boot, software selects *lockstep mode* (one safe logical core from two physical cores) or *split mode* (two independent cores for performance). The mode is typically fixed after reset and protected against mid-operation changes. This lets one SoC serve both ASIL D safety functions and non-safety throughput workloads. [Unverified] Exact configuration mechanics differ per device; consult the vendor's safety manual.

#### Representative Implementations

| Platform family | Lockstep approach (verify against current datasheets) |
| --- | --- |
| Arm Cortex-R series (R4/R5/R7/R52) | Dual-core lockstep options; R52 adds split-lock |
| TI Hercules (TMS570/RM) | Cortex-R4F DCLS with a CPU compare module and ESM |
| Infineon AURIX | Lockstep checker cores for selected TriCore CPUs with an SMU |
| Renesas RH850 | Lockstep cores in selected variants |
| Research/RISC-V | DCLS and TCLS variants; TCLS can add fast forward-recovery via state resynchronization |

#### Determinism Requirements

Lockstep requires identical outputs from identical inputs. Design must therefore control every nondeterminism source at the sphere-of-replication boundary:

- **Asynchronous inputs** (interrupts, peripheral reads) are captured once, then replicated to both cores in the same cycle relation.
- **Cache replacement policies** with pseudo-random victim selection must be seeded and reset identically, or avoided.
- **Uninitialized state** (registers, caches, branch predictors) must be cleared identically at reset, or the pair may diverge from the first cycle.
- **Shared-memory races** are prevented by giving only the main core bus-master authority.
- **Floating-point and clock-domain crossings** must be deterministic inside the sphere.

#### What Lockstep Does Not Cover

- **Faults outside the sphere:** memory arrays, buses, peripherals, clock and power trees. Mitigations are ECC/parity on memories, end-to-end CRC on buses, clock and voltage monitors, and MPU/bus-firewall protections.
- **Systematic (design or software) faults:** Both cores run identical logic and code, so a software bug produces identical wrong results.
- **Common-cause faults:** shared clock, reset, or supply disturbances that hit both cores the same way (partially mitigated by delay and physical separation).
- **Comparator faults:** addressed by periodic or start-up self-test of the compare logic.

Vendor safety manuals may claim high diagnostic coverage for lockstep cores (often quoted near or above 99 %) [Unverified: value depends on the vendor's fault model, FMEDA assumptions, and use case; treat as a starting point, not a guarantee].

#### Comparator Self-Test

Because the comparator can hold a latent fault, safety architectures commonly include:

1. **Start-up BIST:** Inject a deliberate mismatch (for example, through a test register forcing a differing signal) and confirm the error is flagged.
2. **Periodic test:** Repeat at intervals shorter than the latent-fault detection budget (related to the ISO 26262 multiple-point fault detection interval).
3. **Error-signal path test:** Verify the path from the aggregator to the error pin and the external safety monitor.

### Diversity and Common-Cause Mitigation

Plain replication gives strong protection against random hardware faults but weak protection against common-cause and systematic faults. **Diversity** deliberately makes the channels differ.

| Diversity type | Technique | Protects against |
| --- | --- | --- |
| Time | Delayed lockstep, staggered execution | Correlated transients |
| Physical | Separate power/clock domains, board spacing, mirrored/rotated floorplan placement of the checker core | Localized EMI/radiation, layout-coupled faults |
| Design | Different core architectures or vendors (for example MCU plus FPGA checker) | Hardware design flaws |
| Software | Different algorithms, compilers, or teams (N-version) | Systematic software faults |
| Data | Store complemented data in the checker channel | Stuck-at, data-path faults |
| Functional | Different sensing principles (for example encoder plus current-based estimate) | Sensor-class common-cause faults |

**Trade-off.** Diversity raises development cost and complicates output comparison. Diverse channels rarely match bit-for-bit, so comparison needs tolerance thresholds and disagreement-resolution logic (see the voting section). [Inference] For most robotic subsystems, hardware lockstep plus an independent lightweight software monitor offers a better cost-benefit balance than full N-version diversity.

### Redundant Architectures (MooN)

The notation **MooN** ("M out of N") means *M* of *N* channels must agree or be healthy for the safety function to be available or actuated.

| Architecture | Behavior | Fault tolerance | Typical use |
| --- | --- | --- | --- |
| 1oo1 | Single channel | None | Low-integrity functions |
| 1oo2 | Either channel can trigger the safe action | Safety maintained with 1 fault (HFT = 1), availability reduced | Dual-channel e-stop, dual-channel STO |
| 2oo2 | Both must agree to act | Higher availability, lower safety (a fault can block action) | Availability-focused functions |
| 2oo3 | Majority vote | Safety and availability maintained through 1 fault | Fail-operational systems |
| 1oo2D | Two channels with diagnostics; a detected fault shifts to the safe channel | Safety plus good availability | Safety MCUs with diagnostic coverage |

HFT denotes hardware fault tolerance: the number of faults tolerated without losing the safety function.

#### Common Robotics Patterns

- **Dual-channel safety circuit (ISO 13849 Category 3/4):** Two independent channels (for example two safety relays or two STO inputs) with cross-monitoring. A single fault does not lose the safety function, and Category 4 requires detection of the fault at or before the next demand.
- **Doer/Checker (Monitor) pattern:** A high-performance *doer* (application processor, GPU SoC) runs complex perception/planning. A small, simple, certifiable *checker* (safety MCU) validates outputs against safety envelopes (speed limits, joint limits, separation distance) and can veto or trigger a safe stop.
- **Simplex architecture:** A trusted, simple controller (safety controller) runs alongside a complex high-performance controller. A decision module switches to the safety controller when the complex controller leaves the verified safe envelope.
- **Safety island:** A small lockstep safety domain inside a larger SoC, isolated from the application domain, that runs monitoring, watchdog, and safe-state logic. [Unverified] The degree of freedom-from-interference between islands and application domains depends on the SoC design and must be validated per device.
- **Independent watchdog with challenge/response:** An external monitor sends questions that the processor must answer within a window. This detects both stalled and erratic execution (*question-and-answer* or windowed watchdog).

```mermaid
flowchart TD
    SENS["Redundant Sensors - 2 or 3 channels"] --> APP["Application Processor - Doer: perception, planning"]
    SENS --> SAFEMCU["Safety MCU - Checker, lockstep"]
    APP -->|"commanded motion"| SAFEMCU
    SAFEMCU -->|"envelope check passes"| DRV["Drive Electronics"]
    SAFEMCU -->|"violation or timeout"| STO["Safe Torque Off / Brakes"]
    WD["Independent Watchdog"] -->|"challenge"| SAFEMCU
    SAFEMCU -->|"response"| WD
    WD -->|"missed response"| STO
    DRV --> ACT["Actuators"]
    STO --> ACT
```

### Software-Implemented Redundancy

Software techniques add protection where hardware lockstep is unavailable (low-cost MCUs, GPUs, application processors) or as a complementary diverse layer.

#### Time Redundancy (Re-execution)

Execute the computation twice (or more) on the same hardware and compare. This detects *transient* faults (the fault is unlikely to occur identically twice) but not permanent ones, which repeat identically. It roughly doubles compute time, so the control loop period budget must accommodate it.

#### Instruction and Data Duplication

Compiler-level transformations (research techniques such as EDDI and SWIFT) duplicate instructions on shadow registers and insert comparisons before stores and branches. Overhead is commonly large (often 1.5× to 3× or more) [Unverified: depends strongly on workload and compiler], and coverage is incomplete for faults in the control path and memory system.

#### Control-Flow Checking

Signature-based schemes (for example CFCSS-style) assign each basic block a signature and verify expected transitions at runtime. They detect illegal jumps and skipped code caused by faults in the program counter or branch logic.

#### Inverted Shadow Storage

Critical variables are stored with a bitwise complement and validated on each read. This detects stuck-at bits and RAM corruption inside the variable and is cheap to implement.

#### Algorithm-Based Fault Tolerance (ABFT)

Exploits algebraic invariants. For matrix multiplication $C = AB$, with $\mathbf{e}$ a vector of ones, a checksum identity holds:

$$\mathbf{e}^T C = (\mathbf{e}^T A)\,B$$

A mismatch between the computed column sums of $C$ and $(\mathbf{e}^T A)B$ signals an error. With floating-point arithmetic, the comparison needs a tolerance that accounts for rounding error. ABFT suits linear-algebra-heavy robotic workloads such as state estimation, inverse kinematics, and neural network inference layers.

#### N-Version Programming and Recovery Blocks

- **N-version programming:** Independently developed versions run in parallel with voting. It addresses systematic errors but is expensive, and independently written versions may still share specification-level mistakes.
- **Recovery blocks:** A primary routine runs, an *acceptance test* checks its result, and on failure an alternate routine runs from a restored checkpoint. The quality of the acceptance test bounds the technique's effectiveness.

#### Plausibility and Analytical Redundancy

Model-based checks compare redundant or model-predicted values: for example, commanded vs. measured joint velocity, motor current vs. expected torque, or forward-kinematics consistency across redundant encoders. Residuals beyond a threshold for a persistence time flag a fault.

### Redundant Sensing and Voting

Sensors are often the dominant failure source in robots, and their redundancy requires voting strategies suited to analog/continuous values rather than bits.

| Voting scheme | Description | Notes |
| --- | --- | --- |
| Majority (bitwise) | Bit-level 2oo3 | Exact-match data only |
| Mid-value select (median of 3) | Output the median | Masks a single arbitrarily wrong sensor, even a large outlier |
| Fault-tolerant averaging | Discard extremes, average the rest | Better noise performance than pure median |
| Weighted voting | Weights from confidence or health | Weights must themselves be validated |
| Inexact voting with tolerance | Channels agree if within $\epsilon$ | Tolerance choice trades false alarms vs. missed faults |
| Cross-check (2-channel) | Compare, then arbitrate with a third signal | Needs plausibility or a model to decide which channel is wrong |

**Tolerance selection.** The disagreement threshold $\epsilon$ must exceed the combined measurement noise and inter-sensor calibration error, yet stay below the error that would cause a hazardous command. A time-persistence filter ("disagreement for $k$ consecutive samples") reduces nuisance trips.

**Dual-channel safety I/O.** Safety-rated inputs and outputs (e-stop, door interlocks, light curtains) use two channels with discrepancy-time monitoring: if the two channels do not change state within the allowed discrepancy window, a fault is declared. Test pulses on outputs (dynamic testing) detect cross-shorts and stuck channels.

**Redundant position sensing.** Safe position/velocity monitoring can use two encoders of different technology (for example incremental plus absolute), or two channels within one dual-channel encoder, cross-checked against each other and against the drive's current-derived estimate.

### Memory and Bus Protection

Lockstep protects the core only, so the rest of the data path needs information redundancy:

- **Parity:** Detects single-bit errors. Cheap but cannot correct.
- **SECDED ECC:** Single-error correct, double-error detect. The standard for RAM and flash in safety MCUs.
- **Address-in-ECC:** Includes the address in the code so that an addressing fault (correct data from the wrong location) is detected.
- **End-to-end CRC and sequence counters:** Protect data across buses and through gateways.
- **Memory scrubbing:** Periodic read-correct-write cycles prevent accumulation of correctable errors into uncorrectable ones. This matters for long-running robots with large RAM.
- **Memory protection (MPU/MMU) and freedom from interference:** Prevents lower-integrity software from corrupting safety data, a software-level form of isolation that complements hardware replication.

### Redundant Communication

| Mechanism | Level | Purpose |
| --- | --- | --- |
| Dual CAN or dual fieldbus | Physical | Channel loss tolerance |
| EtherCAT cable redundancy (ring) | Link | Survive a single cable break |
| PRP / HSR (IEC 62439-3) | Link | Zero-recovery-time duplication of frames over two networks or a ring |
| TSN FRER (IEEE 802.1CB) | Link / network | Frame replication and elimination over disjoint paths |
| Black-channel safety protocols (FSoE, CIP Safety, PROFIsafe) | Application | Detect corruption, loss, repetition, reordering, delay, and masquerade over non-safe transport |

**Black channel principle.** The safety layer does not trust the underlying network. It adds CRC, sequence numbers, timestamps or watchdog timeouts, and connection authentication so that any communication fault is detected at the endpoints and triggers the safe state.

**Fault classes addressed by safety protocols:** corruption, repetition, loss, insertion, incorrect sequence, delay, and masquerade.

### Failover and State Synchronization

When a fail-operational design uses a standby unit instead of continuous voting, failover time and state consistency dominate behavior.

| Standby mode | State at takeover | Failover time | Cost |
| --- | --- | --- | --- |
| Hot standby | Continuously synchronized, running | Shortest | Highest |
| Warm standby | Powered, periodically updated | Medium | Medium |
| Cold standby | Powered down, loaded at failover | Longest | Lowest |

**Failover time model:**

$$T_{failover} = T_{detect} + T_{decide} + T_{switch} + T_{resync}$$

With a heartbeat period $T_h$, detection after $k$ missed beats plus jitter gives $T_{detect} \approx k\,T_h + J$. For example, $T_h = 10$ ms and $k = 3$ gives about 30 ms plus jitter, before switching and resynchronization. The total must fit inside the FTTI and the physical stopping/recovery dynamics of the robot.

**State synchronization approaches**

- **Checkpointing:** The primary periodically sends state snapshots (pose estimate, planner state, controller integrator values).
- **Replicated deterministic computation:** All replicas process the same inputs in the same order (state machine replication), so their states converge without explicit transfer.
- **Sensor-level rebuild:** The standby recomputes state from raw sensors after takeover. It is simpler but slower and may produce a bumpy control handover.

**Split-brain hazard.** If both units believe they are primary, they may issue conflicting actuator commands. Mitigation: *fencing* (the arbiter powers down, resets, or disables the outputs of the suspected-failed unit before granting leadership), hardware output arbitration (only one unit can drive the actuator bus), and monotonically increasing leadership epochs or tokens.

```mermaid
sequenceDiagram
    participant P as Primary
    participant S as Standby
    participant A as Arbiter
    participant Act as Actuators
    P->>S: Heartbeat and state checkpoint (period T)
    P->>A: Heartbeat
    P->>Act: Commands
    Note over P: Fault occurs
    S->>S: Missed k heartbeats
    S->>A: Request takeover
    A->>P: Fence (reset or disable outputs)
    A->>S: Grant leadership, new epoch
    S->>S: Restore state and resynchronize sensors
    S->>Act: Resume commands
```

**Middleware note.** DDS (the transport underlying ROS 2) defines LIVELINESS and DEADLINE QoS policies useful for detecting a silent publisher, and an OWNERSHIP QoS with strength-based selection among redundant publishers, which supports hot-standby publishers. [Unverified] Whether ownership policies are exposed through a given ROS 2 client library or RMW implementation varies by version, so verify the QoS profile support before relying on it. Middleware-level redundancy also does not replace hardware-level safety mechanisms for safety-rated functions.

### Quantitative Analysis Workflow

1. **Identify safety goals and FTTI** from hazard analysis (for example unintended motion, loss of braking).
2. **Partition** the compute platform into sphere-of-replication blocks (cores, memories, peripherals, clock/power).
3. **Build an FMEDA** (Failure Modes, Effects, and Diagnostic Analysis): for each component list failure modes, rates ($\lambda$ in FIT), effect classification (safe / dangerous), and the diagnostic mechanism with its coverage.
4. **Compute metrics** ($DC$, $SFF$, SPFM, LFM, PMHF or PFH) and compare to the target integrity level.
5. **Budget timing:** $T_{detect}+T_{react} \le FTTI$ for each safety mechanism.
6. **Assess common-cause** with a $\beta$-factor or checklist-based approach, and tighten diversity or separation if needed.
7. **Validate** with fault injection and iterate.

**Example** (illustrative numbers, not device data): a core block has $\lambda_D = 50$ FIT dangerous. Lockstep plus comparator claims $DC = 99\%$. Then $\lambda_{DU} = 50 \times 0.01 = 0.5$ FIT residual. If the target PMHF contribution budget for the CPU is 2 FIT, the core passes, leaving the remaining budget for memory, clock, and I/O blocks.

### Code Examples

Behavior of the following code may vary with compiler, optimization level, target architecture, and certification requirements. The code is for illustration. Safety-rated implementations need qualified toolchains and process compliance.

**Example** — Bitwise 2oo3 voter and mid-value select for sensor data (C):

```c
#include <stdint.h>
#include <stdbool.h>
#include <math.h>

/* Bitwise majority vote for exact-match data (e.g., status words, flags). */
static inline uint32_t vote_2oo3_u32(uint32_t a, uint32_t b, uint32_t c)
{
    return (a & b) | (b & c) | (a & c);
}

typedef enum { VOTE_OK, VOTE_DEGRADED, VOTE_FAIL } vote_status_t;

typedef struct {
    float         value;
    vote_status_t status;
    uint8_t       outlier_mask;  /* bit i set => channel i disagrees or invalid */
} vote_result_t;

static float median3(float a, float b, float c)
{
    if ((a <= b && b <= c) || (c <= b && b <= a)) return b;
    if ((b <= a && a <= c) || (c <= a && a <= b)) return a;
    return c;
}

/* Mid-value select with tolerance check.
 * tol: maximum allowed deviation from the median (sensor noise + calibration).
 * NaN or infinite inputs are treated as invalid channels. */
vote_result_t mid_value_select(const float in[3], float tol)
{
    vote_result_t r = { 0.0f, VOTE_FAIL, 0u };
    uint8_t valid_mask = 0u;
    int valid = 0;

    for (int i = 0; i < 3; i++) {
        if (isfinite(in[i])) { valid_mask |= (uint8_t)(1u << i); valid++; }
        else                 { r.outlier_mask |= (uint8_t)(1u << i); }
    }

    if (valid == 3) {
        float m = median3(in[0], in[1], in[2]);
        for (int i = 0; i < 3; i++) {
            if (fabsf(in[i] - m) > tol) r.outlier_mask |= (uint8_t)(1u << i);
        }
        r.value = m;
        if (r.outlier_mask == 0u)                        r.status = VOTE_OK;
        else if (__builtin_popcount(r.outlier_mask) == 1) r.status = VOTE_DEGRADED;
        else                                              r.status = VOTE_FAIL;
    } else if (valid == 2) {
        /* Only two valid channels: can detect disagreement, cannot arbitrate. */
        float x = 0.0f, y = 0.0f; int k = 0;
        for (int i = 0; i < 3; i++) {
            if (valid_mask & (1u << i)) { if (k++ == 0) x = in[i]; else y = in[i]; }
        }
        if (fabsf(x - y) <= tol) { r.value = 0.5f * (x + y); r.status = VOTE_DEGRADED; }
        else                     { r.status = VOTE_FAIL; }
    }
    return r;
}
```

**Example** — Inverted shadow storage and time-redundant execution (C):

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

typedef struct {
    volatile uint32_t value;
    volatile uint32_t inv;   /* bitwise complement of value */
} safe_u32_t;

static inline void safe_write(safe_u32_t *s, uint32_t v)
{
    s->value = v;
    s->inv   = ~v;
}

static inline bool safe_read(const safe_u32_t *s, uint32_t *out)
{
    uint32_t v = s->value;
    if ((v ^ s->inv) != 0xFFFFFFFFu) return false;  /* corruption detected */
    *out = v;
    return true;
}

typedef struct { float setpoint; float measured; } ctrl_in_t;
typedef struct { float torque_cmd; uint32_t flags; } ctrl_out_t;
typedef void (*ctrl_fn_t)(const ctrl_in_t *in, ctrl_out_t *out);

/* Execute twice on replicated inputs and compare the raw outputs.
 * Detects transient faults only; a permanent fault repeats identically.
 * Output structs are zeroed first so padding bytes do not cause
 * false mismatches in memcmp. */
bool run_twice_and_compare(ctrl_fn_t fn, const ctrl_in_t *in, ctrl_out_t *out)
{
    ctrl_in_t  in_copy = *in;     /* replicate inputs */
    ctrl_out_t r1, r2;
    memset(&r1, 0, sizeof r1);
    memset(&r2, 0, sizeof r2);

    fn(in,       &r1);
    fn(&in_copy, &r2);

    if (memcmp(&r1, &r2, sizeof r1) == 0) { *out = r1; return true; }
    return false;                 /* caller enters safe state */
}
```

**Example** — Generic lockstep error handler (hypothetical HAL names, not a specific vendor API):

```c
/* Mapped to a non-maskable interrupt or the error aggregator's handler. */
void lockstep_error_handler(void)
{
    safety_outputs_to_safe_state();   /* e.g., assert STO, engage brakes */
    fault_log_record(FAULT_LOCKSTEP_MISMATCH, read_cycle_counter());
    request_reset_or_halt();          /* do not resume normal operation
                                         without a verified restart and
                                         self-test sequence */
}
```

**Example** — Reliability comparison of simplex, DMR-safe, and TMR (Python):

```python
import math
from math import comb

def r_simplex(lam, t):
    return math.exp(-lam * t)

def r_nmr(r, n):
    m = n // 2
    return sum(comb(n, i) * r**i * (1 - r)**(n - i) for i in range(m + 1, n + 1))

lam = 1e-4  # failures per hour per module (illustrative)
print(f"{'t (h)':>8} {'simplex':>10} {'TMR':>10}")
for t in (100, 1000, 5000, 7000, 10000):
    r = r_simplex(lam, t)
    print(f"{t:>8} {r:>10.4f} {r_nmr(r, 3):>10.4f}")

print("crossover t* = ln2/lambda =", round(math.log(2) / lam), "h")
print("MTTF simplex =", 1 / lam, "h ; MTTF TMR =", round(5 / (6 * lam)), "h")
```

**Output** (approximate, computed from the formulas above):

| t (h) | Simplex | TMR |
| --- | --- | --- |
| 100 | 0.9900 | 0.9997 |
| 1000 | 0.9048 | 0.9746 |
| 5000 | 0.6065 | 0.6574 |
| 7000 | 0.4966 | 0.4874 |
| 10000 | 0.3679 | 0.3064 |

The crossover is at about 6931 h, and the MTTF values are 10000 h for simplex and about 8333 h for TMR.

### Validation and Verification

- **Fault injection:** Inject bit flips into registers, memories, and buses, stuck-at faults into I/O, and clock/voltage glitches, then measure the fraction detected, the detection latency, and the resulting system behavior. Techniques include simulation-based (RTL or instruction-set level), emulation/FPGA-based, software-implemented (SWIFI), and physical (laser, heavy-ion, or neutron beam testing, plus EMI and voltage fault tools).
- **FMEDA and FTA:** Verify that every safety-relevant failure mode has a diagnostic with documented coverage and that the fault-tree top events meet the target PFH/PMHF.
- **Dependent failure analysis:** Audit shared resources (power, clock, reset, thermal, bus, software) for common-cause paths and confirm the assumed $\beta$.
- **Latent fault testing:** Confirm that self-tests of comparators, watchdogs, and monitors actually run within their required intervals and that their failure is itself detected.
- **Timing verification:** Measure worst-case detection plus reaction time under load against the FTTI.
- **Regression under configuration changes:** Compiler upgrades, optimization flags, and newly added interrupts can affect determinism, timing, and the validity of software-based checks.

### Common Design Pitfalls

- Assuming lockstep covers memory, buses, peripherals, or software bugs.
- Leaving the comparator, watchdog, and error-pin path untested (latent faults).
- Shared clock, reset, or power between "independent" channels, which defeats redundancy.
- Voting tolerance set too tight (nuisance trips) or too loose (missed faults).
- Split-brain after failover due to missing fencing or output arbitration.
- Single voter or single arbiter left as a single point of failure.
- Time-redundant checks that cannot detect permanent faults, used as if they could.
- Ignoring that TMR can reduce reliability for long, unrepaired missions ($R < 0.5$).
- Nondeterministic state (uninitialized registers, random cache policy) causing false lockstep mismatches.
- Treating reaction time as free: the detection latency may be nanoseconds, but the safe-state transition (brake engagement, drive discharge) takes milliseconds.

**Key Points**

- Redundancy converts faults into detected or masked errors. Lockstep is hardware-level DMR for processor cores, with cycle-level comparison of outputs.
- Delayed lockstep adds time diversity against correlated transients, and the comparator must be self-tested because it can hide a latent fault.
- Lockstep addresses random hardware faults inside the sphere of replication. It does not address systematic software/design faults, memory and bus faults, or common-cause disturbances without additional measures.
- TMR masks one fault: $R_{TMR}=3R^2-2R^3$ beats simplex only when $R>0.5$, and a single voter limits the benefit.
- MooN architectures (1oo2, 2oo3, 1oo2D) trade safety against availability. Many robot functions need only fail-safe detection with a safe state, not full fault-masking.
- Doer/checker and safety-island patterns combine a complex application processor with a small certifiable lockstep monitor.
- Sensor voting needs tolerance-aware schemes (mid-value select, fault-tolerant averaging), and communication needs black-channel protocols plus redundant paths.
- Failover design must bound $T_{failover}$ within the FTTI and prevent split-brain with fencing.
- Safety claims rest on FMEDA, dependent-failure analysis, and fault injection, not on architecture diagrams alone.

**Conclusion**

Redundant and lockstep processing form the hardware backbone of functional safety in robotic compute platforms. Lockstep gives fast, low-latency detection of random faults in processing cores. Modular redundancy and MooN voting add masking and availability. Diversity, information redundancy, and independent monitors close the gaps that replication leaves open. An effective design defines the sphere of replication explicitly, budgets detection and reaction time against the FTTI, protects everything outside the lockstep boundary, and proves coverage through quantitative analysis and fault injection.

**Related Topics**

- Safety Management Units, error aggregation, and safe-state design
- FMEDA construction and ISO 26262 / IEC 61508 metric calculation
- ECC, memory scrubbing, and end-to-end data protection
- Watchdog architectures and windowed question-and-answer monitoring
- Freedom from interference and mixed-criticality partitioning (hypervisors, MPU/MMU)
- Safe Torque Off, Safe Limited Speed, and safety-rated motion monitoring
- Time-Sensitive Networking and frame replication (802.1CB), PRP/HSR
- Black-channel safety protocols (FSoE, CIP Safety, PROFIsafe)
- Fault injection methodologies and radiation testing
- Fail-operational architectures and degraded-mode design
- Consensus protocols and Byzantine fault tolerance for distributed robot fleets
- Software diversity and N-version programming economics