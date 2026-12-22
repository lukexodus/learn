## Phased Versus Hot Cutover Migration


### Overview

A **cutover** is the moment control of a process, machine, or plant area transfers from a legacy control system to its replacement. The cutover method determines how long the process is down, how much risk is taken in a single event, how much temporary infrastructure is needed, and how easily the team can return to the legacy system if something goes wrong.

Two broad families dominate PLC migration practice:

- **Phased (staged or incremental) cutover:** the system is divided into migration units (machines, lines, process areas, or functional groups) that move to the new platform one at a time, usually during separate planned outages. Old and new systems coexist until the last unit is converted.
- **Hot cutover (live, bumpless, or online transfer):** control is moved while the process continues to run, with no or minimal interruption. Depending on the process and architecture, this may be a true bumpless transfer of a running loop or sequence, or a rapid, planned swap of hardware or I/O that the process tolerates without stopping.

The opposite of both is the **cold cutover** (also "big bang"), in which the process is shut down, everything is replaced, and the process is restarted. Cold cutover is included here as a reference point.

**Key Points**

- The choice is a risk and cost decision, not a purely technical one. Process criticality, tolerance for downtime, system modularity, and the available engineering skill set drive it.
- **Phased** lowers the risk of each individual event but lengthens the total project and requires a **coexistence architecture** (gateways, bridges, shared data) that must itself be designed, tested, and later removed.
- **Hot cutover** minimizes or eliminates production loss but concentrates risk in a short window with little room for trial and error, and it requires state synchronization, rehearsal, and strong safeguards.
- The two are not mutually exclusive. Many projects use phases to divide the plant and hot techniques within a phase for the most downtime-sensitive units.
- A hot cutover is only defensible when the process can tolerate a temporary loss of supervisory control, when failure consequences are bounded, and when a rollback path exists.
- Safety functions (emergency stops, burner management, guard interlocks, safety PLCs) require separate, independently validated treatment. They are generally not candidates for a hot swap unless the certified safety design explicitly supports it.
- Behavior of redundancy, online-edit, and I/O swap features varies by vendor, product family, firmware, and configuration. Verify against current vendor documentation.

### Terminology

| Term | Meaning |
| --- | --- |
| Cutover | Transfer of control authority from legacy to new system |
| Cold cutover (big bang) | Full shutdown, replace everything, restart |
| Phased cutover | Sequence of cutovers by area or function |
| Hot cutover | Transfer performed while the process runs |
| Bumpless transfer | Transfer in which controller outputs do not step or disturb the process at the instant of transfer |
| Parallel (shadow) operation | New controller computes outputs from live inputs while the legacy controller still drives the process |
| Coexistence | Period in which legacy and new controllers operate together and exchange data |
| Migration unit | The portion of the plant converted in one cutover |
| Rollback | Return to the legacy configuration after a failed or aborted cutover |
| Point of no return | The step after which rollback is no longer practical |
| Go/no-go | Predefined decision point and criteria for proceeding |
| Fail-safe state | Output state that places the process in a safe condition on loss of control |

### Method Comparison

| Criterion | Cold cutover | Phased cutover | Hot cutover |
| --- | --- | --- | --- |
| Process downtime | Longest, single event | Moderate, spread across several short outages | Minimal to none |
| Risk per event | Very high | Lower | High, concentrated in a short window |
| Total project duration | Shortest | Longest | Medium to long (extra preparation) |
| Temporary infrastructure | None | Substantial (gateways, bridging, duplicated data paths) | Substantial (synchronization, I/O splitting, redundancy tooling) |
| Learning between events | None | Yes, lessons feed later phases | Limited, often one chance per unit |
| Rollback difficulty | Moderate to hard | Easier, limited to one unit | Must be near instantaneous or not possible |
| Engineering effort | Lower | Higher (interfaces, documentation drift) | Highest (rehearsal, synchronization, contingency) |
| Verification opportunity | FAT plus restart | FAT plus per-phase checkout | FAT, shadow operation, rehearsal |
| Typical fit | Small systems, long shutdown available | Large plants, independent areas | Continuous processes, high downtime cost |

Ratings are qualitative and depend on project specifics.

### Decision Framework

