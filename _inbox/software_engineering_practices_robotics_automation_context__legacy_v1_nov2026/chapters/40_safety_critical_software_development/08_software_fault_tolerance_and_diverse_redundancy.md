## Software Fault Tolerance and Diverse Redundancy


Software fault tolerance is the ability of a software-intensive system to keep delivering a safe service, or to reach a defined safe state, despite faults in its own software, its hardware or its environment. Diverse redundancy is the main technique against **design faults**. Several versions, algorithms or channels, developed or built differently, perform or check the same function, so that a single design mistake is unlikely to affect all of them in the same way. In robotics and automation, these ideas appear in dual-channel safety controllers, command/monitor pairs, safety monitors around learning-based controllers, and voted sensor chains.

> This material is technical education, not a substitute for the applicable standards or an assessor's judgement. Table numbers, recommendation levels and the stated historical system details vary by edition and source, so verify them against current documents before relying on them.

### Fundamentals

**Fault, error and failure**

- A **fault** is the underlying cause (a defect in code, a hardware flaw, an environmental disturbance).
- An **error** is the part of the system state that deviates from correct state as a consequence of an activated fault.
- A **failure** is a deviation of the delivered service from the specified service, visible at the system boundary.

Faults become errors only when activated by specific inputs or states. Errors become failures only if they propagate to the output. Fault tolerance breaks this chain by detecting errors and containing or correcting them before they cause a failure.

**Random hardware faults versus systematic software faults**

| Aspect | Random hardware faults | Systematic (design) faults in software |
| --- | --- | --- |
| Origin | Wear, radiation, manufacturing variation | Mistakes in requirements, design or code |
| Behaviour | Occur randomly in time, characterised by failure rates | Deterministic given the same input and state, but activated only by certain inputs |
| Effect of identical copies | Independent copies reduce the probability of simultaneous failure | Identical copies fail together on the same input (common-mode failure) |
| Remedy | Redundancy, diagnostics | Avoidance and removal, design diversity, runtime monitors |

Identical replication therefore protects against random hardware faults and transient upsets, but gives no protection against a software design fault. For that, the channels must differ in ways that make the same fault unlikely to appear in both.

**Why tolerance is needed even with rigorous development**

Verification effort has limits. Testing cannot demonstrate the absence of all faults, and demonstrating very low failure rates for complex software by testing alone is infeasible in practice. Where the consequences of residual faults are severe, architectures add runtime protection so that a fault in one element does not directly lead to a hazard.

**Phases of fault tolerance**

1. **Error detection:** Recognise that the state or output is wrong.
2. **Damage confinement and assessment:** Limit propagation and judge the extent of corrupted state.
3. **Error recovery:** Restore a correct state (see below) or switch to a safe configuration.
4. **Fault treatment and continued service:** Diagnose and isolate the faulty element where possible, and continue in a degraded or normal mode.

### Redundancy Types

| Type | Idea | Protects against | Weakness |
| --- | --- | --- | --- |
| Hardware redundancy (identical) | Replicated processors, sensors, actuators | Random hardware faults | Common-mode software faults |
| Information redundancy | Error-detecting and correcting codes, checksums | Data corruption in memory or communication | Does not detect logic errors |
| Time redundancy | Repeat computation or communication | Transient faults | Permanent and design faults |
| Design diversity | Independently designed versions of the same function | Design faults in software and hardware | Cost; common specification faults |
| Functional diversity | Different methods achieving the same safety goal (for example different sensing principles) | Common cause failures across approaches | Needs separate analysis per function |
| Data diversity | Re-expressed or perturbed inputs to the same code | Input-dependent faults and some transients | Does not help where the specification itself is wrong |

**Static versus dynamic redundancy**

- **Static (masking) redundancy:** Redundant elements run in parallel and a voter masks the faulty one (for example triple modular redundancy). Service continues without reconfiguration.
- **Dynamic redundancy:** A fault is detected and the system reconfigures, for example by switching to a standby or an alternate. This requires reliable detection and switching.
- **Active, hot standby and cold standby:** Active elements all compute. A hot standby runs in parallel but its outputs are not used until needed. A cold standby is started on demand, which saves resources but increases switchover time.

### Error Detection Mechanisms

Fault tolerance depends on detecting errors quickly and reliably. Common mechanisms:

