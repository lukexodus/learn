## Quality and Performance Risk


### Definition and Scope

Quality and performance risk is the risk that a sourcing alternative — whether an external supplier or an internal production capability — fails to consistently deliver a good or service meeting specified quality standards, performance requirements, or service levels, resulting in cost consequences ranging from routine rework to severe field failures, regulatory non-compliance, or reputational damage. This risk category extends the ongoing quality assurance and oversight cost category addressed earlier in this framework into a dedicated risk assessment lens, focusing specifically on the probability and severity distribution of quality and performance failures as a distinct input to the make-or-buy risk evaluation, rather than the routine cost of oversight activity itself.

**[Confirmed]** Quality and performance risk assessment draws on established quality management and reliability engineering methodologies, including failure mode and effects analysis (FMEA) and statistical process capability analysis, adapted specifically to the comparative context of evaluating make versus buy sourcing alternatives.

### Distinguishing Quality Risk from Quality Assurance Cost

**Key Points**

- Quality assurance and oversight costs (addressed earlier in this framework) capture the ongoing operational cost of verifying and maintaining quality — inspection, audits, SPC review — regardless of whether a failure actually occurs.
- Quality and performance risk, by contrast, focuses on the probability-weighted cost consequence of an actual quality or performance failure occurring, analogous to the distinction between monitoring cost (a steady operational expense) and enforcement cost (a contingent cost triggered by an actual breach) discussed under transaction cost economics.
- [Inference] A sourcing alternative could have very low quality assurance and oversight cost (minimal inspection, minimal audit activity) while carrying high underlying quality and performance risk if that reduced oversight leaves failures undetected until they manifest downstream at greater cost — meaning these two categories should generally be evaluated together, not as substitutes for one another.

### Categories of Quality and Performance Risk

#### 1. Specification Nonconformance Risk

Risk that delivered goods or services fail to meet documented technical specifications, dimensional tolerances, material requirements, or functional performance criteria.

$$Risk_{nonconformance} = P_{nonconformance\_event} \times C_{disposition\_and\_rework}$$

**[Inference]** This risk is generally correlated with process capability: a supplier or internal process with a demonstrated high process capability index (commonly denoted $C_{pk}$ in statistical process control practice) for the relevant characteristic typically exhibits a correspondingly lower probability of specification nonconformance, all else being equal.

#### 2. Reliability and Field Failure Risk

Risk that a good performs acceptably at the point of initial acceptance but fails prematurely during actual use in the field, distinct from nonconformance detected before or at delivery.

$$Risk_{field\_failure} = P_{field\_failure\_rate} \times N_{units\_in\_service} \times C_{failure\_cost\_per\_incident}$$

Where $C_{failure\_cost\_per\_incident}$ typically includes warranty cost, replacement cost, and — for safety-critical or highly visible failures — potential recall administration cost and reputational impact.

**[Unverified]** Reliability performance is often characterized using statistical reliability metrics such as mean time between failures (MTBF) or failure rate distributions (e.g., following a Weibull distribution for wear-out failure modes), but the specific parameters governing any given component's or service's actual field reliability are empirical questions requiring supplier-specific or process-specific historical data rather than generic assumption.

#### 3. Service Level Performance Risk (for Service-Based Sourcing)

Risk that a service provider fails to meet contracted service level agreement (SLA) targets — response time, resolution time, availability, throughput — resulting in both direct SLA credit/penalty consequences and indirect downstream business impact.

$$Risk_{SLA\_failure} = P_{SLA\_breach} \times \left[ C_{downstream\_business\_impact} - C_{SLA\_credit\_recovery} \right]$$

**[Inference]** SLA credits negotiated into a service contract typically recover only a fraction of the true downstream business impact of a service failure, since SLA credit structures are generally calibrated to be proportionate to the service fee itself rather than to the buyer's full consequential loss, meaning $C_{SLA\_credit\_recovery}$ is frequently substantially smaller than $C_{downstream\_business\_impact}$.