```mermaid
flowchart TD
    A["Migration unit identified"] --> B{"Can the process be shut down for the required outage?"}
    B -->|Yes, window is long enough| C["Cold cutover for this unit"]
    B -->|No or window too short| D{"Can the plant be split into independent migration units?"}
    D -->|Yes| E["Phased cutover by unit"]
    D -->|No| F{"Can the process tolerate a brief loss of supervisory control or a bumpless swap?"}
    F -->|Yes| G["Hot cutover with rehearsal and rollback"]
    F -->|No| H["Re-scope: add redundancy, interim controls, or negotiate an outage"]
    E --> I{"Is any unit downtime-critical even within its short outage?"}
    I -->|Yes| G
    I -->|No| J["Phased with planned short outages"]
    C --> K["Plan, rehearse, go/no-go"]
    G --> K
    J --> K
    H --> K
```

**Selection factors**

| Factor | Pushes toward phased | Pushes toward hot | Pushes toward cold |
| --- | --- | --- | --- |
| Modularity of plant | Independent lines or areas | Highly integrated, single continuous process | Small, simple system |
| Cost of downtime | Moderate | Very high (continuous, batch loss, restart cost) | Low |
| Restart difficulty | Moderate | High (long startup, product loss, thermal or chemical inertia) | Easy |
| Consequence of failure | Contained to one unit | Needs bounded consequences and a fast fallback | Contained during shutdown |
| Legacy network support | Gateways available | Bridges or redundancy tools available | Not needed |
| Team experience | Builds experience over phases | Requires experienced, rehearsed team | Minimal |
| Schedule pressure | Tolerates a longer program | Needs strong preparation time | Needs the shortest schedule |
| Regulatory or validation burden | Per-unit validation | Heavy, demands thorough protocols | Single validation |
| Safety classification | Per-unit safety validation | Generally avoided for safety functions | Easiest to validate |

### Phased Cutover in Depth

#### Defining migration units

A migration unit is the portion of the plant converted in one outage. Good boundaries have:

- **Few interfaces** to other units (shared signals, interlocks, recipes, utilities).
- **Self-contained control logic** with limited cross-unit write access.
- **Independent operability**, so the rest of the plant keeps running while the unit is down.
- **Reasonable size**, small enough to complete checkout inside one outage window.

Interface count between units is a practical measure of coupling. For $N$ units, the potential number of pairwise interfaces is:

$$I_{max} = \frac{N(N-1)}{2}$$

In practice, only actual signal exchanges count. Count them from the cross-reference and network analysis, and choose cut lines that minimize them.

**Example** (hypothetical): a plant with 4 areas has up to $I_{max} = 6$ possible pairwise interfaces. Analysis shows signals actually flow only between areas A-B, B-C, and C-D (3 interfaces). Migrating in the order A, B, C, D means that at each stage only one boundary needs a coexistence link, while starting in the middle (B first) would need two.

#### Coexistence architecture

During a phased migration, converted and unconverted units must share data. Common mechanisms:

| Mechanism | Description | Considerations |
| --- | --- | --- |
| Protocol gateway | Translates between legacy network and the new network | Adds latency and a failure point; check update rates and data types |
| Bridge or scanner module | New controller reads legacy remote I/O or legacy controller data through a supported module | Availability depends on the legacy family |
| Controller-to-controller messaging | Tag or register exchange via message instructions or data exchange services | Different data widths, byte order, and update timing |
| Shared data concentrator (OPC server or similar) | Intermediary that both sides read and write | Not suited to deterministic interlocking |
| Hardwired signals | Relay or discrete I/O between units | Simple and deterministic, but adds physical wiring |

**Rules for coexistence interfaces**

1. Treat each interface signal as a documented contract: name, type, units, update rate, fail-safe default, and writer.
2. Give each shared signal **exactly one writer**.
3. Define behavior on loss of communication (hold last value, go to default, or trip), and test it.
4. Keep interlocks that protect equipment or people on deterministic paths (hardwired or high-integrity network paths), not on best-effort data exchange.
5. Plan removal of every temporary interface as a tracked task.

#### Ordering the phases

Reasonable ordering heuristics:

- Start with a **lower-criticality unit** to refine procedures and tools before moving to high-consequence units.
- Prefer sequences that **reduce coexistence complexity** (follow the signal flow).
- Move **utilities and shared services** with care. They often have the most interfaces.
- Schedule phases around **planned maintenance windows**, seasonal demand, and supply-chain lead times.
- Reserve slack between phases for lessons learned and rework.

#### Phase timing and total effect

Total project duration grows with the number of phases because of per-phase overhead. A simple planning model:

$$T_{project} = T_{setup} + \sum_{k=1}^{N} \left( t_{outage,k} + t_{stabilize,k} + t_{review,k} \right) + T_{teardown}$$

