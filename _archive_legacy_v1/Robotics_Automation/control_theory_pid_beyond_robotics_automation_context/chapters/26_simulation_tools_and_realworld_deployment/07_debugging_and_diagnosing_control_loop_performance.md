## Debugging and Diagnosing Control Loop Performance


### Overview

Debugging a control loop involves systematically identifying why a deployed controller's observed behavior diverges from its designed or expected behavior — whether manifesting as instability, poor tracking, excessive noise sensitivity, or degraded performance compared to simulation. This requires distinguishing between design-level issues (incorrect gains, unmodeled plant dynamics), implementation-level issues (quantization, timing jitter, sign errors), and sensor/actuator-level issues (noise, saturation, calibration drift).

### Common Symptom Categories and Likely Root Causes

**Key Points**

- **Sustained oscillation at a fixed frequency**: Often indicates a stability margin problem — insufficient phase margin, excessive loop gain, or unmodeled high-frequency dynamics (e.g., structural resonance, sensor/actuator lag) interacting with the control bandwidth.
- **Steady-state error that does not converge to zero**: Typically indicates missing or insufficient integral action, actuator saturation preventing the controller from reaching the commanded output, or a systematic sensor bias/calibration offset.
- **Slow, sluggish response**: Often indicates conservative gain tuning, excessive derivative filtering, or a control bandwidth set well below what the plant and actuators could otherwise support.
- **Overshoot and ringing with eventual settling**: Suggests underdamped closed-loop poles — gains may need reduction, or additional damping (increased derivative action, lead compensation) may be required.
- **Erratic, high-frequency chatter in the actuator command**: Frequently indicates the derivative term amplifying measurement noise, or a signal quantization/aliasing issue in the feedback path.
- **Limit-cycle oscillation around the setpoint**: Can arise from actuator deadband/backlash, quantization effects (see Controller Deployment on Embedded Platforms), or excessive integral gain combined with coarse actuator resolution.

### Diagnostic Workflow

```mermaid
flowchart TD
    A[Observe anomalous behavior] --> B{Reproducible in simulation?}
    B -->|Yes| C[Design-level issue: revisit gains, model, stability margins]
    B -->|No| D{Present in PIL/SIL test?}
    D -->|Yes| E[Implementation-level issue: quantization, code logic, timing]
    D -->|No| F[Hardware-level issue: sensor noise, actuator nonlinearity, wiring, calibration]
    C --> G[Iterate design, re-verify via Hardware-in-the-Loop Testing]
    E --> G
    F --> G
```

Reproducing the anomaly at progressively lower-fidelity stages (real hardware → HIL → PIL → SIL → pure simulation, as introduced in Hardware-in-the-Loop Testing) helps localize whether the root cause is in the control design itself or introduced somewhere in the implementation/deployment chain.

### Time-Domain Diagnostic Techniques

- **Step/setpoint response logging**: Capturing setpoint, measured output, and control effort (actuator command) simultaneously over time is the most fundamental diagnostic dataset; overshoot, rise time, settling time, and steady-state error can all be read directly from this trace.
- **Control effort saturation check**: Plotting the raw commanded actuator output against its physical saturation limits reveals whether poor tracking stems from a control law issue or from the actuator being persistently saturated (unable to deliver the commanded output).
- **Error signal inspection**: Plotting $e[k] = r[k] - y[k]$ directly (rather than inferring it from separate reference and output traces) often makes small steady-state offsets or slow drift more visually apparent.

```python
import matplotlib.pyplot as plt

# Assume t, setpoint, measurement, control_effort arrays are logged from the system
fig, axs = plt.subplots(3, 1, sharex=True, figsize=(8, 6))

axs[0].plot(t, setpoint, label="Setpoint", linestyle="--")
axs[0].plot(t, measurement, label="Measured Output")
axs[0].legend(); axs[0].set_ylabel("Output")

axs[1].plot(t, np.array(setpoint) - np.array(measurement))
axs[1].set_ylabel("Error e[k]")
axs[1].axhline(0, color="k", linewidth=0.7)

axs[2].plot(t, control_effort)
axs[2].axhline(u_max, color="r", linestyle=":", label="Saturation limit")
axs[2].axhline(u_min, color="r", linestyle=":")
axs[2].set_ylabel("Control Effort")
axs[2].set_xlabel("Time (s)")
axs[2].legend()

plt.tight_layout()
plt.show()
```

### Frequency-Domain Diagnostic Techniques

