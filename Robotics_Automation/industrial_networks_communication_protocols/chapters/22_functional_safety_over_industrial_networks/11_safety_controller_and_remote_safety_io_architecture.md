## Safety Controller and Remote Safety I/O Architecture


### Overview

A networked safety system splits one safety function across several physical devices:

- **Sensing devices** (emergency stop buttons, door switches, light curtains, safety mats)
- **Safe input modules** that condition and evaluate sensor signals
- **A safety controller** (logic solver) that evaluates safety logic
- **Safe output modules** or **safe drives** that drive the final elements (contactors, valves, STO inputs)
- **A communication network** that connects them

The architectural questions are where to place the logic, how to distribute I/O, how the devices are addressed and configured, and how the whole chain is analyzed for integrity, response time, and availability.

All devices are linked by a **black channel**: a transport with no assumed safety properties. Safety is assured by a certified safety layer in each endpoint device (controller and remote I/O), not by cables, switches, or standard controllers.

**Key Points**

- A safety controller is a certified logic solver with redundant internal processing, cross-checking, and an independent path to the safe state. Its safety program runs separately from the standard program.
- Remote safety I/O extends the safety function into the machine. Each remote node is its own safety endpoint, with its own communication connection to the controller.
- Safe inputs detect their own faults with dual-channel evaluation, test pulses, and discrepancy monitoring. Safe outputs detect faults with redundant switches, readback, and feedback loops.
- Every safety function is a **chain of subsystems**. Its probability of dangerous failure is the sum of the subsystem contributions, and the chain must also meet architectural constraints and timing limits.
- A fault anywhere leads to the **safe state** (normally de-energized or zero), never to a held last value.

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Safe state | A state in which no hazard arises, usually outputs off or torque removed. Safety devices fall back to it on a demand or on any detected fault. |
| Black channel | A communication approach in which the transport is untrusted. The safety layer in each endpoint detects corruption, loss, repetition, insertion, delay, and masquerade. |
| SIL / PL | Risk-reduction levels from IEC 61508 and IEC 62061 (SIL 1–4) and ISO 13849-1 (PL a–e). |
| PFH | Average probability of dangerous failure per hour. For SIL 3 in high-demand or continuous mode, $10^{-8} \le PFH < 10^{-7}$. |
| HFT | Hardware fault tolerance: an HFT of $N$ means $N+1$ faults can cause loss of the safety function. |
| SFF | Safe failure fraction: the share of failures that are safe or detected dangerous. |
| DC | Diagnostic coverage: the fraction of dangerous failures detected by diagnostics. |
| OSSD | Output signal switching device: the redundant, pulse-tested safety output pair of an electro-sensitive protective device such as a light curtain. |
| Watchdog | A timer that forces the safe state if a valid safety message does not arrive in time. |
| Subsystem | A part of a safety function (sensor, logic, actuator, or communication connection) that has its own PFH and architecture. |

### Standards and Reference Documents

| Document | Relevance |
| --- | --- |
| IEC 61508 (parts 2, 3) | Hardware and software requirements, HFT/SFF constraints, systematic capability for safety controllers and I/O |
| IEC 62061 | Machinery safety functions and subsystem combination by PFH |
| ISO 13849-1 / -2 | Categories, DC, MTTF$_d$, CCF, PL determination, validation, and fault lists |
| IEC 61784-3 and profile parts | Safety communication profiles and the residual error model |
| IEC 61131-6 | Functional safety requirements for PLCs |
| PLCopen Safety | Standardized safety function blocks for programming |
| IEC 61511 | Process-sector safety instrumented systems |
| IEC 60204-1 | Electrical equipment of machines, stop categories, and wiring requirements |
| IEC 62443 | Industrial cybersecurity (separate from functional safety) |

The precise clauses, tables, and constants vary by edition. Verify them against the edition in force for the project.

### Safety Controller Architecture

#### Roles of the Controller

A safety controller performs five roles:

1. **Evaluates safety logic** that combines safe inputs into safe outputs.
2. **Terminates the safety connections** to remote I/O and drives, acting as the master or originator of each.
3. **Supervises the system** (timing, configuration, device identity, diagnostics).
4. **Provides local safe I/O** (in compact controllers).
5. **Exchanges non-safety status** (diagnostics, state) with the standard control system.

#### Deployment Forms