#### 4. Regulatory and Compliance Failure Risk

Risk that a quality or process failure results in non-compliance with applicable regulatory requirements, potentially triggering regulatory penalties, mandatory recalls, or loss of certification necessary to continue operating in a given market or industry.

$$Risk_{regulatory} = P_{compliance\_failure} \times \left[ C_{regulatory\_penalty} + C_{recall\_cost} + C_{certification\_loss\_impact} \right]$$

**[Confirmed]** Regulatory and compliance failure risk carries materially different severity profiles across industries; sectors subject to stringent regulatory oversight (pharmaceuticals, medical devices, aerospace, automotive safety systems, food and beverage) generally warrant substantially more rigorous quality and performance risk assessment than sectors with less regulatory scrutiny, given the potential magnitude of compliance failure consequences.

#### 5. Reputational and Customer Trust Risk

Risk that a visible quality or performance failure, particularly one reaching the buying organization's own end customers, damages brand reputation and customer trust in ways that extend beyond the direct financial cost of the failure itself.

**[Speculation]** Reputational risk is inherently the most difficult component of quality and performance risk to quantify precisely, since its cost manifests diffusely through reduced customer retention, reduced pricing power, or reduced win rates in future business development — effects that are generally assessed qualitatively or through customer sentiment tracking rather than reduced to a standalone formula with reliable inputs.

### Aggregate Quality and Performance Risk-Adjusted Cost Formula

$$Risk_{quality/performance,total} = Risk_{nonconformance} + Risk_{field\_failure} + Risk_{SLA\_failure} + Risk_{regulatory} + \text{Qualitative Reputational Risk Factor}$$

This risk-adjusted figure should be added to the base cost and other risk categories (including supply continuity risk, addressed separately) when constructing a comprehensive risk-adjusted total cost of ownership comparison between make and buy alternatives:

$$C_{risk-adjusted,total} = C_{base} + Risk_{supply\_continuity} + Risk_{quality/performance} + \text{other risk categories}$$

**[Inference]** As with other risk categories in this framework, quality and performance risk should be estimated for both the make and buy alternatives rather than assumed to be zero for internal production; internal processes are subject to their own nonconformance rates, reliability characteristics, and (where applicable) regulatory compliance obligations, meaning a fair comparison requires symmetric risk estimation across both alternatives.

### Process Capability as a Leading Indicator of Quality Risk

**[Confirmed]** Process capability indices, most commonly $C_p$ (process capability, comparing specification width to process spread) and $C_{pk}$ (process capability index, additionally accounting for process centering relative to specification limits), are widely used quantitative indicators of the likelihood that a given manufacturing or service process will produce output within specification.

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\left( \frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma} \right)$$

Where $USL$ and $LSL$ are the upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the process standard deviation.

**[Inference]** A supplier or internal process demonstrating a higher $C_{pk}$ for a given critical characteristic generally provides objective, quantitative evidence supporting a lower assumed probability of specification nonconformance for that characteristic, and can be used to differentiate quality risk assumptions between competing sourcing alternatives when comparable process capability data is available for each.

### Quality and Performance Risk Assessment Flow

```mermaid
flowchart TD
    A[Identify Sourcing Alternative: Make or Buy] --> B[Assess Specification Nonconformance Risk via Process Capability Data]
    A --> C[Assess Reliability / Field Failure Risk via Historical or Test Data]
    A --> D[Assess SLA Performance Risk for Service-Based Sourcing]
    A --> E[Assess Regulatory and Compliance Failure Risk]
    A --> F[Assess Reputational Risk - Qualitative]
    B --> G[Estimate Probability and Cost Impact per Category]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H[Sum: Total Quality/Performance Risk-Adjusted Cost]
    H --> I[Combine with Supply Continuity Risk and Base Cost]
    I --> J[Compare Risk-Adjusted Total Cost: Make vs. Buy]
```