| Mechanism | What it checks | Typical use |
| --- | --- | --- |
| Range and plausibility checks | Values lie within physically possible limits | Sensor inputs, computed commands |
| Rate-of-change checks | Values do not change faster than the physics allows | Position, speed and torque signals |
| Cross-checks | Independent measurements agree within tolerance | Dual encoders, redundant sensors |
| Invariants and executable assertions | Internal consistency conditions hold | State machines, data structures |
| Acceptance tests | Output satisfies a correctness or safety condition | Recovery blocks, safety bags |
| Watchdog (simple and windowed) | Software is alive and running at the expected rate | Task hangs, runaway loops |
| Question-and-answer watchdog | Software produces a correct response to a hardware challenge | Detects stuck or corrupt supervision logic |
| Program flow monitoring | Execution follows the expected sequence of checkpoints | Skipped or reordered code |
| Timing monitors | Deadlines and execution budgets are met | Real-time tasks |
| CRC and message counters | Integrity, order and freshness of data | Communication and stored data |
| Memory and CPU self-tests | Faults in RAM, ROM, registers and logic | Startup and periodic runtime tests |
| Stack monitoring | Stack overflow or corruption | Embedded real-time code |
| Heartbeats | Peer processes and nodes are alive | Distributed systems |

**Detection coverage**

The share of dangerous failures detected is the diagnostic coverage:

$$DC = \frac{\lambda_{DD}}{\lambda_D}$$

Here $\lambda_{DD}$ is the rate of dangerous failures detected by diagnostics and $\lambda_D$ is the total dangerous failure rate. Undetected dangerous failures have rate $\lambda_{DU} = (1 - DC)\,\lambda_D$. For software design faults there is no meaningful random failure rate, so the same idea is applied qualitatively as detection effectiveness, assessed by analysis and fault injection.

**Detection must be independent of the detected element**

A monitor that shares code, data, clock or power with the monitored function can fail together with it. The independence of detection mechanisms is a primary design concern.

### Recovery Strategies

| Strategy | Principle | Example |
| --- | --- | --- |
| Backward recovery | Return to a previously saved correct state, then retry or use an alternative | Checkpoint and rollback, restart of a task |
| Forward recovery | Move to a new correct state without returning to the old one | Exception handling, state reconstruction, switch to degraded mode |
| Compensation (masking) | Redundancy corrects the error without explicit recovery | Majority voting of three channels |
| Safe state transition | Reach a state in which the hazard is controlled | Safe torque off, controlled stop |
| Restart and rejuvenation | Reset to a clean state to remove corrupted or aged state | Micro-reboot of a process, periodic restart |
| Graceful degradation | Continue with reduced function or performance | Reduced speed mode after a sensor fault |

**Backward recovery in real-time control**

- Controller state is usually small, so a snapshot per cycle is feasible.
- Rollback must fit within the timing budget, and output already sent to actuators cannot be undone, so recovery blocks suit computations whose output is only committed after acceptance.
- In distributed systems, independent checkpoints can cause cascading rollbacks, so consistent global checkpoints or message logging are needed.

**Safe state concepts**

| Concept | Meaning | Robotics example |
| --- | --- | --- |
| Fail-safe | On a fault, the system goes to a safe state and stops providing the function | Safe torque off on a drive after a channel disagreement |
| Fail-silent | A failed element produces no output rather than a wrong one | A node that stops publishing when its self-checks fail |
| Fail-operational | Service continues after a fault, at least for a defined time | Autonomous mobile robot completing a safe stop while one steering channel has failed |
| Fail-degraded | Service continues with reduced capability | Reduced speed with a single working sensor channel |

The correct choice depends on whether a stop itself is hazardous. A manipulator holding a heavy load may need a controlled stop and not an instant power removal.

### Software Fault Tolerance Techniques

**N-version programming (NVP)**

- Two or more (typically three) functionally equivalent versions are developed independently from the same specification. They run in parallel on the same input, and a voter selects the output.
- The intent is that independent development produces independent faults, so the majority is correct.
- Voting may be exact (bit-for-bit), inexact (within a tolerance, for numerical results), median selection or consensus-based.

```mermaid
flowchart LR
    IN["Inputs and shared specification"] --> V1["Version 1: team A, language X, algorithm 1"]
    IN --> V2["Version 2: team B, language Y, algorithm 2"]
    IN --> V3["Version 3: team C, language Z, algorithm 3"]
    V1 --> VOTE["Voter or comparator"]
    V2 --> VOTE
    V3 --> VOTE
    VOTE --> OUT["Selected output"]
    VOTE --> DIAG["Disagreement report to diagnostics"]
```

Key issues:

- **Correlated faults.** Versions built from the same specification by different teams still tend to fail on the same difficult inputs. A well-known controlled experiment by Knight and Leveson with 27 independently written programs found that the hypothesis of independent failures could be rejected statistically. Faults were correlated because some inputs were harder for everyone.
- **Specification faults.** An error in the common specification appears in every version. NVP does not address it.
- **Consistent comparison problem.** Numerically different but correct results (for example due to different rounding) may disagree around decision thresholds. Versions may then take different branches, and voting fails even though each version is correct. Mitigations are agreed cross-check points, tolerance bands and carefully specified comparison and rounding behaviour.
- **Voter integrity.** The voter is a single point of failure, so it must be simple, verified to a high integrity level and, where practical, replicated (for example voting at each actuator).

**Recovery blocks (RB)**

