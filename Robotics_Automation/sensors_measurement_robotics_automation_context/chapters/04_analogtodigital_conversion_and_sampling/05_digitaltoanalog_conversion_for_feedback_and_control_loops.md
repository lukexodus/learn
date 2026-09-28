## Digital-to-Analog Conversion for Feedback and Control Loops

### Definition and Conceptual Basis

A digital-to-analog converter (DAC) performs the inverse function of an ADC: converting a discrete digital code into a corresponding continuous analog voltage or current. In sensor-based robotics and automation systems, DACs are the mechanism by which a digital controller (microcontroller, FPGA, or embedded computer) issues analog commands to actuators (motor drive voltage/current setpoints, valve position commands, analog reference signals to motor controllers), closing the loop between sensed feedback and commanded output. This item addresses DAC architecture, key performance specifications relevant to control applications, and their integration into feedback/control loop signal paths.

### DAC Architectures

**Key Points**

- **Weighted resistor / R-2R ladder DAC:** the classical architecture, using a network of binary-weighted resistors (or the equivalent, more practical R-2R ladder structure) switched by the digital input bits, summed via an op-amp to produce an output voltage proportional to the digital code. R-2R ladders require only two resistor values (R and 2R) regardless of resolution, simplifying manufacturing precision compared to a directly binary-weighted resistor network, which would require resistor ratios spanning a range proportional to $2^n$.
- **PWM-based DAC (using an RC low-pass filter):** a digital output pin generates a pulse-width-modulated signal whose duty cycle represents the desired analog value; passing this through a low-pass filter recovers an approximate analog voltage proportional to duty cycle. This approach is common in low-cost microcontroller applications lacking a dedicated DAC peripheral, at the cost of ripple (residual PWM carrier frequency content that the filter does not fully remove) and limited bandwidth (since the filter's cutoff must be well below the PWM frequency to adequately suppress ripple).
- **Sigma-delta DAC:** the DAC analog of the sigma-delta ADC architecture — a high-rate, low-bit-depth (often 1-bit) digital bitstream, generated via noise-shaping modulation, is low-pass filtered to recover a high-resolution analog output; commonly used in audio DACs and increasingly in precision instrumentation DACs for its excellent linearity and low glitch characteristics.

**DAC Architecture Comparison**

| Architecture | Resolution | Speed | Complexity | Typical Use in Control |
| --- | --- | --- | --- | --- |
| R-2R ladder | Moderate–high (8–16 bit) | Fast | Moderate | General-purpose analog setpoint/reference output |
| PWM + filter | Effectively moderate (depends on PWM resolution and filter) | Slow (filter-limited) | Low (software-only on many MCUs) | Low-cost analog output from digital-only MCU pins |
| Sigma-delta | High (16+ bit) | Moderate | Higher | Precision analog reference/control signal generation |

### Key DAC Specifications Relevant to Control Loops

**Key Points**

- **Settling time:** the time required for the DAC output to stabilize within a specified error band after a digital code change; directly limits how quickly a control loop can command a new setpoint and have it actually reach the actuator, and is a critical parameter for high-bandwidth control loops (e.g., current-mode motor control) where the DAC's settling time must be a small fraction of the control loop's update period.
- **Glitch energy:** a transient voltage spike that can occur during a code transition (particularly at major code transitions, e.g., from 0111...1 to 1000...0, where multiple internal switches change state simultaneously and briefly pass through intermediate incorrect states); glitches injected into a control loop can cause transient actuator misbehavior or, in sensitive analog control circuitry, trigger unwanted dynamic responses.
- **Monotonicity:** the guarantee that an increasing digital code always produces an equal-or-increasing analog output (never a decrease); non-monotonic behavior is particularly problematic in closed-loop control, where it can cause a control algorithm's corrective action to move the output in the wrong direction relative to what was commanded, potentially causing instability in poorly damped control loops.
- **Output impedance and drive capability:** the DAC's ability to source/sink sufficient current to drive the downstream load (e.g., a motor driver's analog reference input, or an actuator directly) without significant voltage droop, often requiring an output buffer amplifier stage between the DAC and the actual load.

### Example: DAC in a Motor Current Control Loop

A brushed DC motor speed controller implements current-mode control: a current sensor measures actual motor current (feedback, digitized via ADC), a digital PID control algorithm computes a corrective output, and this digital output is converted via DAC to an analog reference voltage fed into an analog current-control amplifier stage that adjusts the motor drive PWM duty cycle accordingly.

$$V_{ref}(t) = \frac{D(t)}{2^n} \cdot V_{DAC,ref}$$

