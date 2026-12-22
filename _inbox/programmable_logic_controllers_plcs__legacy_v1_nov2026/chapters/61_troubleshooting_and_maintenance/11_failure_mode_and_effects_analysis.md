## Failure Mode and Effects Analysis


### Prerequisites and Learning Progression

Failure Mode and Effects Analysis (FMEA) builds on a few ideas. Each is listed with a quick refresher so the later sections have a firm foundation.

| Prerequisite | Why it is needed first | Refresher |
| --- | --- | --- |
| PLC architecture and scan cycle | Failure modes live in specific blocks (power supply, CPU, I/O, network, field devices), and effects travel through the scan. | A PLC repeatedly reads inputs, executes the program, and writes outputs (the *scan cycle*). I/O modules convert field signals into digital values and back. |
| Failure, fault, error | These words become columns and decisions in the worksheet. | A *failure* is loss of ability to perform a required function. A *fault* is the resulting state of being unable to perform. An *error* is a deviation between a computed or measured value and the true or intended value. |
| Failure rate and MTBF | Occurrence ratings rely on how often things fail. | Failure rate $\lambda$ is failures per unit time. When $\lambda$ is constant, Mean Time Between Failures is $MTBF = 1/\lambda$. |
| Safe state | Severity depends on what happens when something fails. | The *safe state* is the condition of the process that does not increase hazard. It is process-specific: a fail-closed valve is safe for a fuel line, but a cooling-water valve may need to fail open. |
| Schematics and loop diagrams | Effects are traced along wires and signals. | Electrical schematics show power and control circuits. Loop diagrams show each instrument signal from field device to PLC channel. |
| Series and parallel reliability | It explains why every added component in a chain adds risk. | In a series chain, any single failure breaks the chain: $\lambda_{sys} = \sum \lambda_i$ for constant-rate components. |

**Learning progression used in this reference**

1. We need terminology and one fully traced failure first, because the worksheet columns are meaningless without them.
2. Then the process and rating scales, because a worksheet needs defined scoring rules.
3. Then a catalog of PLC failure modes and a worked example, because rating needs concrete material.
4. Then diagnostics logic, troubleshooting use, and safety metrics, because these apply the results.

### Starting Concrete: One Failure Traced End to End

Consider a 4–20 mA level transmitter wired to a PLC analog input. A terminal screw loosens from vibration and the loop opens. The loop current drops to 0 mA.

```mermaid
flowchart LR
    C["Cause: loose terminal from vibration"] --> M["Failure mode: open loop, 0 mA at analog input"]
    M --> L["Local effect: module reports underrange or reads 0 percent"]
    L --> N["Next-level effect: logic sees LOW level and commands pump ON"]
    N --> E["End effect: tank overflows"]
    D1["Detection control: live-zero check in program"] -.-> L
    D2["Protection control: independent high-level switch"] -.-> E
```

Three observations come out of this single trace:

1. The *cause* (loose screw) and the *failure mode* (open loop) are different things.
2. The same event has a *local effect* (what the module sees), a *next-level effect* (what the logic does), and an *end effect* (what the plant experiences).
3. *Controls* can sit at different points. Some detect the failure early, and others only limit the damage.

FMEA is the disciplined, repeatable way to do this trace for every relevant element of a system, then rank the results and decide what to fix first.

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Function** | What an item is required to do (for example, "report tank level to the PLC"). |
| **Failure mode** | The observable manner in which a function is lost (for example, "output stuck at fixed value", "open circuit", "contacts welded closed"). |
| **Failure cause** | The reason the failure mode occurs (for example, fouling, vibration, end of electrical life). |
| **Failure mechanism** | The physical or logical process behind the cause (for example, contact arc erosion, corrosion, integer overflow). |
| **Local effect** | Consequence at the failed item itself. |
| **Next-higher-level effect** | Consequence at the next system level (for example, the control loop). |
| **End effect** | Consequence at the plant, process, people, or environment level. |
| **Current controls** | Existing measures that *prevent* the cause or *detect* the cause or failure mode. |
| **Severity (S)** | Rating of the seriousness of the end effect. |
| **Occurrence (O)** | Rating of how likely the cause and failure mode are to happen. |
| **Detection (D)** | Rating of how likely current controls are to catch the failure before the effect occurs. A *higher* number means *worse* detection. |
| **RPN** | Risk Priority Number, $S \times O \times D$. |
| **Hidden (latent) failure** | A failure that produces no visible symptom until the function is demanded (typical of protective devices). |
| **FMECA** | FMEA plus a Criticality Analysis, which adds quantitative failure-rate-based criticality. |
| **FMEDA** | Failure Modes, Effects and Diagnostic Analysis. It classifies failure rates by safe or dangerous and detected or undetected, and is used in functional safety. |
| **Single-point failure** | A single failure that by itself causes the undesired end effect. |
| **Common-cause failure** | One root event (for example, a power surge) defeating multiple items at once. |

### Purpose and Fit in Troubleshooting and Maintenance

FMEA is a *proactive*, bottom-up method: it starts from individual components or functions and asks "what if this fails?" It supports maintenance work in several ways:

- It identifies which failures are dangerous, costly, or invisible, so preventive maintenance (PM) effort goes where it matters.
- It drives **diagnostic programming**: wire-break checks, discrepancy monitoring, watchdogs, and heartbeat signals.
- It guides **spare-parts strategy** (criticality combined with lead time).
- It becomes a **troubleshooting knowledge base**: read in reverse, it maps symptoms to candidate failure modes.
- It documents the *intended fail-safe behavior* of the system, which helps commissioning and audits.

