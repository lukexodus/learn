## Reliability, Availability, and Safety Requirements


### Overview

Industrial communication systems carry the commands and measurements that keep physical processes running. Three related but distinct dependability attributes govern how such systems are specified, designed, and verified:

- **Reliability**: the probability that a system performs its required function, under stated conditions, for a stated period of time without failure.
- **Availability**: the probability that a system is in a functioning state at a given instant (or the fraction of time it is functioning over a long interval).
- **Safety**: the freedom from unacceptable risk of physical injury or damage to health, property, or the environment. In communication, safety is achieved by ensuring that communication failures cannot produce a dangerous system state.

A fourth attribute, **maintainability**, links them: it describes how quickly a failed system can be restored, and therefore connects reliability to availability. Together, reliability, availability, maintainability, and safety are often abbreviated **RAMS**.

**Key Points**

- These attributes are **not interchangeable**. A system can be highly available yet unsafe (it keeps running while producing wrong outputs), or perfectly safe yet poorly available (it shuts down at any anomaly).
- Reliability concerns *how often* failures occur; availability concerns *how much time* is lost to them; safety concerns *what happens* when they occur.
- Safety-related communication typically uses the **black channel** principle: the standard network is treated as untrusted, and safety is ensured by end-to-end mechanisms in a safety layer.
- Requirements are quantitative (failure rates, target availability, Safety Integrity Level) and must be derived from a risk assessment, not chosen by preference.

### Foundational Concepts and Terminology

#### Faults, Errors, and Failures

The dependability literature distinguishes a causal chain:

```mermaid
flowchart LR
    F["Fault<br/>(root cause: defect, wear, EMI, bug)"] --> E["Error<br/>(incorrect internal state)"] --> FA["Failure<br/>(service deviates from specification)"]
    FA --> H["Hazard<br/>(potential source of harm)"] --> A["Accident<br/>(harm occurs)"]
```

| Term | Definition | Communication Example |
| --- | --- | --- |
| Fault | A defect or abnormal condition | Damaged cable, EMI burst, firmware bug |
| Error | A discrepancy between actual and intended internal state | Corrupted frame content, wrong bit in buffer |
| Failure | The system no longer delivers correct service | Actuator stops receiving valid outputs |
| Hazard | A potential source of harm | Machine axis continues moving after an e-stop command is lost |
| Accident | Actual harm | Operator injury |

Faults can be classified by:

- **Duration**: *transient* (temporary, such as an EMI burst), *intermittent* (recurring, such as a loose connector), *permanent* (persistent, such as a broken conductor).
- **Origin**: random hardware faults versus **systematic** faults (design, specification, or software errors that occur deterministically under certain conditions).
- **Detectability**: *detected* versus *undetected*.

#### Communication Error Types

Safety analyses of communication commonly enumerate the following error types that a message-based link can exhibit:

| Error Type | Description |
| --- | --- |
| Corruption | Bits in a message are altered |
| Repetition | A message is delivered more than once |
| Deletion (loss) | A message is not delivered |
| Insertion | An unintended message appears (for example from another connection) |
| Re-sequencing | Messages arrive in a different order |
| Delay | A message arrives later than its deadline |
| Masquerade | A non-safety message is mistaken for a safety message or a message from the wrong sender is accepted |
| Memory failure in switches | Buffered frames are altered or replayed |

Safety protocols provide a defense against each of these through dedicated mechanisms, described later.

### Reliability

#### Definitions and Failure Rate

For a component with time-to-failure random variable $T$, the **reliability function** is:

$$R(t) = P(T > t)$$

The **failure rate** (hazard rate) $\lambda(t)$ is the instantaneous conditional failure probability:

$$\lambda(t) = \frac{f(t)}{R(t)}$$

where $f(t)$ is the failure probability density. Under the common assumption of a **constant failure rate** $\lambda$ (the "useful life" region of the bathtub curve), the time to failure is exponentially distributed:

$$R(t) = e^{-\lambda t}$$



$$MTTF = \int_0^{\infty} R(t)\,dt = \frac{1}{\lambda}$$

For repairable items, $MTBF$ (Mean Time Between Failures) equals $MTTF + MTTR$, and is often used loosely as $1/\lambda$ when repair time is small.

Failure rates for electronic components are commonly expressed in **FIT** (Failures In Time), where 1 FIT equals one failure per $10^{9}$ device-hours:

$$\lambda\ [\text{per hour}] = \text{FIT} \times 10^{-9}$$

**Example: Reliability of a network switch**

A switch has a failure rate of 2000 FIT. Its failure rate is $\lambda = 2000 \times 10^{-9} = 2 \times 10^{-6}\ \text{h}^{-1}$.

$$MTTF = \frac{1}{2 \times 10^{-6}} = 500{,}000\ \text{h} \approx 57\ \text{years}$$

Probability of surviving one year (8760 h):

$$R(8760) = e^{-2 \times 10^{-6} \times 8760} = e^{-0.01752} \approx 0.9826$$

So about 1.7% of such switches fail within a year, even though the MTTF is 57 years. MTTF is a population statistic, not a lifetime guarantee. [Inference: real failure rates vary with temperature, vibration, and the stress profile, and are often estimated using standards such as IEC 61709, Telcordia SR-332, or field data.]

#### The Bathtub Curve

```mermaid
flowchart LR
    A["Early life<br/>Decreasing failure rate<br/>Infant mortality, burn-in"] --> B["Useful life<br/>Approximately constant failure rate<br/>Random failures"] --> C["Wear-out<br/>Increasing failure rate<br/>Aging, fatigue, corrosion"]
```

