## Safe States and Fail Safe, Fail Operational Design


A **safe state** is a condition of a system in which the hazard under consideration is not present, or is controlled to a tolerable level. Safe-state design asks three questions for every foreseeable fault:

1. What condition is safe?
2. Can the system reach it, and stay in it, long enough?
3. If it cannot, how must the system keep working until it can?

Two design philosophies answer these questions:

- **Fail-safe**: on a detected fault, the system moves to a safe state, usually one in which it stops doing its task.
- **Fail-operational**: on a detected fault, the system continues to provide its safety-relevant function, fully or in a reduced form, for a defined time or indefinitely.

Both appear throughout functional safety standards. Examples are IEC 61508 (generic functional safety), ISO 13849-1 and IEC 62061 (machinery), ISO 10218 (industrial robots), ISO 3691-4 (driverless industrial trucks), IEC 61800-5-2 (safety functions of drives), and ISO 26262 (road vehicles, which defines the timing vocabulary used below). Terminology and clause numbering differ between editions, so check the edition your project is bound to.

In robotics and automation the topic answers questions such as:

- When a robot arm loses power or a controller crashes, what state must it end up in, and what makes it get there?
- Why is "switch everything off" a safe state for a bolted-down arm but a dangerous one for a balancing humanoid or a drone?
- How fast must a fault be detected and handled, and what bounds that time?
- When is redundancy needed so the robot keeps working after a fault, and what does it cost?
- How are degraded modes, reset behavior, and energy reserves specified so the safe state is actually reached and held?

### Prerequisites

Each prerequisite comes with a robotics example. Work through any that feel unfamiliar, because the design patterns below use all of them.

#### Fault, error, failure

- **Fault**: an abnormal condition in a component (a cut encoder cable, a software defect).
- **Error**: a deviation of an internal state from the correct value (a position reading frozen at a stale value).
- **Failure**: the element no longer delivers its required function (the arm does not stop on command).

#### Hazard and safety function

A **hazard** is a potential source of harm, for example an AMR (autonomous mobile robot) moving near a person. A **safety function** is a function whose failure can raise risk. It is built as a chain: sensor, logic, actuator. Example: a safety LiDAR detects a person, a safety controller evaluates the protective field, and a drive removes motor torque.

#### Diagnostic coverage and detected versus undetected faults

A **dangerous** fault can prevent the safety function from acting. **Diagnostic coverage (DC)** is the fraction of dangerous faults that built-in diagnostics detect. Fail-safe and fail-operational designs both depend on detection. A fault that is not detected cannot trigger a reaction, which is why a "fail-safe" claim is only as strong as the diagnostics behind it.

#### Hardware fault tolerance and the MooN notation

**Hardware fault tolerance (HFT)** of $N$ means $N+1$ faults are needed to lose the function. IEC 61508 writes architectures as **MooN**: $N$ independent channels, of which $M$ are sufficient to perform the safety function. For a MooN structure, $HFT=N-M$. A single channel (1oo1) has HFT 0. A structure with two channels in which either one suffices (1oo2) has HFT 1.

#### Fault tolerant time interval

The **fault tolerant time interval (FTTI)** is the time from the occurrence of a fault to the moment a hazardous event could occur if no safety mechanism acted. It is the deadline for fault handling. ISO 26262-1 also defines the fault detection time interval (FDTI), fault reaction time interval (FRTI), and fault handling time interval (FHTI), and other domains use equivalent ideas under names such as process safety time.

#### Availability and spurious trips

**Availability** is the fraction of time a function is usable. A **spurious trip** is a protective action with no real demand behind it, caused by a fault or noise, that stops the machine unnecessarily. Fail-safe designs trade availability for safety, and fail-operational designs try to recover it.

**Checkpoint 1**

1. A fixed industrial arm loses power. Its joint brakes are spring-applied and release only when powered. Is power loss a reliable way to reach a safe state for this arm?
2. A humanoid robot loses all power while walking. Is "power off" a safe state?
3. A fault has FTTI = 100 ms. Detection takes 30 ms and the reaction takes 80 ms. Is the requirement met?

*Answers:* (1) Yes, for the stopping hazard. The brake engages without needing power, so the safe state is passive. Secondary hazards such as a trapped person still need release provisions. (2) No. Without torque the robot typically falls, and the fall is itself the hazard, so a different, active safe state is needed. (3) No. $30+80=110$ ms exceeds 100 ms by 10 ms.

We need these prerequisites first because every design decision below balances four quantities: how fast a fault is detected, how fast the reaction completes, whether a reachable safe state exists, and how many independent channels survive a fault.

### Safe States

#### What a safe state is, and is not

- A safe state is defined **relative to a hazard and an operating situation**. A state that is safe against collision may be unsafe against a falling load.
- It is **not always "off"**. Removing power is safe only if removing power removes the hazard.
- A system can have **several safe states**, ordered by preference and by what is reachable after which fault.
- IEC 61508 describes the safe state of the equipment under control as the state in which safety is achieved. ISO 26262 describes it as an operating mode of the item without unreasonable risk. Both are phrased around risk, not around switching things off.

#### Passive and active safe states