- A primary routine computes a result. An **acceptance test** (AT) checks the result. If it fails, state is restored from a checkpoint and an alternate routine runs, followed by the AT again, until one passes or alternates are exhausted (then an error is signalled).
- Alternates are typically simpler or more conservative than the primary.

```mermaid
flowchart TD
    S["Save checkpoint"] --> P["Run primary"]
    P --> T1{"Acceptance test passed?"}
    T1 -- "Yes" --> OK["Commit output"]
    T1 -- "No" --> R1["Restore checkpoint"]
    R1 --> A["Run alternate"]
    A --> T2{"Acceptance test passed?"}
    T2 -- "Yes" --> OK
    T2 -- "No" --> F["Signal failure: enter safe state"]
```

Characteristics:

- Execution is sequential, so response time varies. The worst case (all alternates tried) must still fit the deadline.
- The AT is the critical element. A weak AT accepts wrong results, while an overly strict AT causes needless failovers.
- Unlike NVP, only one result is computed in the normal case, so overhead is low.

**N-self-checking programming (NSCP)**

- Several self-checking components run in parallel. Each component is either a version with its own acceptance test or a pair of versions with a comparator. One checked component provides the output, and others are ready to take over if it signals an error.
- The approach is used where continued operation after a failure is needed with fast switchover.

**Consensus recovery blocks**

A hybrid. Versions are executed and voted, and if no majority exists, acceptance tests select among the results.

**Data diversity**

- The same program is run with slightly re-expressed inputs (for example small perturbations, reformulated coordinates). Results are mapped back and compared or tested.
- It targets faults triggered by specific input values and some transient conditions, at low development cost. It does not help against a wrong algorithm or specification.
- Variants include retry blocks (retry with re-expressed input after an acceptance test failure) and N-copy programming (parallel copies with different re-expressions and voting).

**Command/monitor architecture**

- A **command** channel computes the function. An independent **monitor** channel (often implemented differently) checks the command's outputs, or computes the same result independently, and forces a safe state or silence on disagreement.
- The monitor can be simpler than the command channel because it checks a safety envelope and not full performance.
- A common application-level example in automotive engine control is a three-level concept with a function level, a function monitoring level and a controller monitoring level.

**Simplex architecture and runtime assurance**

- A complex, high-performance controller (including learning-based ones) runs alongside a simple, verified, high-assurance controller. A decision module monitors the plant state and the complex controller's output against a safety envelope and switches to the high-assurance controller when the complex one would leave the verified safe region.

```mermaid
flowchart LR
    SENS["Sensors"] --> HPC["High-performance controller (complex, possibly ML)"]
    SENS --> HAC["High-assurance controller (simple, verified)"]
    SENS --> DM["Decision module: envelope check"]
    HPC --> DM
    HAC --> DM
    DM --> ACT["Actuator command"]
    ACT --> PLANT["Robot or vehicle"]
    PLANT --> SENS
```

- The decision module and the high-assurance controller carry the safety argument, so they must be small enough for rigorous verification and must not depend on the complex controller. This is a practical way to use learning-based components while retaining a verifiable safety envelope.

**Safety bag, wrapper and monitor techniques**

- An independent software layer checks inputs and outputs of a possibly faulty element against safety rules (limits, plausibility, forbidden states) and blocks or overrides unsafe results. It tolerates faults by containment and not by correction.

**Software-implemented hardware fault tolerance (SIHFT)**

Techniques that detect random hardware faults (bit flips, transient errors) in a single processor by software:

- Instruction or data duplication with comparison.
- Control flow checking with signatures.
- Algorithm-based fault tolerance (for example checksums in matrix operations).
- Redundant multithreading on separate cores.

They add runtime and memory overhead, and they cover random hardware faults, not design faults.

**Software rejuvenation and restart**

Periodically or proactively restarting software components clears accumulated state corruption, memory leaks and resource exhaustion. It improves availability, but it does not fix logic errors and must be scheduled so that a restart does not itself create a hazard.

**Comparison**

| Technique | Detection | Recovery | Main cost | Best against |
| --- | --- | --- | --- | --- |
| NVP | Output comparison | Forward (masking) | N independent developments plus voter | Design faults, if diversity is effective |
| Recovery blocks | Acceptance test | Backward then alternate | Alternates and tests, variable timing | Design faults caught by a good acceptance test |
| NSCP | Per-component checks | Switch to next component | Multiple self-checking components | Fail-operational requirements |
| Data diversity | Test or vote | Retry | Re-expression logic | Input-dependent faults and transients |
| Command/monitor | Cross-check | Fail-safe or fail-silent | Independent monitor | Faults in the command path |
| Simplex or runtime assurance | Envelope monitor | Switch to safe controller | Verified safe controller and switch logic | Faults and unpredictability of complex controllers |
| SIHFT | Duplication, signatures | Stop or restart | Runtime overhead | Random hardware faults |
| Watchdog and restart | Timeouts | Reset | Low | Hangs, aging |

### Diversity Dimensions