**Key Points**

- FMEA analyzes *single* failures systematically. It is weak at combinations of failures, which other techniques cover (see the comparison table).
- It is a living document that must be updated after modifications, incidents, and maintenance findings.
- The value is in the team discussion and the resulting actions, not in the worksheet itself.

### Types and Scopes of FMEA for PLC Systems

| Type | Scope in a PLC context | Typical question |
| --- | --- | --- |
| **System / functional FMEA** | Control loops and functions, treated as blocks | "What if the level measurement function is lost?" |
| **Hardware (piece-part) FMEA** | Components, modules, and field devices | "What if this output relay contact welds?" |
| **Software / logic FMEA** | Program blocks, interlocks, and data handling | "What if this scaling block receives an out-of-range value?" |
| **Process FMEA (PFMEA)** | Maintenance and operating procedures | "What if a technician downloads to the wrong CPU?" |
| **FMEDA** | Safety-related components with diagnostics | "What fraction of dangerous failures is detected?" |

Two analysis approaches are commonly described in the literature. The **functional approach** starts from functions and works for early design or when parts data is unavailable. The **hardware approach** starts from actual components and works when schematics and bills of material exist. Many PLC projects combine them.

### Standards and Methodology Lineage

| Reference | Relevance |
| --- | --- |
| **IEC 60812** | International standard for FMEA and FMECA methodology. The edition in force should be confirmed before citing. |
| **MIL-STD-1629A** | Historical U.S. military procedure for failure mode, effects, and criticality analysis, and the origin of the criticality calculation shown below. FMEA itself originated in U.S. military work in the late 1940s. Its official status has changed over time, so confirm before citing it as a requirement. |
| **AIAG-VDA FMEA Handbook (2019)** | Automotive-origin harmonized method using a seven-step approach (planning and preparation, structure analysis, function analysis, failure analysis, risk analysis, optimization, results documentation). It uses *Action Priority* (High, Medium, Low) instead of RPN for prioritization. |
| **IEC 61508 / IEC 61511** | Functional safety standards (general and process-industry). FMEDA supports quantifying safe failure fraction and diagnostic coverage. |
| **ISO 13849-1 / IEC 62061** | Safety of machinery control systems. Both use failure analysis and diagnostic coverage in their evaluation of safety functions. |

Which standard governs a given project depends on the industry, jurisdiction, and contractual requirements. Verify with the applicable documents.

### The FMEA Process

```mermaid
flowchart TD
    A["1. Define scope, boundaries, and goals"] --> B["2. Assemble a cross-functional team"]
    B --> C["3. Decompose system into functions and components"]
    C --> D["4. List functions and required performance"]
    D --> E["5. Identify failure modes per function or component"]
    E --> F["6. Describe effects: local, next level, end"]
    F --> G["7. Identify causes"]
    G --> H["8. Record current prevention and detection controls"]
    H --> I["9. Rate S, O, and D"]
    I --> J["10. Prioritize: severity first, then RPN or Action Priority"]
    J --> K["11. Define recommended actions with owners and dates"]
    K --> L["12. Implement actions and re-rate"]
    L --> M["13. Maintain as a living document"]
    M -.->|"design change, incident, new data"| C
```

**Step-by-step guidance with PLC tips**

1. **Define scope and boundaries.** State exactly what is analyzed (for example, "Tank Fill Station: transmitter, wiring, PLC I/O, contactor, pump, hardwired interlock") and what is not (for example, upstream plant power).
2. **Assemble the team.** Include a controls or PLC engineer, a maintenance technician, an operator, an electrical engineer, a process engineer, and a safety representative where relevant. Appoint a facilitator.
3. **Decompose the system.** Use P&IDs, loop diagrams, electrical schematics, and I/O lists. Make a block list: power, CPU, each I/O type, network, each field device, each actuator.
4. **List functions.** Write each function as a verb plus object with a performance target (for example, "Stop pump when level reaches 90 percent within 2 seconds").
5. **Identify failure modes.** For each function or component ask: loss of function, partial function, intermittent function, unintended function, delayed function, wrong direction or value.
6. **Describe effects** at three levels (local, next level, end). Always trace through the PLC logic, because the program often changes the effect.
7. **Identify causes.** Include electrical, mechanical, environmental, software, and human causes.
8. **Record current controls.** Separate *prevention* (reduces occurrence, such as surge suppression) from *detection* (reveals the failure, such as a live-zero check).
9. **Rate S, O, D** using scales the team has agreed on and written down.
10. **Prioritize.** Use severity first, then RPN or Action Priority.
11. **Define recommended actions.** Each needs an owner, a due date, and a measurable outcome.
12. **Implement and re-rate** with the same scales, using evidence that the action works.
13. **Maintain.** Revisit after modifications, incidents, near-misses, and significant changes in failure data.

### Rating Scales and Prioritization

The tables below are generic *illustrative* scales. Organizations should define and document their own, and calibrate them to site data.

**Severity (S): seriousness of the end effect**

| Rating | Description | PLC-context example |
| --- | --- | --- |
| 10 | Hazardous, no warning; potential fatality or serious injury, or major release | Guard interlock fails without any indication |
| 9 | Hazardous, with warning; or regulatory non-compliance | Overflow of a regulated liquid |
| 8 | Major equipment damage or extended outage | Pump runs dry and seizes |
| 7 | Significant production loss or scrap | CPU faults to STOP mid-batch |
| 5–6 | Moderate loss; manual intervention needed | Loss of one conveyor section |
| 3–4 | Minor disruption; quick recovery | Nuisance alarm, auto-recovery |
| 2 | Very minor effect | Cosmetic HMI issue |
| 1 | No effect | Unused spare channel fails |