| Property | Passive safe state | Active safe state |
| --- | --- | --- |
| Reached by | Removing energy or releasing a command | Executing a controlled action |
| Maintained by | Physics or stored mechanical energy (spring brake, gravity, mechanical stop) | Continued control and energy supply |
| Needs a working controller | No | Yes |
| Typical examples | Arm with spring-applied brakes held stopped, valve that closes on loss of air | Controlled sit-down of a legged robot, hover or landing of a drone, balancing a payload while decelerating |
| Fault tolerance | Naturally robust to control and power loss | Needs redundancy and backup energy to survive a fault |

Passive safe states are preferred wherever they exist, because they survive the loss of the very resources that a fault is likely to take away (power, computing, communication). An active safe state makes the design fail-operational for at least the duration of the transition.

#### How to determine candidate safe states

For each hazard and operating mode, check the following:

1. **Does the state remove the hazard?** A stopped AMR removes the collision hazard, but not on a slope without a brake.
2. **Is it reachable from every operating state, within the FTTI, after each relevant fault?**
3. **Can it be maintained** for as long as needed, including after loss of power and communication?
4. **Does it create a secondary hazard?** Examples: a sudden maximum-deceleration stop tips a tall load, a stopped arm traps a person, an immediate power cut drops a vertical axis.
5. **How is it left safely?** Reset, restart, and recovery must not create a new hazard (see below).

#### Robotics examples

| System | Candidate safe state | Type | Notes |
| --- | --- | --- | --- |
| Fixed industrial arm with spring-applied brakes | Torque removed, brakes engaged | Passive | Secondary hazards: trapped person (needs brake release means), load drop if brake worn |
| AMR on a flat floor | Wheels braked, torque removed | Passive | A slope requires a holding brake rated for it |
| AMR carrying a tall load | Deceleration-limited controlled stop, then torque removed | Active, then passive | A maximum-deceleration stop can itself tip the load |
| Mobile manipulator with a gripped part | Hold position, then controlled release or retract | Active | Dropping the part may be a hazard in itself |
| Legged or humanoid robot | Controlled crouch or sit-down | Active | Torque off typically results in a fall |
| Multirotor drone | Controlled landing or hover | Active | Loss of thrust is the hazard |

#### Safe-state specification

A safe state needs a written specification, not just a name. A template:

```yaml
safe_state:
  id: SAFE-1
  name: Controlled stop, then torque off
  applies_to_modes: [automatic, manual_drive]
  hazards_addressed: [H-1, H-2]
  entry_conditions:
    - protective field violated
    - non-critical diagnostic fault
  max_time_to_enter_ms: 1200        # assumed value, derived from stopping analysis
  maintained_by: [spring_applied_brake, dual_channel_sto]
  hold_duration: indefinite, no external power required
  secondary_hazards: [load shift on deceleration, person trapped by stopped vehicle]
  mitigations: [deceleration limit, brake release procedure]
  exit_conditions:
    - cause cleared
    - area confirmed clear
    - deliberate manual reset command
  automatic_restart: false
```

Values here are illustrative. A real project derives each one from its risk assessment.

### Stopping as the Most Common Safe State

For machinery, the safe state is usually "stopped". Two standards describe how a stop is realized.

#### Stop categories (IEC 60204-1)

| Category | Description |
| --- | --- |
| 0 | Uncontrolled stop: immediate removal of power to the machine actuators |
| 1 | Controlled stop with power available to the actuators to achieve the stop, then removal of power when the stop is achieved |
| 2 | Controlled stop with power left available to the actuators |

Emergency stop functions are required to operate as category 0 or category 1.

#### Drive safety functions (IEC 61800-5-2)

| Function | Meaning | Closest stop category |
| --- | --- | --- |
| **STO** (safe torque off) | Removes the energy that can produce torque. The motor can coast. | 0 |
| **SS1** (safe stop 1) | Monitored deceleration (time-based or ramp-based), then STO | 1 |
| **SS2** (safe stop 2) | Monitored deceleration, then safe operating stop | 2 |
| **SOS** (safe operating stop) | Holds position under monitoring while torque stays available | Used after SS2 |
| **SBC** (safe brake control) | Safe control of an external brake | Supports 0 and 1 |
| **SBT** (safe brake test) | Test that the brake can hold | Supports latent fault detection |
| **SLS** (safely limited speed) | Monitors speed against a limit | Not a stop |

Key engineering consequences:

- **STO does not stop motion.** It only removes torque. For a vertical axis or a vehicle on a slope, STO alone allows a drop or roll, so a brake function (SBC with a tested brake) is part of the safe state.
- **STO is not electrical isolation.** Lockout for maintenance needs additional measures.
- **A controlled stop (SS1) needs power and a working drive during the ramp.** If a fault removes that capability, the system must fall back to category 0. This fallback is a fail-operational element inside a fail-safe design.
- **Choice of category is a risk decision.** Category 0 is quickest to remove power but gives the longest and least predictable stopping distance. Category 1 stops sooner and more predictably, but depends on drive function for a short time.

**Checkpoint 2**

1. Which stop category lets the controller decelerate the motor on a ramp before torque is removed?
2. An AMR on a ramp receives an STO command. What other function is needed to keep it stationary?

*Answers:* (1) Category 1, implemented for drives as SS1. (2) A holding brake, commanded through a safe brake control function, with a brake test to detect degradation.

### The Fault Handling Timeline

A safe state is useful only if it is reached before the hazard occurs. The timeline below uses the ISO 26262-1 vocabulary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor" stroke-width="2">