where $T_{setup}$ covers design and the initial coexistence build, $t_{outage,k}$ is the outage for phase $k$, $t_{stabilize,k}$ is the observation period after it, $t_{review,k}$ is the lessons-learned step, and $T_{teardown}$ is removal of temporary interfaces.

**Example** (hypothetical): $T_{setup}=8$ weeks, $N=3$ phases, each with a 1-week outage cycle (outage plus preparation), 2 weeks of stabilization, and 1 week of review, and $T_{teardown}=3$ weeks gives:

$$T_{project} = 8 + 3(1+2+1) + 3 = 23 \text{ weeks}$$

If stabilization and review for each phase overlap with preparation for the next, the real schedule can be shorter. The model is a planning estimate only.

#### Documentation drift

The most common failure mode of phased projects is **documentation that describes neither the old nor the new system**. Maintain:

- An **as-is-today drawing set**, updated after every phase.
- A **dual-address cross-reference** between legacy and new addresses.
- A **coexistence interface register** listing every temporary link.
- A **per-phase baseline archive** of programs, configurations, and HMI projects, hashed and version controlled.

#### Advantages and disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Smaller, more manageable risk per outage | Longer overall project |
| Lessons learned carry forward | Temporary interfaces to design, test, and remove |
| Easier rollback (one unit at a time) | Two platforms to maintain, support, and spare simultaneously |
| Spreads cost and labor | Documentation and training complexity |
| Fits planned maintenance windows | Coexistence period may expose gaps and cyber exposure |

### Hot Cutover in Depth

#### What "hot" can mean

| Variant | Description | Typical use |
| --- | --- | --- |
| Bumpless loop or sequence transfer | Control of running loops or state machines moves to the new controller with outputs held or matched at the instant of transfer | Continuous processes with PID loops and long sequences |
| Hot I/O swap | Modules or field terminations are replaced while the process runs (using hot-swap capable hardware or temporary signal handling) | Remote I/O, redundant architectures |
| Redundant-pair migration | One half of a redundant controller pair is replaced or upgraded while the other half keeps control, then roles are switched | High-availability systems whose platform supports it |
| Rapid swap | A very short, planned interruption the process rides through (for example, a held-output transition lasting seconds) | Processes with large inertia |

Which variants are feasible depends entirely on the platform and process. Many legacy PLC families do not support hot swapping of controllers or I/O, and cannot be paired with a new controller in a redundant arrangement.

#### Preconditions for a defensible hot cutover

1. **Bounded consequences.** The worst credible outcome of a failed transfer has been analyzed (for example through a hazard review) and is acceptable.
2. **Process tolerance.** The process has enough inertia or buffering to ride through the transfer interval.
3. **Defined fail-safe states.** Output behavior during any intermediate or fault condition is known and safe.
4. **Verified equivalence.** The new logic has been verified against the legacy behavior by simulation, replay, and shadow operation.
5. **Rehearsal.** The exact procedure has been rehearsed on a bench or test rig, with timing recorded.
6. **Rollback path.** A rollback that can be executed within a time the process tolerates.
7. **Staffing.** Experienced personnel are in place on both sides, with clear roles and communications.
8. **Safety treatment.** Safety functions are excluded from the hot transfer or covered by an explicitly validated design.

If any of these preconditions fails, hot cutover should be reconsidered in favor of a phased or cold approach.

#### State synchronization

A new controller cannot simply take over a running process because its internal state (latched bits, timer accumulators, step registers, counters, PID integral terms, recipe values) starts at initial values. Handover requires **state alignment**:

| State element | Alignment approach |
| --- | --- |
| Sequence step registers | Read the legacy value and preload the new controller, or force the new sequence to start at the matching step |
| Latched bits | Initialize from the legacy values |
| Timers | Preload accumulators or restart timers with a documented allowance for the error |
| Counters and totals | Transfer values or reconcile after cutover |
| Recipe and setpoint data | Copy from the legacy data table |
| PID loops | Initialize the new output and integral term to the current output so no step occurs (see below) |
| Retentive data | Download or transfer values, verifying data type and scaling |
| Communications handshakes | Reset in a defined order to avoid stale handshake states |

Because stateful logic depends on **history** as well as current inputs, a shadow controller that has been running in parallel is the strongest way to reach a matching state before transfer.

#### Bumpless transfer of PID loops

A PID loop output step at transfer disturbs the process. In the common positional form, the output is:

$$u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

where $u$ is the controller output, $e$ is the error (setpoint minus process variable), and $K_p$, $K_i$, $K_d$ are the proportional, integral, and derivative gains. At the moment the new controller takes over, its integral term must be initialized so that its computed output equals the legacy controller's last output:

$$I_0 = u_{legacy} - K_p\,e_0 - K_d\,\dot{e}_0$$

where $I_0$ is the initial value of the integral term, $u_{legacy}$ is the last output the legacy controller sent to the final element, $e_0$ is the error at transfer, and $\dot{e}_0$ is the derivative term input (often zero or filtered at startup). Many PID instructions offer a "track" or "initialize" function for this purpose, and the exact name and behavior vary by platform and instruction.

**Example** (hypothetical): a valve output $u_{legacy}=62\%$ with $K_p=2.0$, an error $e_0=1.5\%$, and negligible derivative action. Then:

$$I_0 = 62 - 2.0(1.5) = 59\%$$

Loading $I_0=59\%$ makes the new controller's first computed output $59 + 3 = 62\%$, equal to the legacy output, so the valve does not move at transfer.

Also verify that the **algorithm form and units** match. Parallel versus series (interacting) PID forms, gain versus proportional band, and seconds-per-repeat versus repeats-per-second all change the effective tuning. Retuning may be required even if numeric parameters are copied exactly.

#### Output handling during transfer

At the instant control passes from one controller to the other, only one controller should drive each physical output, and the final element should see a stable value.

**Common techniques**

- **Hold-last-state** configuration on output modules during a short interval, then release to the new controller.
- **Output tracking:** the new controller continuously computes outputs matching the legacy controller's actual outputs before taking over.
- **Transfer switch** (physical or logical) that selects which controller's outputs drive the field device. A hardware relay or multiplexer must be designed so a failure leaves outputs in a defined, safe state.
- **Redundancy features** where the platform supports a controlled switchover between a primary and secondary controller.

Two controllers driving the same output at once can cause contention, so any design that permits overlap must prevent it electrically or logically.

#### Parallel (shadow) operation before the hot cutover

```mermaid
flowchart LR
    F["Field inputs"] --> S["Signal split or shared I/O layer"]
    S --> L["Legacy controller: drives outputs"]
    S --> N["New controller: computes outputs, not applied"]
    L --> O["Field outputs"]
    N --> C["Comparison and logging"]
    L --> C
    C --> D{"Equivalence achieved over agreed period?"}
    D -->|Yes| X["Schedule cutover"]
    D -->|No| R["Investigate differences, fix, repeat"]
    R --> N
```

Shadow operation allows the new logic to be verified on real process data across start-ups, changeovers, and faults before any transfer. Splitting field signals requires care: analog loops may need isolators or signal splitters so the second reader does not load the circuit, and discrete signals need compatible input characteristics. Outputs from the new controller remain disabled or routed to a monitor-only path.

**Equivalence metric**

$$E = \frac{N_{match}}{N_{samples}} \times 100\%$$

with timing tolerance $|t_{new} - t_{legacy}| \le \Delta t$, where $\Delta t$ should not be smaller than the larger of the two controllers' scan times (and larger still when comparison data is logged over a polled link). The acceptance threshold is a project decision. Every mismatch must be explained, whether as acceptable jitter, a conversion defect, or undocumented legacy behavior.

#### Hot cutover timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="Hot Cutover Timeline (svg_diagram)">
<title>Hot Cutover Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Hot Cutover Timeline (svg_diagram)</text>
<line x1="40" y1="70" x2="720" y2="70" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<text x="725" y="66" font-family="Arial, sans-serif" font-size="12" fill="#000000">time</text>
<rect x="40" y="90" width="150" height="70" rx="8" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="115" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">1. Shadow Run</text>
<text x="115" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">New computes, legacy drives</text>
<rect x="210" y="90" width="150" height="70" rx="8" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="285" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">2. Sync State</text>
<text x="285" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Steps, latches, PID tracking</text>
<rect x="380" y="90" width="150" height="70" rx="8" fill="#fdf1e3" stroke="#a8641a" />
<text x="455" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">3. Go/No-Go</text>
<text x="455" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Criteria checked</text>
<rect x="550" y="90" width="170" height="70" rx="8" fill="#fbe9e9" stroke="#a83a3a" />
<text x="635" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">4. Transfer</text>
<text x="635" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Outputs move to new</text>
<line x1="190" y1="125" x2="208" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<line x1="360" y1="125" x2="378" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<line x1="530" y1="125" x2="548" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<rect x="550" y="190" width="170" height="70" rx="8" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="635" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">5. Observe Window</text>
<text x="635" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Legacy on hot standby</text>
<line x1="635" y1="160" x2="635" y2="188" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<rect x="380" y="190" width="150" height="70" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="455" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Rollback Path</text>
<text x="455" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Outputs back to legacy</text>
<line x1="548" y1="225" x2="532" y2="225" stroke="#333333" stroke-width="2" marker-end="url(#hcArrow)" />
<rect x="210" y="290" width="400" height="50" rx="8" fill="#ffffff" stroke="#555555" />
<text x="410" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Point of no return: legacy retired only after the</text>
<text x="410" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">observe window ends with all acceptance criteria met</text>
</svg>

