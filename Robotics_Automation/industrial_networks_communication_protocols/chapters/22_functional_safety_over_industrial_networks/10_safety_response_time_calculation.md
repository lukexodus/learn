## Safety Response Time Calculation


### Overview

The **safety function response time** (SFRT) is the worst-case time from a safety demand (for example a light curtain beam being interrupted or an emergency stop button being pressed) until the safe state is reached at the final element (for example a drive removing torque or a contactor dropping out). In networked safety systems this time is the sum of many contributions: sensor, input device, network transmission, safety logic, network transmission again, output device, and actuator. Each contribution must be bounded from above.

Response time is a design input. It determines the **minimum safety distance** between a person and a hazard (ISO 13855), it must be shorter than the **process safety time** in process plants (IEC 61511), and it constrains how tightly the **watchdog timers** of a safety communication layer can be set. Underestimating it produces an unsafe machine. Overestimating it produces an oversized guarded area or nuisance trips.

**Key Points**

- The response time is a **worst-case sum**, not an average. Every asynchronous stage can add up to one full period of waiting.
- A safety network is treated as a **black channel**, so its latency is bounded by **watchdog times** in the safety layer, not by the transport's nominal cycle time.
- Two cases matter: the **demand case** (no fault) and the **fault case** (a communication fault coincides with the demand). IEC 61784-3 defines the SFRT as the case that includes errors.
- Response time (control chain) and **stopping time** (mechanical run-down) are different quantities. Safety distance calculations need their sum.
- Product vendors publish certified formulas or calculators for their devices. These always take precedence over the generic models below.

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Safe state | A state in which no hazard arises, normally outputs de-energized or torque removed. Safety devices fall back to it on a demand or on any detected error. |
| Black channel | A communication approach in which the transport (cables, switches, controllers, gateways) is assumed to have no safety properties. All safety checks are performed in the endpoint safety layers. |
| Watchdog time ($T_{WD}$) | A timer that forces a safe-state reaction if a valid safety message does not arrive in time. It bounds the detection time of lost, delayed, or blocked messages. |
| Network cycle time ($T_{cycle}$) | The period at which the underlying network updates process data. |
| Process safety time (PST) | In process industries, the time a process can remain in a hazardous condition before a hazardous event occurs. |
| Stop functions | STO (Safe Torque Off) removes torque immediately. SS1 (Safe Stop 1) decelerates under monitoring and then triggers STO. SS2 (Safe Stop 2) decelerates and then holds position under safe monitoring. |
| ESPE | Electro-sensitive protective equipment, such as a safety light curtain or laser scanner. Its safety outputs are called OSSDs. |

### Standards and Reference Documents

| Document | Relevance to response time |
| --- | --- |
| ISO 13855 | Positioning of safeguards relative to approach speed of the human body. Defines the safety distance formula. |
| IEC 61784-3 (and profile parts) | Functional safety communication profiles. Defines the SFRT and worst-case delay concepts for fieldbus safety. |
| IEC 61508 | General functional safety. Requires the safety function's response time to be specified and verified. |
| ISO 13849-1 / IEC 62061 | Machinery safety control design. The response time is a part of the safety function specification. |
| IEC 61511 | Process industry safety instrumented systems. SIS response time must be shorter than the process safety time. |
| IEC 60204-1 | Stop categories 0, 1, and 2 for machine electrical equipment. |
| IEC 61800-5-2 | Safety functions of adjustable-speed drives (STO, SS1, SS2, SLS, and others). |
| IEC 61496 | ESPE requirements, including the response time that manufacturers must specify. |

The details of each document vary by edition. Verify clause numbers and constants against the edition in force for the project.

### Time Budget Model

#### The Signal Path

```mermaid
flowchart LR
    A["Hazardous event or demand"] --> B["Sensor response"]
    B --> C["Safe input module"]
    C --> D["Network: input path"]
    D --> E["Safety logic"]
    E --> F["Network: output path"]
    F --> G["Safe output or drive input"]
    G --> H["Final element reaches safe state"]
    H --> I["Mechanical stopping of hazard"]
```

The first eight blocks together form the **safety function response time**. Adding the last block gives the **total time to remove the hazard**.

#### General Formulation

$$T_{SFRT} = t_{S} + t_{IN} + t_{C,in} + t_{L} + t_{C,out} + t_{OUT}$$