<title>Fault Handling Timeline (svg_diagram)</title>

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="400" y="24" font-size="16" font-weight="bold">Fault Handling Timeline (svg_diagram)</text>

</g>

<line x1="40" y1="110" x2="775" y2="110" />

<line x1="60" y1="95" x2="60" y2="125" />

<line x1="330" y1="95" x2="330" y2="125" />

<line x1="560" y1="95" x2="560" y2="125" />

<line x1="720" y1="95" x2="720" y2="125" />

<rect x="60" y="132" width="270" height="26" />

<rect x="330" y="132" width="230" height="26" />

<line x1="60" y1="196" x2="560" y2="196" />

<line x1="60" y1="188" x2="60" y2="204" />

<line x1="560" y1="188" x2="560" y2="204" />

<line x1="60" y1="236" x2="720" y2="236" />

<line x1="60" y1="228" x2="60" y2="244" />

<line x1="720" y1="228" x2="720" y2="244" />

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="60" y="84">Fault occurs</text>

<text x="330" y="84">Fault detected</text>

<text x="560" y="84">Safe state reached</text>

<text x="720" y="70">Hazardous event</text>

<text x="720" y="84">(if no reaction)</text>

<text x="195" y="150">FDTI: detection</text>

<text x="445" y="150">FRTI: reaction</text>

<text x="310" y="188">FHTI = FDTI + FRTI (fault handling)</text>

<text x="390" y="228">FTTI (fault tolerant time interval)</text>

<text x="400" y="278" font-size="14">Requirement: FHTI is less than or equal to FTTI. The remaining gap is the margin.</text>

</g>

</svg>

The core relation is:

$$t_{detect} + t_{react} \le FTTI$$

with $t_{detect}$ the worst case from fault occurrence to detection and $t_{react}$ the worst case from detection to reaching the safe state. Points that matter in practice:

- **Worst case, not nominal.** $t_{detect}$ includes the diagnostic test interval. A fault that occurs just after a periodic test waits one whole interval before being found.
- **Include every stage.** Communication, scheduling, filtering, debounce, actuator response, and mechanical release time all belong in $t_{react}$.
- **Diagnostic test rate.** ISO 13849-1 Category 2 structures commonly specify a test rate at least 100 times the demand rate, so detection keeps up with how often the function is needed.
- **Latent faults need their own timeline.** A fault in a protective element (for example, a worn brake) may not matter until a demand occurs. It is handled by start-up tests, periodic tests, and proof tests rather than by the FTTI of the fault itself.

#### Fault reaction table with an automated check

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class FaultReaction:
    fault: str
    detect_ms: float      # worst case, including diagnostic interval and evaluation
    react_ms: float       # worst case from detection to safe state
    ftti_ms: float        # fault tolerant time interval from the hazard analysis
    safe_state: str

    @property
    def total_ms(self):
        return self.detect_ms + self.react_ms

    @property
    def margin_ms(self):
        return self.ftti_ms - self.total_ms


table = [
    FaultReaction("LiDAR protective output stuck", 30, 70, 200, "SAFE-1"),
    FaultReaction("Wheel encoder loss of signal", 20, 60, 100, "SAFE-1"),
    FaultReaction("Safety controller heartbeat lost", 30, 90, 100, "SAFE-0"),
    FaultReaction("Drive STO channel 1 stuck", 500, 80, 1000, "SAFE-0"),
]

for r in table:
    verdict = "OK" if r.margin_ms >= 0 else "VIOLATES FTTI"
    print(f"{r.fault}: detect+react = {r.total_ms:.0f} ms, "
          f"FTTI = {r.ftti_ms:.0f} ms, margin = {r.margin_ms:.0f} ms -> {verdict}")