Diversity can be introduced at many levels. Each dimension addresses different common causes.

| Dimension | Examples | Reduces common cause from |
| --- | --- | --- |
| Requirements and specification | Independently written or interpreted specifications, different functional approaches | Specification errors (hard to achieve fully) |
| Algorithm and design | Different mathematical methods, different architectures | Algorithm flaws |
| Implementation team | Separate teams with no shared code or informal communication | Human error patterns, misunderstandings |
| Programming language and style | Different languages and coding conventions | Language-specific pitfalls |
| Compiler and toolchain | Different compilers, linkers, code generators | Tool-introduced faults |
| Operating system and libraries | Different RTOS, different math and communication libraries | Faults in shared platform software |
| Hardware platform | Different processor architectures and vendors | Hardware design faults and errata |
| Sensing and actuation principle | Different physical measurement methods | Sensor-specific failures and environmental effects |
| Data and timing | Different sampling instants, input re-expression | Transient and input-triggered faults |
| Verification | Different test methods and independent test teams | Shared blind spots in testing |

Coupling mechanisms that defeat diversity include shared code or libraries, shared specifications, shared development tools, shared development staff or environment, shared data sources, shared power or clock, and shared maintenance processes.

**Forced versus naturally occurring diversity**

Merely developing versions independently gives "natural" diversity. Forced diversity deliberately requires different methods, tools or languages, aiming to make the difficulty of inputs different across versions so that failures are less likely to coincide.

### Why Independent Development Does Not Guarantee Independent Failure

Consider two versions $A$ and $B$ and a random input $X$ drawn from the operational profile. Let $\theta(X)$ be the probability that a randomly developed version fails on input $X$ (the "difficulty" of that input). In the Eckhardt-Lee model, versions are independent given the input, but difficulty varies over the input space. The probability that both fail on a random input is:

$$P(A \text{ and } B \text{ fail}) = E[\theta(X)^2] = \left(E[\theta(X)]\right)^2 + \operatorname{Var}(\theta(X))$$

Because the variance is non-negative, joint failure is never less likely than independence would predict, and it is strictly more likely whenever difficulty varies. The Littlewood-Miller model shows that if different development methodologies make different inputs difficult, the covariance of difficulty functions can be negative, which makes joint failure less likely than independence. That is the motivation for forced diversity, though the amount of benefit is hard to measure.

**Example: effect of varying difficulty**

Suppose 99% of inputs are easy (per-version failure probability $10^{-5}$) and 1% are hard (per-version failure probability $10^{-2}$):

```python
easy_p, hard_p = 0.99, 0.01             # input classes and their probabilities
theta_easy, theta_hard = 1e-5, 1e-2      # per-version failure probability per class

e_theta = easy_p * theta_easy + hard_p * theta_hard
indep   = e_theta ** 2                                       # naive independence estimate
actual  = easy_p * theta_easy**2 + hard_p * theta_hard**2    # E[theta^2]
var     = actual - indep

print(f"E[theta]                 = {e_theta:.3e}")
print(f"Independence assumption  = {indep:.3e}")
print(f"Both fail (E[theta^2])   = {actual:.3e}")
print(f"Variance of difficulty   = {var:.3e}")
print(f"Underestimate factor     = {actual / indep:.1f}x")
```

**Output**

```text
E[theta]                 = 1.099e-04
Independence assumption  = 1.208e-08
Both fail (E[theta^2])   = 1.000e-06
Variance of difficulty   = 9.880e-07
Underestimate factor     = 82.8x
```

The naive independent estimate understates the probability of coincident failure by almost two orders of magnitude, because both versions tend to fail on the same rare, hard inputs.

### Voting and Redundant Channel Architectures

**MooN notation (IEC 61508)**

An MooN architecture has $N$ channels, and $M$ of them must agree or demand for the output to act. Common arrangements:

| Architecture | Behaviour | Safety versus availability |
| --- | --- | --- |
| 1oo1 | Single channel | No redundancy |
| 1oo2 | Either channel can trigger the safe state | High safety, more spurious trips |
| 2oo2 | Both channels must agree to act | High availability, lower safety against a dangerous failure |
| 2oo3 | Majority of three | Balances safety and availability and tolerates one failure |
| 1oo2D | Two channels with diagnostics, either can trip, diagnostics reduce the impact of a failed channel | High safety with fewer spurious trips |

The correct choice depends on whether the safe state is a de-energised stop (favouring 1oo2) or whether continued operation matters more (favouring 2oo3).

**TMR reliability and common cause**

For three independent channels, each failing with probability $p$ on demand, a 2oo3 system fails when at least two channels fail:

$$P_{2oo3} = 3p^2(1-p) + p^3 = 3p^2 - 2p^3$$

Common cause failures hit several channels together. A simple model, the beta-factor, assumes a fraction $\beta$ of each channel's failures is a common cause event:

$$p_{cc} = \beta p \qquad p_{ind} = (1-\beta)\,p \qquad P_{sys} \approx p_{cc} + P_{2oo3}(p_{ind}) - p_{cc}\,P_{2oo3}(p_{ind})$$

```python
p = 1e-3                                  # per-channel failure probability on demand

def tmr(q):
    return 3 * q**2 - 2 * q**3

for beta in (0.0, 0.01, 0.1):
    p_cc = beta * p
    p_ind = (1 - beta) * p
    p_sys = p_cc + tmr(p_ind) - p_cc * tmr(p_ind)
    print(f"beta={beta:<5} P_sys={p_sys:.3e}  vs simplex {p:.1e}  gain={p / p_sys:.1f}x")
```

**Output**

```text
beta=0.0   P_sys=2.998e-06  vs simplex 1.0e-03  gain=333.6x
beta=0.01  P_sys=1.294e-05  vs simplex 1.0e-03  gain=77.3x
beta=0.1   P_sys=1.024e-04  vs simplex 1.0e-03  gain=9.8x
```

A modest common-cause fraction dominates the result: with $\beta = 0.1$ the benefit of triplication falls from over 300 times to under 10 times. This is why independence evidence and common cause analysis matter more than channel count.

**A note on probabilities for software**

The formulas above fit random hardware faults. For software design faults, standards generally give credit for diversity qualitatively (for example through independence requirements and integrity level allocation), because probabilities of coincident design faults are hard to quantify, as the difficulty-variation model above shows. Quantitative credit for software diversity requires strong supporting evidence.

### Example: Recovery Block with Acceptance Test (Python Simulation)

A joint velocity controller has an optimised primary with a latent design fault (a sign error for large position errors) and a simple conservative alternate. The acceptance test checks velocity limits, a rate limit between cycles, and that the command reduces the error.

```python
import copy

V_MAX = 1.0      # velocity limit (rad/s)
A_MAX = 0.5      # maximum change of the command per cycle

def primary(state, error):
    v = 1.5 * error
    if abs(error) > 0.8:
        v = -v                       # latent design fault: sign error
    return v

def alternate(state, error):
    v = 0.8 * error
    return max(-V_MAX, min(V_MAX, v))

def acceptance_test(state, error, v):
    in_limits = abs(v) <= V_MAX
    rate_ok = abs(v - state["last_v"]) <= A_MAX
    direction_ok = (v == 0.0) or (v * error > 0)     # command must reduce the error
    return in_limits and rate_ok and direction_ok

ALTERNATES = [("primary", primary), ("alternate", alternate)]

def recovery_block(state, error):
    checkpoint = copy.deepcopy(state)
    for name, fn in ALTERNATES:
        v = fn(state, error)
        if acceptance_test(state, error, v):
            state["last_v"] = v
            return name, v
        state.clear()
        state.update(copy.deepcopy(checkpoint))      # roll back before the next alternate
    return None, 0.0

state = {"last_v": 0.0}
for cycle, err in enumerate([0.2, 0.4, 0.9, 0.5, -0.9], start=1):
    name, v = recovery_block(state, err)
    if name is None:
        print(f"cycle {cycle}: error={err:+.2f} -> no alternate accepted, SAFE STATE (v=0)")
        break
    print(f"cycle {cycle}: error={err:+.2f} -> {name:<9} v={v:+.2f}")
```

**Output**

```text
cycle 1: error=+0.20 -> primary   v=+0.30
cycle 2: error=+0.40 -> primary   v=+0.60
cycle 3: error=+0.90 -> alternate v=+0.72
cycle 4: error=+0.50 -> primary   v=+0.75
cycle 5: error=-0.90 -> no alternate accepted, SAFE STATE (v=0)
```

**What the example shows**

- In cycle 3 the primary's faulty output violates the velocity limit, the state is rolled back and the alternate provides a valid command.
- In cycle 5 a sudden reversal makes every candidate violate the rate limit, so the block signals failure and the system must go to a defined safe state (here, zero velocity as a placeholder for a controlled stop).
- The acceptance test checks a safety envelope, not full correctness. It would not catch a wrong but plausible command, so the test's effectiveness must be assessed separately.
- In a real system the acceptance test and its parameters belong to the higher-integrity part of the design, and the safe-state reaction has its own timing requirement.

### Example: Median Voter for Three Redundant Measurements (C)

The voter below selects the median of three position estimates when all are valid, degrades to the mean of two agreeing channels, and reports failure when no agreement exists. The output is only meaningful when the status is not `VOTE_FAIL`.