| Term | Meaning |
| --- | --- |
| $t_S$ | Sensor or ESPE response time, from actuation to switching its safety output |
| $t_{IN}$ | Safe input module: hardware delay, input filter, internal processing |
| $t_{C,in}$ | Communication from the input device to the logic solver |
| $t_L$ | Safety logic: task cycle effects and execution time |
| $t_{C,out}$ | Communication from the logic solver to the output device |
| $t_{OUT}$ | Safe output module or drive: processing and switching time, including contactor or STO circuit reaction |

The total time to remove the hazard is:

$$T_{total} = T_{SFRT} + t_{stop}$$

where $t_{stop}$ is the mechanical or process run-down time after the final element has switched.

#### Worst Case of Asynchronous Stages

A stage that samples its input periodically, without synchronization to the upstream stage, can miss an event by an arbitrarily small amount and then must wait one full period. For a stage with period $T_p$ and a maximum execution or transfer latency $t_e$:

$$t_{stage} = T_p + t_e$$

For a safety logic task that runs every $T_L$ and finishes within one cycle, this gives the common rule of thumb:

$$t_L = 2\,T_L$$

For a cyclic network stage, a similar conservative bound is two cycles: one to wait for the next slot and one to transport and process the data. This is a common engineering assumption and it is product-dependent [Inference]. Synchronized or time-triggered architectures can shorten these terms, but only if the product documentation guarantees the synchronization.

#### Network Transmission Delay Components

For a black channel, the transport delay is the sum of several parts:

| Component | Typical origin |
| --- | --- |
| Serialization | Frame length divided by bit rate: $t_{ser} = 8L/R$ |
| Forwarding or switching | Per-device processing delay, which differs between ring-style fieldbus devices, store-and-forward switches, and cut-through switches |
| Propagation | Roughly 5 ns per meter of copper or fiber |
| Queuing | Waiting behind other traffic. This is unbounded on best-effort networks unless prioritized or scheduled. |
| Application and driver latency | Controller stack, interrupt latency, task scheduling |

**Example**

A 1000-byte frame at 100 Mbit/s takes:

$$t_{ser} = \frac{8 \cdot 1000}{10^{8}} = 80\,\mu s$$

Serialization is rarely the dominant term. Queuing and task scheduling usually are, which is why the safety layer's watchdog and the network cycle drive the budget.

### Demand Case and Fault Case

#### Why Two Cases

- **Demand case:** no fault exists. Each communication stage is bounded by its normal worst-case latency, typically a small multiple of the network cycle.
- **Fault case:** a message is lost, delayed, or corrupted at the same time as the demand. The receiving safety layer cannot rely on the data and falls back to the safe state when the **watchdog** expires.

IEC 61784-3 defines the SFRT as the worst-case time to reach the safe state in the presence of errors or failures in the safety function channel. The wording should be checked against the edition used. A conservative design therefore replaces each communication term by the watchdog value:

$$t_{C} = \max\left(t_{C,nominal},\ T_{WD}\right) = T_{WD}$$

because a valid watchdog setting always exceeds the nominal latency.

```mermaid
sequenceDiagram
    participant S as Sensor and Input
    participant N as Black Channel
    participant L as Safety Logic
    participant O as Output and Final Element
    Note over S: Demand occurs
    S->>N: Safe message with demand (may be lost or delayed)
    N--xL: Message lost
    Note over L: Watchdog counts from last valid message
    L->>L: Watchdog expires, connection reset
    L->>O: Outputs forced to safe state
    Note over S,O: Fault-case time is bounded by the watchdog, not by the network cycle
```

#### Watchdog Sizing Window

A watchdog must be long enough to avoid nuisance trips and short enough to meet the response time budget:

$$t_{C,worst} + T_{jitter} + n_{loss}\,T_{cycle} \le T_{WD} \le T_{WD,max}$$

| Symbol | Meaning |
| --- | --- |
| $t_{C,worst}$ | Worst-case nominal latency of the connection, including the round trip if the protocol requires an acknowledgment |
| $T_{jitter}$ | Worst-case variation of the network and task timing |
| $n_{loss}$ | Number of consecutive late or lost cycles the application must tolerate for availability reasons |
| $T_{WD,max}$ | Upper bound derived from the response time budget |