```

**Output** (expected, derived by hand calculation):

```text
LiDAR protective output stuck: detect+react = 100 ms, FTTI = 200 ms, margin = 100 ms -> OK
Wheel encoder loss of signal: detect+react = 80 ms, FTTI = 100 ms, margin = 20 ms -> OK
Safety controller heartbeat lost: detect+react = 120 ms, FTTI = 100 ms, margin = -20 ms -> VIOLATES FTTI
Drive STO channel 1 stuck: detect+react = 580 ms, FTTI = 1000 ms, margin = 420 ms -> OK
```

The numbers are illustrative. A violated margin is resolved by faster detection (shorter test interval, heartbeat timeout), faster reaction (direct hardware path to the drive), or a longer FTTI (lower speed, longer sensor range).

### Fail-Safe Design

Fail-safe design arranges the system so that faults, including loss of power, move it toward the safe state without needing the failed resource to cooperate.

#### Design principles

1. **Energy removal gives the safe state.** Use normally-closed brakes (spring applied, released by power), de-energize-to-trip safety outputs, and contactors that open on loss of coil power. The safe state is then reached by physics when control or power disappears.
2. **Use the fail-safe direction on purpose.** For some hazards the safe action requires energy (a fire suppression valve that must open, a robot that must hold a load). Energy removal is not safe there, and the design must instead supply backup energy or use a different safe state.
3. **Make dangerous failures detectable.** Use dynamic signals instead of static levels (a toggling signal or test pulses on safety inputs and outputs), because a stuck level looks the same as a valid level.
4. **Prefer positive-mode and forcibly guided elements.** Relay contacts that are mechanically linked allow monitoring of the contact state, so a welded contact is revealed.
5. **Fail towards the safe value.** Default inputs and outputs, uninitialized values, and timeout values should map to the safe command (zero velocity, brake on).
6. **Boot into the safe state.** Safety outputs remain de-energized until start-up self-tests pass and the safety function is confirmed ready.
7. **Latch faults.** A detected dangerous fault holds the safe state until deliberate recovery, so intermittent faults cannot flicker the system back into operation.
8. **Separate the monitor from the monitored.** A watchdog or monitor that shares the processor, clock, or supply of the function it watches can fail with it.
9. **Cross-check channels.** In a two-channel structure, each channel monitors the other, and any disagreement beyond a tolerance leads to the safe state.

#### Software and watchdog pattern

A common pattern services an independent external watchdog only when every check of the cycle has passed. If checks fail or the software hangs, the watchdog stops being serviced and its hardware forces the outputs to the safe state.

```c
/* Illustrative pattern, not production firmware. */
void safety_task_10ms(void)
{
    bool ok = true;
    ok &= inputs_fresh_and_plausible();
    ok &= cross_channel_compare_ok();
    ok &= memory_and_clock_checks_ok();
    ok &= previous_cycle_deadline_met();

    if (ok) {
        watchdog_service();       /* external window watchdog */
    } else {
        outputs_set_safe();       /* de-energize safety outputs */
        /* Do not service the watchdog: hardware forces the safe state. */
    }
}
```

Points that make the pattern effective: the watchdog is a separate device with its own clock, it uses a window (too early and too late are both faults), and the safe action does not depend on software that has failed.

For robotics middleware: [Inference] ROS 2 offers QoS policies such as Deadline and Liveliness that let a node detect missed or stopped publishers, and these are useful for a non-safety supervision layer. They are not by themselves evidence for a safety integrity claim. A typical architecture places the safety function in a certified safety controller or a safety-qualified partition, with the general-purpose stack monitored from the outside.

#### Energy for the safe state

Reaching a safe state often needs energy: to run a controlled ramp-down, release a brake open in a fail-safe sense (for power-to-release brakes, to hold them released during the stop), or keep monitoring alive. Loss of power is itself a fault, so a controlled stop needs a **hold-up reserve** (capacitors, supercapacitors, or battery) sized for the worst case.

For a constant-power draw $P$ over a hold-up time $t_{hold}$ with a supply falling from $V_0$ to a minimum usable voltage $V_{min}$, the required capacitance is:

$$C \ge \frac{2\,P\,t_{hold}}{V_0^{2}-V_{min}^{2}}$$

```python
def required_capacitance(power_w, hold_s, v_start, v_min, margin=1.0):
    energy_j = power_w * hold_s
    return margin * 2 * energy_j / (v_start**2 - v_min**2)


c_min = required_capacitance(150, 1.2, 24.0, 18.0)
c_design = required_capacitance(150, 1.2, 24.0, 18.0, margin=1.5)
print(f"Minimum capacitance: {c_min:.2f} F")
print(f"With 1.5x margin:    {c_design:.2f} F")
```

**Output** (expected, derived by hand calculation):

```text
Minimum capacitance: 1.43 F
With 1.5x margin:    2.14 F
```

This idealized result ignores converter efficiency, equivalent series resistance, ageing, and low-temperature capacity loss, so a real design applies larger margins and verifies the reserve by test. The values are illustrative.

#### Limits of fail-safe

- **It depends on detection.** Undetected dangerous faults still defeat it, so diagnostic coverage bounds the claim.
- **It reduces availability.** Each trip stops production. Frequent nuisance trips push users to bypass or defeat safeguards, and defeating a safeguard is itself a recognized hazard (see ISO 14119 for interlocking devices).
- **A safe state can be defeated by a latent fault.** A worn brake or a welded contact removes the passive safe state silently, so brake tests and contact monitoring are part of the design.
- **It needs a reachable safe state.** Where none exists, fail-safe is not enough.

### Failure Behavior Terminology

Terms are used with slightly different meanings across industries, so a specification should define them. A common usage:

| Term | Behavior after a fault | Typical use |
| --- | --- | --- |
| Fail-safe | Moves to a defined safe state, usually stopped | Machinery, process safety |
| Fail-stop | Halts and stays halted | Computing, controllers |
| Fail-silent | Stops producing outputs (no erroneous outputs) | Communication nodes, lockstep processors |
| Fail-passive | Disengages and leaves control to another party or to physics | Avionics, driver assistance |
| Fail-degraded (graceful degradation) | Continues with reduced capability inside safe limits | Mobile robots, vehicles |
| Fail-operational | Continues to deliver the required function after the fault | Flight control, drive-by-wire, balancing robots |

The relationships form a spectrum. Fail-silent behavior is often the building block, since a channel that reliably goes silent on a fault makes redundancy simple: the healthy channel can take over without having to guess which one is wrong.

### Choosing Between Fail-Safe and Fail-Operational

```mermaid
flowchart TD
    A["Hazard and safety function identified"] --> B{"Passive safe state exists?<br/>Reached by removing energy"}
    B -->|"Yes"| C{"Reachable within FTTI<br/>and maintainable?"}
    B -->|"No"| F["Active safe state needed<br/>or fail-operational design"]
    C -->|"Yes"| D["Fail-safe design<br/>detect fault, react, enter safe state"]
    C -->|"No"| F
    F --> G{"Is time-limited degraded function<br/>enough to reach a safe state?"}
    G -->|"Yes"| H["Fail-degraded or time-limited operation<br/>redundancy for the transition only"]
    G -->|"No"| I["Full fail-operational design<br/>hot redundancy, voting, independent supplies"]
    D --> J["Specify safe state attributes,<br/>timing, exit conditions"]
    H --> J
    I --> J