**Occurrence (O): likelihood of cause and failure mode**

| Rating | Description | Illustrative frequency (calibrate to site data) |
| --- | --- | --- |
| 10 | Very high | About once per month or more |
| 8–9 | High | Several per year |
| 6–7 | Moderate | About once per year to once per two years |
| 4–5 | Occasional | About once per two to five years |
| 2–3 | Low | About once per five to twenty years |
| 1 | Remote | Not expected within the plant lifetime |

**Detection (D): ability of current controls to catch the failure before the effect**

| Rating | Description | PLC-context example |
| --- | --- | --- |
| 10 | No detection possible; hidden failure | Untested protective switch with no diagnostics |
| 8–9 | Detected only at demand, by chance, or by rare inspection | Welded contactor found only when the pump will not stop |
| 6–7 | Found during scheduled manual inspection or PM | Annual terminal inspection |
| 4–5 | Found by operator observation | Operator notices an abnormal trend |
| 2–3 | Automatic diagnostic alarm before the effect | Live-zero check with alarm and safe reaction |
| 1 | Prevented by design or certain automatic detection and safe response | Fail-safe wiring that trips on any wire break |

Notice that the detection scale is *inverted*: a low number means good detection.

**Risk Priority Number**

$$RPN = S \times O \times D$$

With 1–10 scales, $RPN$ ranges from 1 to 1000.

**Limitations of RPN** (well documented in the FMEA literature):

- The same RPN can come from very different combinations. For example, $S=10,\,O=1,\,D=2$ gives 20, while $S=2,\,O=5,\,D=2$ gives 20, yet the first may involve injury.
- The scales are *ordinal* (ranks), so multiplying them has no strict mathematical meaning.
- There is no universal action threshold. Teams set their own, and a fixed cutoff can hide high-severity items.

**Recommended prioritization rule**

1. Review every item with high severity (for example, $S \ge 9$) regardless of RPN.
2. Then rank remaining items by RPN or Action Priority.
3. Then review items with high $S \times O$ even if detection is good, because relying on detection alone is fragile.

**Criticality analysis (FMECA)**

When failure rate data exists, the criticality number for a failure mode is commonly written as:

$$C_m = \beta \cdot \alpha \cdot \lambda_p \cdot t$$

where:

- $\beta$ is the conditional probability that the end effect occurs given the failure mode occurs,
- $\alpha$ is the failure mode ratio (the fraction of the part's failures that take this mode),
- $\lambda_p$ is the part failure rate,
- $t$ is the operating time.

**Example**

Take $\lambda_p = 500$ FIT $= 5 \times 10^{-7}$ per hour, $\alpha = 0.3$, $\beta = 1.0$, $t = 8760$ h (one year):

$$C_m = 1.0 \times 0.3 \times 5\times10^{-7} \times 8760 = 1.314 \times 10^{-3}$$

**Checkpoint 1.** A failure mode has $S=7,\,O=5,\,D=4$. Another has $S=10,\,O=1,\,D=2$. Compute both RPNs and decide which to review first. (Answers are at the end.)

### Failure Behavior Fundamentals

**Failure rate units and conversions**

One **FIT** (Failure In Time) equals one failure per $10^9$ device-hours. A part with $\lambda = 1000$ FIT has $\lambda = 10^{-6}$ per hour, so:

$$MTBF = \frac{1}{\lambda} = \frac{1}{10^{-6}\,\text{h}^{-1}} = 10^{6}\,\text{h} \approx 114\ \text{years}$$

MTBF is *not* a lifetime. It is an average rate-based figure valid only in the constant-failure-rate region of the curve below.

**Reliability for a constant failure rate**

$$R(t) = e^{-\lambda t}$$

For $\lambda = 10^{-6}$ per hour and $t = 8760$ h, $R \approx e^{-0.00876} \approx 0.9913$, about a 99.1 percent chance of surviving one year.

**Series chain**

For components that must all work and have constant failure rates:

$$\lambda_{sys} = \lambda_1 + \lambda_2 + \dots + \lambda_n$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="bt-title">
<title id="bt-title">Bathtub Curve (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-family="sans-serif" fill="currentColor">Bathtub Curve (svg_diagram)</text>
<line x1="60" y1="290" x2="610" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="290" x2="60" y2="40" stroke="currentColor" stroke-width="2" />
<path d="M 60 70 C 90 200, 130 250, 190 255 L 440 255 C 510 250, 560 170, 600 60" fill="none" stroke="currentColor" stroke-width="3" />
<line x1="190" y1="40" x2="190" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<line x1="440" y1="40" x2="440" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" />
<text x="125" y="52" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Early failures</text>
<text x="125" y="68" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(infant mortality)</text>
<text x="315" y="222" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Useful life</text>
<text x="315" y="238" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(approx. constant failure rate)</text>
<text x="515" y="52" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Wear-out</text>
<text x="515" y="68" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">(aging, contact wear)</text>
<text x="335" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time in service</text>
<text x="22" y="165" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 22 165)">Failure rate</text>
</svg>

**Why the curve matters for PLC maintenance**

- *Early failures* often come from installation defects such as wiring errors, loose terminals, and wrong parameters. Good commissioning checks reduce them.
- *Useful life* is where constant-rate arithmetic (FIT, MTBF) applies.
- *Wear-out* applies to items with finite life: relay contacts, contactors, electrolytic capacitors, batteries, fans, and mechanical switches. These are candidates for time- or cycle-based replacement.

**Hidden failures and proof testing**

A protective device (for example, a high-level float switch) can fail without any symptom until demanded. A *proof test* is a periodic test that reveals such failures. A simplified average probability of failure on demand for a single-channel (1oo1) device is:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_i}{2}$$