If the window is empty, the design must change: shorten the network cycle, reduce jitter (for example by prioritizing or isolating traffic), or relax the stopping-distance requirement.

### Network Contribution by Safety Protocol

Each safety protocol defines its own supervision timers. The generic view is the same, but names and formulas differ.

| Protocol | Principal timing parameters | Notes |
| --- | --- | --- |
| FSoE (Safety over EtherCAT) | Watchdog per connection, EtherCAT cycle time, safety logic cycle | Vendor tools commonly relate the connection's worst-case delay to a multiple of the watchdog [Inference; product-specific] |
| PROFIsafe | F_WD_Time, worst-case delay times of each transmission leg (WCDT) | The watchdog must exceed the worst-case round-trip delay [verify exact rule in the specification] |
| CIP Safety | Connection reaction time limit, network time expectation, time coordination messages | Timing is supervised by a time-coordination mechanism between producer and consumer [verify terminology per edition] |
| openSAFETY | SPDO validity/watchdog time, time request and response exchange | Timing is based on time information in frames and round-trip measurement |
| CANopen Safety | SCT (safety cycle time), SRVT (validation time between the two frames of a pair) | SCT bounds the time between valid safety messages |

The generic formulas in this document apply to every row, but the numbers must come from the product's safety manual.

### Safety Distance per ISO 13855

#### Formula

$$S = K \cdot T + C$$

| Symbol | Meaning |
| --- | --- |
| $S$ | Minimum distance from the hazard to the detection zone (mm) |
| $K$ | Approach speed of the body or body part (mm/s) |
| $T$ | Total time from actuation of the safeguard until the hazard ceases (s) |
| $C$ | Additional distance to account for intrusion before detection, which depends on the detection capability |

In ISO 13855, $T = t_1 + t_2$, where $t_1$ is the maximum response time of the safeguard (for example the ESPE up to the switching of its safety outputs) and $t_2$ is the maximum response time of the machine, including the control system and the time to stop the hazard. This grouping may differ between editions. The key point is that **$T$ must include every contribution from the demand to hazard removal**.

#### Common Constants for a Light Curtain with Vertical Detection Zone

| Condition | $K$ | $C$ |
| --- | --- | --- |
| Detection capability $d \le 40$ mm | 2000 mm/s (first estimate) | $C = 8\,(d - 14)$ mm, not less than 0 |
| If $S > 500$ mm with $K = 2000$ mm/s | May be recalculated with $K = 1600$ mm/s, with $S$ not less than 500 mm | Same as above |
| Detection capability $40 < d \le 70$ mm | 1600 mm/s | 850 mm |

Other geometries (horizontal or angled detection, laser scanners, two-hand controls, protective devices with approach from the side) use different constants and rules. Verify them in the edition of ISO 13855 in force.

#### Inverse Use: Maximum Allowed Time

When the available distance is fixed, solve for the time budget:

$$T_{max} = \frac{S_{avail} - C}{K}$$

**Example**

A light curtain with $d = 30$ mm gives $C = 8\,(30 - 14) = 128$ mm. With $S_{avail} = 450$ mm and $K = 2000$ mm/s:

$$T_{max} = \frac{450 - 128}{2000} = 0.161\,s = 161\,ms$$

The sum of the safety function response time and the mechanical stopping time must not exceed this value.

#### Sensitivity

Every millisecond of additional response time costs $K \cdot 0.001$ m of distance, which is 2 mm at $K = 2000$ mm/s and 1.6 mm at $K = 1600$ mm/s. A watchdog increased by 10 ms on each of two connections costs about 40 mm of safety distance.

### Stopping Time

The mechanical stopping time $t_{stop}$ often dominates the total. It depends on the stop type and the machine.

| Stop function | Behavior | Contribution to $t_{stop}$ |
| --- | --- | --- |
| STO (category 0) | Torque removed immediately | Coast-down of the axis, which depends on inertia, friction, and brakes |
| SS1 (category 1) | Controlled deceleration, then STO | Ramp time (monitored or time-controlled) plus residual coast-down after STO |
| SS2 (category 2) | Controlled deceleration, then safe standstill monitoring | Ramp time to standstill. Power remains on, so the hazard may be removed once motion has ceased. |

Practical guidance:

- **Measure** the stopping time on the real machine at worst-case conditions: maximum load, maximum speed, hot brakes, and the farthest axis position.
- Add a **margin for wear** of brakes and mechanical parts, or use a stopping performance monitoring function that detects degradation. A margin of around 20 % is common practice but must be justified per application [Inference].
- For drive-based stops, take the ramp time from the actual safe stop parameters, not from the standard (non-safe) ramp.

### Process Industry Perspective

For safety instrumented functions in process plants, the requirement is that the SIS response time is shorter than the process safety time:

$$T_{SFRT} < PST$$

A common practice rule restricts the SIS response time to a fraction of the PST, often one half, to leave margin for the final element and the process dynamics [common practice, not a normative requirement]. The final element (valve closure time, for example) is usually the largest term and must be included in $T_{SFRT}$.

### Design Procedure

```mermaid
flowchart TD
    A["Define safety function and safe state"] --> B["Derive time limit from ISO 13855 or process safety time"]
    B --> C["List all stages from sensor to final element"]
    C --> D["Collect certified worst-case times from datasheets and safety manuals"]
    D --> E["Compute demand case sum"]
    E --> F["Replace network terms by watchdog values for the fault case"]
    F --> G["Add measured mechanical stopping time"]
    G --> H{"Total within the time limit?"}
    H -- "No" --> I["Reduce cycle times, watchdogs, or stopping time, or increase distance"]
    I --> C
    H -- "Yes" --> J["Document, verify by measurement, and re-verify after any change"]
```

### Worked Example

**Scenario:** A light curtain guards the access to a servo-driven handling axis. When the curtain is interrupted, a safety controller commands STO on a safe drive over a safety network. The light curtain has a detection capability $d = 30$ mm.

**Given Data**

| Stage | Basis | Demand case (ms) | Fault case (ms) |
| --- | --- | --- | --- |
| Light curtain response (OSSD off) | Datasheet | 12 | 12 |
| Safe input module | Datasheet worst case | 3 | 3 |
| Network: input to controller | $2 \cdot T_{cycle}$ with $T_{cycle} = 1$ ms. Watchdog = 10 ms. | 2 | 10 |
| Safety logic | $2 \cdot T_L$ with $T_L = 2$ ms | 4 | 4 |
| Network: controller to drive | $2 \cdot T_{cycle}$. Watchdog = 10 ms. | 2 | 10 |
| Drive STO input to torque-off | Datasheet | 2 | 2 |
| **Sum ($T_{SFRT}$)** |  | **25** | **41** |

