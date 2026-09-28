## Sampling Theory and Aliasing

### Overview

Sampling theory governs how a continuous physical signal (vibration, current, pressure) is converted into a discrete sequence of digital values suitable for computer processing and storage. Correct application of sampling theory is a prerequisite for every downstream PdM signal processing technique — an inadequately sampled signal produces corrupted data that no amount of subsequent sophisticated analysis (FFT, envelope detection, machine learning) can recover, making sampling design one of the most foundational, and most commonly under-scrutinized, aspects of a condition monitoring data acquisition system.

### The Nyquist-Shannon Sampling Theorem

**Key Points**

- The sampling theorem states that a continuous signal containing no frequency components above a frequency $f_{max}$ can be perfectly reconstructed from its samples if the sampling rate $f_s$ satisfies $f_s \geq 2f_{max}$ — this minimum rate, $2f_{max}$, is called the **Nyquist rate**, and half the sampling rate, $f_s/2$, is called the **Nyquist frequency**.
- In practice, sampling exactly at the theoretical minimum Nyquist rate is rarely done; industrial data acquisition systems commonly sample at a rate substantially higher than the theoretical minimum (often several times the highest frequency of diagnostic interest) to provide margin for practical filter imperfections and to preserve some frequency resolution and waveform fidelity beyond the bare theoretical requirement.

### Aliasing: Mechanism and Consequences

**Key Points**

- **Aliasing** occurs when a signal contains frequency components above the Nyquist frequency ($f_s/2$) at the time of sampling; these high-frequency components are not simply lost, but are mathematically "folded back" and misrepresented as false, lower-frequency components within the valid frequency range of the sampled data — the sampled data cannot distinguish an aliased high frequency from a genuine low frequency at the corresponding folded location.
- The folding relationship is such that a true frequency $f_{true}$ above the Nyquist frequency appears in the sampled data as an alias frequency $f_{alias} = |f_{true} - n \cdot f_s|$ for the integer $n$ that brings the result within the valid $[0, f_s/2]$ range — meaning multiple different true frequencies can all fold to the same apparent alias frequency, making the aliased result fundamentally ambiguous and unrecoverable after the fact.
- **This is the critical practical danger**: an aliased signal is indistinguishable in the sampled data from a genuine signal at the alias frequency — there is no computational or algorithmic way to detect or correct aliasing after sampling has occurred, since the information about the true source frequency has been irrecoverably lost in the sampling process itself. Prevention (via anti-aliasing filtering, described below) must occur before or during sampling, not after.

### Anti-Aliasing Filters

**Key Points**

- An **anti-aliasing filter** is an analog low-pass filter applied to the continuous signal before it reaches the analog-to-digital converter (ADC), removing (or sufficiently attenuating) frequency content above the Nyquist frequency so that no aliasing-causing energy remains present at the moment of sampling.
- Anti-aliasing filters are necessarily analog (applied in the continuous-time domain before digitization) — a digital filter applied after sampling cannot prevent aliasing, since the aliasing distortion has already occurred irreversibly during the sampling process itself, reinforcing why filter placement in the signal chain (before, not after, the ADC) is architecturally critical.
- **Practical filter roll-off is not infinitely sharp**: real anti-aliasing filters have a transition band (a range of frequencies over which attenuation gradually increases rather than instantaneously cutting off at an exact frequency), meaning some margin must be built into the sampling rate selection — sampling meaningfully above the theoretical Nyquist minimum for the frequency of interest accommodates this practical filter roll-off characteristic, ensuring the filter has sufficiently attenuated unwanted high-frequency content by the time it reaches the actual Nyquist frequency of the chosen sample rate.

### Sample Rate Selection for PdM Applications

**Key Points**

- Sample rate selection must be driven by the highest frequency of genuine diagnostic interest for the specific application, not merely the machine's fundamental rotational speed — for example, bearing envelope analysis requires sampling at a rate sufficient to capture the high-frequency structural resonance band (often several kHz to tens of kHz) that carries the amplitude-modulated bearing defect signature, a rate far higher than what would be needed to capture only the fundamental 1X running-speed vibration component.
- **[Inference]** A common practical guideline in vibration analysis is to select a sample rate providing adequate margin (often cited as roughly 2.5 to 5 times the highest frequency of diagnostic interest, accounting for anti-aliasing filter roll-off characteristics) rather than sampling at the bare theoretical Nyquist minimum, though the specific margin appropriate for a given system depends on the actual anti-aliasing filter's roll-off steepness and should ideally be confirmed against the specific data acquisition hardware's filter specifications rather than assumed universally.
- Undersampling relative to the analysis technique's actual frequency requirements is a documented and likely underappreciated source of missed or misdiagnosed faults in industrial vibration programs — a system configured to sample adequately for basic overall RMS trending may be inadequately configured for more advanced techniques like high-frequency envelope analysis if the sample rate and associated anti-aliasing filter were not specifically selected with that higher-frequency diagnostic requirement in mind.

### Aliasing in Rotational/Stroboscopic Sampling

A related, conceptually similar phenomenon occurs in rotational speed measurement contexts, sometimes called the "stroboscopic effect" or "wagon wheel effect" (familiar from film/video of rotating wheels appearing to rotate backward or stand still).

**Key Points**