where $\lambda_{DU}$ is the rate of dangerous undetected failures and $T_i$ is the proof-test interval. This simplified form assumes a perfect proof test, ignores repair time and common-cause failures, and applies to low-demand operation.

**Example**

Take $\lambda_{DU} = 150$ FIT $= 1.5\times10^{-7}$ per hour and $T_i = 8760$ h:

$$PFD_{avg} \approx \frac{1.5\times10^{-7} \times 8760}{2} = 6.57 \times 10^{-4}$$

Halving $T_i$ roughly halves $PFD_{avg}$. This is the quantitative reason hidden failures need scheduled testing.

### Catalog of PLC System Failure Modes

This catalog is a starting prompt list for team brainstorming. Actual modes depend on the hardware, configuration, and application.

**Power**

| Item | Failure modes | Typical effects | Common detection means |
| --- | --- | --- | --- |
| 24 VDC supply | Output loss; undervoltage; excessive ripple; overload shutdown; overvoltage (rare, regulator failure) | I/O dropout, CPU brownout reset, misread inputs, possible damage on overvoltage | DC-OK relay contact wired to a PLC input; module diagnostics; voltage monitoring |
| AC mains | Sag, interruption, surge | Reset or STOP of PLC, damage to unprotected devices | UPS status contact; surge protection; supply monitoring |

**CPU and memory**

| Failure modes | Typical causes | Typical effects | Common detection means |
| --- | --- | --- | --- |
| Major fault leading to STOP | Program error, hardware fault | Outputs go to a configured fault state | CPU fault LED; diagnostic buffer |
| Watchdog timeout | Scan-time overrun | CPU fault and STOP | Max scan time monitoring |
| Retentive data or program corruption | Memory fault, power loss during write | Setpoints or counters reset or wrong | Checksum or version check on startup |
| Battery depleted (battery-backed models only) | End of battery life | Loss of retentive data after power loss | Battery-low diagnostic bit and LED |
| Overtemperature | Blocked ventilation, cabinet heat | Erratic behavior or shutdown | Module temperature diagnostics where supported |

**Digital inputs**

| Failure modes | Typical causes | Effects | Detection means |
| --- | --- | --- | --- |
| Stuck at 0 | Open wire, blown field fuse, dead channel | Signal never seen; process waits or acts blind | Normally-closed wiring philosophy; discrepancy checks |
| Stuck at 1 | Short, sensor failed on, leakage current from 2-wire sensors holding input on | Signal always present | Discrepancy checks; bleeder resistor where leakage is known |
| Chatter or bounce | Worn contacts, vibration, noise | Miscounts, false triggers | Input filtering; debounce logic |
| Common supply loss | Blown fuse on a common | Group of inputs read 0 | Supply monitoring input |

**Digital outputs**

| Failure modes | Typical causes | Effects | Detection means |
| --- | --- | --- | --- |
| Relay contact welded closed (stuck ON) | Inrush, overload, end of electrical life | Load cannot be switched off by PLC | Read-back or auxiliary feedback |
| Relay contact burned open or high resistance | Arcing, wear | Load will not turn on | Feedback monitoring |
| Transistor shorted ON | Overcurrent, surge | Output stuck ON | Feedback monitoring |
| Transistor open | Overcurrent, surge | Output stuck OFF | Feedback monitoring |
| Leakage current (triac or transistor) | Output stage characteristics | Low-power loads appear partially on | Suitable load selection; bleeder |
| Missing suppression on inductive load | Design omission | Transient damage to contacts or channel | Design review |

**Analog inputs**

| Failure modes | Typical causes | Effects | Detection means |
| --- | --- | --- | --- |
| Wire break (0 mA on 4–20 mA loop) | Loose terminal, cable damage | Reads below range | Live-zero check |
| Short or over-range | Cable damage, instrument fault | Reads above range | Over-range threshold check |
| Drift or offset | Aging, temperature | Slow error in measured value | Calibration schedule; cross-check with redundant sensor |
| Noise pickup | Poor shielding, ground loops, parallel cable runs | Jitter, spurious values | Filtering; plausibility and rate-of-change check |
| Stuck-at-value | Fouling, frozen process connection, instrument electronics lockup | Constant false reading | No-response check; comparison with process behavior |
| Configuration mismatch | Wrong range or signal type | Wrong scaling | Commissioning checklist; configuration audit |

**Analog outputs**

| Failure modes | Typical effects | Detection means |
| --- | --- | --- |
| Open loop | Actuator goes to its fail position | Position feedback comparison |
| Drift or saturation | Wrong actuator position | Feedback comparison |

**Communication networks**

| Failure modes | Typical causes | Effects | Detection means |
| --- | --- | --- | --- |
| Cable or connector fault | Damage, loosening, vibration | Intermittent or lost communication | Diagnostic counters; link status |
| Switch or port failure | Hardware fault, power loss | Segment isolated | Link status; network monitoring |
| Duplicate address | Configuration error | Erratic communication | Commissioning checks; network scan |
| Electromagnetic interference | Poor routing or shielding | Errors, retries, timeouts | Error counters |
| Termination or topology errors (serial and fieldbus) | Missing terminator, long stubs | Unreliable bus | Commissioning tests |
| Remote I/O or device timeout | Any of the above | I/O at configured fault state | Connection status bits; heartbeat counters |