Design and operational practice differ per phase:

- **Early life**: burn-in testing and stress screening reduce infant mortality.
- **Useful life**: random failures dominate; redundancy and diagnostics address them.
- **Wear-out**: preventive replacement (connectors, fans, electrolytic capacitors, cables subject to flexing) before failure rates climb.

#### System Reliability: Series and Parallel Structures

A **series** system fails if any component fails:

$$R_{series}(t) = \prod_{i=1}^{n} R_i(t)$$

For constant failure rates the rates add:

$$\lambda_{series} = \sum_{i=1}^{n}\lambda_i$$

A **parallel** (active redundant) system fails only if all components fail:

$$R_{parallel}(t) = 1 - \prod_{i=1}^{n}\left(1 - R_i(t)\right)$$

A **k-out-of-n** system works if at least $k$ of $n$ identical components work:

$$R_{k/n} = \sum_{j=k}^{n}\binom{n}{j} R^{j}(1-R)^{n-j}$$

**Example: Communication path reliability**

A control path consists of a controller NIC, three switches, cabling, and a device NIC in series. Assume component reliabilities over a year of 0.999 (NIC), 0.9826 (each switch), 0.9995 (cabling), and 0.999 (device NIC):

$$R_{path} = 0.999 \times 0.9826^{3} \times 0.9995 \times 0.999 \approx 0.999 \times 0.9487 \times 0.9995 \times 0.999 \approx 0.9463$$

The path has only about 94.6% probability of surviving a year without any failure, driven mainly by the switch chain. Adding a second, independent path in parallel:

$$R_{redundant} = 1 - (1 - 0.9463)^2 = 1 - 0.00288 \approx 0.9971$$

[Inference: this assumes fully independent failures; common-cause failures such as shared power, shared cable routes, or identical software defects reduce the benefit of redundancy.]

#### Common-Cause Failures

Redundancy is defeated when a single cause disables both channels. A common approach to modeling this is the **beta-factor model**, where a fraction $\beta$ of each channel's failure rate is attributed to common-cause events:

$$\lambda_{CCF} = \beta\,\lambda, \qquad \lambda_{independent} = (1-\beta)\,\lambda$$

For a 1-out-of-2 redundant pair, the effective failure rate is dominated by the common-cause term when $\beta$ is non-negligible. Typical mitigation includes physical separation of cables, diverse hardware or software, independent power supplies, and separate environmental protection. [Unverified: appropriate $\beta$ values are application-specific; standards such as IEC 61508-6 provide scoring methods to estimate them.]

### Availability

#### Definitions

**Inherent (steady-state) availability** of a repairable item:

$$A = \frac{MTBF}{MTBF + MTTR} = \frac{MTTF}{MTTF + MTTR}$$

where $MTTR$ is the Mean Time To Repair (or Restore). **Unavailability** is $U = 1 - A$.

Related variants:

| Type | Definition | Includes |
| --- | --- | --- |
| Inherent availability | Based on MTBF and MTTR only | Corrective repair time, excludes logistics and preventive maintenance |
| Achieved availability | Adds preventive maintenance downtime | Scheduled and unscheduled maintenance |
| Operational availability | Adds logistic and administrative delays | Spares delivery, technician travel |

#### Downtime Mapping

Availability is commonly quoted in "nines". Annual downtime for a target availability $A$:

$$T_{down} = (1 - A) \times 8760\ \text{h/year}$$

| Availability | Common Name | Downtime per Year |
| --- | --- | --- |
| 99% | Two nines | About 87.6 h |
| 99.9% | Three nines | About 8.76 h |
| 99.99% | Four nines | About 52.6 min |
| 99.999% | Five nines | About 5.26 min |
| 99.9999% | Six nines | About 31.5 s |

**Example: Availability of a redundant network device pair**

A managed industrial switch has $MTBF = 500{,}000\ \text{h}$ and $MTTR = 4\ \text{h}$ (spare on site):

$$A = \frac{500{,}000}{500{,}000 + 4} \approx 0.999992$$

A series chain of three such switches gives $A \approx 0.999992^3 \approx 0.999976$, or about 12.6 minutes of downtime per year for the chain, before considering cables, power, and configuration errors.

#### Availability of Series and Parallel Systems

For independent components:

$$A_{series} = \prod_{i=1}^{n} A_i$$



$$A_{parallel} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

**Example: Redundant ring versus line**

A line of five switches, each $A = 0.99999$:

$$A_{line} = 0.99999^{5} \approx 0.99995$$

If a ring redundancy protocol lets the network survive any single switch or link failure, the network fails only when two elements fail simultaneously. Approximating with $U = 1 - A = 10^{-5}$ per switch, the probability that at least two of five are down at once is approximately:

$$\binom{5}{2} U^2 \approx 10 \times 10^{-10} = 10^{-9}$$

This gives a very high theoretical availability for connectivity, though the *recovery time* of the ring protocol (see below) is what determines whether the application experiences an interruption at each single failure.

#### Recovery Time and Application Tolerance

Availability from the application's viewpoint depends on whether a network reconfiguration is *fast enough to go unnoticed*. Each cyclic application has a **watchdog** time (for example, three missed cycles). If network recovery exceeds that time, the application declares a failure even though the network eventually recovers.