- If a rotating shaft's speed is sampled (e.g., by a once-per-revolution tachometer pulse counted at discrete intervals, or a rotational position sensed via a camera/strobe at a fixed frame rate) at a rate insufficient relative to the shaft's rotational frequency, the apparent measured rotational speed or position can be aliased in a manner directly analogous to frequency-domain aliasing — the sampled rotational rate appears different from (and can even appear to reverse direction relative to) the true rotational rate.
- **[Inference]** This effect is conceptually the same underlying phenomenon as spectral aliasing (undersampling a periodic signal relative to its true frequency), simply manifesting in a rotational/positional measurement context rather than a voltage-amplitude waveform context, and is worth being aware of when designing any periodic-event counting or strobe-based rotational measurement system for condition monitoring purposes.

### Aliasing Detection and Mitigation Strategies

**Key Points**

- Since aliasing cannot be detected or corrected after the fact from the sampled data alone, mitigation is entirely a matter of correct system design before deployment: verifying that the anti-aliasing filter cutoff frequency and the selected sample rate are properly matched to each other and to the intended diagnostic frequency range of interest.
- If aliasing is suspected in an already-deployed system (e.g., an unexpected, physically inexplicable low-frequency peak appears in a spectrum with no corresponding plausible mechanical fault frequency explanation), the appropriate diagnostic step is to verify the data acquisition system's actual sample rate and anti-aliasing filter configuration against the theoretical requirements for the frequencies being analyzed — not to attempt any form of post-hoc signal correction, since none is possible once aliasing has occurred.
- **[Inference]** A practical field verification technique sometimes used to check for suspected aliasing issues is to intentionally vary the sample rate (where the data acquisition system permits) and observe whether a suspicious spectral peak's apparent frequency shifts in a manner consistent with aliasing behavior, since a genuine (non-aliased) physical fault frequency should remain stable regardless of the sample rate used to observe it, while an aliased artifact's apparent frequency will typically change with the sample rate.

### Sampling Rate and Aliasing Relationship Summary

| Scenario | Result |
| --- | --- |
| $f_s \geq 2f_{max}$, adequate anti-aliasing filtering | Signal accurately represented, no aliasing |
| $f_s < 2f_{max}$, no/inadequate anti-aliasing filtering | High-frequency content aliases to false low-frequency components |
| $f_s$ theoretically adequate, but anti-aliasing filter roll-off too gradual | Partial aliasing possible near the Nyquist frequency due to insufficient filter attenuation in the transition band |
| Sample rate selected only for fundamental running speed, not diagnostic technique | Adequate for basic RMS trending; likely inadequate for high-frequency techniques (envelope analysis, AE-adjacent vibration bands) |

### Sampling and Anti-Aliasing Signal Chain

```mermaid
flowchart TD
    A[Continuous Analog Signal] --> B[Anti-Aliasing Analog Low-Pass Filter]
    B --> C{Filter Cutoff vs Nyquist Frequency Matched?}
    C -->|Yes, Adequate Margin| D[Analog-to-Digital Conversion at f_s]
    C -->|No, Inadequate Filtering| E[High-Frequency Content Passes Uncontrolled]
    E --> D
    D --> F{Sampled Signal Contains Aliased Content?}
    F -->|No| G[Valid Digital Representation]
    F -->|Yes| H[Irrecoverable Aliasing Artifact]
    G --> I[Downstream FFT / Time-Domain Analysis]
    H --> J[False Low-Frequency Peak in Spectrum]
    J --> K[Misdiagnosis Risk if Undetected]
    I --> L[Valid Fault Diagnosis]
```

### Aliasing Frequency Folding Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300">
<text x="400" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Frequency Folding at the Nyquist Boundary (svg_diagram)</text>
<line x1="80" y1="250" x2="720" y2="250" stroke="#333" stroke-width="2" />
<line x1="400" y1="250" x2="400" y2="50" stroke="#666" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="400" y="45" font-size="11" text-anchor="middle">Nyquist Frequency (f_s/2)</text>

<text x="80" y="270" font-size="11" text-anchor="middle">0</text>

<text x="720" y="270" font-size="11" text-anchor="middle">f_s</text>

<line x1="550" y1="200" x2="550" y2="100" stroke="#b33" stroke-width="3" />
<text x="550" y="90" font-size="11" fill="#b33" text-anchor="middle">True high-frequency signal (above Nyquist)</text>
<path d="M 550,200 Q 475,150 250,200" stroke="#b33" stroke-width="2" fill="none" stroke-dasharray="4,3" marker-end="url(#a2)" />
<line x1="250" y1="200" x2="250" y2="150" stroke="#357" stroke-width="3" />
<text x="250" y="140" font-size="11" fill="#357" text-anchor="middle">Aliased apparent frequency</text>

<text x="400" y="285" font-size="10" text-anchor="middle" fill="#666">Frequency</text>

</svg>

**Related Topics**

- Anti-Aliasing Filter Design and Roll-Off Characteristics for Vibration DAQ Hardware
- Sample Rate Selection Guidelines for Envelope Analysis and High-Frequency Diagnostics
- Order Tracking and Synchronous Resampling as an Alternative to Fixed-Rate Sampling
- Analog-to-Digital Converter (ADC) Resolution and Dynamic Range Considerations
- Field Verification Techniques for Detecting Suspected Aliasing in Deployed Systems
- Nyquist Frequency Relationship to FFT Frequency Resolution and Bin Spacing