```c
#include <stdint.h>
#include <stdbool.h>
#include <math.h>

typedef struct {
    float value;
    bool  valid;        /* set by the channel's own range and plausibility checks */
} channel_t;

typedef enum { VOTE_OK, VOTE_DEGRADED, VOTE_FAIL } vote_status_t;

#define TOL 0.02F       /* agreement tolerance in the signal's unit */

static float fmin2(float a, float b) { return (a < b) ? a : b; }
static float fmax2(float a, float b) { return (a > b) ? a : b; }
static float median3(float a, float b, float c)
{
    return fmax2(fmin2(a, b), fmin2(fmax2(a, b), c));
}

vote_status_t vote_2oo3(const channel_t ch[3], float *out, uint8_t *suspect_mask)
{
    uint8_t valid_count = 0U;
    *suspect_mask = 0U;

    for (uint8_t i = 0U; i < 3U; i++)
    {
        if (ch[i].valid) { valid_count++; }
        else             { *suspect_mask |= (uint8_t)(1U << i); }
    }

    if (valid_count == 3U)
    {
        const bool ab = fabsf(ch[0].value - ch[1].value) <= TOL;
        const bool ac = fabsf(ch[0].value - ch[2].value) <= TOL;
        const bool bc = fabsf(ch[1].value - ch[2].value) <= TOL;

        if (!ab && !ac && !bc) { return VOTE_FAIL; }       /* no two channels agree */

        *out = median3(ch[0].value, ch[1].value, ch[2].value);
        if (ab && ac && bc) { return VOTE_OK; }

        if (!ab && !ac) { *suspect_mask |= 0x01U; }        /* channel disagrees with both others */
        if (!ab && !bc) { *suspect_mask |= 0x02U; }
        if (!ac && !bc) { *suspect_mask |= 0x04U; }
        return VOTE_DEGRADED;
    }

    if (valid_count == 2U)
    {
        uint8_t idx[2];
        uint8_t n = 0U;
        for (uint8_t i = 0U; i < 3U; i++)
        {
            if (ch[i].valid) { idx[n] = i; n++; }
        }
        if (fabsf(ch[idx[0]].value - ch[idx[1]].value) <= TOL)
        {
            *out = 0.5F * (ch[idx[0]].value + ch[idx[1]].value);
            return VOTE_DEGRADED;
        }
    }

    return VOTE_FAIL;
}
```

**Design notes**

- The `valid` flags must come from checks that reject non-finite values (NaN, infinity), because comparisons with NaN are false and can misclassify a channel.
- A real implementation latches suspect channels over several cycles and applies a discrepancy time before declaring a fault, to avoid reacting to short disturbances while still reacting within the fault tolerant time interval.
- The tolerance must reflect the combined measurement uncertainty. A tolerance that is too wide hides faults, and one that is too narrow causes false alarms.
- The voter runs in a single execution context, so it is a common point. Its independence from the channels, and its own integrity level, belong in the safety argument.

### Independence and Common Cause Analysis

**Refresher: freedom from interference**

Freedom from interference is the property that a fault in one software element cannot cause a failure in another through shared resources (memory, CPU time, communication). It is a prerequisite for claiming that two redundant elements, or an element and its monitor, are independent when they run on the same hardware.

**Dependent failure analysis**

Safety standards require analysing dependent failures: common cause failures (a single root cause affects several elements) and cascading failures (a failure in one element causes failure in another). A practical checklist:

| Coupling factor | Question | Typical countermeasure |
| --- | --- | --- |
| Shared requirements | Do redundant elements implement the same flawed requirement? | Independent requirements review, functional diversity |
| Shared code or libraries | Is any code, library or generated code common? | Use distinct implementations or isolate and qualify the shared part |
| Shared tools | Same compiler, code generator or analysis tool? | Diverse toolchains, or tool qualification and compensating verification |
| Shared platform | Same OS, middleware or hardware? | Diverse platforms, partitioning, independent hardware |
| Shared data or inputs | Common sensor or input faults? | Independent sensors, input diversity, plausibility checks |
| Shared resources | CPU time, memory, buses, clocks, power? | Partitioning, separate supplies and clocks |
| Shared development team or process | Same people, review, test? | Independent teams and verification |
| Shared environment | Temperature, vibration, electromagnetic disturbance, radiation | Physical separation, shielding, diversity of design |
| Shared maintenance and updates | Updates applied identically to all channels? | Staggered, independently reviewed updates preserving diversity |

**Back-to-back testing**

Running diverse versions against the same test inputs and comparing outputs finds faults in one or more versions. It also exposes specification ambiguity. It cannot detect cases where all versions agree on a wrong result.

### Standards Perspective