### Process Capability and Nonconformance Probability (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Process Capability and Specification Limits (svg_diagram)</text>
<line x1="60" y1="260" x2="700" y2="260" stroke="#333" stroke-width="2" />
<line x1="250" y1="260" x2="250" y2="50" stroke="#e57373" stroke-width="2" stroke-dasharray="4,3" />
<text x="250" y="45" text-anchor="middle" font-size="10" fill="#e57373">LSL</text>
<line x1="510" y1="260" x2="510" y2="50" stroke="#e57373" stroke-width="2" stroke-dasharray="4,3" />
<text x="510" y="45" text-anchor="middle" font-size="10" fill="#e57373">USL</text>
<path d="M 300 260 Q 380 80 460 260" fill="none" stroke="#a8d5ba" stroke-width="3" />
<text x="380" y="270" text-anchor="middle" font-size="10">Well-Centered, High Cpk</text>
<path d="M 340 260 Q 400 160 460 260" fill="none" stroke="#f0b27a" stroke-width="3" opacity="0.7" />
<text x="560" y="200" text-anchor="middle" font-size="10" fill="#f0b27a">Off-Center, Lower Cpk</text>
<text x="560" y="215" text-anchor="middle" font-size="9" fill="#f0b27a">(higher nonconformance risk)</text>
</svg>

### Worked Example

A firm compares process capability and estimated quality risk between its internal production process and a candidate external supplier for a critical dimensional characteristic.

| Metric | Internal (Make) | Candidate Supplier (Buy) |
| --- | --- | --- |
| Measured $C_{pk}$ | 1.45 | 1.15 |
| Estimated annual nonconformance rate | 0.3% | 1.8% |
| Annual production volume | 150,000 units | 150,000 units |
| Estimated rework/disposition cost per nonconforming unit | $45 | $45 |
| **Estimated annual nonconformance risk cost** | **$20,250** | **$121,500** |

$$Risk_{nonconformance,make} = 0.003 \times 150{,}000 \times 45 = \$20{,}250$$



$$Risk_{nonconformance,buy} = 0.018 \times 150{,}000 \times 45 = \$121{,}500$$

This $101,250 annual difference in nonconformance risk cost, driven by the lower demonstrated process capability of the candidate supplier, should be incorporated into the overall make-or-buy total cost of ownership comparison alongside unit price and the other cost categories addressed throughout this framework.

### Common Pitfalls

- **Relying on a supplier's stated quality claims without objective process capability evidence**: Accepting a supplier's assertion of quality performance without requesting and independently reviewing actual process capability data, historical nonconformance rates, or field failure history specific to the relevant characteristic.
- **Ignoring the gap between SLA credit recovery and true downstream business impact**: Assuming that contractual SLA credits fully compensate for the cost of a service failure, when such credits are typically calibrated to the service fee rather than the buyer's full consequential loss.
- **Applying uniform quality risk assumptions regardless of regulatory context**: Failing to differentiate quality and performance risk assessment rigor based on the regulatory severity profile of the industry and application, potentially underestimating risk exposure for safety-critical or heavily regulated goods and services.
- **Omitting reputational risk from the assessment entirely due to quantification difficulty**: [Inference] Excluding reputational and customer trust risk from the overall quality and performance risk assessment simply because it resists precise quantification, rather than incorporating an explicit qualitative risk factor alongside the quantifiable components, consistent with the hybrid qualitative-quantitative approach discussed under lost control and lost learning costs.

### Next Steps

- Quality Assurance and Oversight Costs
- Supply Continuity Risk
- Supplier Financial Stability Risk
- Statistical Process Control and Process Capability Indices ($C_{pk}$, $C_{pm}$)
- Failure Mode and Effects Analysis (FMEA) in Supplier Risk Assessment
- Total Cost of Ownership (TCO) Aggregation Across Hidden Cost Categories