| Form | Description | Typical use |
| --- | --- | --- |
| Safety relay | Fixed-function hardwired module with no network | Single safety function, very small machines |
| Compact safety controller | Programmable, with local I/O and often a safety network interface | Small to medium machines |
| Safety logic terminal on the fieldbus | A DIN-rail terminal that is the safety logic solver, independent of the standard PLC | Machines where the standard PLC is not safety-rated |
| Integrated safety PLC | Standard and safety CPUs in one platform or chassis, with separate safety program, memory, and tasks | Larger machines and plants with extensive safe I/O |
| Dedicated safety PLC | Stand-alone, often redundant | Process safety, high availability |

#### Internal Hardware Architecture

Hardware architectures are described by voting notation, where $MooN$ means $M$ out of $N$ channels must agree or function.

| Architecture | Principle | Notes |
| --- | --- | --- |
| 1oo1D | One channel with internal diagnostics | Requires very high diagnostic coverage to reach higher SIL |
| 1oo2 | Two channels. Either channel can trigger the safe state. | High safety, lower availability: any single channel fault trips the system |
| 1oo2D | 1oo2 with diagnostics that keep operating on a surviving channel in some fault conditions | Common in safety PLCs |
| 2oo3 | Triple channel with majority voting | High safety and high availability, used where spurious trips are costly |
| Lockstep | Two CPU cores run the same code, and hardware compares their outputs every cycle | Compact way to detect random CPU faults |
| Diverse redundancy | Two different processors or two different programs compute the same function | Reduces common-cause and systematic faults |

**Hardware Architectural Constraints (IEC 61508, Route 1H, Type B subsystems)**

| SFF | HFT = 0 | HFT = 1 | HFT = 2 |
| --- | --- | --- | --- |
| < 60 % | Not allowed | SIL 1 | SIL 2 |
| 60 % – < 90 % | SIL 1 | SIL 2 | SIL 3 |
| 90 % – < 99 % | SIL 2 | SIL 3 | SIL 4 |
| ≥ 99 % | SIL 3 | SIL 4 | SIL 4 |