**Field devices and actuators**

| Device | Typical failure modes |
| --- | --- |
| Limit switch | Misalignment, contact wear, contamination |
| Proximity sensor | Damage, wrong mounting distance, leakage current (2-wire types) |
| Photoelectric sensor | Dirty lens, misalignment, ambient light |
| Emergency stop or interlock switch | Contact weld, wiring fault, mounting loosened |
| Pressure or temperature transmitter | Drift, plugged impulse line, sensor degradation |
| Contactor or relay | Welded contacts, coil burnout, worn contacts |
| Solenoid valve | Stuck spool, coil burnout, contamination |
| Motor and drive | Overload, overheating, drive fault, bearing failure |
| Encoder | Signal loss, noise, mechanical coupling slip |

**Software and logic**

Software failures are *systematic* (they occur whenever the triggering condition occurs), unlike random hardware failures. FMEA applies to software at the function or logic-block level.

| Failure modes | Typical causes |
| --- | --- |
| Scan-time overrun | Blocking or long loops, heavy communications, added logic |
| Uninitialized or wrongly retentive variables | Missing startup initialization |
| Integer overflow, divide by zero, array index out of range | Missing range checks |
| Timer or counter rollover | Unhandled maximum values |
| Race conditions between tasks | Shared data without protection |
| I/O forced and left forced | Maintenance activity not reversed |
| Wrong program version after download | Poor change control |
| Wrong scaling parameters | Data entry or configuration error |

**Installation and environment**

Heat, condensation, dust, vibration, electromagnetic interference, poor grounding or shielding, inadequate separation of power and signal cables, and insufficient cabinet ventilation are frequent *causes* behind many of the modes above.

**Key Points**

- Many PLC failure modes can be traced to a small set of generic modes: open, short, stuck, drift, intermittent, delayed, and unintended operation.
- [Unverified] Practitioners often report that field devices, wiring, and connections account for more downtime than the CPU itself. Site failure data should be used to confirm this for a specific plant.
- The output state of a PLC when the CPU stops or a remote I/O connection is lost (for example, outputs cleared to zero or holding the last value) is commonly configurable, and behavior varies by platform and configuration. Verify in the vendor documentation and record it in the FMEA.

### Worked Example: Tank Fill Station

**System description**

- A transmitter **LT-101** (4–20 mA) measures tank level and is wired to a PLC analog input.
- The PLC controls a fill pump **P-101** through a digital output and contactor **K1**.
- A hardwired high-level float switch **LSH-102** (normally closed, opens on high level) is wired *in series with the K1 coil circuit* as an independent backstop.
- A 24 VDC supply powers the PLC and field devices.
- The tank holds a liquid where overflow is a serious event.

**Assumptions:** The ratings below are *illustrative values assigned for teaching*, not measured data. A real analysis must use site data and the organization's own scales.

**Analysis table**

| ID | Item | Failure mode | Causes | End effect | Current controls | S | O | D | RPN |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| F1 | LT-101 transmitter | Output stuck at fixed value | Process connection fouling, frozen line, electronics lockup | PLC controls on a false level; overflow or dry-running | LSH-102 backstop for overflow only; nothing for dry-running | 8 | 4 | 7 | 224 |
| F2 | LT-101 loop wiring | Open circuit (0 mA) | Loose terminal, cable damage | PLC reads very low level and runs pump; overflow | Module underrange flag exists but is not used in logic | 9 | 3 | 6 | 162 |
| F3 | K1 contactor | Contacts welded closed | Inrush arcing, end of electrical life | Pump cannot be stopped by PLC or by LSH-102; overflow or dead-heading | None; found only when the pump will not stop | 9 | 3 | 8 | 216 |
| F4 | PLC digital output | Output stuck ON (shorted transistor) | Coil fault, surge | Pump cannot be stopped by logic; LSH-102 still interrupts the coil circuit at high level | LSH-102 backstop | 7 | 2 | 7 | 98 |
| F5 | 24 VDC supply | Loss of output | Fuse, mains loss, supply failure | PLC and I/O de-energize, K1 drops, process stops (fail-safe) | Supply fault indication; K1 de-energizes by design | 5 | 3 | 2 | 30 |
| F6 | CPU battery (battery-backed model) | Battery depleted | End of battery life | Retentive setpoints lost after power cycle | Battery-low LED, seen on rounds | 4 | 5 | 4 | 80 |
| F7 | PLC program | Scan-time overrun | Added logic, heavy communication load | Watchdog fault, CPU STOP, outputs go to configured fault state | Watchdog; outputs configured to de-energize on STOP | 7 | 2 | 3 | 42 |
| F8 | LSH-102 float switch | Fails to open on high level | Float fouling, mechanical jam, contact weld | Backstop unavailable; hidden until demanded | None; no proof test | 9 | 3 | 9 | 243 |

**Arithmetic check for two rows**

$$F8: 9 \times 3 \times 9 = 243 \qquad F1: 8 \times 4 \times 7 = 224$$

**Ranking by RPN (before actions):** F8 (243), F1 (224), F3 (216), F2 (162), F4 (98), F6 (80), F7 (42), F5 (30).

**Severity-first review:** F1, F2, F3, and F8 all have $S \ge 8$, so they are reviewed regardless of RPN. F5 ($S=5$) is low priority in both views.

**Recommended actions and re-rating**