| Standard | Relevant content (verify clause and table numbers in the edition used) |
| --- | --- |
| IEC 61508-3 | Software architecture design measures include fault detection and diagnosis, error detecting and correcting codes, failure assertion programming, safety bag techniques, diverse programming, backward recovery, re-try fault recovery, graceful degradation and dynamic reconfiguration, with recommendation strength varying with SIL. IEC 61508-2 includes rules for combining elements into redundant architectures, with systematic capability and hardware fault tolerance. IEC 61508-6 provides a method for estimating a beta factor for common cause failures |
| ISO 26262-6 | Software architectural design includes mechanisms for error detection (plausibility checks, detection of data errors, external monitoring, control flow monitoring, diverse software design) and error handling (static recovery, graceful degradation, independent parallel redundancy, correcting codes for data) |
| ISO 26262-9 | ASIL decomposition and dependent failure analysis |
| ISO 13849-1 | Safety categories (B, 1, 2, 3, 4) with redundancy and monitoring requirements. Categories 2, 3 and 4 need adequate measures against common cause failure, assessed by a scoring list in an annex. [Unverified] A minimum score of 65 is commonly cited, with diversity measures earning part of the points |
| IEC 62061 | Common cause failure assessment with a beta factor for subsystems |
| DO-178C and ARP4754A | System-level architectures can use independent or dissimilar items to assign development assurance levels. DO-178C discusses multiple-version dissimilar software and its verification. Credit depends on the system safety assessment and demonstrated independence |
| EN 50128 | Rail software techniques include diverse programming and other fault tolerance measures, with recommendation strength depending on SIL |

**ASIL decomposition**

Decomposition splits a safety requirement of a given ASIL into redundant requirements allocated to sufficiently independent elements, each with a lower ASIL, written as ASIL X(Y) meaning "ASIL X element decomposed from an original ASIL Y requirement":

| Original ASIL | Permitted decomposition (typical) |
| --- | --- |
| ASIL D | D(D) + QM(D), C(D) + A(D), B(D) + B(D) |
| ASIL C | C(C) + QM(C), B(C) + A(C) |
| ASIL B | B(B) + QM(B), A(B) + A(B) |
| ASIL A | A(A) + QM(A) |

Decomposition is valid only if the elements are independent, shown by dependent failure analysis and freedom from interference. The original ASIL still applies to the combined safety goal and to the integration of the elements. Decomposition is not a way to lower the rigor of an element that shares a failure cause with its partner.

**Timing constraint**