| Redundancy Mechanism | Recovery Behavior | Typical Suitability |
| --- | --- | --- |
| RSTP (IEEE 802.1D/802.1Q) | Sub-second to seconds | General traffic, non-critical |
| MRP (IEC 62439-2) | Configurable, commonly tens to a few hundred ms | Many PROFINET applications (profile-dependent) |
| DLR (Device Level Ring, ODVA) | Typically low milliseconds to tens of ms [Unverified: depends on ring size and devices] | EtherNet/IP device rings |
| PRP (IEC 62439-3) | Zero recovery time (two independent LANs, duplicate frames) | Substation automation, hard real-time |
| HSR (IEC 62439-3) | Zero recovery time (ring with duplicate frames in both directions) | Substation automation, ring-based systems |
| IEEE 802.1CB (FRER) | Zero recovery time on selected streams | TSN-based converged networks |
| Controller redundancy | Bumpless switchover in well-designed systems | Process control (DCS) |

**Example: Watchdog versus recovery time**

A device has a 2 ms cycle and a watchdog of 3 missed cycles (6 ms). A ring protocol with 30 ms recovery would cause a watchdog trip and a safe-state action at every single link failure. A seamless method (PRP, HSR, or FRER), or a longer watchdog if the process permits, is required.

#### Design Techniques for High Availability

| Technique | Description |
| --- | --- |
| Redundant power feeds | Dual 24 VDC supplies with diode or redundancy modules; separate upstream circuits |
| Redundant network paths | Ring, dual star, PRP, HSR |
| Redundant controllers and I/O | Hot-standby CPUs; redundant I/O modules |
| Hot-swappable modules | Replace failed components without shutdown |
| Fast, guided repair | Spare parts on site, replacement without engineering tools (topology-based device naming, automatic parameter restore) |
| Monitoring and diagnostics | Detect degradation (link quality, error counters, temperature) before failure |
| Predictive and preventive maintenance | Replace wear-limited parts on schedule |
| Configuration management | Backups and version control to reduce recovery time and human error |
| Environmental protection | Proper enclosures, temperature control, EMC practices, grounding |

**Key Points**

- Human error and configuration mistakes are frequently cited among leading causes of downtime, comparable to or exceeding hardware faults [Unverified: proportions differ by industry and study].
- Reducing $MTTR$ is often cheaper and more effective than increasing $MTBF$.

### Safety

#### Functional Safety Concept

**Functional safety** means that safety depends on the correct functioning of an electrical/electronic/programmable system in response to its inputs (as opposed to inherent safety through mechanical design). A **safety function** is a function intended to achieve or maintain a safe state for a hazardous event (for example, "stop the axis within 200 ms when the light curtain is interrupted").

Key standards include:

| Standard | Scope |
| --- | --- |
| IEC 61508 | Generic functional safety of E/E/PE safety-related systems; source of the SIL concept |
| IEC 61511 | Functional safety for the process industry (safety instrumented systems) |
| IEC 62061 | Safety of machinery: functional safety of control systems (uses SIL) |
| ISO 13849-1 | Safety of machinery: safety-related parts of control systems (uses Performance Level, PL) |
| IEC 61784-3 | Functional safety fieldbus profiles (communication profiles for safety) |
| IEC 61800-5-2 | Safety functions in adjustable speed electrical power drives |
| IEC 62443 | Industrial cybersecurity (increasingly linked to safety) |
| ISO 12100 | General principles for risk assessment and risk reduction in machinery |

#### Safety Integrity Level (SIL)

IEC 61508 defines four **Safety Integrity Levels** for a safety function, based on the target probability of dangerous failure. Two operating modes are distinguished.

**Low demand mode** (function is demanded less than once per year): measured by average Probability of Failure on Demand (PFDavg).

**High demand or continuous mode** (demanded more often than once per year, or continuously): measured by Probability of a Dangerous Failure per Hour (PFH).

| SIL | PFDavg (low demand) | PFH (high demand / continuous) |
| --- | --- | --- |
| SIL 1 | $\ge 10^{-2}$ to $< 10^{-1}$ | $\ge 10^{-6}$ to $< 10^{-5}$ per hour |
| SIL 2 | $\ge 10^{-3}$ to $< 10^{-2}$ | $\ge 10^{-7}$ to $< 10^{-6}$ per hour |
| SIL 3 | $\ge 10^{-4}$ to $< 10^{-3}$ | $\ge 10^{-8}$ to $< 10^{-7}$ per hour |
| SIL 4 | $\ge 10^{-5}$ to $< 10^{-4}$ | $\ge 10^{-9}$ to $< 10^{-8}$ per hour |