#### Advantages and disadvantages

| Advantages | Disadvantages |
| --- | --- |
| Little or no production loss | High risk concentrated in one short window |
| Avoids restart cost and product loss | Needs state synchronization and extensive rehearsal |
| Shadow operation gives strong verification | Extra hardware and engineering for splitting, tracking, and transfer |
| Fits processes that cannot be stopped | Not available for many legacy platforms or for safety functions |
| Legacy can remain as rapid fallback | Difficult to recover if both systems misbehave |

### Cold Cutover as the Baseline

Cold cutover remains the best choice when the shutdown is affordable, the system is small, or the legacy platform supports no coexistence. It has the simplest design (no temporary interfaces or synchronization) and the simplest verification, but concentrates all risk and downtime in a single event.

Even a cold cutover benefits from the same disciplines as the other methods: FAT, rehearsal, go/no-go criteria, and a rollback plan.

### Cost and Downtime Comparison

A first-order cost model:

$$C_{total} = C_{engineering} + C_{hardware} + C_{temporary} + C_{labor} + C_{downtime} + C_{contingency}$$

with downtime cost

$$C_{downtime} = \sum_{k} t_{outage,k} \cdot L_k$$

where $L_k$ is the production loss rate during outage $k$ (which may be small if the outage falls in a planned maintenance window).

**Example** (hypothetical figures, for comparison logic only):

| Method | Outage hours | Loss rate | Downtime cost | Temporary and extra engineering | Total (relevant items) |
| --- | --- | --- | --- | --- | --- |
| Cold | 72 h | $10,000/h | $720,000 | $0 | $720,000 |
| Phased (3 phases) | 3 × 16 h = 48 h, in maintenance windows at $2,000/h | $2,000/h | $96,000 | $180,000 (gateways, extra documentation, longer project) | $276,000 |
| Hot | ~2 h of reduced-rate operation | $10,000/h | $20,000 | $300,000 (shadow rig, synchronization tooling, rehearsal, extra staff) | $320,000 |

The numbers show the structure of the trade-off: phased and hot approaches **buy down downtime cost with engineering cost and complexity**. The cheapest option is not determined by outage hours alone, and the preferred option can change with the loss rate, the availability of maintenance windows, and the cost of failure. Treat the failure consequence separately (see risk analysis).

**Expected-cost view with failure risk**

$$E[C] = C_{base} + P_{fail} \cdot C_{fail}$$

where $P_{fail}$ is the probability that the cutover fails and $C_{fail}$ is the additional cost of that failure (extended outage, product loss, rework, safety or environmental consequences). A hot cutover may have lower $C_{base}$ but a larger $P_{fail} \cdot C_{fail}$ term if rehearsal is inadequate, whereas a phased approach shrinks $C_{fail}$ per event.

### Risk Analysis

| Risk | Phased | Hot | Mitigation |
| --- | --- | --- | --- |
| State mismatch at transfer | Low (cold start of unit) | High | Shadow run, state preload, rehearsal |
| Output contention or glitch | Low | High | Transfer switch design, hold-last-state, tracked outputs |
| Interface failure | High (coexistence) | Moderate | Documented contracts, fail-safe defaults, communication-loss testing |
| Wiring error | Moderate | High (little recovery time) | Conversion adapters, pre-wired assemblies, point-to-point checkout |
| Logic difference | Moderate | High | Replay, shadow mode, FAT |
| Documentation drift | High | Low to moderate | As-is drawing control, baselines per phase |
| Prolonged dual-platform support | High | Low | Planned teardown, defined end date |
| Cybersecurity exposure from temporary links | Moderate | Moderate | Segmentation, remove after use, access control |
| Safety function gaps | Per-unit validation | Highest | Exclude from hot transfer, independent validation |
| Team fatigue or error | Moderate | High | Staged shifts, checklists, clear roles |

**Risk score**

$$\text{Risk Score} = P \times I$$

