## Calibrated Trust, Overtrust, and Undertrust

### Definition

Calibrated trust refers to a state in which an operator's trust in an automated system accurately matches that system's actual, validated capabilities and limitations across the range of situations it may encounter. Overtrust and undertrust are the two principal forms of miscalibration: overtrust occurs when trust exceeds actual system reliability or capability, typically producing overreliance and inappropriate use of automation beyond its validated operating envelope; undertrust occurs when trust falls short of actual system reliability, typically producing underutilization of a genuinely capable system and unnecessary manual verification or intervention. Both miscalibration directions carry distinct operational costs, and the design and training goal in human-automation systems is generally framed as achieving calibration rather than simply maximizing trust.

### Key Points

- **Calibration is a match between trust and capability, not an absolute trust level.** A highly reliable automated system warrants high trust; a less reliable one warrants correspondingly lower trust. Calibration failure occurs when trust diverges from the system's actual reliability profile, in either direction, not simply when trust is "too high" or "too low" in an absolute sense.
- **Overtrust manifests as misuse and complacency.** When trust exceeds warranted levels, operators tend to reduce independent verification, extend reliance into situations outside the automation's validated capability, and reduce active monitoring — behaviors directly connected to the out-of-the-loop performance problem and automation complacency.
- **Undertrust manifests as disuse and unnecessary manual burden.** When trust falls short of warranted levels, operators may avoid using a genuinely capable and reliable system, reintroducing manual workload the automation was designed to reduce, or engage in excessive redundant verification that erodes the efficiency gains automation was meant to provide.
- **Calibration is not static — it can drift in either direction over time.** Trust drift toward overtrust often follows an extended period of reliable automation performance (fostering complacency); trust drift toward undertrust often follows a salient failure or a poorly explained automation behavior (fostering excessive caution), consistent with the asymmetric trust-updating dynamics described in general trust models.
- **Calibration is situation-specific, not global.** Well-calibrated trust discriminates between conditions under which the automation is reliable and conditions under which it is not (a property termed *resolution* in trust theory), rather than applying a single undifferentiated trust level across all operating conditions — a system may be highly reliable in normal conditions but unreliable in edge cases, and calibrated trust should track this distinction.
- **Both directions of miscalibration are documented as contributing factors in real-world incidents.** Overtrust-related incidents (e.g., failure to monitor for automation errors) and undertrust-related incidents (e.g., manual override of a correctly functioning safety system) both appear in accident and incident analyses across aviation, automotive, and process control domains, underscoring that miscalibration in either direction is operationally consequential.

### Contributing Mechanisms

#### Overtrust / Complacency Mechanisms

- **Extended error-free experience:** a long track record of correct automation performance builds trust that may outpace the system's actual validated reliability across untested conditions, particularly rare edge cases the operator has not yet observed the automation encounter.
- **Reduced active verification over time:** as trust grows, operators reduce the frequency and rigor of independent cross-checks, a behavior directly studied under the label "automation complacency," which itself further degrades the operator's capacity to detect the rare cases where the automation is wrong.
- **Insufficient understanding of system limitations:** operators may generalize trust earned in well-understood, frequently encountered conditions to conditions the system was never validated for, absent clear communication of the automation's operating envelope.

#### Undertrust / Disuse Mechanisms

- **Salient early or severe failures:** a single conspicuous automation failure, particularly early in the interaction history, can produce trust reduction disproportionate to the system's actual overall reliability, per the asymmetric trust-damage effect documented in trust models.
- **Poor system transparency:** when an automated system's reasoning or confidence is not observable, operators may default to conservative distrust simply because they cannot verify why the system is behaving as it is, independent of the system's actual reliability.
- **Perceived loss of control or accountability concerns:** in some domains, operators may under-rely on automation due to concerns about accountability for automation-driven decisions, independent of the automation's demonstrated technical reliability. [Inference — this factor is documented in some organizational and professional contexts, such as medical decision support, though its prevalence varies considerably by domain and professional culture.]

### Empirical Findings