The table shows the maximum SIL claimable from architecture alone for complex (Type B) subsystems. The standard has further conditions and alternative routes. Verify the edition. ISO 13849-1 uses a different, category-based model (Categories B, 1, 2, 3, 4) with MTTF$_d$, DC, and CCF.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif" font-size="13">
<title>Dual-Channel Safety Controller Internals (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-weight="bold" font-size="15">Dual-Channel Safety Controller Internals (svg_diagram)</text>
<text x="40" y="58" font-weight="bold">Channel A</text>
<rect x="50" y="68" width="130" height="60" rx="5" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="115" y="94" text-anchor="middle">Input</text>
<text x="115" y="112" text-anchor="middle">conditioning</text>
<rect x="220" y="68" width="130" height="60" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="285" y="94" text-anchor="middle">Processor A</text>
<text x="285" y="112" text-anchor="middle" font-size="11">memory with ECC</text>
<rect x="390" y="68" width="130" height="60" rx="5" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="455" y="94" text-anchor="middle">Output driver A</text>
<text x="455" y="112" text-anchor="middle" font-size="11">readback</text>
<text x="40" y="188" font-weight="bold">Channel B</text>
<rect x="50" y="198" width="130" height="60" rx="5" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="115" y="224" text-anchor="middle">Input</text>
<text x="115" y="242" text-anchor="middle">conditioning</text>
<rect x="220" y="198" width="130" height="60" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="285" y="224" text-anchor="middle">Processor B</text>
<text x="285" y="242" text-anchor="middle" font-size="11">memory with ECC</text>
<rect x="390" y="198" width="130" height="60" rx="5" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="455" y="224" text-anchor="middle">Output driver B</text>
<text x="455" y="242" text-anchor="middle" font-size="11">readback</text>
<line x1="285" y1="130" x2="285" y2="196" stroke="#333" stroke-width="2" marker-start="url(#b1)" marker-end="url(#b1)" />
<text x="295" y="167" font-size="11">cross-compare</text>
<line x1="180" y1="98" x2="218" y2="98" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="350" y1="98" x2="388" y2="98" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="180" y1="228" x2="218" y2="228" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="350" y1="228" x2="388" y2="228" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<rect x="600" y="128" width="170" height="70" rx="5" fill="#ffcdd2" stroke="#b71c1c" stroke-width="2" />
<text x="685" y="156" text-anchor="middle">Two series switches</text>
<text x="685" y="176" text-anchor="middle" font-size="11">either one removes the load</text>
<line x1="520" y1="98" x2="598" y2="150" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<line x1="520" y1="228" x2="598" y2="178" stroke="#333" stroke-width="2" marker-end="url(#b1)" />
<rect x="50" y="285" width="470" height="36" rx="5" fill="#eeeeee" stroke="#333" stroke-dasharray="6,4" />
<text x="285" y="308" text-anchor="middle" font-size="12">Independent watchdog and shut-off path (not dependent on either processor)</text>
<text x="685" y="228" text-anchor="middle" font-size="11">Any detected mismatch,</text>
<text x="685" y="244" text-anchor="middle" font-size="11">stuck switch, or watchdog</text>
<text x="685" y="260" text-anchor="middle" font-size="11">trip leads to the safe state</text>
</svg>

#### Software and Execution Model

- The **safety program** runs in a dedicated safety task, with its own memory area and a checksum or signature identifying the exact verified version.
- Safety logic is created in a **certified safety editor** using a restricted language subset and **certified function blocks**, typically based on the PLCopen Safety function block set (for example emergency stop, guard monitoring, equivalent and antivalent input evaluation, two-hand control, muting).
- The safety task has a **configured cycle time**, and the program must complete within it. Overrun leads to the safe state. Typical cycles are in the low-millisecond range (the value is product-specific).
- Safe data is typed and tagged as **safe**. Data crossing between the safe and standard domains passes through controlled interfaces, and standard (non-safe) data must never influence a safety decision directly.
- Many platforms separate **safety program access** from standard program access by a separate password, and require explicit verification (comparing a displayed project checksum with the documented one) before the safety program can be activated.

#### Safe and Standard Domain Separation

| Data direction | Rule |
| --- | --- |
| Safe to standard | Allowed. Used for status and diagnostics. Standard logic reads it but cannot alter it. |
| Standard to safe | Restricted. A non-safe signal (for example an HMI "reset" request) may only be used where a wrong or stuck value cannot produce a hazardous result, or when it is combined with safe confirmation such as a safe reset button. |
| Safe to safe (across controllers) | Allowed through certified safety communication only |

### Remote Safety I/O Architecture

#### Why Remote I/O

- Short wiring runs from sensors to the nearest node, which also reduces the chance of cross-shorts and cable faults.
- Fewer long cables back to the control cabinet.
- Modular scaling: a node per machine section or station.
- Modules can be located on the machine (IP67) instead of in the cabinet.

#### Node Types

| Node type | Mounting | Typical content |
| --- | --- | --- |
| DIN-rail safe input / output terminals | Cabinet | Multiple dual-channel inputs, semiconductor or relay outputs |
| IP67 safe I/O block | On machine | M12 connectors for door switches, e-stops, and light curtain OSSDs |
| Safe drive with network safety | Cabinet or motor-integrated | STO, SS1, SLS, and other safe motion functions as safe network signals |
| Safe valve island or remote valve terminal | On machine | Safe shut-off of pneumatic or hydraulic supply |
| Safe sensors with a built-in network interface | Field | Safe encoders, safe scanners, safe gateways |

Each remote node is usually a **separate safety endpoint** with its own address, connection, watchdog, and configuration.

#### Safe Input Evaluation

A safe input module reads two channels from each sensor and checks that they agree.

| Evaluation mode | Meaning |
| --- | --- |
| Equivalent | Both channels have the same polarity (for example two normally closed contacts) |
| Antivalent | The channels have opposite polarity (one normally open, one normally closed) |
| Single channel | One signal only. This limits achievable integrity unless the signal is already self-diagnosing [product-specific]. |

Key diagnostic mechanisms:

- **Discrepancy time monitoring:** if the two channels disagree for longer than the configured time, the input is declared faulty. A discrepancy time too short causes nuisance faults on slow mechanical contacts. One too long delays fault detection.
- **Test pulses:** the module briefly switches the supply to the sensor channels and checks the return. This detects short-circuits between channels, to supply, or to ground, and cross-circuits between channels. Channels carry distinct pulse patterns for cross-circuit detection.
- **Input filter / debounce:** removes contact bounce. It also adds time to the response and must be included in the budget.
- **Return to a safe value:** an input in fault, or in an invalid communication state, is presented as FALSE (safe) to the logic.
- **Restart-before-use:** after a discrepancy fault, many modules require both channels to return to the safe state and then be re-enabled before the input is used again.

Dual-channel evaluation of OSSD outputs (from a light curtain) uses the sensor's own pulses, so the module is parameterized to **not** generate test pulses on that input [typical, product-specific].

**Series connection of sensors**

Daisy-chaining multiple contact-type sensors on one input pair saves wiring, but can **mask faults**: a fault in one sensor can be hidden while another sensor is open. This reduces the diagnostic coverage that can be claimed and limits the achievable PL for the chain [ISO 13849-2 fault masking guidance; verify the edition and the sensor vendor's guidance].

#### Safe Output Evaluation

| Output type | Principle | Diagnostic features |
| --- | --- | --- |
| P-switching semiconductor | High-side switch only | Short-circuit to supply by cable fault can bypass it |
| PM-switching semiconductor | High-side and low-side switches in series with the load | One switch alone can remove the load. Detects cross-circuits and short-circuits to either potential. |
| Relay output | Force-guided (mechanically linked) contacts | Contact feedback detects welded contacts |
| External contactor with feedback | Two contactors in series with mirror contacts in a feedback loop | External device monitoring (EDM) detects a stuck contactor |

Output diagnostics include:

- **Dark test / test pulses on outputs:** short pulses that confirm the switches can turn off. Loads with high capacitance or inductance can misread these pulses, and must be checked against the module's pulse width limits [product-specific].
- **Readback:** each output channel is read back and compared with the command.
- **Overload and short-circuit protection** with defined fault reaction.
- **Feedback loop monitoring** for contactors and valves. If the feedback does not follow the command within a configured time, the module declares a fault.

#### Fault Reaction Scope

| Scope | Behavior |
| --- | --- |
| Channel | Only the affected channel goes to the safe state |
| Group | A defined group of channels (for example one output pair) goes to the safe state |
| Module | All safety outputs of the module go to the safe state |
| Connection | If the communication connection fails, the module drives all its outputs to the safe state and inputs present the safe value to the controller |

The configured scope is a **design decision** and must match the hazard analysis. Narrower scopes improve availability but must not leave a hazardous output active.

### System Topologies

```mermaid
flowchart TB
    subgraph T1["Centralized"]
        C1["Safety controller with local I/O"] --- S1["Sensors and actuators wired directly"]
    end
    subgraph T2["Distributed"]
        C2["Safety controller"] --> N1["Remote safe I/O node 1"]
        C2 --> N2["Remote safe I/O node 2"]
        C2 --> D1["Safe drive"]
    end
    subgraph T3["Decentralized"]
        C3["Safety controller A"] <--> C4["Safety controller B"]
        C3 --> N3["Remote I/O of cell A"]
        C4 --> N4["Remote I/O of cell B"]
    end
    subgraph T4["Hybrid"]
        C5["Safety controller"] --> N5["Remote I/O"]
        C5 --- H1["Hardwired safety relay chain for the emergency stop circuit"]
    end
```

| Topology | Strengths | Weaknesses |
| --- | --- | --- |
| Centralized | Simple, short response time, few failure modes | Long field cables, limited expansion |
| Distributed | Shorter wiring, scalable, flexible placement of logic | Network timing enters the response time. A network fault affects multiple nodes. |
| Decentralized | Each cell runs independently, and a fault stays local. Good for modular machines. | Controller-to-controller safety communication must be engineered and validated |
| Hybrid | Hardwired path for the highest-priority function (such as emergency stop) as an independent layer | More wiring, two mechanisms to maintain |

#### Controller-to-Controller Communication

Two safety controllers can exchange safe data in a producer/consumer arrangement. Each controller keeps its own safety program and its own safety domain. The exchanged data are treated as **safe inputs** by the receiver, with validity information. If the connection fails, the receiving controller's safe variables take their **safe values** (typically FALSE or 0).

Use cases include modular production lines (a neighboring cell's emergency stop state), a plant-wide emergency stop, and transfer stations between machines.

#### Gateways and Cross-Network Bridging

A safe gateway or router forwards safe data between two networks. Ordinary (non-safe) gateways and switches may be present in the path, because they are part of the black channel. Where the safety layer is **terminated and regenerated** in the gateway, that gateway is a safety device and must be certified for the function.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 410" width="820" height="410" font-family="sans-serif" font-size="13">
<title>Distributed Safety Architecture (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-weight="bold" font-size="15">Distributed Safety Architecture (svg_diagram)</text>
<rect x="20" y="60" width="210" height="190" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="125" y="82" text-anchor="middle" font-weight="bold">Safety Controller</text>
<rect x="35" y="95" width="180" height="40" rx="5" fill="#fff" stroke="#999" />
<text x="125" y="120" text-anchor="middle">Standard CPU</text>
<rect x="35" y="145" width="180" height="40" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="125" y="170" text-anchor="middle">Safety CPU (1oo2)</text>
<rect x="35" y="195" width="180" height="40" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="125" y="220" text-anchor="middle">Safety layer and connections</text>
<rect x="265" y="60" width="130" height="190" rx="8" fill="#eeeeee" stroke="#333" stroke-width="2" stroke-dasharray="6,4" />
<text x="330" y="82" text-anchor="middle" font-weight="bold">Black channel</text>
<text x="330" y="150" text-anchor="middle" font-size="11">cables</text>
<text x="330" y="168" text-anchor="middle" font-size="11">switches</text>
<text x="330" y="186" text-anchor="middle" font-size="11">standard stacks</text>
<line x1="230" y1="215" x2="263" y2="215" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<line x1="408" y1="79" x2="408" y2="223" stroke="#333" stroke-width="2" />
<line x1="395" y1="150" x2="408" y2="150" stroke="#333" stroke-width="2" />
<line x1="408" y1="79" x2="438" y2="79" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<line x1="408" y1="127" x2="438" y2="127" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<line x1="408" y1="175" x2="438" y2="175" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<line x1="408" y1="223" x2="438" y2="223" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<rect x="440" y="60" width="360" height="38" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="84" text-anchor="middle">Safe input terminal (DIN rail), own connection</text>
<rect x="440" y="108" width="360" height="38" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="132" text-anchor="middle">IP67 safe I/O block (on machine), own connection</text>
<rect x="440" y="156" width="360" height="38" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="180" text-anchor="middle">Safe output terminal, own connection</text>
<rect x="440" y="204" width="360" height="38" rx="5" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="620" y="228" text-anchor="middle">Safe drive (STO, SS1 via network), own connection</text>
<rect x="440" y="285" width="360" height="62" rx="5" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="620" y="310" text-anchor="middle">Field devices</text>
<text x="620" y="330" text-anchor="middle" font-size="12">e-stop, door switch, light curtain, contactors, motors</text>
<line x1="620" y1="244" x2="620" y2="283" stroke="#333" stroke-width="2" marker-end="url(#b2)" />
<text x="410" y="385" text-anchor="middle" font-size="12">Safety assurance exists only in the green endpoint devices. Every node holds its own address, watchdog, and parameters.</text>
</svg>

### Addressing, Identification, and Replacement

Safety communication protocols give every safety endpoint a unique identity so that a message cannot be delivered to or accepted by the wrong device. The identity is typically made of a **device or node address** plus a **connection or domain identifier**. The exact fields depend on the protocol.

Architecture-level rules:

- Addresses must be **unique across every device that could share the same network** or be confused with another, including identical devices.
- The address is set **locally on the device** (switches or non-volatile configuration) and in the controller's project. The two must match at connection time.
- A device replacement procedure must **verify the identity and parameters of the new device** before the safe state is released. Some systems automatically copy parameters to the replacement, which is convenient but requires the operator to confirm the identity and then **re-validate** the affected safety functions.
- Parameter sets and the safety program carry a **checksum or signature** so the commissioning engineer can confirm that what is running is what was validated.

### Safe State, Restart, and Acknowledgment

Two concepts are often confused:

| Concept | Purpose |
| --- | --- |
| **Restart interlock (process reset)** | After a protective demand (for example an e-stop was pressed and released), the machine must not restart on its own. A deliberate operator action at a safe location is required. |
| **Fault acknowledgment (device or module reset)** | After a detected fault in a module has been repaired and the module returned to a valid state, an acknowledgment is needed before the module's data is used again. |

A well-formed manual reset uses an **edge-sensitive** signal (rising and then falling edge within a bounded time), so a stuck or bridged reset button cannot hold the function enabled.

```mermaid
stateDiagram-v2
    [*] --> SafeState
    SafeState --> ReadyForReset: Request released and inputs valid
    ReadyForReset --> ResetPressed: Reset button pressed
    ResetPressed --> Run: Button released within allowed time (falling edge)
    ResetPressed --> SafeState: Button held too long or request active
    Run --> SafeState: Protective demand or any fault
```

```pascal
(* Conceptual structured text. Real projects use certified function blocks
   from the safety editor (for example an emergency stop block). *)
FUNCTION_BLOCK FB_EStopRestart
VAR_INPUT
    EStopOK     : BOOL;   (* safe input: TRUE when the e-stop is released and inputs valid *)
    ResetBtn    : BOOL;   (* safe reset input *)
    InputsValid : BOOL;   (* validity flag from the safe input module and connection *)
END_VAR
VAR_OUTPUT
    Enable      : BOOL;   (* safe output request *)
END_VAR
VAR
    PrevReset   : BOOL;
    ResetTimer  : TON;    (* limits how long the button may be held *)
    Armed       : BOOL;
END_VAR

Armed := EStopOK AND InputsValid;

IF NOT Armed THEN
    Enable := FALSE;
    ResetTimer(IN := FALSE, PT := T#0s);
ELSE
    ResetTimer(IN := ResetBtn, PT := T#3s);
    (* falling edge of the reset button, and not held longer than the limit *)
    IF PrevReset AND NOT ResetBtn AND NOT ResetTimer.Q THEN
        Enable := TRUE;
    END_IF;
END_IF;

PrevReset := ResetBtn;
END_FUNCTION_BLOCK
```

The block shows the *shape* of restart logic. Certified libraries add timing details, fault latching, and diagnostics that this sketch omits.

### Integrity Allocation Across the Chain

A safety function's probability of dangerous failure is the sum of the subsystem contributions, plus the communication contribution:

$$PFH_{SF} = PFH_{sensor} + PFH_{in} + PFH_{comm,in} + PFH_{logic} + PFH_{comm,out} + PFH_{out}$$

Each term is taken from certificates and safety manuals. The communication contribution of all safety connections in a function is commonly limited to about 1 % of the target SIL budget (see the residual error model below).

**Residual Error Rate of Safety Communication**

$$\Lambda_{SC} = m \cdot \nu \cdot R(P_e)$$

| Symbol | Meaning |
| --- | --- |
| $m$ | Number of safety connections |
| $\nu$ | Messages per hour per connection |
| $R(P_e)$ | Residual error probability per message for a given bit error probability $P_e$ |

For SIL 3, with a PFH upper limit of $10^{-7}\,h^{-1}$, a 1 % allotment gives:

$$\Lambda_{SC} \le 10^{-9}\,h^{-1}$$

Adding more remote nodes adds more connections. The allotment should be checked when the number of connections is large.

**Example: PFH Budget (illustrative values only)**

| Subsystem | PFH ($h^{-1}$) |
| --- | --- |
| Light curtain (Type 4) | $8.0 \times 10^{-9}$ |
| Remote safe input module | $2.0 \times 10^{-9}$ |
| Communication, input connection | $5.0 \times 10^{-10}$ |
| Safety controller logic | $3.0 \times 10^{-9}$ |
| Communication, output connection | $5.0 \times 10^{-10}$ |
| Safe drive STO | $6.0 \times 10^{-9}$ |
| **Total** | $2.0 \times 10^{-8}$ |

The total is 20 % of the SIL 3 upper limit.

```python
SIL_BANDS = [
    ("SIL 4", 1e-9, 1e-8),
    ("SIL 3", 1e-8, 1e-7),
    ("SIL 2", 1e-7, 1e-6),
    ("SIL 1", 1e-6, 1e-5),
]

subsystems = {
    "Light curtain (Type 4)":            8.0e-9,
    "Remote safe input module":          2.0e-9,
    "Comm, input connection":            5.0e-10,
    "Safety controller logic":           3.0e-9,
    "Comm, output connection":           5.0e-10,
    "Safe drive STO":                    6.0e-9,
}

total = sum(subsystems.values())
comm = subsystems["Comm, input connection"] + subsystems["Comm, output connection"]

band = next((n for n, lo, hi in SIL_BANDS if lo <= total < hi), "outside SIL 1-4 bands")

print(f"Total PFH            : {total:.2e} 1/h")
print(f"PFH band             : {band}")
print(f"Share of SIL 3 limit : {total / 1e-7 * 100:.1f} %")
print(f"Communication total  : {comm:.2e} 1/h (limit {1e-9:.0e} for SIL 3)")
```

**Output**

```plaintext
Total PFH            : 2.00e-08 1/h
PFH band             : SIL 3
Share of SIL 3 limit : 20.0 %
Communication total  : 1.00e-09 1/h (limit 1e-09 for SIL 3)
```

The PFH sum is **necessary but not sufficient** for a SIL claim. Each subsystem must also meet the architectural constraints (HFT and SFF, or ISO 13849-1 category and DC), the systematic capability, and the conditions of use in its certificate.

### Response Time Contribution of the Architecture

The architecture determines the safety function response time, because every stage is asynchronous to the previous one:

$$T_{SFRT} = t_{S} + t_{IN} + t_{C,in} + t_{L} + t_{C,out} + t_{OUT}$$

| Term | Architectural driver |
| --- | --- |
| $t_S$ | Sensor response (contact bounce, ESPE response) |
| $t_{IN}$ | Input module filter and processing |
| $t_{C,in}$, $t_{C,out}$ | Network cycle, watchdog values, and the number of hops. In the fault case, the watchdog bounds the delay. |
| $t_L$ | Safety task cycle. A conservative bound is two task cycles. |
| $t_{OUT}$ | Output module and final element switching time |

Placing logic **near the I/O** (a decentralized controller per cell) shortens the network terms. A single central controller with many remote nodes places the network inside every function. The stopping time of the hazard is added separately when calculating safety distances.

### Availability Considerations

Safety and availability are separate goals. A design that trips on every disturbance is safe but unusable.

| Measure | Effect |
| --- | --- |
| Group-wise, narrow fault reaction scopes | A fault in one zone stops only that zone |
| Properly sized watchdogs | Prevents nuisance trips from jitter or short disturbances |
| Redundant network paths (ring or redundant cabling) | Helps the black channel recover, but is **not** part of the safety argument [claiming it as safety credit requires a certified solution] |
| 2oo3 or redundant controllers | Keeps the safety function available after a single processor fault |
| Isolated power domains for outputs | A supply fault in one group does not disable all outputs |
| Quality diagnostics to the standard system | Enables fast fault location and repair |

### Power Supply and Wiring Practice

- Use a **24 V DC PELV/SELV supply** as specified by the device manufacturer. Over-voltage can damage safety-related components or defeat protection.
- Provide separate **supply groups** for outputs, so that an output fault does not take down the controller or the inputs.
- Route wiring to avoid **cross-shorts and short-circuits** between channels: separate or shielded cables for each channel, or fault exclusion according to ISO 13849-2 for protected installations.
- Keep **safety and power cabling** apart. Respect the vendor's rules on cable length, capacitance, and shield termination.
- Provide **grounding and equipotential bonding** as stated in the product manual. Ground faults on a floating supply must be detectable or excluded.

### Configuration and Commissioning Workflow

```mermaid
flowchart TD
    A["Define safety functions, SIL or PL, and response time limits"] --> B["Select architecture and devices with certificates"]
    B --> C["Assign unique addresses and connection identifiers"]
    C --> D["Configure safe I/O parameters: modes, discrepancy, filters, test pulses"]
    D --> E["Program safety logic with certified function blocks"]
    E --> F["Compile and compare project checksum"]
    F --> G["Download to controller and verify device identities"]
    G --> H["Functional tests of every safety function"]
    H --> I["Fault injection: cable removal, node power cycle, delayed frames"]
    I --> J["Measure response time and stopping time"]
    J --> K["Record validation, lock safety program, document versions"]
```

**Steps in Detail**

1. **Specify** each safety function: demand source, logic, final element, safe state, required SIL or PL, and the maximum response time.
2. **Select** controllers, I/O, and drives whose certificates cover the intended use. Check firmware versions against the certificate's conditions.
3. **Plan the address space** and document it. Avoid duplicate addresses when using identical devices.
4. **Parameterize** each safe input and output, including discrepancy time, filters, test pulse settings, and output group behavior.
5. **Program** the logic. Keep each safety function simple and readable.
6. **Verify** the program signature against what the validation documents record.
7. **Test** all functions with the real machine: every sensor, every output, and every fault reaction.
8. **Lock** the safety program and place it under change control.

### Worked Example: Robotic Work Cell

**Scenario:** A robot cell has an operator door with guard locking, an emergency stop, a light curtain at the material loading station, and two safe servo drives. An integrated safety controller in the main cabinet communicates with remote nodes over the machine network.

**Device and Connection Plan (illustrative)**

| Node | Role | Connection | Safe data | Watchdog |
| --- | --- | --- | --- | --- |
| Safety controller | Logic solver | Originator of all connections | n/a | n/a |
| Input terminal A (cabinet) | E-stop (2 channels, equivalent) | Controller to terminal | 1 byte in | 20 ms |
| IP67 block B (door) | Door switch, guard lock, reset button | Controller to block | 2 bytes in, 1 byte out | 20 ms |
| Input terminal C (loading station) | Light curtain OSSD pair | Controller to terminal | 1 byte in | 20 ms |
| Output terminal D | Main contactor pair with feedback loop | Controller to terminal | 1 byte out, 1 byte in | 20 ms |
| Drives E and F | STO and SS1 requests | Controller to drive, one connection each | 2 bytes out, 2 bytes in | 20 ms |

**Input Configuration (illustrative)**

| Input | Mode | Discrepancy | Test pulses | Reason |
| --- | --- | --- | --- | --- |
| E-stop | Equivalent, 2 channels | 100 ms | On | Mechanical contacts, cross-circuit detection |
| Door switch | Antivalent | 100 ms | On | Mixed polarity contacts |
| Light curtain | Equivalent (OSSD) | 10 ms | Off | The ESPE generates its own pulses |
| Reset button | Single channel, falling-edge use | n/a | On | Confirmed by edge logic |

**Safety Logic (summary)**

- Enable for the drives is TRUE only if the e-stop is released **and** the door is closed and locked **and** the light curtain is clear **and** all connections are valid **and** the reset sequence was completed.
- Any invalid connection forces the safe value (FALSE) for its inputs, so the enable falls.
- Request of STO or SS1 is chosen by the stop category of the hazard. The contactors drop after the drive confirms the stop.

**Observations**

- Six connections implies $m = 6$. The residual communication error allotment must be checked against the certified figures for the protocol in use.
- The light curtain input uses no test pulses, because the OSSD outputs carry their own.
- The door's guard locking output is a safe output on the IP67 block. Its feedback is monitored so that a stuck lock is detected.
- The response time budget includes two watchdog-bounded network terms, the safety task cycle, the drive's STO reaction, and the measured stopping time.

### Common Mistakes

| Mistake | Consequence |
| --- | --- |
| Assuming a standard PLC or switch needs safety certification, or that it provides safety | Misallocated effort or false confidence. The black channel needs no certification, and gives no safety credit. |
| Using non-safe signals directly in safety decisions | An undetected wrong value can enable a hazardous output |
| Series-connecting many contact sensors on one input | Fault masking, reduced diagnostic coverage |
| Discrepancy time too short or too long | Nuisance faults or delayed detection |
| Applying test pulses to OSSD inputs, or omitting them on contact inputs | Spurious faults or undetected cross-circuits |
| Duplicate addresses among identical devices | Wrong device accepted, or connection refused |
| Ignoring the output load's capacitance or inductance | Output diagnostics trip on test pulses, or the load is not reliably switched off |
| Treating network redundancy as safety credit | Unjustified claim |
| Not re-validating after a device replacement or firmware change | Loss of the verified state |
| Summing PFH values without checking HFT, SFF, or systematic capability | Incomplete evidence of SIL or PL |
| Using vendor figures outside the certified conditions of use | Invalid claim |

### Design Best Practices

- Define safety functions first. Choose the architecture to fit them, not the reverse.
- Keep safety logic **small, simple, and traceable** to each safety function.
- Place the logic where it shortens the response time and limits the network's contribution.
- Use **narrow fault reaction scopes** only where the hazard analysis allows it.
- Keep an **address and connection plan** under change control.
- Maintain a **signed validation record** for each safety program version.
- Set watchdogs and discrepancy times by calculation, and record the assumptions.
- Separate safety and standard **access rights**, and protect the safety program with its own credentials.
- Use hardwired layers (for example for an emergency stop) where the risk assessment calls for diversity or independence from the network.

### Limitations and Assumptions

- The figures and parameter ranges in this document are illustrative. Real values come from the certificates, safety manuals, and product datasheets.
- Certified architectures, cycle times, diagnostic features, and fault reaction options differ by manufacturer. The product's safety manual governs.
- Network security is outside the scope of functional safety certification. A safety system that is reachable from untrusted networks needs separate protection (for example following IEC 62443).
- Architectural constraints and categories shown here are summaries. Verify them against the edition of IEC 61508 or ISO 13849-1 used in the project.

**Conclusion**

A safety controller and its remote safety I/O form a distributed safety system in which every endpoint is certified and the network is treated as untrusted. The controller supplies redundant logic evaluation and supervision. The remote nodes supply diagnosed inputs and outputs close to the machine. Good architecture comes from allocating the safety function to subsystems with documented integrity, choosing a topology that meets the response time, defining unique identities and safe fault reactions, and keeping the configuration verified and controlled throughout the life of the machine.

**Related Topics**

- Safety communication profiles: FSoE, PROFIsafe, CIP Safety, and openSAFETY
- PLCopen Safety function blocks and safety program design
- Safe motion functions on drives: STO, SS1, SS2, SLS, SDI
- Diagnostic coverage, SFF, and HFT calculation for subsystems
- Safety function response time calculation and safety distance
- Muting, bypass, and mode selection in safety logic
- Safety validation, proof testing, and change management
- Network redundancy and availability engineering for industrial Ethernet
- Cybersecurity for safety systems under IEC 62443