## Field Balancing Techniques

### Overview

Field balancing refers to balancing a rotor in its actual installed condition — on its own bearings, driven by its own motor, in its real operating environment — rather than on a dedicated balancing machine in a workshop. It is used when a rotor cannot be removed for shop balancing (large turbines, in-situ fans, pumps, generators), or when a machine that was previously balanced has developed unbalance in service due to wear, deposit buildup, erosion, or a bent shaft. Field balancing relies on **vibration measurement** rather than direct force measurement, and typically uses the **influence coefficient method** or the **single-plane/two-plane trial-weight method**.

### Why Field Balancing Differs from Shop Balancing

**Key Points**

- A balancing machine directly measures the unbalance force or couple through calibrated bearing/pickup sensors under controlled conditions.
- A field-balanced rotor is instead assessed through vibration amplitude and phase at the actual bearing housings while running at (or near) its normal operating speed, since the rotor cannot be spun on a separate calibrated machine.
- Field balancing must work with whatever instrumentation can be attached to the machine in situ: accelerometers, velocity pickups, or proximity probes, plus a phase reference (a once-per-revolution tachometer/keyphasor signal).
- Because the rotor-bearing-foundation system's dynamic response (not just the rotor itself) affects the measured vibration, field balancing implicitly accounts for the whole supporting structure — which is both an advantage (realistic operating conditions) and a complication (the response is not a pure, isolated function of rotor unbalance alone).

### Instrumentation Required

- **Vibration transducer(s)**: velocity pickups or accelerometers mounted at each bearing housing to measure vibration amplitude.
- **Phase reference sensor**: a tachometer or photocell/keyphasor probe that generates one pulse per shaft revolution, used to determine the angular phase of the vibration relative to a fixed mark on the shaft.
- **Vibration analyzer**: a device (or software) capable of extracting the amplitude and phase of vibration specifically at the rotor's running-speed frequency (1× rpm), filtering out noise and other frequency components.
- **Trial weights**: a set of known masses that can be temporarily bolted or clamped onto the rotor at accessible locations (balancing rings, fan hubs, coupling flanges) for calibration runs.

### Single-Plane Field Balancing (Influence Coefficient Method)

**Key Points**

- Applicable to rotors that behave as effectively rigid in a single balancing plane, such as an overhung fan or a simple single-disc rotor.
- **Step 1 — Initial run**: Run the machine at operating speed and record the original (unbalanced) vibration vector — amplitude $V_0$ and phase $\phi_0$ — at the bearing of interest.
- **Step 2 — Trial run**: Stop the machine, attach a known trial mass $m_t$ at a known radius $r_t$ and a marked angular position on the rotor, then restart and record the new vibration vector — amplitude $V_1$ and phase $\phi_1$.
- **Step 3 — Compute the influence coefficient**: The vector difference between the trial and original readings, divided by the trial mass vector, gives the machine's **influence coefficient** $\alpha$ (a complex number representing how much vibration results per unit unbalance at that plane and speed):



  $$\alpha = \frac{\vec{V_1} - \vec{V_0}}{m_t r_t \angle \theta_t}$$
- **Step 4 — Determine correction mass**: The correction mass vector needed to cancel the original vibration is:



  $$\vec{m_c r_c} = -\frac{\vec{V_0}}{\alpha}$$

  This gives both the magnitude and the angular position (relative to the trial-weight reference mark) at which the correction mass should be placed.
- **Step 5 — Verification run**: Remove the trial mass, install the calculated correction mass at the computed position, and re-run to confirm that residual vibration has dropped to an acceptable level.

### Two-Plane Field Balancing

**Key Points**

- Required when the rotor is long and flexible enough (or has enough different-plane unbalance) that correcting one plane materially affects vibration measured at the other bearing — i.e., cross-effects between planes are significant.
- The procedure extends the single-plane method using a $2\times2$ matrix of influence coefficients relating trial weights placed in **two** planes to vibration measured at **two** bearings:



  $$\begin{bmatrix} V_1 \\ V_2 \end{bmatrix} =
  \begin{bmatrix} \alpha_{11} & \alpha_{12} \\ \alpha_{21} & \alpha_{22} \end{bmatrix}
  \begin{bmatrix} m_{c1} r_{c1} \\ m_{c2} r_{c2} \end{bmatrix}$$