where $P$ is the probability and $I$ is the impact, each on a common scale (for example 1 to 5). Score each risk for each candidate method and compare totals and top individual scores. A method with a low average but one catastrophic item may still be unacceptable.

### Safety Considerations

- **Safety functions and hot cutover.** Emergency stops, guard interlocks, light curtains, and burner management systems are certified or validated functions. Replacing or switching them while the process runs generally requires a design explicitly validated for it. Where that is not available, perform the safety function migration during a planned shutdown, or keep the legacy safety system (hardwired relays or safety PLC) in place and migrate only the standard control.
- **Standards.** Functional safety migration is governed by standards such as IEC 61508, IEC 62061, ISO 13849-1, and IEC 61511 (process sector). Applicable requirements depend on the industry and jurisdiction.
- **Lockout/tagout (LOTO).** Hot work on energized systems needs a documented electrical safety risk assessment and appropriate procedures and protective equipment, following site procedures and applicable codes.
- **Hazard review.** Conduct a hazard analysis (for example a HAZOP-style review) of the cutover procedure itself, with attention to intermediate states.
- **Independence.** Independent review of the cutover plan for high-consequence processes is common practice.
- **No bypassing.** Never defeat or bypass safety functions to simplify a cutover.

### Rehearsal and Verification

| Stage | Purpose | Applies to |
| --- | --- | --- |
| Offline simulation | Verify logic behavior without hardware | All methods |
| Factory acceptance test (FAT) | Test the integrated new system on the bench with simulated I/O | All methods |
| Record-and-replay | Compare new outputs against logged legacy behavior | All methods, vital for hot |
| Shadow operation | Verify on live data over extended periods | Hot, optionally phased |
| Cutover rehearsal on bench or test rig | Time and practice the exact steps, including rollback | Hot (essential), phased, cold |
| Site acceptance test (SAT) | Point-to-point I/O, loop, interlock, and sequence checks on site | All methods |
| Stabilization and observation | Heightened monitoring after cutover | All methods |

**Rehearsal timing check:** record the duration of each cutover step on the bench and compare against the process tolerance:

$$T_{transfer} = \sum_{j} t_j \le T_{tolerance}$$

where $t_j$ are the step durations during which control is degraded and $T_{tolerance}$ is the longest interval the process can ride through. Add margin for the unexpected.

### Planning Workflows

#### Phased cutover workflow

```mermaid
flowchart TD
    A["Define migration units and order"] --> B["Design coexistence interfaces and baselines"]
    B --> C["Build and FAT shared infrastructure"]
    C --> D["For each unit: stage, FAT, pre-outage prep"]
    D --> E["Outage: swap hardware, load program"]
    E --> F["Checkout: I/O, loops, interlocks, sequences"]
    F --> G{"Go/no-go"}
    G -->|Go| H["Stabilize, review, update documentation"]
    G -->|No-go| I["Rollback unit to legacy"]
    I --> D
    H --> J{"More units?"}
    J -->|Yes| D
    J -->|No| K["Remove coexistence interfaces, retire legacy"]
```

#### Hot cutover workflow

```mermaid
sequenceDiagram
    participant Ops as Operations
    participant Eng as Controls Engineer
    participant Leg as Legacy Controller
    participant New as New Controller
    participant Fld as Field Outputs
    Ops->>Eng: Confirm process stable, authorize window
    Eng->>New: Confirm shadow equivalence and state sync
    Eng->>Ops: Go/no-go checkpoint
    Ops->>Eng: Go
    Eng->>Leg: Freeze setpoints and recipe changes
    Eng->>New: Enable output tracking of legacy outputs
    Eng->>Fld: Transfer output authority to new controller
    New->>Fld: Drive outputs, legacy on hot standby
    Ops->>Eng: Observe window, monitor variables
    alt Problem detected
        Eng->>Fld: Return output authority to legacy
    else Stable through observe window
        Eng->>Leg: Release legacy from standby
    end
```

### Worked Example: Choosing the Method for a Water Treatment Plant

**Example**

A municipal treatment plant has four process areas (intake, clarification, filtration, disinfection) controlled by a legacy PLC family with a proprietary remote I/O network. Spares are scarce. The plant must continue delivering water, and the filtration area has a large clearwell buffer, while disinfection has tight contact-time requirements.

**Analysis**