```

| Consideration | Fail-safe | Fail-operational |
| --- | --- | --- |
| Behavior after a fault | Stops or moves to a safe state | Keeps performing the function |
| Needs redundancy | Often only for detection or the stop path | For the full function chain (sensing, compute, power, communication, actuation) |
| Complexity and cost | Lower | Higher (more hardware, synchronization, voting, test effort) |
| Availability | Lower (trips on faults) | Higher |
| New failure modes | Few | Voting, switching, and monitoring logic add their own faults |
| Best when | A passive safe state is reachable and maintainable | Stopping is itself hazardous or no safe state can be reached without function |

A frequent outcome is a hybrid: the function is fail-safe at the top level, but the path to the safe state (power, braking, controlled deceleration) is fail-operational for a short, bounded time.

### Redundancy Architectures

Redundant architectures are described with the MooN notation from the prerequisites. The table uses the IEC 61508 convention: $M$ out of $N$ channels are sufficient to perform the safety function, which for a protective trip means $M$ channels must work to trip.

| Architecture | HFT | Behavior | Safety | Spurious trips | Continues after a fault? |
| --- | --- | --- | --- | --- | --- |
| 1oo1 | 0 | Single channel | Any dangerous fault loses the function | Any safe fault trips | No |
| 1oo1D | 0 | Single channel with diagnostics that detect dangerous faults and trip | Detected dangerous faults become safe | Trips on detected faults | No (fail-safe) |
| 1oo2 | 1 | Either channel can trip | High | Either channel's spurious trip stops the system (about twice the single rate) | No (fail-safe) |
| 2oo2 | 0 | Both channels must agree to act | Low (a dangerous fault in either blocks the action) | Low | Partly (spurious faults tolerated, dangerous ones not) |
| 2oo3 | 1 | Majority voting among three | High | Low | Yes (degrades to 1oo2 or 2oo2 after one fault, depending on policy) |
| 1oo2D | 1 | Two channels with diagnostics, one can continue alone after the other is detected faulty | High | Moderate | Limited (degrades to 1oo1D) |

The central trade-off: structures that favor safety (1oo2) raise spurious trips, structures that favor availability (2oo2) lower safety, and voted structures (2oo3) aim for both at the cost of a third channel and a voter.

#### Quantitative comparison

Simple steady-state approximations, valid when $\lambda\,MTTR \ll 1$, treat each channel as independent with a safe-failure rate $\lambda$ per hour and a mean time to repair $MTTR$ hours:

- Spurious trip rate, 1oo1: $\lambda$.
- Spurious trip rate, 1oo2: $\approx 2\lambda$ (either channel causes the trip).
- Spurious trip rate, 2oo3: $\approx 6\lambda^{2}\,MTTR$ (a first failure at rate $3\lambda$, then a second among the remaining two within the repair window, $2\lambda,MTTR$).
- Loss-of-function rate for two parallel channels (either alone sufficient), with a beta-factor $\beta$ for common cause: $\approx 2\bigl((1-\beta)\lambda\bigr)^{2}MTTR + \beta\lambda$.

```python
def rate_single(lam):
    return lam


def rate_either_of_two(lam):                 # any one channel is enough to cause the event
    return 2 * lam


def rate_both_of_two(lam, mttr, beta=0.0):   # both channels must be affected
    return 2 * ((1 - beta) * lam) ** 2 * mttr + beta * lam


def rate_two_of_three(lam, mttr):            # two of three channels must be affected
    return 6 * lam**2 * mttr


lam, mttr = 1e-5, 8.0

print("Spurious trip rate (per hour):")
print(f"  1oo1: {rate_single(lam):.2e}")
print(f"  1oo2: {rate_either_of_two(lam):.2e}")
print(f"  2oo3: {rate_two_of_three(lam, mttr):.2e}")
print("Loss of function rate for two parallel channels (per hour):")
print(f"  single channel:        {rate_single(lam):.2e}")
print(f"  dual, beta = 0:        {rate_both_of_two(lam, mttr):.2e}")
print(f"  dual, beta = 0.05:     {rate_both_of_two(lam, mttr, 0.05):.2e}")
```

**Output** (expected, derived by hand calculation):

```text
Spurious trip rate (per hour):
  1oo1: 1.00e-05
  1oo2: 2.00e-05
  2oo3: 4.80e-09
Loss of function rate for two parallel channels (per hour):
  single channel:        1.00e-05
  dual, beta = 0:        1.60e-09
  dual, beta = 0.05:     5.01e-07