- Three runs are required in total: one initial run (no trial weights), one run with a trial weight in plane 1 only, and one run with a trial weight in plane 2 only (with the plane-1 trial weight removed).
- From these three vibration vectors, all four influence coefficients ($\alpha_{11}, \alpha_{12}, \alpha_{21}, \alpha_{22}$) are computed, and the matrix is inverted to solve simultaneously for the two correction masses $m_{c1} r_{c1}$ and $m_{c2} r_{c2}$ and their angular positions.
- This is the standard method underlying most modern portable field-balancing instruments, which perform the vector arithmetic and matrix inversion automatically.

### Worked Example (Single-Plane)

**Example**

A fan's original (unbalanced) vibration reading is $V_0 = 4.5$ mm/s at phase $\phi_0 = 60°$. A trial mass of $m_t = 20$ g is attached at radius $r_t = 150$ mm at an angular reference of $0°$. After the trial run, the vibration reads $V_1 = 6.2$ mm/s at $\phi_1 = 140°$.

**Step 1 — Convert readings to vector (rectangular) form:**

$$\vec{V_0} = 4.5(\cos60° + i\sin60°) = 2.25 + i3.90$$



$$\vec{V_1} = 6.2(\cos140° + i\sin140°) = -4.75 + i3.99$$

**Step 2 — Vector difference (effect of trial weight alone):**

$$\vec{V_1} - \vec{V_0} = (-4.75 - 2.25) + i(3.99 - 3.90) = -7.00 + i0.09$$

Magnitude $\approx 7.00$ mm/s, phase $\approx 179.3°$.

**Step 3 — Influence coefficient:**

$$\alpha = \frac{7.00\angle179.3°}{20 \times 150 \angle 0°} = \frac{7.00\angle179.3°}{3000\angle0°} \approx 0.00233 \angle179.3° \text{ mm/s per g·mm}$$

**Step 4 — Correction mass vector:**

$$\vec{m_c r_c} = -\frac{V_0}{\alpha} = -\frac{4.5\angle60°}{0.00233\angle179.3°} = \frac{4.5}{0.00233}\angle(60° - 179.3° + 180°)$$



$$m_c r_c \approx 1931 \text{ g·mm}, \quad \theta_c \approx 60.7°$$

**Output**

At radius $r_c = 150$ mm (same as the trial radius), the correction mass is:

$$m_c \approx \frac{1931}{150} \approx 12.9 \text{ g placed at } 60.7°$$

relative to the same reference mark used for the trial weight.

### Field Balancing Procedure Flow

```mermaid
flowchart TD
    A[Install vibration pickups and phase reference on machine] --> B[Run machine, record original vibration V0 and phase]
    B --> C[Stop machine, attach known trial mass at known radius and angle]
    C --> D[Run machine again, record new vibration V1 and phase]
    D --> E[Compute influence coefficient from V1 minus V0 divided by trial mass vector]
    E --> F[Compute required correction mass vector to cancel V0]
    F --> G[Remove trial mass, install correction mass at computed position]
    G --> H[Run verification pass]
    H --> I{Residual vibration acceptable?}
    I -->|Yes| J[Balancing complete]
    I -->|No| K[Repeat trial-run cycle or escalate to two-plane method]
```

### Practical Considerations

- **[Inference]** Field balancing is generally an iterative process in practice; a single trial-and-correction cycle rarely achieves perfect balance on the first attempt due to measurement noise, nonlinearity, and small errors in trial-weight placement, so a second confirmation/fine-tuning run is commonly performed even when the calculation is followed exactly.
- The trial mass must be large enough to produce a clearly measurable change in vibration (to keep the influence coefficient calculation numerically well-conditioned) but small enough not to risk damaging the machine or exceeding safe vibration limits during the trial run.
- Field balancing standards (such as those referenced in ISO 21940 for rotor balance quality grades) are commonly used to define acceptable residual vibration/unbalance levels for different classes of rotating machinery.
- **[Unverified]** The exact acceptable residual vibration threshold varies by machine type, speed, and applicable standard, and should be confirmed against the specific equipment manufacturer's or governing standard's requirements rather than assumed from general guidance.
- Two-plane field balancing requires that trial-weight runs be performed in a consistent, repeatable manner (same startup transients avoided, steady-state speed reached) since the influence coefficients are only valid at the specific speed and operating condition at which they were measured.

### Next Steps

- Balancing of masses in different planes (theoretical basis for the two-plane influence coefficient matrix)
- Balancing machines: hard-bearing vs. soft-bearing types
- Vibration signature analysis and 1× rpm frequency extraction
- Rotor balance quality grades (ISO 21940 / G-number classification)
- Flexible-rotor (multi-plane, multi-speed) balancing beyond the rigid-rotor assumption