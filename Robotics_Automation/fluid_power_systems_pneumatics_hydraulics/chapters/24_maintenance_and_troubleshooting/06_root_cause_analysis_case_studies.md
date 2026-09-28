## Root Cause Analysis Case Studies


### Overview

Root cause analysis (RCA) case studies apply the systematic troubleshooting methodology to representative, realistic fluid power failure scenarios, demonstrating how symptom observation, hypothesis testing, and diagnostic measurement converge on a confirmed root cause rather than a superficial symptom-level fix. These worked examples illustrate common failure patterns across hydraulic and pneumatic systems and the diagnostic reasoning that distinguishes a correctly identified root cause from a plausible-sounding but incorrect assumption.

### Root Cause Analysis Framework Applied to Case Studies

**Key Points**

- Each case study follows the same structure: **Symptom** (what was observed), **Initial Hypothesis** (the first, often intuitive, assumed cause), **Investigation** (the diagnostic steps and measurements taken), **Root Cause** (the confirmed underlying cause), and **Corrective Action** (the fix applied and how resolution was verified).
- A recurring theme across effective RCA is that the initial, most obvious hypothesis is frequently incomplete or entirely incorrect, and that quantitative measurement — rather than visual inspection or assumption — is what ultimately distinguishes the true root cause from a superficially plausible explanation.

### Case Study 1: Cylinder Drifting Under Static Load

**Symptom**: A vertically mounted press cylinder, holding a die in the up position during a dwell period, gradually drifts downward over several minutes, requiring the directional valve to periodically re-energize to maintain position.

**Initial Hypothesis**: Worn cylinder piston seal allowing internal bypass leakage.

**Investigation**: A pressure gauge was installed to monitor the cap-side pressure with the directional valve centered (closed-center configuration) and the cylinder holding position. Pressure was observed to hold steady initially, then decay gradually — consistent with leakage somewhere in the holding circuit, but not yet confirming the specific leakage path. The circuit was found to include a pilot-operated check valve at the cylinder cap port, specifically installed for this load-holding function. Isolating the check valve by blocking its pilot line and re-testing showed the pressure decay stopped entirely.

**Root Cause**: The pilot-operated check valve's pilot line was routed through the directional control valve's B port pilot path, and a small amount of internal leakage within the directional valve's centered position was providing enough residual pilot pressure to partially crack open the check valve, allowing controlled bypass rather than a fully sealed hold — not a failure of the cylinder's piston seal as initially assumed.

**Corrective Action**: The directional control valve, exhibiting excessive internal leakage beyond its specification in the centered position, was replaced. Post-repair pressure monitoring confirmed the cylinder held position without measurable decay over an extended dwell test, and the cylinder itself (initially suspected) required no repair.

[Inference] This case illustrates why isolating the specific leakage path via pressure testing at an intermediate point — rather than assuming the load-holding component itself (the cylinder) is always the source of drift — is a valuable diagnostic step, since multiple components can produce an identical drift symptom.

### Case Study 2: Intermittent Loss of Pressure Under High-Flow Demand

**Symptom**: A hydraulic press system experiences an intermittent, brief pressure drop specifically during the fast-approach phase of its cycle (the highest instantaneous flow demand portion), causing an occasional incomplete stroke, while pressure remains normal during the slower, lower-flow pressing phase.

**Initial Hypothesis**: Pump wear causing reduced volumetric efficiency under high flow demand.

**Investigation**: A portable flow meter with loading valve was connected at the pump test port, and delivered flow was measured across a range of simulated pressures. Measured flow matched the pump's rated performance curve closely at all tested points, effectively ruling out significant pump wear. Attention shifted to the suction side; with the pump under high simulated flow demand, a vacuum gauge installed at the pump inlet showed suction vacuum spiking to a level exceeding the pump manufacturer's maximum recommended inlet vacuum specifically during the high-flow condition, while remaining well within specification during lower-flow operation.

**Root Cause**: The suction strainer, while appearing visually acceptable during a routine inspection, was found upon closer examination to be partially loaded with fine debris — insufficient to cause a problem at low flow, but creating excessive pressure drop (and correspondingly, cavitation onset) specifically at the higher velocity associated with peak flow demand.

**Corrective Action**: The suction strainer was replaced with a new element, and the intermittent pressure drop did not recur across subsequent cycle testing, including repeated fast-approach phases. The pump itself, initially suspected, tested within specification and required no replacement.

[Inference] This case demonstrates why a component that appears acceptable during a static, low-flow visual inspection can still be the root cause of a flow-dependent fault, and why testing under the actual flow condition associated with the symptom's onset — rather than at rest or low flow — is often necessary to reproduce and correctly diagnose a flow-sensitive fault.

### Case Study 3: Gradual System Overheating Over Several Months

**Symptom**: A hydraulic power unit's operating temperature, tracked via routine condition monitoring, showed a gradual upward trend over approximately four months, eventually approaching the fluid's maximum safe operating temperature during peak summer ambient conditions, despite no apparent change in machine duty cycle.