```

Two lessons. First, 2oo3 cuts spurious trips by several orders of magnitude compared with 1oo1 or 1oo2 in this example. Second, a 5% common-cause fraction raises the loss rate of the dual-channel structure by a factor of about 300 compared with the independent case, and the common-cause term then dominates. Redundancy claims are only as strong as the independence argument. The rate values are illustrative assumptions, and these approximations ignore diagnostics, repair queues, and imperfect proof tests, so a safety case uses validated models.

**Checkpoint 3**

1. Which has the lower spurious trip rate, 1oo2 or 2oo2, and why is 2oo2 not simply preferred?
2. Two redundant controllers run identical software and share one 24 V supply. Does the pair give fail-operational behavior against a supply fault?

*Answers:* (1) 2oo2 has the lower spurious trip rate, because both channels must act. It is not preferred because a dangerous fault in either channel prevents the trip (HFT 0). (2) No. The shared supply is a common cause, so a single supply fault removes both channels at once. Identical software also shares systematic faults.

### Fail-Operational Design

#### Why and when it is needed

Fail-operational behavior is needed when no safe state can be reached by stopping, or when stopping is more hazardous than continuing:

- A legged robot, drone, or self-balancing platform whose safe state is an active, controlled action.
- A robot carrying a hazardous or unstable load that must be set down in a controlled way.
- A vehicle at speed that must reach a minimal-risk position rather than stop in a travel lane (SAE J3016 calls the target of such a maneuver a minimal risk condition).
- A medical or surgical robot that must hold or retract an instrument rather than freeze in place.
- High-availability automation where a trip costs more than the redundancy.

The function must survive a fault in **every element of the chain**: sensors, computing, communication, power, and actuators. A redundant computer feeding a single actuator remains vulnerable at the actuator.

#### Levels of operation after a fault

| Level | Meaning | Example |
| --- | --- | --- |
| Full fail-operational | Function continues without reduction | Triple-redundant encoders with voting keep full speed |
| Fail-degraded | Function continues with reduced capability inside safe limits | Reduced speed and larger protective field after one sensor fails |
| Time-limited operation | Function continues long enough to reach a safe state | Controlled deceleration after the main controller fails, using a backup controller and reserve energy |

Each level must define its limits and a maximum duration (ISO 26262-1 calls the allowed time for emergency operation the emergency operation tolerance time interval), after which the system must reach the safe state or the fault must be repaired.

#### The FDIR loop

Fail-operational designs rely on **fault detection, isolation, and reconfiguration (FDIR)**:

1. **Detection**: find that something is wrong (comparison between channels, plausibility checks, watchdogs, timeouts, CRC and sequence counters, built-in self-tests, current and voltage monitoring).
2. **Isolation**: decide **which** element is faulty. With two channels, disagreement shows a fault but not its location, which is why a third channel, diverse plausibility checks, or per-channel self-diagnosis is needed.
3. **Reconfiguration**: remove the faulty element and continue (switch to the standby channel, redistribute the load among the remaining actuators, limit speed).
4. **Reporting and repair**: record the fault, inform the operator or fleet manager, and schedule repair so a second fault does not meet the first (the repair time enters the formulas above).

Design details that decide whether failover works:

- **Standby type**: hot standby runs in parallel and is synchronized, so it can take over in milliseconds. Warm standby is partly initialized. Cold standby needs start-up time, which may exceed the FTTI.
- **State synchronization**: the backup needs current state to avoid a jump (bumpless transfer). Stale state is a classic cause of a bad failover.
- **Arbitration**: with redundant controllers, a rule decides which one commands each actuator. A defective rule can leave **no** controller in charge (all wait for another) or **two** (a split-brain condition). Hardware arbitration or a deterministic election protocol avoids both.
- **Independence of the voter**: a voter or switch common to all channels is a single point of failure, so it is simple, diagnosed, and often hardware-based.
- **Common cause**: separate supplies, grounds, clocks, communication links, physical locations, and where justified, diverse hardware or software.
- **Time bound**: detection plus isolation plus reconfiguration must fit the FTTI, with transients covered (the actuator must not glitch during the switch).

#### Voting on redundant signals

For three redundant analog sensors, a **mid-value select** (median) tolerates one wrong reading, and the disagreeing channel can be flagged.

```python
from statistics import median


def vote_3(values, tolerance):
    """Mid-value select for three redundant readings.
    Returns (voted_value, index_of_suspect_channel_or_None).
    Raises if more than one channel disagrees with the median."""
    voted = median(values)
    suspects = [i for i, v in enumerate(values) if abs(v - voted) > tolerance]
    if len(suspects) > 1:
        raise ValueError("more than one channel disagrees: no valid majority")
    return voted, (suspects[0] if suspects else None)


print(vote_3([1.00, 1.02, 0.99], 0.10))
print(vote_3([1.00, 1.02, 3.50], 0.10))
try:
    print(vote_3([1.00, 2.00, 3.00], 0.10))
except ValueError as e:
    print(f"{type(e).__name__}: {e}")