| ID | Recommended action | S′ | O′ | D′ | RPN′ |
| --- | --- | --- | --- | --- | --- |
| F8 | Add a transmitter-based high-high trip in PLC logic (a diverse second layer); add a discrepancy alarm between LSH-102 and LT-101; add a quarterly proof test | 9 | 3 | 3 | 81 |
| F1 | Add a "pump on but no level response" check with alarm and pump stop | 8 | 4 | 4 | 128 |
| F3 | Add K1 auxiliary contact feedback with discrepancy alarm; replace K1 by contact-cycle limit | 9 | 2 | 3 | 54 |
| F2 | Add live-zero wire-break detection with safe pump stop | 9 | 3 | 2 | 54 |
| F4 | Use the K1 feedback discrepancy to detect a stuck output | 7 | 2 | 3 | 42 |
| F6 | Annunciate battery-low as an alarm; replace battery on the manufacturer's schedule | 4 | 3 | 2 | 24 |
| F7 | Trend maximum scan time and alarm on growth | 7 | 2 | 2 | 28 |
| F5 | No action; accept | 5 | 3 | 2 | 30 |

**Output (ranking after actions):** F1 (128), F8 (81), F2 (54), F3 (54), F4 (42), F5 (30), F7 (28), F6 (24).

**Interpretation**

- The largest reductions came from *detection* controls, which is typical for PLC-implementable actions.
- F1 remains the highest item at 128. The team could address it further with a redundant or diverse level measurement. This shows that a second round of analysis is often needed.
- Changing S usually requires a design change (for example, adding a second series contactor or redundant measurement) rather than an added alarm.

### Turning Findings into PLC Logic

The following IEC 61131-3 Structured Text sketch implements the actions for F1, F2, F3, F4, and F8. Instruction names, timer behavior, and the availability of module diagnostics vary by vendor, so test on the target platform. This logic provides *process diagnostics*. It is not a certified safety function.

```iecst
PROGRAM TankFillDiagnostics
VAR_INPUT
    rawCurrent_mA    : REAL;   // Loop current from analog input, mA
    levelPct         : REAL;   // Scaled level, 0.0 .. 100.0 percent
    lshHealthy       : BOOL;   // TRUE = float switch NC contact closed (tank not high)
    k1Feedback       : BOOL;   // TRUE = K1 auxiliary contact shows pump contactor closed
    autoRunRequest   : BOOL;   // Request from normal level-control logic
    faultReset       : BOOL;   // Operator reset pushbutton
END_VAR
VAR_OUTPUT
    pumpRunCmd       : BOOL;
    alarmTxFault     : BOOL;
    alarmContactor   : BOOL;
    alarmLshMismatch : BOOL;
END_VAR
VAR
    tonWireBreak     : TON;
    tonOverRange     : TON;
    tonNoResponse    : TON;
    tonContactor     : TON;
    tonLshMismatch   : TON;
    rtPumpStart      : R_TRIG;
    signalValid      : BOOL;
    levelAtStart     : REAL;
    txFaultLatched   : BOOL;
    contactorLatched : BOOL;
    highHighLatched  : BOOL;
    expectedRun      : BOOL;
END_VAR

(* --- 1. Transmitter loop supervision (F2): NE43-style limits --- *)
tonWireBreak(IN := rawCurrent_mA < 3.6,  PT := T#500MS);
tonOverRange(IN := rawCurrent_mA > 21.0, PT := T#500MS);
signalValid := NOT (tonWireBreak.Q OR tonOverRange.Q);

(* --- 2. Stuck or non-responsive transmitter (F1) --- *)
rtPumpStart(CLK := pumpRunCmd);          (* uses previous scan value *)
IF rtPumpStart.Q THEN
    levelAtStart := levelPct;
END_IF;
tonNoResponse(IN := pumpRunCmd AND signalValid
                    AND ((levelPct - levelAtStart) < 0.5),
              PT := T#120S);

IF (NOT signalValid) OR tonNoResponse.Q THEN
    txFaultLatched := TRUE;
ELSIF faultReset AND signalValid THEN
    txFaultLatched := FALSE;
END_IF;

(* --- 3. Diverse high-high trip from the transmitter (F8) --- *)
IF signalValid AND (levelPct >= 98.0) THEN
    highHighLatched := TRUE;
ELSIF faultReset AND (levelPct < 90.0) THEN
    highHighLatched := FALSE;
END_IF;

(* --- 4. Float switch plausibility (F8) --- *)
tonLshMismatch(IN := signalValid AND (levelPct > 97.0) AND lshHealthy,
               PT := T#5S);

(* --- 5. Contactor feedback discrepancy (F3, F4) --- *)
expectedRun := pumpRunCmd AND lshHealthy;  (* LSH-102 opens the coil circuit in hardware *)
tonContactor(IN := (expectedRun <> k1Feedback), PT := T#1S);

IF tonContactor.Q THEN
    contactorLatched := TRUE;
ELSIF faultReset AND (expectedRun = k1Feedback) THEN
    contactorLatched := FALSE;
END_IF;

(* --- 6. Final pump command with all permissives --- *)
pumpRunCmd := autoRunRequest
              AND signalValid
              AND lshHealthy
              AND NOT txFaultLatched
              AND NOT highHighLatched
              AND NOT contactorLatched;

(* --- 7. Alarm outputs --- *)
alarmTxFault     := txFaultLatched;
alarmContactor   := contactorLatched;
alarmLshMismatch := tonLshMismatch.Q;
END_PROGRAM
```

**Design notes**