| Area | Downtime tolerance | Coupling | Candidate method |
| --- | --- | --- | --- |
| Intake | Moderate (storage available) | Low | Phased, short outage |
| Clarification | Moderate | Medium (flows to filtration) | Phased, short outage |
| Filtration | Good (clearwell buffer allows a window) | Medium | Phased, planned outage |
| Disinfection | Very low (contact time, regulatory) | High (compliance data) | Hot cutover with shadow run, or phased with redundant interim control |

**Plan**

```text
Phase 0: Archive legacy projects, build coexistence gateway, bench FAT rig
Phase 1: Intake migration (lowest criticality), 24 h outage, review lessons
Phase 2: Clarification, 24 h outage
Phase 3: Filtration, during low-demand window using clearwell buffer
Phase 4: Disinfection:
         - weeks of shadow operation against live inputs
         - PID output tracking verified, regulatory reporting tags mapped
         - bench rehearsal of transfer, timed at 40 s (tolerance 5 min)
         - go/no-go with compliance officer present
Phase 5: Remove gateway, update documentation, retire legacy after the agreed period
```

**Output (illustrative disinfection shadow comparison)**

```text
Shadow run: 21 days, 1 s samples
  Samples compared:              1,814,400
  Output matches within 2 scan times:  99.97%
  Unexplained differences:       0
  Explained differences:         3 (start-up transient, analog filter difference, operator mode change)
  Chlorine residual loop tracking error at transfer rehearsal: < 0.5% output step
  Decision: GO
```

**Why this mix:** phasing divides the plant into manageable parts, and the hot technique is applied only to the area where downtime is least acceptable. Safety and compliance functions in the disinfection area follow the validated change process of the plant, separate from the logic transfer.

### Hands-On: Cutover Readiness Checker

A cutover plan depends on many go/no-go criteria. The following Python script evaluates a simple JSON checklist, treating criteria as **mandatory** or **advisory**, and returns a decision with the reasons. It is a teaching aid, not a replacement for judgment.

Input `readiness.json`:

```text
{
  "method": "hot",
  "criteria": [
    {"id": "backup",    "text": "Legacy programs backed up and hashed",         "mandatory": true,  "met": true},
    {"id": "shadow",    "text": "Shadow equivalence meets agreed threshold",    "mandatory": true,  "met": true},
    {"id": "sync",      "text": "State synchronization procedure rehearsed",    "mandatory": true,  "met": true},
    {"id": "rollback",  "text": "Rollback rehearsed within process tolerance",  "mandatory": true,  "met": false},
    {"id": "safety",    "text": "Safety functions excluded or validated",       "mandatory": true,  "met": true},
    {"id": "staffing",  "text": "Experienced staff on shift, roles assigned",   "mandatory": true,  "met": true},
    {"id": "training",  "text": "Operators briefed on new screens",             "mandatory": false, "met": false}
  ]
}
```

Script `readiness.py`:

```python
#!/usr/bin/env python3
"""Evaluate a cutover go/no-go checklist.

Decision rule: any unmet mandatory criterion -> NO-GO.
Unmet advisory criteria are reported as conditions to track.
"""
import json
import sys

# Criteria that must be present, by method, regardless of what the file lists.
REQUIRED_IDS = {
    "hot": {"backup", "shadow", "sync", "rollback", "safety"},
    "phased": {"backup", "rollback", "safety"},
    "cold": {"backup", "rollback", "safety"},
}


def evaluate(doc):
    method = doc.get("method", "").lower()
    if method not in REQUIRED_IDS:
        return "NO-GO", [f"unknown method '{method}'"], []

    criteria = {c["id"]: c for c in doc["criteria"]}
    blockers, conditions = [], []

    for cid in sorted(REQUIRED_IDS[method] - set(criteria)):
        blockers.append(f"required criterion '{cid}' missing from checklist")

    for c in criteria.values():
        if c["met"]:
            continue
        # A criterion required for the method is mandatory even if the file
        # marked it advisory.
        if c["mandatory"] or c["id"] in REQUIRED_IDS[method]:
            blockers.append(f"{c['id']}: {c['text']}")
        else:
            conditions.append(f"{c['id']}: {c['text']}")

    decision = "NO-GO" if blockers else "GO"
    return decision, blockers, conditions


if __name__ == "__main__":
    with open(sys.argv[1]) as f:
        decision, blockers, conditions = evaluate(json.load(f))
    print(f"Decision: {decision}")
    for b in blockers:
        print(f"  BLOCKER   {b}")
    for c in conditions:
        print(f"  CONDITION {c}")
    sys.exit(0 if decision == "GO" else 1)
```

**Output**