- Complacency research (notably associated with Parasuraman, Molloy, and Singh's studies using multi-task simulation paradigms) has found that operators monitoring highly reliable automated systems show measurably reduced detection rates for the rare occasions the automation does fail, consistent with overtrust-driven reduced verification. [Unverified — specific effect sizes and paradigm details should be checked against the primary studies if precise figures are required.]
- Studies varying automation reliability experimentally have generally found a threshold-like relationship in which trust and reliance drop sharply once reliability falls below a certain level (sometimes cited around 70% in some study designs), though the precise threshold varies considerably across tasks, populations, and consequences of automation error. [Unverified — the specific numeric threshold is frequently cited informally in secondary sources but varies across primary studies and should not be treated as a fixed universal figure.]
- Field studies of automated medical decision support and diagnostic aids have documented both overtrust (clinicians accepting incorrect automated recommendations without adequate independent verification) and undertrust (clinicians disregarding correct automated recommendations due to skepticism or professional norms), illustrating that both miscalibration directions can coexist within the same domain depending on individual, situational, and system factors. [Inference — general pattern documented across multiple studies in clinical decision support literature, though specific prevalence rates vary considerably by study and context.]

### Example

**Scenario A — Overtrust:** An operator of a semi-autonomous vehicle's lane-keeping and adaptive cruise control system has experienced months of flawless performance across highway driving. Trust in the system has grown to the point where the operator engages in secondary tasks (e.g., extended glances at a mobile device) during automated operation. When the system encounters an edge case outside its validated operating envelope (e.g., unusual lane markings combined with poor visibility) and does not correctly maintain lane position, the operator's degraded monitoring — a direct consequence of overtrust-driven reduced vigilance — delays detection and manual correction.

**Scenario B — Undertrust:** A different operator of the same system experienced a single early false lane-departure warning that proved incorrect. Despite the system's overall high validated reliability, the operator subsequently disables the lane-keeping assistance function entirely and reverts to fully manual steering for all future trips, forgoing the genuine safety benefit the system provides in the vast majority of driving conditions.

Both scenarios represent trust miscalibration relative to the system's actual reliability profile — one in the direction of excessive trust extended beyond the system's validated envelope, the other in the direction of insufficient trust following a single unrepresentative negative experience. [Inference — illustrative composite scenarios, not specific documented incidents.]

### Mitigation Strategies

- **Explicit communication of system reliability and operating envelope:** providing operators with clear, quantified information about validated conditions and known limitations, supporting calibration grounded in accurate capability information rather than solely accumulated personal experience.
- **Confidence and uncertainty display:** designing automation to communicate situation-specific confidence levels, supporting the "resolution" property of calibrated trust — allowing trust to vary appropriately by situation rather than applying a single global trust level.
- **Structured exposure to edge cases during training:** deliberately exposing operators to automation behavior in known difficult or boundary conditions during training, so trust calibration is informed by a representative range of system performance rather than only routine successful operation.
- **Graceful degradation and clear failure communication:** when automation does fail or reach its limits, communicating this clearly and with explanation, to prevent the disproportionate trust damage associated with unexplained or surprising failures (addressing undertrust risk) while still ensuring genuine failures are appropriately registered (avoiding overtrust risk).
- **Periodic calibration checks or performance feedback:** providing operators with ongoing feedback on automation performance and, where feasible, their own verification/reliance patterns, to counteract gradual drift toward either overtrust (through unexamined complacency) or undertrust (through unexamined excessive caution).
- **Organizational and policy support for appropriate reliance:** in professional contexts, ensuring accountability structures do not systematically incentivize undertrust (e.g., penalizing appropriate reliance on a validated system more heavily than unwarranted manual override) or overtrust (e.g., implicitly rewarding reduced verification effort).

### Related Concepts

| Concept | Relationship to Calibrated Trust |
| --- | --- |
| Theoretical models of trust in automation | Provides the conceptual basis (performance/process/purpose, dynamic trust updating) underlying calibration analysis |
| Out-of-the-loop performance problem | Overtrust-driven reduced monitoring is a primary behavioral pathway connecting miscalibration to OOTL effects |
| Automation complacency | The behavioral manifestation most closely associated with overtrust specifically |
| The ironies of automation | Miscalibrated trust in either direction illustrates how automation's intended benefits can be undermined by the human response to it |
| Levels of automation | The appropriate level of automation to design for a given context depends partly on anticipated trust calibration challenges |

### Diagram: Trust Calibration Zones (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Helvetica, Arial, sans-serif">
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Trust Calibration: Overtrust, Calibrated, Undertrust (svg_diagram)</text>

<line x1="90" y1="360" x2="740" y2="360" stroke="#374151" stroke-width="2" />
<line x1="90" y1="360" x2="90" y2="60" stroke="#374151" stroke-width="2" />
<text x="415" y="395" text-anchor="middle" font-size="13" fill="#374151">Actual System Reliability</text>
<text x="40" y="210" text-anchor="middle" font-size="13" fill="#374151" transform="rotate(-90 40 210)">Operator Trust Level</text>

<line x1="90" y1="360" x2="740" y2="60" stroke="#16a34a" stroke-width="3" />
<text x="600" y="130" font-size="12" fill="#14532d" font-weight="bold">Calibrated trust (trust = reliability)</text>

<polygon points="90,360 740,60 740,-20 90,-20" fill="#fee2e2" opacity="0.001" />
<text x="220" y="120" font-size="13" fill="#7f1d1d" font-weight="bold">Overtrust region</text>
<text x="220" y="138" font-size="11" fill="#7f1d1d">(trust exceeds reliability — misuse risk)</text>


<text x="480" y="320" font-size="13" fill="`#1e3a8a`" font-weight="bold">Undertrust region</text>

<text x="480" y="338" font-size="11" fill="`#1e3a8a`">(trust below reliability — disuse risk)</text>


<circle cx="600" cy="150" r="6" fill="#dc2626" />
<text x="615" y="153" font-size="11" fill="#7f1d1d">High-reliability system, overtrusted</text>
<circle cx="600" cy="280" r="6" fill="#2563eb" />
<text x="615" y="283" font-size="11" fill="#1e3a8a">High-reliability system, undertrusted</text>
</svg>

### Related Topics

- Theoretical models of trust in automation
- Out-of-the-loop performance problem
- Automation complacency and misuse/disuse/abuse framework
- The ironies of automation
- Automation transparency and confidence display design
- Levels of automation and appropriate task allocation