**Initial Hypothesis**: Seasonal ambient temperature rise alone accounted for the trend, requiring no corrective action beyond monitoring.

**Investigation**: Historical temperature trend data was compared against ambient temperature records for the same period; while ambient temperature had indeed risen seasonally, the *rate* of oil temperature rise exceeded what the ambient change alone would predict based on the system's original thermal balance calculation. A thermal imaging survey of the heat exchanger showed an uneven temperature gradient across its surface, with a significant portion of the exchanger surface running notably cooler than the inlet region, suggesting reduced effective heat transfer area.

**Root Cause**: Progressive fouling of the water-cooled heat exchanger's internal passages (mineral scale buildup from the facility cooling water supply) had reduced its effective heat transfer capacity over the several-month period, compounding with the seasonal ambient rise to produce a temperature trend steeper than ambient change alone would explain.

**Corrective Action**: The heat exchanger was removed and chemically descaled, restoring full internal passage flow. Post-service thermal imaging showed a uniform temperature gradient across the exchanger surface, and subsequent operating temperature trend data returned to a level consistent with the original thermal balance design prediction for the current ambient conditions.

[Inference] This case illustrates the diagnostic value of comparing an observed trend against a quantitative baseline expectation (the original thermal balance calculation) rather than accepting a plausible but unverified explanation (seasonal ambient rise alone), and shows how a gradual, multi-month degradation can escape detection without systematic trend monitoring against a documented baseline.

### Case Study 4: Compressed Air System Unable to Maintain Pressure

**Symptom**: A plant's compressed air distribution system experienced periods where pressure at remote point-of-use equipment dropped below the minimum required for reliable operation, occurring more frequently during periods of peak production across multiple simultaneous production lines.

**Initial Hypothesis**: Insufficient compressor capacity for current plant air demand, suggesting a need for additional compressor capacity investment.

**Investigation**: A plant-wide leak survey using ultrasonic detection was conducted during a period of minimal intentional air consumption (a weekend shutdown), which is standard practice for isolating leakage from productive consumption. The survey identified a substantial number of leaks distributed across aging push-to-connect fittings and worn cylinder seals throughout the facility, with cumulative estimated leakage representing a significant fraction of total compressor output capacity.

**Root Cause**: Accumulated, previously unaddressed leakage across the distribution system — rather than genuine production-driven demand growth — accounted for the majority of the apparent capacity shortfall; total productive air demand had not, in fact, grown proportionally to the observed pressure sag frequency.

**Corrective Action**: Identified leaks were repaired in priority order based on estimated leak flow rate. Post-repair system pressure monitoring showed pressure sag events during peak production periods were substantially reduced in both frequency and severity, without any additional compressor capacity investment.

[Inference] This case illustrates a common pattern where an apparent capacity problem is, on investigation, substantially or entirely a maintenance/leakage problem, and highlights the value of quantifying actual leakage before committing capital to additional compressor capacity based on an unverified capacity-shortfall assumption.

### Root Cause Analysis Pattern Diagram

```mermaid
flowchart TD
    A[Symptom Observed] --> B[Initial Intuitive Hypothesis Formed]
    B --> C[Quantitative Investigation: Pressure, Flow, Thermal, or Trend Data]
    C --> D{Initial Hypothesis Confirmed by Data?}
    D -->|No| E[Data Reveals Alternative Root Cause]
    D -->|Yes| F[Root Cause Confirmed as Initially Suspected]
    E --> G[Apply Corrective Action to True Root Cause]
    F --> G
    G --> H[Verify Resolution Against Symptom and Baseline]
    H --> I[Document Case for Future Reference]
```

### Common Themes Across the Case Studies

**Key Points**

- The most intuitive or obvious initial hypothesis was incorrect or incomplete in each case, underscoring the value of verification before committing to a repair based on assumption alone.
- Quantitative measurement (pressure decay testing, flow curve comparison, vacuum gauge reading, thermal imaging, trend data comparison, leak survey quantification) was the deciding factor in each case, rather than visual inspection or intuition alone.
- Comparison against a documented baseline (commissioning performance data, thermal balance calculation, manufacturer performance curve) provided the reference point that made the deviation — and therefore the fault — identifiable in the first place.
- Several cases involved a component that appeared acceptable under static or low-demand conditions but was revealed as faulty only under the specific operating condition (high flow, extended duty, peak demand) associated with the symptom's actual onset.

### Conclusion

These root cause analysis case studies demonstrate the systematic troubleshooting methodology applied to realistic fluid power scenarios, consistently showing that disciplined, quantitative investigation — rather than acceptance of the first plausible explanation — is what reliably distinguishes a true root cause from a superficially convincing but incorrect assumption. The recurring pattern across contamination, leakage, thermal, and cavitation-related failures reinforces the diagnostic value of baseline comparison and condition-specific testing central to effective fluid power maintenance practice.

**Related Topics**

- Systematic troubleshooting methodology
- Diagnostic tools: gauges, flow meters, thermal imaging
- Common hydraulic system failure modes
- Common pneumatic system failure modes
- Performance testing and verification
- Preventive maintenance scheduling