```text
Decision: NO-GO
  BLOCKER   rollback: Rollback rehearsed within process tolerance
  CONDITION training: Operators briefed on new screens
```

The script blocks the cutover because the rollback rehearsal is incomplete, while the operator briefing is tracked as a condition. It also fails closed: a missing required criterion counts as a blocker rather than being silently ignored.

### Procedures and Checklists

#### Pre-cutover (all methods)

1. Source programs, configurations, and HMI/SCADA projects archived with cryptographic hashes.
2. I/O map, address cross-reference, and network plan approved and frozen.
3. FAT complete with documented results.
4. Hardware and firmware revisions verified against the design.
5. Written cutover and rollback procedures reviewed, with timings.
6. Go/no-go criteria, decision owner, and the **point of no return** defined in writing.
7. Safety review complete, and safety function treatment confirmed.
8. Personnel trained, roles assigned, communications channel established.

#### Additional for phased

1. Coexistence interface register complete, with signal contracts and fail-safe defaults.
2. Communication-loss behavior tested for every interface.
3. As-is documentation baseline captured before each phase.
4. Teardown tasks for temporary links added to the project plan.

#### Additional for hot

1. Shadow operation completed across representative modes (start-up, changeover, fault, manual).
2. State synchronization verified, including PID tracking and retentive data.
3. Output transfer mechanism tested for glitches and contention.
4. Process held steady, with setpoint and recipe changes frozen during the window.
5. Legacy controller kept powered and ready on hot standby for the observation window.
6. Abort criteria defined in numeric terms where possible (for example process variable deviation limits).

#### Post-cutover

1. Point-to-point I/O, loops, interlocks, and sequences verified.
2. HMI, alarms, historian, and external interfaces verified.
3. Stabilization period observed with heightened monitoring.
4. Documentation updated to the as-built state.
5. Legacy hardware retained for the agreed period, then retired per policy.
6. Lessons learned captured, and feeding the next phase when applicable.

### Common Mistakes

- **Choosing hot cutover for bragging rights.** Zero downtime is valuable only when the extra risk and engineering cost are justified.
- **Treating coexistence interfaces as trivial.** Gateways and bridges are new failure points that need their own design, testing, and removal plan.
- **Letting temporary links become permanent.** Unremoved gateways extend obsolescence and cybersecurity exposure.
- **Skipping shadow operation before a hot cutover.** Bench testing alone rarely exposes the behavior of real process data and rare modes.
- **Ignoring controller state.** Starting a new controller with initial values on a running process can cause step changes and sequence errors.
- **Copying PID parameters without checking algorithm form and units.** Equal numbers do not guarantee equal behavior.
- **Allowing two writers to one signal or output.** Contention causes unpredictable behavior.
- **Allowing documentation to drift in phased projects.** Update the as-is set after every phase.
- **Including safety functions in a hot swap without validation.** Safety needs its own validated process.
- **Undefined rollback or point of no return.** An untested rollback is not a plan, and an undefined point of no return invites hesitation or hasty decisions.
- **Changing process behavior during cutover.** Combining redesign with migration makes faults impossible to attribute. Preserve behavior first, improve afterward.
- **Underestimating team load.** Long hot cutover windows and multi-phase programs fatigue staff, so plan shifts and checklists.

**Conclusion**

Phased and hot cutover address the same problem, which is moving control from a legacy system to a new one without unacceptable disruption, but they trade risk and cost differently. Phased cutover divides the plant so that each event is small and recoverable, at the price of a longer project and a temporary coexistence architecture. Hot cutover minimizes production loss by moving control while the process runs, at the price of concentrated risk, state-synchronization complexity, and the need for rehearsal and shadow verification. Many successful projects combine them: phases to divide the plant, hot techniques where downtime is least tolerable, and cold cutovers where a shutdown is cheap. Whatever the method, the common requirements are verified behavioral equivalence, a documented and rehearsed rollback, explicit go/no-go criteria, independently validated safety functions, and disciplined documentation. The selection should be recorded as a risk decision and revisited when conditions change.

**Related Topics**

- Hardware Migration Strategies
- Program Conversion Tools
- Reverse Engineering Undocumented Code
- Shadow-Mode Commissioning and Parallel Running
- Bumpless Transfer and PID Initialization
- Controller Redundancy and High-Availability Architectures
- Coexistence Architectures and Protocol Gateways
- Factory and Site Acceptance Testing
- Functional Safety Revalidation After Migration
- Rollback Planning and Contingency Management
- Management of Change for Control System Migrations
- Cybersecurity of Temporary Migration Interfaces