```

**Output** (expected, derived by hand calculation):

```text
(1.0, None)
(1.02, 2)
ValueError: more than one channel disagrees: no valid majority
```

The third case shows the limit of voting: when no majority exists, the system cannot tell which value is right and must fall back to a safe state or a conservative estimate. A production implementation also handles stale data, timestamps, persistence (a fault confirmed over several cycles), and what to do when a channel is already excluded.

#### Mode management and graceful degradation

A **mode manager** coordinates degraded operation. Its design rules are:

- Each mode has entry conditions, limits (speed, force, workspace), and exit conditions.
- Going to a safer mode can be automatic, but returning to a less restrictive mode needs a recovery condition and **hysteresis or a debounce time**, otherwise the system chatters between modes.
- The safe state is **latched**: leaving it requires a deliberate reset after the cause is cleared.
- A time limit on degraded operation forces the move to the safe state if repair does not happen.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Normal: self-tests pass
    Init --> SafeState: self-test fails
    Normal --> Degraded: single fault tolerated
    Degraded --> Normal: fault cleared and debounce elapsed
    Normal --> SafeState: unsafe condition or major fault
    Degraded --> SafeState: second fault or time limit exceeded
    SafeState --> Init: manual reset and area clear
```

A minimal sketch of the mode logic, with the latching behavior of the safe state:

```python
from enum import IntEnum


class Mode(IntEnum):
    NORMAL = 0
    DEGRADED = 1
    SAFE_STATE = 2       # latched until a deliberate reset


class ModeManager:
    SPEED_LIMIT = {Mode.NORMAL: 1.5, Mode.DEGRADED: 0.5, Mode.SAFE_STATE: 0.0}

    def __init__(self):
        self.mode = Mode.NORMAL

    def on_fault(self, severity):
        if severity == "major":
            self.mode = Mode.SAFE_STATE
        elif severity == "minor" and self.mode == Mode.NORMAL:
            self.mode = Mode.DEGRADED

    def on_fault_cleared(self):
        # Degraded mode may recover on its own (a real system adds debounce).
        # The safe state never recovers on its own.
        if self.mode == Mode.DEGRADED:
            self.mode = Mode.NORMAL

    def manual_reset(self, area_clear, faults_active):
        if self.mode == Mode.SAFE_STATE and area_clear and not faults_active:
            self.mode = Mode.NORMAL
            return True
        return False

    @property
    def speed_limit(self):
        return self.SPEED_LIMIT[self.mode]


m = ModeManager()
steps = [
    ("start", lambda: None),
    ("minor fault", lambda: m.on_fault("minor")),
    ("major fault", lambda: m.on_fault("major")),
    ("fault cleared", m.on_fault_cleared),
    ("reset, area occupied", lambda: m.manual_reset(False, False)),
    ("reset, area clear", lambda: m.manual_reset(True, False)),
]
for label, action in steps:
    action()
    print(f"{label}: mode={m.mode.name}, speed limit={m.speed_limit} m/s")
```

**Output** (expected, derived by hand tracing of the code):

```text
start: mode=NORMAL, speed limit=1.5 m/s
minor fault: mode=DEGRADED, speed limit=0.5 m/s
major fault: mode=SAFE_STATE, speed limit=0.0 m/s
fault cleared: mode=SAFE_STATE, speed limit=0.0 m/s
reset, area occupied: mode=SAFE_STATE, speed limit=0.0 m/s
reset, area clear: mode=NORMAL, speed limit=1.5 m/s
```

The sketch is a teaching model. A safety-rated mode manager is implemented on safety-qualified hardware and software, and its restart conditions come from the risk assessment (see the next section).

### Entering, Holding, and Leaving the Safe State

- **Entering**: the transition must be bounded in time and must not rely on the faulty element. Provide a fallback (for example, if a controlled stop cannot be executed, escalate to an immediate torque removal with brake).
- **Holding**: state how long the safe state must persist and what keeps it there. A holding brake needs periodic testing, and a monitoring function may need reserve power.
- **Leaving**: restart after a safe-state transition must not cause unexpected start-up. Typical requirements:
  - No automatic restart after a protective stop caused by a dangerous condition.
  - A deliberate reset action from a location with a view of the hazard zone.
  - Confirmation that the cause is cleared and the zone is empty.
  - A short, defined restart sequence (warning, delay, then motion). ISO 14118 addresses prevention of unexpected start-up.
- **Release of trapped persons**: after a stop, a person may be clamped. Provide a safe way to move the machine or release brakes, and treat that release function as a safety function of its own.

### Learned Components and Simplex Architectures

[Inference] A perception or planning component based on machine learning does not currently fit the failure-rate and technique-based evidence that functional safety standards expect for high integrity levels. A common structure is a **Simplex-style architecture**: a high-performance (possibly learned) controller operates inside a monitored envelope, and a simple, verifiable safety controller takes over, driving the system to a safe state or a conservative fallback, when the monitor detects that the envelope is about to be left. The learned component then improves availability, and the integrity claim rests on the simple layer. The validity of such an argument depends on the evidence provided and on the assessor's acceptance.

### Verification and Validation

| Method | What it shows |
| --- | --- |
| Fault injection (cut cable, short, stuck output, power loss, communication loss, clock fault, memory corruption) | The detection and reaction actually occur, within the required time |
| Timing measurement and worst-case analysis | $t_{detect}+t_{react}\le FTTI$ with margin, including communication and scheduling |
| Brake and stopping-distance tests | The safe state holds and the stopping behavior matches the model, including worst-case load and slope |
| Start-up and periodic self-tests, brake tests | Latent faults are revealed before a demand |
| Failover tests under load | Reconfiguration is bumpless, no split-brain, no gap in control |
| Fault tree analysis with the top event "safe state not reached when needed" | Combinations of faults that defeat the safe state and the independence of redundancy |
| Failure modes, effects, and diagnostic analysis | Detection coverage and reaction for each failure mode |
| Reset and restart tests | No unexpected start-up, correct behavior when the cause persists |