Mechanical coast-down of the axis after torque removal, measured at worst-case load: 150 ms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="sans-serif" font-size="13">
<title>Fault-Case Response Time Budget (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-weight="bold" font-size="15">Fault-Case Response Time Budget (svg_diagram)</text>
<rect x="40" y="60" width="168" height="50" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="124" y="90" text-anchor="middle">12</text>
<rect x="208" y="60" width="42" height="50" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<text x="229" y="90" text-anchor="middle">3</text>
<rect x="250" y="60" width="140" height="50" fill="#ffe0b2" stroke="#e65100" stroke-width="1.5" />
<text x="320" y="90" text-anchor="middle">10</text>
<rect x="390" y="60" width="56" height="50" fill="#e1bee7" stroke="#6a1b9a" stroke-width="1.5" />
<text x="418" y="90" text-anchor="middle">4</text>
<rect x="446" y="60" width="140" height="50" fill="#ffe0b2" stroke="#e65100" stroke-width="1.5" />
<text x="516" y="90" text-anchor="middle">10</text>
<rect x="586" y="60" width="28" height="50" fill="#ffcdd2" stroke="#b71c1c" stroke-width="1.5" />
<text x="600" y="90" text-anchor="middle">2</text>
<line x1="40" y1="130" x2="614" y2="130" stroke="#333" stroke-width="2" />
<text x="327" y="152" text-anchor="middle">Total fault-case SFRT = 41 ms (14 px per ms)</text>
<rect x="60" y="175" width="12" height="12" fill="#bbdefb" stroke="#1565c0" />
<text x="78" y="186">Light curtain</text>
<rect x="190" y="175" width="12" height="12" fill="#c8e6c9" stroke="#2e7d32" />
<text x="208" y="186">Input module</text>
<rect x="320" y="175" width="12" height="12" fill="#ffe0b2" stroke="#e65100" />
<text x="338" y="186">Network (watchdog)</text>
<rect x="490" y="175" width="12" height="12" fill="#e1bee7" stroke="#6a1b9a" />
<text x="508" y="186">Safety logic</text>
<rect x="610" y="175" width="12" height="12" fill="#ffcdd2" stroke="#b71c1c" />
<text x="628" y="186">Drive STO</text>
<text x="400" y="230" text-anchor="middle" font-size="12">The two watchdog terms make up about half of the fault-case budget</text>
</svg>

**Calculation**

Using the fault case for the total time (conservative):

$$T = \frac{41 + 150}{1000} = 0.191\,s$$



$$C = 8\,(30 - 14) = 128\,mm$$

First estimate with $K = 2000$ mm/s:

$$S = 2000 \cdot 0.191 + 128 = 510\,mm$$

Because $S > 500$ mm, the recalculation with $K = 1600$ mm/s is permitted:

$$S = 1600 \cdot 0.191 + 128 = 433.6\,mm$$

This is below the 500 mm floor, so the result is:

$$S = 500\,mm$$

**Output**

| Quantity | Value |
| --- | --- |
| SFRT, demand case | 25 ms |
| SFRT, fault case | 41 ms |
| Total time $T$ | 191 ms |
| Minimum safety distance $S$ | 500 mm |

**Observations**

- The mechanical stopping time (150 ms) is the largest term. Improving the drive's stop behavior (for example using SS1 with a controlled ramp) would help more than faster networking.
- Here the 500 mm floor governs, so small timing improvements do not change the required distance. In a design with a larger $T$, every millisecond would count at 1.6 mm per ms.
- The watchdog values (10 ms each) dominate the control chain. They are justified only if the network jitter and cycle time allow them without nuisance trips.

### Calculator Sketch

This Python sketch (Python 3.10 or later) mirrors the example. It is an illustration of the model, not a certified tool. Real projects must use vendor-certified calculators and the constants of the applicable standard edition.

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Stage:
    name: str
    nominal_ms: float
    watchdog_ms: float | None = None  # set only for network stages

    def worst_case_ms(self, with_fault: bool) -> float:
        if with_fault and self.watchdog_ms is not None:
            return max(self.nominal_ms, self.watchdog_ms)
        return self.nominal_ms


def async_stage_ms(period_ms: float, exec_ms: float) -> float:
    """Worst case of an unsynchronized periodic stage: wait one period, then execute."""
    return period_ms + exec_ms


def sfrt_ms(stages: list[Stage], with_fault: bool) -> float:
    return sum(s.worst_case_ms(with_fault) for s in stages)


def safety_distance_mm(total_time_s: float, d_mm: float) -> float:
    """ISO 13855-style distance for a light curtain, vertical detection zone.
    Verify constants and applicability against the edition in force."""
    if d_mm <= 40.0:
        c = max(0.0, 8.0 * (d_mm - 14.0))
        s = 2000.0 * total_time_s + c
        if s > 500.0:
            s = max(1600.0 * total_time_s + c, 500.0)
        return s
    if d_mm <= 70.0:
        return 1600.0 * total_time_s + 850.0
    raise ValueError("detection capability outside the range of this sketch")


if __name__ == "__main__":
    stages = [
        Stage("Light curtain (OSSD off)", 12.0),
        Stage("Safe input module", 3.0),
        Stage("Network: input -> controller", 2.0, watchdog_ms=10.0),
        Stage("Safety logic (2 x 2 ms task)", async_stage_ms(2.0, 2.0)),
        Stage("Network: controller -> drive", 2.0, watchdog_ms=10.0),
        Stage("Drive STO", 2.0),
    ]
    t_stop_ms = 150.0

    demand = sfrt_ms(stages, with_fault=False)
    fault = sfrt_ms(stages, with_fault=True)
    total_s = (fault + t_stop_ms) / 1000.0

    print(f"SFRT demand case : {demand:.1f} ms")
    print(f"SFRT fault case  : {fault:.1f} ms")
    print(f"Total time T     : {total_s * 1000:.1f} ms")
    print(f"Safety distance  : {safety_distance_mm(total_s, 30.0):.1f} mm")
```

**Output**

```plaintext
SFRT demand case : 25.0 ms
SFRT fault case  : 41.0 ms
Total time T     : 191.0 ms
Safety distance  : 500.0 mm
```

### Verification and Measurement

Analysis gives the bound. Measurement confirms it and finds mistakes in the model.

1. **Instrument both ends.** Use a logic analyzer or oscilloscope on the sensor's output and on the final element's input (or the drive's STO feedback). Measure from the actual demand to the actual safe state.
2. **Repeat many times and record the maximum.** The asynchronous alignment between stages varies, so a single measurement says little about the worst case.
3. **Stress the network.** Add maximum non-safety traffic, maximum number of devices, and the slowest configuration to check that jitter stays inside the watchdog assumptions.
4. **Inject faults.** Unplug a cable, power-cycle a node, delay frames with a test device, and check that the safe state is reached within the fault-case budget.
5. **Measure the stopping time** at worst-case conditions, separately from the control chain.
6. **Record the results** together with the configuration versions (firmware, cycle times, watchdog values) because a change to any of them invalidates the numbers.

A measurement can never prove the worst case by itself, because the worst alignment may not have occurred in the test. It must support the analytical bound.

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Using average or typical times from datasheets instead of worst-case | Underestimated time, unsafe distance |
| Counting the network cycle once instead of the full worst-case path (including the wait for the next cycle and the logic task alignment) | Underestimated time |
| Forgetting the input filter, debounce, or output switching time (contactor drop-out, brake release delay) | Underestimated time |
| Ignoring the stopping time or measuring it at light load | Underestimated total time |
| Adding the watchdog to the nominal latency instead of replacing it | Overly conservative budget [conservative, but not unsafe] |
| Setting watchdogs by default values instead of calculation | Either nuisance trips or an excessive budget |
| Not re-verifying after changing a cycle time, topology, or firmware | Silent loss of the verified bound |
| Treating a gateway or a cascaded network as free of delay | Missing segments in the budget |
| Using vendor formulas outside the certified conditions of use | Invalid claim |

### Design Best Practices

- Start from the **time limit** (safety distance or process safety time) and allocate the budget to stages, rather than computing the time and hoping it fits.
- Keep a **single, versioned time budget document** for each safety function, with the source of every number (datasheet, safety manual, measurement).
- Prefer **fast, deterministic networks** or scheduled traffic for safety connections, and prioritize or isolate safety traffic from best-effort traffic when the network supports it.
- Set watchdogs from the **sizing window** and document the jitter and loss tolerance assumed.
- Use **vendor calculators** and certified formulas where they exist, and treat the generic model as a cross-check.
- Re-verify the budget after **any change** to cycle time, topology, firmware, device replacement, or logic task timing.
- Prioritize reductions in the largest terms. Often this is the mechanical stopping time or the watchdogs, not the logic cycle.

### Limitations and Assumptions

- The generic formulas are simplified models. Real products may use different combinations of cycle and watchdog terms. The certified formula of the product governs.
- Constants for ISO 13855 (such as $K$ and $C$) depend on the geometry of the approach and on the edition of the standard. The values given here apply to the common vertical light curtain case and must be verified.
- Timing on networks with unbounded queuing cannot be bounded by analysis alone. Safety connections on such networks rely on the watchdog and must tolerate the resulting availability loss.
- Response time is only one attribute of a safety function. It does not replace the evaluation of the architecture, diagnostic coverage, and probability of dangerous failure.

**Conclusion**

Safety response time calculation turns a safety function into a bounded sum of stage latencies: sensor, input, network, logic, network, output, and final element, followed by the mechanical stopping time. A defensible calculation uses worst-case values for every stage, accounts for asynchronous sampling, replaces communication terms by watchdog values for the fault case, and feeds the total into the safety distance or process safety time requirement. The result is only as good as the inputs and the discipline with which it is re-verified after every configuration change.

**Related Topics**

- Safety distance calculation and positioning of safeguards per ISO 13855 and ISO 13857
- Stop categories and safe stop functions: STO, SS1, SS2, SLS per IEC 61800-5-2
- Watchdog configuration and timing in FSoE, PROFIsafe, CIP Safety, and openSAFETY
- Deterministic Ethernet and Time-Sensitive Networking for bounded latency
- Network jitter measurement and analysis
- Stopping performance monitoring and brake testing
- Process safety time and SIS response time per IEC 61511
- Residual error rate and probabilistic evaluation of safety communication per IEC 61784-3
- Safety function validation, proof testing, and change management