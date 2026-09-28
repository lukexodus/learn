## Operational Amplifiers and Instrumentation Amplifiers


### Operational Amplifier Fundamentals

**Key Points**

- An operational amplifier (op-amp) is a high-gain differential voltage amplifier with two inputs (inverting $V_-$, non-inverting $V_+$) and a single output, characterized by an ideally infinite open-loop gain, infinite input impedance, and zero output impedance.
- Real op-amps deviate from this ideal via finite gain-bandwidth product, input bias current, input offset voltage, slew rate limits, and common-mode rejection ratio (CMRR) limitations.
- In virtually all sensor signal-conditioning applications, op-amps are used with negative feedback, which trades excess open-loop gain for precise, predictable closed-loop behavior.

**Ideal Op-Amp Assumptions ("Golden Rules")**

1. No current flows into either input terminal (infinite input impedance).
2. When negative feedback is present, the op-amp drives its output so that $V_+ = V_-$ (virtual short).

These two rules underlie the analysis of nearly all standard op-amp configurations.

**Common Configurations**

| Configuration | Gain Equation | Typical Use in Sensor Conditioning |
| --- | --- | --- |
| Non-inverting amplifier | $A_v = 1 + \frac{R_f}{R_g}$ | Buffering/amplifying single-ended sensor signals with high input impedance |
| Inverting amplifier | $A_v = -\frac{R_f}{R_{in}}$ | Current-to-voltage conversion (transimpedance), signal inversion |
| Voltage follower (buffer) | $A_v = 1$ | Impedance matching, isolating high-impedance sensor from downstream loading |
| Difference amplifier | $V_{out} = \frac{R_f}{R_{in}}(V_2 - V_1)$ | Basic differential signal extraction (precursor to instrumentation amp) |
| Transimpedance amplifier | $V_{out} = -I_{in} \cdot R_f$ | Photodiode current-to-voltage conversion |
| Integrator | $V_{out} = -\frac{1}{RC}\int V_{in}\,dt$ | Signal integration (e.g., converting velocity-proportional to position-proportional) |

**Example**

A photodiode used in an optical proximity sensor produces a photocurrent $I_{ph}$ proportional to incident light. A transimpedance amplifier converts this to a usable voltage:

$$V_{out} = -I_{ph} \cdot R_f$$

The photodiode is connected such that its current flows through the feedback resistor $R_f$, with the inverting input held at virtual ground by golden rule 2. Bandwidth is limited by the photodiode junction capacitance $C_j$ interacting with $R_f$, giving a dominant pole at:

$$f_{-3dB} = \frac{1}{2\pi R_f C_j}$$

This tradeoff between gain ($R_f$) and bandwidth is a standard, well-documented constraint in transimpedance design, not merely a rule of thumb.

### Key Op-Amp Non-Idealities Relevant to Sensor Interfacing

**Key Points**

- **Input offset voltage ($V_{OS}$):** a small DC voltage difference the op-amp requires between its inputs to produce zero output; introduces DC error, particularly significant when amplifying small sensor signals (e.g., thermocouple microvolt-level outputs).
- **Input bias current ($I_B$):** small current drawn by each input terminal; when flowing through source impedance (e.g., a high-impedance sensor), it creates an additional offset voltage error.
- **Gain-bandwidth product (GBW):** the frequency at which open-loop gain drops to unity; constrains the maximum usable closed-loop gain at a given signal bandwidth via $A_v \times f = GBW$ (approximately, for a single-pole-compensated op-amp).
- **Slew rate:** maximum rate of change the output can follow, in $V/\mu s$; insufficient slew rate distorts fast-changing sensor signals (e.g., impact/vibration sensor pulses) into triangular waveforms rather than the intended shape.
- **Common-mode rejection ratio (CMRR):** the amplifier's ability to reject signals common to both inputs (e.g., noise picked up equally on both leads of a differential sensor connection) while amplifying only the differential signal.

### Instrumentation Amplifiers

**Key Points**