- The `expectedRun` term prevents false contactor alarms when the hardwired float switch correctly opens the coil circuit while the PLC still requests a run.
- Latched faults require an operator reset and a healthy condition. A welded contactor keeps the discrepancy true, so it cannot be reset away.
- Normally-closed wiring for the float switch means a broken wire looks the same as a high-level trip. This is the *fail-safe wiring* principle applied at the sensor.
- Timer values (500 ms, 1 s, 5 s, 120 s) are illustrative and must be tuned to contactor pickup time, process dynamics, and nuisance-alarm tolerance.
- The program reads `pumpRunCmd` before it is assigned in the same scan, so the edge detection and feedback logic see the previous scan's value. This is acceptable here but should be understood and documented.

### FMEDA and Functional Safety Metrics

FMEDA extends FMEA by splitting each failure mode's rate into four categories:

| Category | Symbol | Meaning |
| --- | --- | --- |
| Safe detected | $\lambda_{SD}$ | Failure goes to the safe state and is diagnosed |
| Safe undetected | $\lambda_{SU}$ | Failure goes to the safe state and is not diagnosed |
| Dangerous detected | $\lambda_{DD}$ | Dangerous failure caught by diagnostics |
| Dangerous undetected | $\lambda_{DU}$ | Dangerous failure not caught (hidden) |

The total is $\lambda_{total} = \lambda_{SD} + \lambda_{SU} + \lambda_{DD} + \lambda_{DU}$.

**Diagnostic coverage**

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

**Safe failure fraction**

$$SFF = \frac{\lambda_{SD} + \lambda_{SU} + \lambda_{DD}}{\lambda_{total}}$$

**Example (hypothetical rates in FIT)**

With $\lambda_{SD}=400$, $\lambda_{SU}=100$, $\lambda_{DD}=350$, $\lambda_{DU}=150$, so $\lambda_{total}=1000$:

$$DC = \frac{350}{350+150} = 0.70 \qquad SFF = \frac{400+100+350}{1000} = 0.85$$

So 70 percent diagnostic coverage and an 85 percent safe failure fraction.

**Reference bands**

| Safety Integrity Level (SIL), low-demand mode | $PFD_{avg}$ range |
| --- | --- |
| SIL 1 | $10^{-2} \le PFD_{avg} < 10^{-1}$ |
| SIL 2 | $10^{-3} \le PFD_{avg} < 10^{-2}$ |
| SIL 3 | $10^{-4} \le PFD_{avg} < 10^{-3}$ |
| SIL 4 | $10^{-5} \le PFD_{avg} < 10^{-4}$ |

ISO 13849-1 groups diagnostic coverage into four bands: none (below 60 percent), low (60 to below 90 percent), medium (90 to below 99 percent), and high (99 percent or more).

A SIL or Performance Level claim also depends on architecture, hardware fault tolerance, systematic capability, and proof-test assumptions, so a $PFD_{avg}$ figure alone does not establish it. Safety-rated claims require certified components and a qualified functional safety assessment.

### Using FMEA for Troubleshooting and Maintenance Planning

**Reverse lookup for troubleshooting**

Follow lockout/tagout and site safety procedures before any hands-on checks.

| Symptom | Candidate failure modes (from the FMEA catalog) | Useful first checks |
| --- | --- | --- |
| Output LED ON, load not energized | Blown output fuse, open wiring, burned-open relay contact, open coil, lost field supply | Measure voltage at output terminal and at load; check fuse and coil |
| Input LED OFF with sensor activated | Failed sensor, open wire, lost field 24 V, dead channel | Measure at terminals; check field supply; jumper test where safe |
| Analog reading frozen at one value | Transmitter stuck, range mismatch, scaling error | Compare with local gauge; inject a known loop current with a calibrator |
| Analog reading reads below range | Wire break, instrument fault | Measure loop current; inspect terminals |
| PLC enters STOP periodically | Scan-time overrun, supply brownout, watchdog, memory fault | Check diagnostic buffer, supply voltage, maximum scan time |
| Intermittent communication loss | Connector, cable damage, interference, switch port, duplicate address | Check diagnostic counters; swap cable; verify addressing |
| Retentive values reset after power cycle | Depleted battery (battery-backed model), tags not configured retentive, download effect | Check battery status and retentive configuration |

**Preventive maintenance driven by FMEA**

- Items with *wear-out* behavior (contactors, relays, batteries, fans) get cycle-based or time-based replacement.
- Items with *hidden failure* behavior (protective switches, interlocks) get proof tests at an interval justified by $PFD_{avg}$ or risk.
- Items with *drift* behavior (transmitters) get calibration checks.
- Items with *early-failure* behavior (new terminations) get re-torque or inspection after commissioning and after the first thermal cycles.

**Spare parts strategy**

Rank by criticality (severity and consequence of downtime), lead time, and installed base. High-criticality, long-lead-time, hard-to-substitute items (for example, a specific CPU or a proprietary I/O module) justify on-site spares.

**Condition monitoring from the PLC**

Where the platform supports it, trending scan time, communication retry counters, module temperature, supply voltage, and contactor operation counts turns FMEA findings into measurable early warnings. Available diagnostics vary by platform.

**Link to Reliability-Centered Maintenance (RCM)**

RCM is a maintenance-planning approach that uses failure-mode analysis as its core and selects tasks (condition monitoring, scheduled restoration, scheduled replacement, failure-finding, or redesign) based on the consequences of each failure mode. A completed FMEA is a natural input to it.

### Process FMEA for Maintenance Activities

FMEA also applies to *procedures*. Human actions have failure modes too.