Machinery safety often uses **Performance Level (PL a to e)** under ISO 13849-1, which maps approximately to SIL as follows [Inference: the mapping is approximate and defined in the standards' correspondence tables]:

| PL | Approx. PFH (per hour) | Approx. SIL |
| --- | --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ | none |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ | 1 |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ | 1 |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ | 2 |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ | 3 |

#### Risk Assessment and Risk Reduction

The required integrity level is derived from a **risk assessment** that considers severity of harm, exposure frequency, possibility of avoidance, and probability of the hazardous event. Common methods include risk graphs, Layer of Protection Analysis (LOPA), and the ISO 12100 / ISO 13849 risk graph.

```mermaid
flowchart TD
    H["Identify hazards<br/>(HAZOP, FMEA, what-if)"] --> R["Assess risk<br/>Severity x Probability / Exposure / Avoidance"]
    R --> Q{"Risk tolerable?"}
    Q -- "No" --> M["Risk reduction measures<br/>1. Inherent safe design<br/>2. Safeguarding / safety functions<br/>3. Information for use"]
    M --> S["Specify safety function<br/>Required SIL / PL, response time, safe state"]
    S --> D["Design, implement, verify"]
    D --> V["Validate and document"]
    V --> R
    Q -- "Yes" --> OK["Residual risk accepted<br/>Operate, maintain, review"]
```

#### Safe State and Fail-Safe Behavior

A **safe state** is a condition in which the hazard cannot occur. For most machinery it is de-energization (for example, drive torque off, valves closed to a defined position). For some processes (burner management, aircraft) de-energizing may not be safe, so the safe state must be determined per application.

Communication design principle: **loss or corruption of communication must lead to the safe state.** Typical measures include:

- **Fail-safe signaling**: absence of a valid message means "stop", so a broken wire or lost frame is a safe failure rather than a dangerous one.
- **Watchdog and timeouts** at the receiver, causing outputs to go to the safe state if valid messages stop arriving.
- **Positive-going safety signals**: the "run" permission must be actively and repeatedly asserted.

#### Safety Response Time

The **safety function response time** is the interval from the occurrence of the demanding event (for example, an e-stop button actuation) until the safe state is achieved. For a networked implementation:

$$T_{SFRT} = T_{sensor} + T_{sens\text{-}net} + T_{logic} + T_{net\text{-}act} + T_{actuator}$$

where each term covers a segment of the path, and the network terms must include worst-case delay including watchdog effects.

For each communication leg, the worst-case time from the event to reaching the receiver's output typically includes:

$$T_{leg,wc} = T_{cycle,src} + T_{net,wc} + T_{cycle,dst}$$

and the **safety watchdog time** $T_{WD}$ must exceed the worst-case delivery time (otherwise spurious trips) while being small enough to meet the required response time:

$$T_{net,wc} + T_{margin} < T_{WD} \le T_{SFRT,req} - T_{other}$$

**Example: Safety response time budget for a light-curtain stop**

Requirement: stop the hazardous motion within 100 ms after beam interruption, including 40 ms of mechanical braking time.

| Element | Time (ms) |
| --- | --- |
| Light curtain response (OSSD output) | 15 |
| Safety input module update and processing | 8 |
| Network transfer (worst case, sensor to safety controller) | 6 |
| Safety logic cycle (worst case) | 10 |
| Network transfer (worst case, controller to drive) | 6 |
| Drive safe torque off (STO) activation | 5 |
| **Electrical/communication total** | **50** |
| Mechanical stop (given) | 40 |
| **Total** | **90** |

The design meets the 100 ms requirement with a 10 ms margin. A network that could delay frames by 30 ms in the worst case would violate the requirement, so the network path must have a bounded and verified worst-case latency.

#### Safe Distance Calculation

For machinery with a presence-sensing device, ISO 13855 gives the minimum distance $S$ of the sensing field from the hazard:

$$S = (K \times T) + C$$

where $K$ is the approach speed (commonly 2000 mm/s for walking toward the hazard, or 1600 mm/s for hand approach in some configurations), $T$ is the total stopping time of the machine including the safety system response and communication delay, and $C$ is an additional intrusion distance depending on detection capability.

**Example**

With $K = 2000\ \text{mm/s}$, $T = 0.09\ \text{s}$ (from above), and $C = 8 \times (d - 14)$ for a light curtain with resolution $d = 30\ \text{mm}$, giving $C = 128\ \text{mm}$:

$$S = 2000 \times 0.09 + 128 = 308\ \text{mm}$$

If network worst-case latency rose by 20 ms, $T$ would become 0.11 s and $S$ would increase to 348 mm. This shows how communication latency directly affects the physical layout of safeguarding. [Inference: the formula and constants are simplified here; the actual standard defines multiple cases and parameter values that must be applied as written.]

### Safety Communication: The Black Channel Principle

#### Concept

Rather than certifying every element of the network (cables, switches, gateways, standard fieldbus chips) to a high SIL, functional safety communication protocols treat the transmission path as a **black channel**: an untrusted medium that may exhibit any of the error types. The **safety layer** at each endpoint (implemented in certified hardware/software) detects all errors and drives the system to the safe state.

```mermaid
flowchart LR
    subgraph SENDER["Safety Device (certified)"]
        SA["Safety Application"] --> SL1["Safety Layer<br/>adds CRC, counter, ID, timeout"]
    end
    subgraph BC["Black Channel (standard network, not safety-certified)"]
        NIC1["Standard NIC/stack"] --> SW["Switches, cables, gateways"] --> NIC2["Standard NIC/stack"]
    end
    subgraph RECEIVER["Safety Device (certified)"]
        SL2["Safety Layer<br/>checks CRC, counter, ID, timeout"] --> RA["Safety Application"]
    end
    SL1 --> NIC1
    NIC2 --> SL2
```

The advantage is that a single safety protocol can run over different physical networks and mix safety and standard traffic on the same cable, since the standard network components need not be safety-rated.

#### Safety Layer Mechanisms

| Error Type | Countermeasure |
| --- | --- |
| Corruption | Cyclic Redundancy Check (CRC) computed and verified by the safety layer, using a polynomial with sufficient Hamming distance |
| Repetition | Consecutive number (sequence counter) checked by the receiver |
| Deletion | Sequence counter gap detection and watchdog timeout |
| Insertion | Unique connection ID or authentication code (for example, a connection authentication identifier included in the CRC) |
| Re-sequencing | Sequence counter checked for monotonic order |
| Delay | Watchdog time measured at the receiver; message considered invalid if not received within the time |
| Masquerade | Connection authenticity through unique addresses and codes, plus dedicated safety message format |
| Switch memory faults | Combination of counters, CRC, and timeouts |

**Example: CRC residual error probability**

For a random corruption of a message protected by an $n$-bit CRC, the probability that a corrupted message passes the check is approximately:

$$P_{residual} \approx 2^{-n}$$

For a 32-bit CRC, $P_{residual} \approx 2.3 \times 10^{-10}$ per corrupted message. For a communication channel with a bit error probability $p$ and messages of length $L$ bits, the probability of a corrupted message is approximately $1 - (1-p)^L$, and the residual undetected error rate per message is the product. The safety standard IEC 61784-3 specifies a maximum permitted residual error rate as a fraction of the SIL's PFH budget, and requires a worst-case assumption for bit error probability (commonly $p = 10^{-2}$ for the standard analysis) [Inference: the exact requirements and assumptions are defined in IEC 61784-3 and depend on the profile].

Using this worst-case assumption with a 32-bit CRC and a 100-message-per-second stream, the calculation must show that the resulting undetected error rate remains below the allocated fraction of the SIL target. For SIL 3 (PFH $< 10^{-7}$) with a typical 1% allocation to the communication channel, the budget is $10^{-9}\ \text{h}^{-1}$.

#### Safety Communication Profiles

| Profile | Associated Ecosystem | Underlying Transport |
| --- | --- | --- |
| PROFIsafe | PROFIBUS and PROFINET (PI) | PROFIBUS DP/PA, PROFINET |
| CIP Safety | ODVA, EtherNet/IP and DeviceNet | EtherNet/IP, DeviceNet, ControlNet |
| FSoE (Fail Safe over EtherCAT) | EtherCAT Technology Group | EtherCAT |
| openSAFETY | EPSG and others | POWERLINK, other Ethernet-based and fieldbus networks |
| SafetyNET p | SafetyNET p (Real-Time Ethernet) | Ethernet-based |
| CC-Link IE Safety | CLPA | CC-Link IE |
| Safety over Modbus/other | Vendor-specific | Modbus, others |

These profiles are standardized in IEC 61784-3 (with sub-parts per profile family). All follow the black channel principle, though details (frame format, counter width, CRC polynomial, timeout parameters) differ. [Inference: interoperability between different safety profiles requires gateways that are themselves certified safety devices.]

#### Safety Protocol Parameters

Typical configurable parameters include:

- **F_WD_Time / watchdog time**: maximum allowed interval between valid safety messages.
- **Source and destination addresses**: unique identification (F_Source_Add, F_Dest_Add in PROFIsafe).
- **Safety cycle time**: interval at which safety data is refreshed.
- **Passivation behavior**: outputs go to safe state, and recovery may require explicit acknowledgment (operator or program).

**Example: Choosing a watchdog time**

The safety data cycle is 8 ms and the network worst-case delivery (including retransmission for a lost frame) is 20 ms. A designer might choose:

$$T_{WD} \ge 2 \times T_{cycle} + T_{net,wc} + T_{margin} = 16 + 20 + 4 = 40\ \text{ms}$$

This tolerates one lost frame without a spurious trip, while still fitting inside the overall safety response budget. A smaller $T_{WD}$ reduces response time but reduces availability by making nuisance trips more likely, illustrating the direct trade-off between safety response time and availability.

### Architectures for Fault Tolerance

#### Hardware Fault Tolerance and Redundancy Architectures

Safety architectures use notation **MooN** (M out of N channels must agree or be functional). Diagnostics and Safe Failure Fraction (SFF) determine the architecture needed for each SIL.

**Safe Failure Fraction:**

$$SFF = \frac{\sum\lambda_S + \sum\lambda_{DD}}{\sum\lambda_S + \sum\lambda_D}$$

where $\lambda_S$ are safe failures, $\lambda_D$ are dangerous failures, and $\lambda_{DD}$ are dangerous failures detected by diagnostics. Dangerous undetected failures are $\lambda_{DU} = \lambda_D - \lambda_{DD}$.

**Diagnostic coverage:**

$$DC = \frac{\lambda_{DD}}{\lambda_D}$$

**Example: SFF calculation**

A device has $\lambda_S = 400\ \text{FIT}$, $\lambda_{DD} = 450\ \text{FIT}$, $\lambda_{DU} = 50\ \text{FIT}$ (so $\lambda_D = 500\ \text{FIT}$):

$$SFF = \frac{400 + 450}{400 + 500} = \frac{850}{900} \approx 94.4\%$$



$$DC = \frac{450}{500} = 90\%$$

IEC 61508 relates SFF and Hardware Fault Tolerance (HFT) to the maximum SIL claimable (Route 1H). In broad terms, an SFF of 90% to < 99% with HFT = 0 supports up to SIL 2 for a Type B (complex) element, while HFT = 1 allows SIL 3 [Inference: the precise table depends on element type A or B and the standard edition, and must be consulted in the standard].

#### Common Architectures

| Architecture | Description | Effect |
| --- | --- | --- |
| 1oo1 | Single channel | Failure of the channel can be dangerous unless diagnostics detect it |
| 1oo1D | Single channel with diagnostics | Detected dangerous failures lead to safe state |
| 1oo2 | Two channels, either can trip | High safety (either channel can trigger safe state), lower availability (spurious trips more likely) |
| 2oo2 | Both channels must agree to act | High availability against spurious trips, lower safety |
| 2oo3 | Two of three channels vote | Balances safety and availability |
| 1oo2D | Two channels with diagnostics and cross-comparison | Common in safety controllers |

**Example: Safety versus availability trade-off**

Consider a channel with dangerous failure probability $q_D$ and spurious trip probability $q_S$ per demand interval:

- **1oo2**: dangerous failure requires both channels to fail dangerously, so $P_D \approx q_D^2$; spurious trip occurs if either trips, so $P_S \approx 2q_S$.
- **2oo2**: dangerous failure occurs if either channel fails dangerously, so $P_D \approx 2q_D$; spurious trip requires both, so $P_S \approx q_S^2$.
- **2oo3**: dangerous failure needs two of three, so $P_D \approx 3q_D^2$; spurious trip also needs two of three, so $P_S \approx 3q_S^2$.

The 2oo3 arrangement improves both safety and availability relative to a single channel, at the cost of three channels and voting complexity.

#### Safety and Standard Traffic Coexistence

Because of the black channel, safety and standard traffic can share the same network. Practical requirements:

- Safety traffic should receive high priority or scheduled bandwidth to keep worst-case delay bounded.
- Standard traffic must not be able to starve safety communication. Rate limiting and storm control are applied.
- Network configuration changes must be controlled, since a change could alter safety-relevant latency.
- Cybersecurity measures must protect the safety functions, since an attacker who can alter configuration or inject valid frames could defeat safety (see the safety-security interplay below).

### Relationship Between Safety, Reliability, and Availability

#### Trade-offs

| Scenario | Effect on Safety | Effect on Availability |
| --- | --- | --- |
| Very short watchdog time | Faster reaction, more sensitive | More nuisance trips, lower availability |
| 1oo2 voting | Higher safety | Lower availability |
| 2oo2 voting | Lower safety | Higher availability |
| Aggressive diagnostics | Higher detection rate | More spurious trips if diagnostics have false positives |
| Redundant networks | More robust communication | Higher availability; safety maintained provided redundancy is properly diagnosed |
| Bypass or override switches | Availability improves during maintenance | Safety reduced unless procedures are controlled |

**Key Points**

- A safe state that requires a full process shutdown (for example, trips in a continuous chemical process) is expensive. Spurious trips are therefore a business problem, and architectures such as 2oo3 aim at both safety and availability.
- Safety systems must remain safe *even when the availability mechanisms fail*. Redundancy in the communication network must not create paths that mask safety-relevant errors.

#### Safety and Security Interplay

A safety function that depends on communication is only as trustworthy as the network's resistance to malicious manipulation. The black channel mechanisms (CRC, counters) are designed against random errors, not against an intelligent adversary who can compute valid CRCs. Consequently:

- **IEC 62443** zones and conduits should isolate safety networks, with strict access control.
- **Defense in depth**: physical protection, network segmentation, authentication, secure configuration, monitoring.
- **Separation of duties**: engineering access to safety controllers is restricted, logged, and protected by hardware keys or mode switches.
- **Security-aware safety analysis**: IEC TR 63069 and related guidance describe the coordination of safety and security. [Inference: this is an evolving area, and the details of joint assessment methods vary among sources.]

### Dependability Modeling Techniques

| Technique | Purpose | Notes |
| --- | --- | --- |
| Reliability Block Diagram (RBD) | Model series/parallel structure and compute system reliability or availability | Simple, assumes independence |
| Fault Tree Analysis (FTA) | Top-down analysis of causes of a hazard or system failure using logic gates | Handles combinations of failures; supports minimal cut set analysis |
| Failure Mode and Effects Analysis (FMEA) / FMEDA | Bottom-up analysis of failure modes; FMEDA adds diagnostic coverage and produces failure rate categories ($\lambda_S$, $\lambda_{DD}$, $\lambda_{DU}$) | FMEDA is the basis for SFF and PFH calculations |
| Markov models | State-based modeling with repair, diagnostics, and common-cause | Handles dependencies and repairs; state space can grow |
| Petri nets / stochastic simulation | Complex dynamic behavior | Used when analytical solutions are impractical |
| HAZOP | Structured hazard identification using guide words | Process industry standard |
| STPA | Systems-theoretic hazard analysis | Focuses on control structure and unsafe control actions |

```mermaid
flowchart TD
    TOP["Top event:<br/>Safety function fails to stop axis on demand"]
    TOP --> OR1{"OR"}
    OR1 --> A["Sensor fails dangerous<br/>(undetected)"]
    OR1 --> B["Communication leg<br/>fails to deliver stop"]
    OR1 --> C["Logic solver<br/>fails dangerous"]
    OR1 --> D["Final element<br/>fails dangerous"]
    B --> OR2{"OR"}
    OR2 --> B1["Undetected corruption<br/>(residual error)"]
    OR2 --> B2["Watchdog not effective<br/>(systematic fault)"]
    OR2 --> B3["Configuration error<br/>(wrong address / parameters)"]
```

**Example: Simple PFH calculation (high demand mode)**

A safety function comprises a sensor, a communication channel, a logic solver, and a final element, in series (1oo1 each). Dangerous undetected failure rates (per hour) are:

| Subsystem | $\lambda_{DU}$ (per hour) |
| --- | --- |
| Sensor | $2.0 \times 10^{-8}$ |
| Communication channel (residual error contribution) | $1.0 \times 10^{-9}$ |
| Logic solver | $3.0 \times 10^{-9}$ |
| Final element | $4.0 \times 10^{-8}$ |

For a series structure with the dominant terms adding:

$$PFH \approx \sum \lambda_{DU} = 2.0\times10^{-8} + 1.0\times10^{-9} + 3.0\times10^{-9} + 4.0\times10^{-8} = 6.4 \times 10^{-8}\ \text{h}^{-1}$$

This falls within the SIL 3 band ($10^{-8}$ to $< 10^{-7}$), assuming all other SIL 3 requirements (architecture, systematic capability, and processes) are met. The communication channel contributes only about 1.6% of the total, consistent with the practice of allocating a small fraction of the budget to the communication path.

### Systematic Capability and Lifecycle Requirements

Random hardware failure calculations are only part of the requirement. **Systematic failures** (design errors, software bugs, specification mistakes, operator errors) cannot be reduced by redundancy of identical elements and must be addressed by process and design measures.

| Aspect | Requirement |
| --- | --- |
| Systematic Capability (SC 1 to 4) | The device's development process and design measures qualify it for use up to the corresponding SIL |
| Safety lifecycle (IEC 61508) | Structured phases: concept, hazard and risk analysis, safety requirements specification, design, implementation, integration, validation, operation, modification, decommissioning |
| Verification and validation | Independent review, testing, and validation against the safety requirements |
| Functional safety management | Competence of personnel, documentation, configuration management, change control |
| Proof testing | Periodic testing to reveal dangerous undetected failures, with test interval $T_i$ affecting $PFD_{avg}$ |
| Management of change | Any modification to network configuration, safety parameters, or firmware must be assessed and re-validated |

For a 1oo1 low-demand element with dangerous undetected failure rate $\lambda_{DU}$ and proof test interval $T_i$, a common approximation is:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_i}{2}$$