- **Spectral analysis (FFT) of the error or output signal**: A dominant oscillation frequency in the error signal's power spectrum can point to a specific resonance or instability mode; comparing this frequency against known mechanical resonances or the designed control bandwidth aids root-cause identification.
- **Empirical frequency response measurement**: Injecting a swept-sine or chirp signal into the control loop (in open-loop or closed-loop configuration, depending on what is being characterized) and measuring the resulting magnitude/phase response allows direct comparison against the design-time Bode plot (see Python-Based Control Design), revealing discrepancies between the assumed and actual plant dynamics.

```python
import numpy as np

# Simple periodogram-based spectral estimate of the error signal
from scipy.signal import periodogram

f, Pxx = periodogram(error_signal, fs=sample_rate_hz)
dominant_freq = f[np.argmax(Pxx)]
print(f"Dominant oscillation frequency: {dominant_freq:.2f} Hz")
```

### Timing and Jitter Diagnostics

**Key Points**

- Logging actual inter-sample timing (the real elapsed time between successive control-loop executions, not the nominal designed period $T_s$) can reveal whether observed performance degradation stems from scheduling jitter rather than a control design flaw, particularly relevant on RTOS/Linux-based platforms discussed in Real-Time Operating Systems for Control.
- A histogram of measured loop periods, compared against the nominal designed period, is a standard diagnostic for identifying jitter-related issues; excessive tail latency (rare but large period deviations) can be more damaging to control performance than consistent small jitter, since discretization assumptions are violated more severely during outlier events. [Inference: the specific jitter tolerance before performance degradation becomes noticeable depends on the closed-loop bandwidth relative to the sampling rate.]

### Sensor and Actuator-Level Diagnostics

- **Noise characterization**: Measuring sensor noise with the plant at rest (no control action) isolates sensor/electrical noise from control-induced motion, informing whether observed high-frequency chatter originates from the sensor itself versus derivative-term amplification.
- **Actuator nonlinearity checks**: Deadband (a range of commanded input producing no actuator response) and backlash (mechanical play causing direction-dependent lag) are common real-world nonlinearities absent from idealized linear plant models; open-loop sweeps of commanded input versus resulting actuator output can reveal these effects.
- **Calibration drift**: Comparing sensor readings against a known reference at multiple operating points can reveal offset or scale-factor calibration errors that manifest as steady-state tracking error.

### Comparing Simulation and Real-World Behavior

A discrepancy between simulated and real closed-loop performance is diagnostically informative: if the simulated model (from Python-Based Control Design) predicts stable, well-damped behavior but real hardware exhibits oscillation or poor tracking, the mismatch itself narrows the likely cause to unmodeled dynamics, sensor noise, actuator nonlinearity, or timing/quantization effects not present in the idealized model — rather than an error in the fundamental control law derivation.

```mermaid
flowchart LR
    A[Simulated Response] -->|Compare| B{Matches Real Response?}
    B -->|Yes| C[Design assumptions validated]
    B -->|No| D[Investigate: unmodeled dynamics, noise, actuator nonlinearity, timing/quantization]
```

### Diagnostic Instrumentation Practices

**Key Points**

- Logging at a rate at least several times the control loop's own sample rate (when using an external logging system) avoids aliasing the very phenomena being diagnosed.
- Where possible, logging raw sensor values in addition to filtered/processed measurements distinguishes filter-introduced lag or distortion from genuine plant behavior.
- Timestamping logged data with the actual sample time (not an assumed nominal time) is essential for accurate diagnosis of jitter-related issues, as discussed above.

### Common Pitfalls

- Diagnosing oscillation purely from visual inspection of a time-domain trace without spectral analysis, potentially misattributing a specific resonance-driven oscillation to generic "instability" and applying an incorrect fix (e.g., blanket gain reduction rather than targeted notch filtering).
- Overlooking actuator saturation as a root cause of poor tracking, mistakenly retuning gains upward in response to sluggish tracking that is actually caused by the actuator already operating at its physical limit.
- Attributing all real-vs-simulation discrepancies to "model error" without first ruling out simpler causes such as sign errors, incorrect unit conversions, or sensor calibration issues.
- Failing to log control effort alongside the tracked output, obscuring whether poor performance stems from the control law itself or from actuator-side limitations.

**Next Steps**

- System identification techniques for refining plant models based on observed real-world discrepancies
- Notch filtering and resonance suppression for structural/mechanical resonance-driven oscillation
- Anti-windup and saturation-aware controller redesign informed by control-effort diagnostics
- Statistical jitter analysis and its quantitative impact on discretized control loop stability margins
- Automated fault detection and diagnosis (FDD) techniques for continuous online control loop health monitoring