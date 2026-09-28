## Case Studies in Rotating Equipment Monitoring


### Overview

Case studies in rotating equipment monitoring illustrate how condition monitoring architectures, feature engineering choices, and model selection play out against real operating constraints — sensor noise, variable load, data scarcity, and integration with maintenance workflows. This synthesis covers representative scenarios across pumps, compressors, turbines, motors, and fans, each chosen to highlight a distinct methodological challenge.

### Case Study 1: Centrifugal Pump — Cavitation Detection via Acoustic and Vibration Fusion

**Context**: Centrifugal pumps in water treatment and process cooling are prone to cavitation, which erodes impellers and causes seal failure. Cavitation is intermittent and load-dependent, making fixed vibration thresholds unreliable.

**Key Points:**

- High-frequency accelerometers (up to 20 kHz sampling) combined with acoustic emission sensors captured the characteristic broadband "gravel" noise signature of vapor bubble collapse.
- Net Positive Suction Head (NPSH) margin was cross-referenced with suction pressure sensors, since cavitation onset is strongly load- and suction-condition-dependent.
- Feature fusion combined acoustic RMS energy in the 2–8 kHz band with vibration kurtosis, since neither signal alone reliably discriminated cavitation from normal turbulent flow noise at all operating points.
- A gradient-boosted classifier trained on labeled cavitating/non-cavitating segments achieved higher precision than single-sensor threshold rules, at the cost of requiring labeled ground truth collected during controlled cavitation induction tests.

**Lesson**: Multi-sensor fusion is often necessary when the failure mechanism has no clean single-signal signature; labeling strategy (deliberately inducing the fault under controlled conditions) can be as important as model architecture.

### Case Study 2: Gas Turbine — Blade Crack Detection via Tip-Timing and Spectral Kurtosis

**Context**: Gas turbine blades operate under high thermal and centrifugal stress; a propagating crack changes blade natural frequency and tip clearance dynamics well before visible damage or catastrophic failure.

- Blade tip-timing sensors (optical or capacitive probes around the casing) measured arrival-time deviation of each blade relative to nominal, converting timing deviation into an effective vibration amplitude per blade per revolution.
- Spectral kurtosis was applied to isolate transient, non-stationary components associated with intermittent crack-face contact ("breathing crack" behavior), which classical FFT-based analysis under-resolves because the fault signature is not stationary.
- A frequency shift in a specific blade's synchronous resonance response, tracked over successive maintenance intervals, served as the primary degradation trend rather than absolute vibration amplitude.

**Lesson**: For safety-critical rotating assets, per-component (per-blade) monitoring granularity can be necessary; aggregate shaft-level vibration is often too coarse to catch localized structural degradation early enough for scheduled intervention.

### Case Study 3: Induction Motor Fleet — Motor Current Signature Analysis (MCSA) at Scale

**Context**: A facility with several hundred induction motors driving pumps, fans, and conveyors needed a low-cost, non-invasive monitoring approach, since instrumenting every motor with accelerometers was cost-prohibitive.

```mermaid
flowchart LR
    A[Motor Current Clamp Sensors] --> B[Current Signature FFT]
    B --> C[Sideband Detection at fs plus or minus 2*s*f1]
    C --> D[Broken Rotor Bar Severity Index]
    D --> E[Fleet-Wide Ranking Dashboard]
    E --> F[Prioritized Inspection Queue]
```

- Rotor bar breakage was detected via sidebands around the fundamental line frequency at $f_{sb} = f_1(1 \pm 2s)$, where $f_1$ is line frequency and $s$ is motor slip.
- A severity index (sideband-to-fundamental amplitude ratio in dB) was computed per motor and ranked across the fleet, converting a diagnostic problem into a fleet-prioritization problem.
- Eccentricity faults (static and dynamic air-gap asymmetry) were distinguished from rotor bar faults by their distinct sideband spacing relative to the fundamental and pole-pass frequency.
- Because slip varies with load, load normalization (via power or current magnitude) was required before sideband frequencies could be reliably compared across motors and over time. [Inference: slip estimation from current alone, without a direct speed sensor, is standard in MCSA deployments but introduces some slip-estimation error that can shift sideband frequency predictions slightly.]