**Example**

With $\lambda_{DU} = 5 \times 10^{-7}\ \text{h}^{-1}$ and a yearly proof test ($T_i = 8760\ \text{h}$):

$$PFD_{avg} \approx \frac{5 \times 10^{-7} \times 8760}{2} = 2.19 \times 10^{-3}$$

This lies in the SIL 2 low-demand band ($10^{-3}$ to $< 10^{-2}$). Halving the test interval to six months halves $PFD_{avg}$ to about $1.1 \times 10^{-3}$, illustrating how maintenance practice directly influences achieved integrity. [Inference: the simple formula neglects repair time, common cause, and imperfect proof test coverage, which the standard's detailed formulas include.]

### Environmental and Physical Requirements for Reliability

Communication hardware in industrial environments faces stresses that drive reliability:

| Stressor | Effect | Mitigation |
| --- | --- | --- |
| Temperature extremes and cycling | Solder fatigue, capacitor aging | Industrial-grade components (for example, -40 to +75 °C or wider), thermal design |
| Vibration and shock | Connector fretting, cracked joints | Locking connectors (M12), strain relief, vibration-rated switches |
| Moisture, dust, chemicals | Corrosion, short circuits | IP-rated enclosures and connectors (IP65/IP67), conformal coating |
| Electromagnetic interference | Bit errors, disturbed sensors | Shielded cable, correct grounding and equipotential bonding, separation from power cabling, fiber for long or noisy runs |
| Power quality | Brownouts, transients, surges | Surge protection, regulated redundant DC supplies, UPS |
| Mechanical wear | Cable fatigue in moving machines | Flex-rated cable, cable chains, proper bend radius |
| Hazardous atmospheres | Ignition risk | ATEX/IECEx certified equipment, intrinsic safety (for example Ethernet-APL) |

Relevant standards and practice include IEC 61000 series (EMC immunity and emissions), IEC 60068 (environmental testing), and ANSI/TIA-1005 and ISO/IEC 11801-3 (industrial cabling). Cable quality is verified by certification testing and by monitoring error counters during operation.

### Diagnostics and Monitoring for Dependability

Early detection of degradation improves both availability and safety.

| Diagnostic Mechanism | Function |
| --- | --- |
| Interface error counters (CRC errors, alignment errors, dropped frames) | Detect cable degradation or EMI |
| Link quality and optical power monitoring (SFP DDM/DOM) | Predict fiber or transceiver failure |
| LLDP and topology discovery | Detect unexpected topology changes and misconnections |
| SNMP, NETCONF/YANG, syslog | Central monitoring and alerting |
| Protocol diagnostics (PROFINET alarms, CIP diagnostics, EtherCAT AL status) | Device-level fault reporting |
| Cycle time and jitter monitoring | Detect timing degradation |
| Watchdog statistics | Detect near-miss timeouts before nuisance trips occur |
| Cyclic self-tests in safety devices | Detect latent faults in safety hardware |
| Cable testers and TDR | Locate faults in copper cabling |
| Network baselining and anomaly detection | Detect unusual traffic that may indicate failure or attack |

**Key Points**

- Trending diagnostic data (for example, rising CRC counts on one port) allows repair *before* failure, reducing unplanned downtime.
- Diagnostic coverage in safety devices directly increases the SFF and lowers the PFH by converting dangerous undetected failures into detected ones.

### Requirements Specification Guidance

A well-formed dependability requirement is quantitative, testable, and traceable.

| Attribute | Example Requirement |
| --- | --- |
| Availability | "The production line network shall achieve at least 99.99% availability measured over 12 months, excluding planned maintenance windows." |
| MTTR | "Any single failed network component shall be restorable within 30 minutes by on-site staff using stocked spares." |
| Recovery time | "A single link or switch failure shall not interrupt cyclic communication (recovery time below the 3-cycle watchdog of 9 ms)." |
| Reliability | "The safety communication shall contribute no more than 1% of the SIL 3 PFH budget ($10^{-9}\ \text{h}^{-1}$)." |
| Safety response | "Emergency-stop to safe torque off shall complete within 100 ms including communication." |
| Environment | "Network devices shall operate from -25 to +60 °C with IP67 connectors on the machine." |
| Diagnostics | "The system shall report degraded link quality before frame error rate exceeds $10^{-6}$." |
| Maintainability | "Device replacement shall not require engineering tools; configuration shall auto-restore." |

Requirements should also state assumptions (traffic loads, number of nodes, environmental conditions), the verification method (calculation, test, simulation, review), and acceptance criteria.

### Verification and Validation

```mermaid
flowchart TD
    V1["Analytical verification<br/>RBD, FTA, FMEDA, PFH/PFD calculation, timing analysis"] --> V2["Design review and independent assessment<br/>(e.g., by a notified body or certification body)"]
    V2 --> V3["Component testing<br/>Fault injection, EMC, environmental tests"]
    V3 --> V4["Integration testing<br/>Network under peak load, redundancy switchover tests"]
    V4 --> V5["Validation on site<br/>Safety function tests, response time measurement, FAT / SAT"]
    V5 --> V6["Operation<br/>Proof tests, monitoring, management of change, periodic review"]
```

**Typical verification activities:**

1. **Fault injection**: unplug cables, power-cycle switches, inject corrupted frames, and verify that redundancy and safe-state behavior work as designed.
2. **Response time measurement**: measure the actual time from a sensor event to actuator response with an oscilloscope or logic analyzer, under maximum network load.
3. **Redundancy switchover testing**: verify recovery times against watchdog settings with repeated failovers.
4. **Load and stress testing**: broadcast storms, unexpected bursts, and maximum node counts.
5. **Proof tests**: periodic full-function tests of safety functions as defined in the safety manual.
6. **Documentation**: maintain the safety requirements specification, calculations, test reports, and configuration records for audit.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Confusing availability with safety | A highly available system may be unsafe |
| Treating MTBF as expected lifetime | Underestimates early failures within a large installed population |
| Assuming independence in redundant systems | Common-cause failures nullify redundancy |
| Ring recovery time exceeding the watchdog | Every single failure trips the process |
| Watchdog time set too short | Nuisance trips and poor availability |
| Watchdog time set too long | Response time requirement violated |
| Ignoring the network in the safety response time calculation | Underestimated safe distances and stopping times |
| Skipping proof tests | Undetected dangerous failures accumulate; achieved SIL degrades |
| Uncontrolled configuration changes | Alter safety-relevant timing or addressing without revalidation |
| Reusing identical redundant channels without diversity | Systematic faults affect both channels |
| Bypasses and overrides left active | Safety functions defeated in practice |
| Neglecting cybersecurity for safety networks | Safety can be undermined by intentional interference |
| Poor cabling and grounding | High error rates and intermittent faults that are difficult to diagnose |

### Conclusion

Reliability, availability, and safety are complementary requirements that shape every layer of an industrial communication system. Reliability quantifies how rarely components and paths fail; availability quantifies how much time is lost when they do and depends heavily on repair time and on whether redundancy recovers faster than the application's watchdog; safety ensures that failures, whether random or systematic, lead to a defined safe state and do not create hazards. Functional safety standards translate risk assessment into quantified targets (SIL or PL, PFH or PFDavg), and safety communication profiles based on the black channel principle allow certified safety functions to run over standard networks by detecting corruption, repetition, loss, insertion, re-sequencing, delay, and masquerade at the endpoints. Achieving these targets requires quantitative modeling (RBD, FTA, FMEDA), architecture choices that balance safety against availability (1oo2, 2oo2, 2oo3), disciplined lifecycle processes, physical robustness, continuous diagnostics, and rigorous verification, including measurement of worst-case response time and fault injection. Finally, because a network that can be manipulated cannot be relied upon for safety, security controls form an integral part of the dependability case.

### Related Topics

- IEC 61508 safety lifecycle and SIL determination methods (risk graph, LOPA)
- IEC 61511 safety instrumented systems in the process industry
- ISO 13849-1 Performance Level determination and Category architectures
- IEC 62061 and machinery functional safety
- IEC 61784-3 functional safety communication profiles
- PROFIsafe, CIP Safety, FSoE, and openSAFETY protocol details
- Black channel principle and safety layer design
- FMEDA and hardware safety metrics (SFF, DC, PFH, PFDavg)
- Fault tree analysis and Markov modeling for safety systems
- Redundancy protocols: MRP, DLR, PRP, HSR, and IEEE 802.1CB (FRER)
- Controller and I/O redundancy in DCS and PLC systems
- Reliability prediction standards and failure rate databases
- Proof testing strategies and diagnostic test intervals
- Safety and security coordination (IEC 62443 and IEC TR 63069)
- Time-Sensitive Networking for safety-critical converged networks
- Condition monitoring and predictive maintenance for network infrastructure
- EMC practice, grounding, and shielding for industrial Ethernet
- Intrinsic safety and Ethernet-APL in hazardous areas