A useful artifact is a **fault-to-safe-state matrix**: each credible fault, how it is detected, the reaction, the resulting safe state, the time budget, and the test that verifies it. Combined with the timing table above, it turns the design into a checkable claim.

### Common Pitfalls

1. **Assuming "power off" is always safe.** Vertical axes, slopes, balancing robots, and held loads need active or braked safe states.
2. **Treating STO as a stop.** STO removes torque only, and motion continues until friction or a brake stops it.
3. **Ignoring the transition time.** A safe state that is reached after the FTTI does not prevent the hazard.
4. **Nominal timing instead of worst case.** Diagnostic intervals, scheduling jitter, and communication delays are part of the budget.
5. **Redundancy without independence.** Shared supplies, software, clocks, connectors, or environments defeat it, as the common-cause example shows.
6. **A single voter, switch, or arbitration element.** The element that implements redundancy becomes a single point of failure.
7. **Redundant computing with a single actuator or power path.** The function must be redundant end to end.
8. **No energy reserve for a controlled stop.** A fault that removes power removes the means of the stop.
9. **Untested latent protections.** A brake or contactor that failed silently removes the passive safe state.
10. **Automatic restart from the safe state.** This creates unexpected start-up and can re-expose a person to the hazard.
11. **Mode chatter.** Recovery without hysteresis oscillates between modes and may leave no consistent behavior.
12. **Nuisance trips left unmanaged.** Frequent spurious stops invite bypassing of safeguards.
13. **Unspecified degraded modes.** Degraded operation needs limits, a time bound, and exit conditions.
14. **Fail-operational for everything.** Redundancy adds faults and cost, so apply it only where stopping is not a viable safe state.

### Review Checklist

- A safe state is defined for each hazard and operating mode, with its type (passive or active), attributes, and secondary hazards.
- The safe state is reachable from every operating state after every credible fault, within the FTTI, using worst-case timing.
- The safe state can be maintained for the required duration, including after loss of power and communication.
- Fail-safe principles are applied: de-energize to safe, safe defaults, safe boot, latched faults, independent monitor, dynamic signals.
- Stop category and drive safety functions (STO, SS1, SBC, SBT) are selected deliberately, and brakes are tested.
- Energy reserves for controlled stops and monitoring are sized with margin and verified.
- Where fail-operational behavior is claimed, every element of the chain is redundant, with independence argued (power, clocks, software, communication, location).
- FDIR is specified: detection, isolation, reconfiguration, time bound, arbitration, and state synchronization.
- Degraded modes and the mode manager have entry, exit, hysteresis, and time limits.
- Reset and restart prevent unexpected start-up, and a release method exists for trapped persons.
- A fault-to-safe-state matrix exists and is verified by fault injection and timing tests.
- Assumptions of reused components (supplies, conditions of use, test intervals) are recorded and checked.

**Key Points**

- A safe state is defined against a hazard and an operating situation. It is not always "off", and it may be passive (held by physics) or active (held by control).
- Fail-safe design moves to a safe state on a fault, and relies on detection, a reachable safe state, and a passive means of holding it wherever possible.
- Fail-operational design keeps the function alive after a fault and needs redundancy across the whole chain, plus FDIR, arbitration, and independence.
- The central timing rule is $t_{detect}+t_{react}\le FTTI$, evaluated with worst-case values.
- Stop categories (0, 1, 2) and drive functions (STO, SS1, SS2, SBC, SBT) are the standard vocabulary for stopping safe states in machinery. STO alone does not hold a gravity load.
- MooN architectures trade safety against availability, and 2oo3 voting reduces spurious trips substantially. Common-cause failures can dominate any redundancy claim.
- Safe-state entry, hold, and exit are all requirements: energy reserves, brake tests, latching, and deliberate restart.
- Fault injection and timing verification, not design intent, show that the safe state is reached.

**Conclusion**

Safe-state design connects the hazard analysis to the hardware and software that must act when something goes wrong. The questions are always the same: what state is safe, can it be reached in time, can it be held, and what must keep working until then. Where a passive, reachable safe state exists, a fail-safe design with strong diagnostics is the simplest and most robust answer. Where it does not, fail-operational or time-limited operation takes over, at the price of redundancy, arbitration, and a more demanding independence argument. In both cases the claim stands on specified attributes, worst-case timing, energy to complete the transition, and evidence from fault-injection tests.

**Related Topics**

- Safety Integrity Levels (SIL, PL, ASIL) and architectural constraints
- Fault Tree Analysis and Common Cause Failure modeling
- Failure Modes, Effects, and Diagnostic Analysis (FMEDA) and diagnostic coverage
- Safety Requirements Derivation and Allocation
- Safe torque off, safe stop, and safe brake control (IEC 61800-5-2)
- Stop categories, emergency stop, and prevention of unexpected start-up (IEC 60204-1, ISO 13850, ISO 14118)
- Redundant architectures, voting, and lockstep processors
- Watchdogs, heartbeat supervision, and runtime monitoring
- Simplex and safety-envelope architectures for learned components
- Freedom from interference and mixed-criticality partitioning
- Proof testing, brake testing, and periodic diagnostics