| Step | Failure mode | Effect | S | O | D | RPN | Mitigation |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Program download | Download to the wrong CPU | Wrong logic runs in the wrong machine | 8 | 3 | 5 | 120 | Verify CPU identity before download; use project-to-device matching |
| Forcing I/O during testing | Force left in place afterward | Interlock or sensor bypassed | 9 | 4 | 7 | 252 | Force log; alarm when any force is active; end-of-job force check |
| Module replacement | Wrong module or wrong configuration restored | Wrong range or wrong behavior | 7 | 3 | 5 | 105 | Labeled spares; configuration backup and restore checklist |

These ratings are illustrative.

**Checkpoint 2.** For the "Forcing I/O" row, which single action best improves *detection*, and why would a "be more careful" instruction be a weak mitigation? (Answers are at the end.)

### FMEA Worksheet Template

| Item and function | Potential failure mode | Potential effect(s) | S | Potential cause(s) | Current prevention controls | O | Current detection controls | D | RPN or AP | Recommended action | Owner and target date | Action taken | S′ | O′ | D′ | RPN′ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |

**Documentation checklist**

- Scope, boundaries, assumptions, and drawing and program revision numbers
- Team members and dates
- Rating scale definitions used
- Source of failure data (manufacturer data, site work-order history, published databases)
- Link from each action to a work order or change request
- Review trigger list (modifications, incidents, scheduled review date)

### Comparison with Related Techniques

| Technique | Direction | What it does | Strength | Limitation |
| --- | --- | --- | --- | --- |
| **FMEA** | Bottom-up | Asks what each item's failure causes | Systematic, component-level | Poor at multiple simultaneous failures |
| **Fault Tree Analysis (FTA)** | Top-down | Starts from an undesired event and builds logic of combinations that cause it | Handles combinations and common causes | Requires a defined top event; effort grows quickly |
| **HAZOP** | Deviation-based | A team applies guide words (no, more, less, reverse) to process parameters | Finds process hazards early | Process-focused rather than component-focused |
| **Root Cause Analysis (RCA)** | Retrospective | Investigates an event that already happened | Targets actual events | Reactive |
| **RCM** | Planning | Selects maintenance tasks based on failure consequences | Optimizes maintenance effort | Needs good failure-mode input |
| **FMEDA** | Bottom-up, quantitative | Classifies failure rates by safe, dangerous, detected, and undetected | Supports safety metrics | Needs reliable rate data |

In practice, FMEA often feeds FTA by supplying the basic failure events, and results from either can feed RCM.

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating FMEA as a one-time paperwork exercise that is never revisited.
- Using RPN as the only criterion and ignoring high-severity, low-RPN items.
- Rating by individual opinion without defined scales or data.
- Analyzing too coarsely (for example, "PLC fails") or too finely (every resistor).
- Ignoring software, configuration, and human actions.
- Treating a failure as only random hardware when a systematic cause (such as a program defect) is involved.
- Assuming diagnostic features are active when the program never uses them (for example, a module underrange flag that logic ignores).
- Not tracing effects through the PLC logic, so the stated end effect is wrong.
- Overlooking common-cause failures such as a shared power feed, shared cable route, or shared network switch.
- Closing actions without verifying that they work.

**Best practices**

- Define the safe state and fail-safe behavior for each output, including CPU STOP and communication loss.
- Prefer fail-safe wiring (normally-closed circuits for protective inputs, de-energize-to-trip outputs).
- Make hidden failures visible through diagnostics or schedule proof tests.
- Re-rate after implementing actions, and keep evidence (test records, screenshots of logic, work orders).
- Keep the FMEA, loop diagrams, I/O list, and program under the same change control.
- Use site failure history from maintenance records to calibrate occurrence ratings.

### Understanding Checkpoints Recap

**Checkpoint 3.** A component has a constant failure rate of 200 FIT. What are $\lambda$ in per-hour units and the MTBF? (Answers are below.)

**Checkpoint Answers**

1. First item: $7 \times 5 \times 4 = 140$. Second item: $10 \times 1 \times 2 = 20$. The second item has far lower RPN but severity 10, so it is reviewed first under the severity-first rule.
2. The best single detection improvement is automatic: an alarm or logic status that flags any active I/O force, plus an end-of-job check against a force log. "Be more careful" relies on human memory, so it does not change the system's ability to detect a left-in force and leaves detection unchanged.
3. $\lambda = 200 \times 10^{-9} = 2 \times 10^{-7}$ per hour, so $MTBF = 1/\lambda = 5 \times 10^{6}$ hours (about 570 years). This figure applies only within the constant-failure-rate region and is not an expected lifetime.

**Conclusion**

FMEA turns "what could go wrong" into a structured, reviewable list of failure modes, effects, causes, controls, and actions. For PLC systems, its strongest contributions are tracing effects through the program, exposing hidden failures, deciding where diagnostics and fail-safe behavior are needed, and focusing preventive maintenance and spares on what matters. Its limits are equally important: it analyzes mainly single failures, depends on honest ratings, and only helps if actions are implemented and the analysis is kept current.

**Related Topics**

- Fault Tree Analysis for combinations of failures
- Reliability-Centered Maintenance task selection
- FMECA criticality ranking with failure rate data
- FMEDA and SIL verification for safety instrumented functions
- Diagnostic coverage and proof-test interval optimization
- Common-cause failure analysis and redundancy architectures (1oo2, 2oo3)
- Fail-safe I/O design and output fault-state configuration
- Analog signal supervision (live-zero, NAMUR-style thresholds)
- Preventive and predictive maintenance scheduling in a CMMS
- Change management and program version control for PLC projects
- Root cause analysis for post-failure investigations
- Spare parts criticality classification