where $D(t)$ is the digital control output at time $t$, $n$ is the DAC resolution, and $V_{DAC,ref}$ is the DAC's reference voltage. For this control loop to remain stable and responsive, the DAC's settling time must be small relative to the control loop's update rate (e.g., for a 10 kHz control loop update rate with a 100 µs period, a DAC settling time on the order of a few microseconds or less is typically required to avoid the DAC itself becoming the dominant lag in the loop) — a standard, well-documented requirement in control loop design where the DAC sits directly in the feedback path.

### DAC Placement in a Closed Feedback/Control Loop

```mermaid
flowchart LR
    A[Physical Process<br/>e.g. Motor] --> B[Sensor<br/>e.g. Current/Position]
    B --> C[Signal Conditioning]
    C --> D[ADC]
    D --> E[Digital Controller<br/>e.g. PID Algorithm]
    E --> F[DAC]
    F --> G[Analog Actuator Drive<br/>e.g. Amplifier/Motor Driver]
    G --> A
```

### Reconstruction Filtering on the DAC Output

**Key Points**

- A DAC's raw output is inherently a staircase waveform (each output level held constant for one conversion period, changing abruptly at each new code), which contains spectral image content (replicas of the intended signal spectrum) at multiples of the DAC's update rate, analogous to the aliasing images that arise on the ADC sampling side, per Sampling Theory and the Nyquist Criterion.
- A **reconstruction (smoothing) filter** — a low-pass filter placed after the DAC — attenuates these high-frequency image components, producing a smoother analog output waveform that more closely approximates the intended continuous signal, particularly important in control loops driving mechanically resonant actuators, where high-frequency image content could otherwise excite unwanted mechanical resonances.
- The reconstruction filter design process mirrors anti-aliasing filter design (same response family and topology considerations), but is applied on the output rather than input side of the digital/analog boundary.

### Bipolar Output Considerations

**Key Points**

- Many control applications require a bipolar analog output (e.g., a motor drive voltage command that must represent both forward and reverse commands, spanning positive and negative values), while many DAC ICs natively produce only a unipolar output referenced to ground.
- Bipolar output is typically achieved either by using a DAC IC with native bipolar output capability (internally applying a level-shift/offset), or by adding an external summing-amplifier stage that applies a fixed negative offset to a unipolar DAC's output, mapping the DAC's 0-to-full-scale range onto the desired symmetric bipolar range — directly analogous to the bipolar-to-unipolar level-shifting technique described under Galvanic Isolation and Signal Level Shifting, applied here in the reverse direction (unipolar DAC output to bipolar control signal).

**Example**

A unipolar 12-bit DAC (0 V to 5 V output range) must produce a bipolar ±10 V motor command signal. An external summing/scaling amplifier stage applies:

$$V_{out} = \frac{20}{5} \cdot V_{DAC} - 10 = 4 \cdot V_{DAC} - 10$$

mapping $V_{DAC} = 0\text{V} \rightarrow V_{out} = -10\text{V}$ (full reverse) and $V_{DAC} = 5\text{V} \rightarrow V_{out} = +10\text{V}$ (full forward), with the DAC's mid-scale code ($V_{DAC} = 2.5\text{V}$) correctly mapping to $V_{out} = 0\text{V}$ (motor stopped).

### Practical Integration Considerations

**Key Points**

- DAC reference voltage stability directly determines control loop output accuracy, following the same principle as ADC reference stability discussed under ADC Architectures and Quantization Error and Effective Resolution; a noisy or drifting DAC reference introduces corresponding error/noise directly into the commanded actuator output.
- In multi-channel control systems (e.g., a multi-axis robotic system with several independently controlled actuators), DAC channel-to-channel matching/crosstalk becomes relevant, since a change commanded on one channel should not measurably perturb the output of another channel — a specification usually documented as "channel-to-channel isolation" or "crosstalk" on multi-channel DAC datasheets.
- [Inference] In many modern embedded control systems, the trend is toward digital control signals (PWM duty cycle, digital motor controller command interfaces such as CAN or SPI-based motor drivers) that eliminate the need for a discrete analog DAC stage entirely, reserving true analog DAC output for interfacing with legacy analog actuator drive electronics or specialized analog reference generation — this reflects a general industry trend rather than a documented universal rule, since analog DAC-driven control interfaces remain common in many existing and cost-sensitive designs.

**Related Topics**

- PID control algorithm implementation in digital control loops
- PWM motor drive and H-bridge control architectures
- ADC/DAC reference voltage design and stability (bandgap references, precision voltage references)
- Reconstruction filter design (mirrors anti-aliasing filter design principles)
- Digital motor controller interfaces (CAN, SPI-based) as DAC-eliminating alternatives
- Control loop stability analysis: loop delay contributions from ADC, DAC, and filter stages