**Lesson**: Non-invasive, retrofit-friendly sensing (current clamps vs. accelerometers) can enable fleet-scale PdM economically, though it trades off diagnostic resolution for individual fault types compared to dedicated vibration sensors.

### Case Study 4: Reciprocating Compressor — Valve Failure Prediction from Pressure-Time Waveforms

**Context**: Reciprocating compressors used in gas processing have discrete-event failure modes (valve leakage, valve plate fracture) poorly suited to continuous vibration-spectrum methods designed for smooth rotating shafts.

- Cylinder pressure-time (P-T) waveforms were captured per compression cycle rather than treating the signal as stationary vibration.
- Deviation of the P-T curve shape from a healthy-baseline template (using dynamic time warping or cross-correlation) served as the primary anomaly feature, since valve leakage changes compression/expansion curve shape at specific crank angles.
- Crank-angle-domain analysis (resampling by crank position rather than time) was required because compressor speed varies slightly cycle-to-cycle, and unresampled time-domain comparison introduced phase misalignment artifacts.

**Lesson**: Reciprocating and other non-continuously-rotating assets often require event-synchronous or angle-domain resampling rather than the standard time/frequency-domain vibration toolkit built for continuously rotating shafts.

### Case Study 5: Industrial Fan Fleet — Transfer Learning Across Heterogeneous Installations

**Context**: A multi-site facility operator wanted a single PdM model deployable across dozens of fan installations differing in size, mounting structure, and duct configuration, without collecting a full run-to-failure dataset per site.

- A base autoencoder was pretrained on pooled healthy-state vibration data across all sites, learning a general "normal fan vibration" latent representation.
- Site-specific fine-tuning adjusted only the final reconstruction layers using a small amount of site-local healthy data, addressing the fact that mounting-structure resonance differs meaningfully between installations.
- Reconstruction error thresholds were calibrated per site (via local SPC limits) rather than using a single global threshold, since baseline vibration energy varied by structural mounting stiffness even among healthy fans.

**Lesson**: Transfer learning with lightweight per-site calibration can reduce the cold-start data requirement for new asset deployments, though it depends on the pretrained representation capturing genuinely transferable structure rather than site-specific noise.

### Cross-Case Synthesis

| Dimension | Pump (Cavitation) | Turbine (Blade Crack) | Motor Fleet (MCSA) | Compressor (Valve) | Fan Fleet (Transfer Learning) |
| --- | --- | --- | --- | --- | --- |
| Primary sensor | Acoustic + vibration | Tip-timing | Current clamp | Cylinder pressure | Vibration |
| Domain | Frequency + time | Spectral kurtosis | Frequency (sidebands) | Crank-angle | Latent/reconstruction |
| Key challenge | Load-dependent fault | Non-stationary signal | Scale/cost | Non-continuous rotation | Cross-site generalization |
| Model type | Gradient-boosted classifier | Signal processing + trend | Rule/index-based | Template matching | Autoencoder + fine-tuning |

### Practical Takeaways

- **Sensor selection should follow failure mode**, not the reverse — cavitation favored acoustic emission, blade cracking favored tip-timing, valve failure favored pressure waveforms.
- **Labeling strategy matters as much as model choice**; several cases relied on deliberately induced fault conditions or fleet-wide ranking to work around scarce natural failure data.
- **Domain resampling** (crank-angle, order-tracking) frequently outperforms naive time/frequency analysis when the asset's rotation is non-uniform or event-driven.
- **Threshold calibration should be local**, not global, when structural or operating conditions vary meaningfully across assets or installations.
- Reported model performance in each case reflects the specific site, sensor placement, and operating envelope studied; transferring conclusions to a different asset class or installation without re-validation may not preserve the same accuracy.

**Related Topics:**

- Bearing Defect Frequency Calculation and Envelope Analysis
- Motor Current Signature Analysis (MCSA) for Induction Motors
- Transfer Learning Strategies for Cross-Asset PdM Models
- Crank-Angle and Order-Domain Resampling Techniques
- Fleet-Wide Anomaly Ranking and Prioritization Dashboards
- Sensor Fusion Architectures for Multi-Modal Fault Detection