- An instrumentation amplifier (in-amp) is a precision differential amplifier built from three op-amps (classic "3-op-amp" topology) or integrated as a monolithic IC, optimized for very high CMRR, high input impedance on both inputs, and a single external gain-setting resistor.
- In-amps are the standard choice for amplifying small differential signals from bridge-based sensors (strain gauges, load cells, pressure sensors) and low-level sensor outputs (thermocouples, biopotential electrodes) where common-mode noise rejection is critical.
- Unlike a basic op-amp difference amplifier, the in-amp's two input buffer stages provide very high, closely matched input impedance on both the $V_+$ and $V_-$ paths, preserving CMRR even when source impedances on the two input lines are unequal — a key weakness of the simple difference-amplifier topology.

**Classic 3-Op-Amp Instrumentation Amplifier Topology**

The first stage consists of two non-inverting buffer/amplifier op-amps sharing a single gain-setting resistor $R_G$ between their inverting inputs; the second stage is a standard difference amplifier. The overall gain is:

$$A_v = \left(1 + \frac{2R_1}{R_G}\right) \cdot \frac{R_3}{R_2}$$

In commercial monolithic in-amp ICs (e.g., the AD620 family, INA128/INA333 family), this reduces to a single external resistor setting gain via a manufacturer-specified formula, e.g. for the AD620:

$$A_v = \frac{49.4\,\text{k}\Omega}{R_G} + 1$$

**Example**

A load cell (Wheatstone bridge strain gauge configuration) outputs a differential signal on the order of 2 mV/V of excitation voltage at full-scale load — with a typical 10 V excitation, this is only about 20 mV full-scale, riding on a common-mode voltage of roughly half the excitation (5 V). An instrumentation amplifier is required rather than a simple op-amp difference amplifier because:

1. The differential signal is tiny relative to the common-mode voltage, demanding CMRR often exceeding 100 dB.
2. The bridge's source impedance on the two output nodes may not be perfectly matched, which would degrade CMRR in a basic difference-amplifier design (whose CMRR is highly sensitive to resistor and source-impedance mismatch).

Setting an in-amp gain of 100 (via $R_G$) brings the 20 mV full-scale signal up to 2 V, suitable for direct ADC input.

### Signal Conditioning Chain Diagram

```mermaid
flowchart LR
    A[Bridge Sensor<br/>e.g. Load Cell] -->|Differential mV signal| B[Instrumentation Amplifier]
    B -->|Amplified single-ended signal| C[Low-Pass Anti-Aliasing Filter]
    C --> D[ADC]
    E[Excitation Voltage Source] --> A
    F[Gain-Set Resistor R_G] --> B
```

### Op-Amp vs. Instrumentation Amplifier: Selection Guidance

**Key Points**

- Use a basic op-amp (single device) configuration when: the signal is single-ended, common-mode rejection is not critical, cost/board-space is constrained, or the function needed is filtering/integration/transimpedance rather than precision differential amplification.
- Use an instrumentation amplifier when: the sensor is a bridge-type or differential-output device, the differential signal is small relative to common-mode noise, both signal lines have significant and potentially unequal source impedance, or high precision (low offset drift, high CMRR over temperature) is required.
- Monolithic in-amp ICs are strongly preferred over discrete 3-op-amp builds in production designs, since resistor matching (critical to CMRR) is factory-trimmed on-chip, achieving CMRR performance (often >100 dB) difficult to replicate with discrete resistors without careful trimming.
- [Unverified] Exact CMRR, offset drift, and noise specifications vary significantly by specific part number and must be confirmed against the manufacturer's datasheet for a given design; general performance claims above describe typical, documented class behavior of the topology rather than any single part.

**Next Steps**

- Analog filter design for anti-aliasing (Butterworth, Chebyshev, Bessel topologies)
- Bridge sensor excitation and ratiometric measurement techniques
- ADC interfacing: input range matching, sampling theory, quantization error
- Noise sources in analog front-ends: Johnson noise, 1/f noise, shielding and grounding practices
- Programmable gain amplifiers (PGAs) for multi-range sensor conditioning
- Isolation amplifiers for galvanically isolated sensor interfaces