Detection and reaction must complete before the hazard occurs. With the fault tolerant time interval $T_{FTTI}$ (the time from a fault's occurrence to a possible hazardous event if no reaction occurs), the fault detection time $T_{FDTI}$ and the fault reaction time $T_{FRTI}$ must satisfy:

$$T_{FDTI} + T_{FRTI} \le T_{FTTI}$$

For recovery blocks, the worst-case execution time includes the primary, the acceptance test, rollback and all alternates.

### Applications in Robotics and Automation

- **Dual-channel safety controllers.** Two processors (often different architectures) run independently developed safety firmware. They cross-compare inputs, internal state and outputs within a defined discrepancy time, and either channel can trigger the safe state (a 1oo2 arrangement). This supports achieving ISO 13849-1 Category 3 or 4 structures.
- **Redundant position and speed sensing.** Two encoders using different measuring principles (for example resolver and incremental encoder) feed independent channels, and a monitor compares results.
- **Safe stop functions.** Safe torque off, safe stop 1 and safe stop 2 can be implemented in diverse channels, with a monitoring channel that checks stopping behaviour (ramp, time, standstill) independently of the controller.
- **Autonomous mobile robots.** An independent safety laser scanner with its own certified logic acts as a functionally diverse protection against faults in the navigation and planning stack. Multiple sensing modalities (lidar, vision, bumpers) provide diversity at the sensor level.
- **Learning-based components.** A runtime monitor or Simplex-style safety controller restricts a learned controller or perception stack to a verified envelope. Perception outputs can be cross-checked against classical algorithms or independent sensors.
- **ROS 2 and middleware.** Planning and perception nodes sit outside the safety function. Supervisors, lifecycle management and watchdogs improve availability, but they do not replace an independent safety channel with its own certified platform.
- **Degradation modes.** Define the allowed modes (normal, reduced speed, controlled stop, power removed), what triggers each, and verify transitions with fault injection.

**Historical examples often cited for diverse redundancy** (verify details before citing):

- Space shuttle avionics used four identical primary computers running one software system and a separately developed backup flight system.
- Commercial fly-by-wire systems have used dissimilar computers and dissimilar software developed by different teams, and triple-triple redundant flight computers with different processor types and compilers.

### Fault Injection and Verification

Claims about error detection and recovery must be tested, because fault tolerance code is rarely exercised by normal tests.

| Method | What it exercises |
| --- | --- |
| Software-implemented fault injection | Corrupted variables, flipped bits, altered return values, skipped calls |
| Message-level injection | Loss, delay, duplication, corruption of messages and sensor values |
| Timing faults | Delayed or starved tasks, interrupt storms, clock drift |
| Hardware fault injection | Pin-level, power glitch, clock and radiation-style tests (where feasible) |
| Mutation of the code | Check that tests and monitors detect seeded defects |
| Simulation with hazard scenarios | Check system-level behaviour across fault combinations |
| Back-to-back and differential testing | Disagreement between diverse versions on large input sets |

**Evidence to collect**

- Measured detection rates and detection latencies per fault class.
- Measured reaction times against the fault tolerant time interval.
- Demonstration that safe states are reached and maintained.
- Evidence that the monitoring and recovery code does not introduce new hazards (false trips, deadlocks, timing violations).

### Costs and Trade-offs

- **Development cost.** NVP multiplies development and verification effort by roughly the number of versions, plus voter and integration effort, though reported shares vary widely.
- **Complexity.** Voters, checkpoint and rollback logic, and failover switching add code that can itself fail. Fault tolerance mechanisms must be simpler and more thoroughly verified than the functions they protect.
- **Timing.** Sequential schemes such as recovery blocks have variable worst-case time. Parallel schemes need more processing resources and synchronisation.
- **Availability versus safety.** Architectures that trip on any disagreement favour safety and reduce availability, while voting schemes favour continued operation.
- **Maintenance.** Updates must preserve diversity and independence. Applying the same patch to all versions can reintroduce common faults.

### Common Pitfalls

- **Treating identical replicas as fault-tolerant software.** Identical copies protect against random hardware faults only.
- **Assuming independent teams give independent failures.** Common specifications, difficult inputs and shared tools correlate failures.
- **Weak acceptance tests.** Tests that only check ranges accept plausible wrong results.
- **Monitors that share a cause with the monitored function.** Shared clock, memory, library or data source defeats the check.
- **Unreliable voter and switchover logic.** A faulty voter or switch can defeat redundancy and should be small, verified and, where practical, replicated.
- **Ignoring the consistent comparison problem.** Different but valid numerical results can cause divergent behaviour and false disagreements.
- **Unbounded recovery time.** Retries and rollbacks that exceed the fault tolerant time interval make the mechanism ineffective.
- **No safe state definition.** Detecting an error is useless if the reaction is undefined or hazardous.
- **Forgetting specification faults.** Diversity does not fix a wrong requirement. Independent requirements validation is needed.
- **Over-crediting diversity.** Claiming multiplied failure probabilities for software versions without evidence is unsafe.
- **Untested fault tolerance code.** Recovery paths that have never been executed often fail when first used.
- **Diversity erosion.** Shared libraries, common code generators and identical updates silently remove the intended independence over a product's life.

**Key Points**

- Software design faults are systematic, so identical redundant copies fail together. Design diversity, functional diversity and independent monitors are the principal defences.
- Fault tolerance combines error detection, containment, recovery and a defined safe state, and each needs independent, tested mechanisms.
- Main techniques are N-version programming, recovery blocks, N-self-checking programming, data diversity, command/monitor pairs, Simplex-style runtime assurance and safety bags. Software-implemented hardware fault tolerance and watchdogs address random hardware faults and hangs.
- Independent development does not ensure independent failure, because difficult inputs and shared specifications correlate faults, which the difficulty-variation model quantifies.
- Common cause failures dominate redundant architectures, so independence evidence (dependent failure analysis, freedom from interference, coupling factor review) matters more than the channel count.
- Standards give qualitative credit for diversity through architecture measures, ASIL decomposition, beta factors and common cause scoring, and they require that detection plus reaction time fits within the fault tolerant time interval.
- In robotics, typical applications are dual-channel safety controllers, diverse sensing, independent safety scanners and safety monitors around learned or complex controllers.
- Fault tolerance code must be small, verified and exercised through fault injection, because it is a safety-critical component itself.

**Foundational Literature**

- Avizienis, Laprie, Randell and Landwehr: basic concepts and taxonomy of dependable and secure computing (2004)
- Randell: system structure for software fault tolerance, introducing recovery blocks (1975)
- Avizienis: the N-version approach to fault-tolerant software (1985)
- Knight and Leveson: an experimental evaluation of the assumption of independence in multiversion programming (1986)
- Eckhardt and Lee: a theoretical basis for the analysis of multiversion software subject to coincident errors (1985)
- Littlewood and Miller: conceptual modeling of coincident failures in multiversion software (1989)
- Ammann and Knight: data diversity, an approach to software fault tolerance (1988)
- Laprie, Arlat, Beounes and Kanoun: definition and analysis of hardware- and software-fault-tolerant architectures (1990)
- Sha: using simplicity to control complexity, introducing the Simplex architecture (2001)

### Next Steps

**Related Topics**

- Freedom from interference and partitioning of mixed-criticality software
- ASIL decomposition and dependent failure analysis in practice
- Runtime assurance and safety monitors for learning-enabled robot controllers
- Safe state design, watchdog architectures and fault reaction timing
- Dual-channel safety controller design and ISO 13849-1 categories
- Common cause failure modelling with beta factors (IEC 61508-6, IEC 62061)
- Software fault injection tools and campaign design
- Control flow checking and software-implemented hardware fault tolerance
- Voting algorithms, inexact voting and the consistent comparison problem
- Fail-operational architectures for autonomous mobile robots and vehicles
- Safety case construction for redundant architectures with Goal Structuring Notation
- SOTIF and safety of the intended functionality for perception-based systems