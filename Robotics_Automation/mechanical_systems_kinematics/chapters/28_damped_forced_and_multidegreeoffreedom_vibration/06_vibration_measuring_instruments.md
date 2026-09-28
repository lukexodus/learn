## Vibration Measuring Instruments


### Overview

Vibration measuring instruments are devices used to detect, quantify, and record the motion of a vibrating body, providing the displacement, velocity, or acceleration data essential for machine condition monitoring, structural health assessment, experimental modal analysis, and vibration control system design. Most classical mechanical vibration transducers operate on a common underlying principle: a seismic mass suspended within the instrument housing by a spring and damper, whose relative motion with respect to the housing is measured and related back to the absolute motion of the vibrating structure to which the instrument is attached.

### Key Points

- Most vibration transducers are based on the **seismic mass** (spring-mass-damper) principle, where the instrument housing moves with the vibrating structure while an internal mass tends to remain relatively stationary due to inertia.
- Depending on the ratio of the operating (measured) frequency to the instrument's own natural frequency, the same basic seismic instrument can function as either a **vibrometer** (displacement pickup) or an **accelerometer**.
- Modern practical instruments include **piezoelectric accelerometers**, **LVDT-based displacement transducers**, **velocity pickups**, and **non-contact proximity probes**, each suited to different measurement ranges and applications.
- Instrument selection depends on the frequency range of interest, the quantity to be measured (displacement, velocity, or acceleration), and practical constraints such as mounting method and environmental conditions.

### The Seismic Instrument Principle

A seismic vibration instrument consists of a mass $m$ suspended by a spring $k$ and damper $c$ within a rigid case, which is rigidly attached to the vibrating surface under test. As the case (and hence the vibrating structure) undergoes motion $y(t) = Y\sin(\omega t)$, the seismic mass responds with absolute motion $x(t)$, and the instrument measures the **relative displacement** between the mass and the case:

$$z(t) = x(t) - y(t)$$

### Diagram: Seismic Vibration Instrument Schematic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 300">
<text x="240" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Seismic Vibration Instrument (svg_diagram)</text>

<rect x="120" y="60" width="240" height="180" fill="none" stroke="black" stroke-width="3" />
<text x="240" y="255" font-size="13" text-anchor="middle">Instrument Case (rigidly attached to vibrating structure)</text>

<polyline points="180,80 200,95 180,110 200,125 180,140 200,150" fill="none" stroke="black" stroke-width="2" />
<text x="155" y="115" font-size="12">k</text>

<line x1="280" y1="80" x2="280" y2="105" stroke="black" stroke-width="2" />
<rect x="265" y="105" width="30" height="35" fill="none" stroke="black" stroke-width="2" />
<line x1="280" y1="100" x2="280" y2="145" stroke="black" stroke-width="2" />
<line x1="280" y1="140" x2="280" y2="160" stroke="black" stroke-width="2" />
<text x="305" y="125" font-size="12">c</text>

<rect x="170" y="150" width="100" height="50" fill="#dbe9f7" stroke="black" stroke-width="2" />
<text x="220" y="180" font-size="14" text-anchor="middle" font-weight="bold">m</text>

<line x1="220" y1="200" x2="220" y2="230" stroke="red" stroke-width="2" />
<text x="245" y="220" font-size="11" fill="red">z = x - y</text>

<line x1="90" y1="150" x2="120" y2="150" stroke="blue" stroke-width="2" marker-end="url(#arrow11)" />
<text x="70" y="140" font-size="11" fill="blue">y(t)</text>
</svg>

### Governing Equation for the Seismic Mass

Applying Newton's second law to the seismic mass, considering the spring and damper forces act on the relative motion $z = x - y$:

$$m\ddot{x} + c(\dot{x}-\dot{y}) + k(x-y) = 0$$

Substituting $z = x - y$ (so $\ddot{x} = \ddot{z} + \ddot{y}$):

$$m(\ddot{z}+\ddot{y}) + c\dot{z} + kz = 0$$



$$m\ddot{z} + c\dot{z} + kz = -m\ddot{y}$$

For base motion $y(t) = Y\sin(\omega t)$, so $\ddot{y} = -Y\omega^2\sin(\omega t)$:

$$m\ddot{z} + c\dot{z} + kz = mY\omega^2\sin(\omega t)$$

This is a standard forced-vibration equation, with the effective forcing amplitude $mY\omega^2$ proportional to the base acceleration amplitude. The steady-state relative displacement amplitude, using the standard magnification factor result, is:

$$Z = \dfrac{Y r^2}{\sqrt{(1-r^2)^2+(2\zeta r)^2}}$$

where $r = \omega/\omega_n$ is the ratio of the measured (input) frequency to the instrument's own natural frequency $\omega_n = \sqrt{k/m}$.

### The Vibrometer (Seismometer) — Low Natural Frequency Design

When the instrument's natural frequency $\omega_n$ is designed to be **much lower** than the frequency of vibration being measured ($r = \omega/\omega_n \gg 1$), the expression for $Z/Y$ approaches:

$$\dfrac{Z}{Y} \rightarrow \dfrac{r^2}{r^2} = 1 \quad \text{as } r \rightarrow \infty$$

In this high-$r$ regime, the relative displacement amplitude $Z$ closely approximates the **actual displacement amplitude $Y$** of the vibrating structure. This is the operating principle of the **vibrometer** (also called a seismometer): a low-natural-frequency instrument (achieved with a soft spring and/or large mass) that directly measures displacement by relying on the seismic mass remaining nearly stationary in absolute space while the case (and structure) moves beneath it.

**Practical requirement:** Effective vibrometer operation typically requires $r > 2$ to $3$ or higher for acceptably accurate displacement measurement, meaning the instrument's own natural frequency must be well below the lowest frequency of interest in the vibration being measured. This is often achieved with a soft suspension, but results in a physically larger and more delicate instrument, since a very low natural frequency requires either a very soft spring or a large seismic mass (or both).

### The Accelerometer — High Natural Frequency Design

Conversely, when the instrument's natural frequency $\omega_n$ is designed to be **much higher** than the frequency being measured ($r \ll 1$), the magnification factor expression simplifies (for small $r$) to approximately:

$$\dfrac{Z}{Y} \approx r^2 = \left(\dfrac{\omega}{\omega_n}\right)^2$$



$$Z \approx \dfrac{Y\omega^2}{\omega_n^2} = \dfrac{a}{\omega_n^2}$$

where $a = Y\omega^2$ is the **acceleration amplitude** of the base motion. Since $\omega_n^2 = k/m$ is a fixed instrument constant, the relative displacement $Z$ becomes **directly proportional to the acceleration** of the structure being measured:

$$Z \approx \dfrac{m}{k}a$$

This is the operating principle of the **accelerometer**: a high-natural-frequency instrument (achieved with a stiff spring and/or small mass) whose small internal relative displacement, when calibrated, directly indicates the acceleration of the vibrating structure. This is by far the most common vibration measurement approach in modern practice, due to the wide frequency range over which the low-frequency approximation $r \ll 1$ remains valid for a sufficiently stiff, high-natural-frequency design.

### Effect of Damping Ratio on Accelerometer Useful Range

Examining the full magnification factor expression, the range of frequency ratio $r$ over which $Z/Y$ remains acceptably close to the ideal $r^2$ relationship (i.e., the useful linear operating range of the accelerometer) depends on the damping ratio $\zeta$. **[Inference]** A damping ratio in the vicinity of $\zeta \approx 0.6$ to $0.7$ is commonly cited in vibration instrumentation references as providing the flattest and widest useful frequency response range for accelerometer-type seismic instruments, extending the usable $r \ll 1$ approximation to somewhat higher frequency ratios than would be achievable with very low damping; however, the precise optimal damping value and its numerical justification should be verified against a specific instrumentation reference, since practical accelerometer designs vary in their damping approach.

### Diagram: Instrument Type Selection Based on Natural Frequency

```mermaid
flowchart TD
    A[Determine frequency range of vibration to be measured] --> B{Instrument natural frequency relative to measured frequency?}
    B -- omega_n much less than omega, r much greater than 1 --> C[Vibrometer / Seismometer regime]
    C --> D[Relative displacement Z approx equal to actual displacement Y]
    D --> E[Used for low-frequency, large-amplitude displacement measurement]
    B -- omega_n much greater than omega, r much less than 1 --> F[Accelerometer regime]
    F --> G[Relative displacement Z proportional to acceleration: Z approx (m/k) * a]
    G --> H[Used for wide-bandwidth acceleration measurement, most common in practice]
    B -- omega_n close to omega, r approx 1 --> I[Resonant region: avoid for direct measurement, but usable in resonance-based tachometers]
```

### Modern Practical Instrument Types

**Piezoelectric accelerometers:** The most widely used modern accelerometer type, exploiting the piezoelectric effect: a crystal element generates an electrical charge proportional to the force (and hence acceleration, via $F=ma$ of an internal small seismic mass) applied to it. These instruments feature very high natural frequencies (allowing wide usable frequency bandwidth), rugged construction, and no moving parts beyond the small internal mass-crystal assembly, making them the standard choice for general-purpose vibration and shock measurement in industrial and research applications.

**LVDT (Linear Variable Differential Transformer) displacement transducers:** Measure relative or absolute displacement directly using electromagnetic induction principles, well-suited to lower-frequency, larger-amplitude displacement measurements, often used in structural testing and low-frequency machinery monitoring.

**Velocity pickups (electrodynamic transducers):** Use a coil-and-magnet arrangement where relative motion between a seismic mass (containing a magnet or coil) and the case induces a voltage proportional to relative velocity, providing a direct velocity output over a useful mid-frequency range, historically common in machinery vibration monitoring before the widespread adoption of piezoelectric accelerometers with integrated signal processing (which can derive velocity by integration).

**Non-contact proximity probes (eddy current sensors):** Measure the distance (displacement) between the probe tip and a nearby conductive target (such as a rotating shaft) without physical contact, using eddy current principles; particularly valuable for measuring shaft vibration and radial displacement in rotating machinery (turbines, compressors, large motors) where direct mass-mounted instrumentation on the rotating component is impractical.

**[Unverified]** The specific frequency range, sensitivity, and accuracy specifications of any of these instrument types vary considerably between manufacturers and models; the general operating principles and typical application areas described here are well established, but specific numerical performance specifications should be obtained from the relevant manufacturer's documentation for a given instrument.

### Comparison of Instrument Types

| Instrument Type | Measured Quantity | Typical Natural Frequency Design | Typical Application |
| --- | --- | --- | --- |
| Vibrometer/Seismometer | Displacement | Low (soft suspension) | Low-frequency structural/seismic displacement |
| Piezoelectric accelerometer | Acceleration | High (stiff, small mass) | General-purpose vibration/shock, wide bandwidth |
| Velocity pickup | Velocity | Mid-range | Machinery condition monitoring (historically common) |
| LVDT displacement transducer | Displacement | Not seismic-mass based (direct measurement) | Structural testing, low-frequency, large amplitude |
| Eddy current proximity probe | Displacement (non-contact, relative to probe) | Not seismic-mass based | Rotating shaft vibration, radial clearance monitoring |

### Worked Example: Accelerometer Range Verification

An accelerometer has a natural frequency $f_n = 25{,}000\ \text{Hz}$ (a typical order-of-magnitude value for a general-purpose piezoelectric accelerometer). It is used to measure vibration at $f = 500\ \text{Hz}$.

**Frequency ratio:**

$$r = \dfrac{f}{f_n} = \dfrac{500}{25{,}000} = 0.02$$

Since $r = 0.02 \ll 1$, the instrument operates well within its valid accelerometer range, and the relative displacement output can be reliably calibrated to represent the true acceleration of the measured structure with negligible error from the frequency-response non-ideality of the seismic instrument itself.

### Signal Processing Relationships: Integration and Differentiation

Since displacement, velocity, and acceleration are mathematically related through differentiation and integration:

$$v(t) = \dot{x}(t), \qquad a(t) = \ddot{x}(t)$$

modern instrumentation systems commonly measure one quantity directly (most often acceleration, via a piezoelectric accelerometer) and derive the other two through **electronic or digital integration**. In practice, single integration of acceleration yields velocity, and double integration yields displacement — though this approach requires careful signal conditioning (high-pass filtering) to avoid low-frequency drift and noise amplification inherent in the integration process, particularly for double integration to obtain displacement.

**[Inference]** The practical accuracy of derived displacement (via double integration of acceleration) is generally considered less reliable at very low frequencies compared to direct displacement measurement, due to the noise and drift amplification characteristic of numerical or analog integration; for applications requiring accurate low-frequency displacement data, a direct displacement transducer (such as an LVDT or a properly designed low-frequency vibrometer) is often preferred over derived (integrated) displacement from an accelerometer signal.

### Calibration and Practical Considerations

- **Mounting method** significantly affects the usable frequency range of an accelerometer in practice; stud-mounting typically provides the highest achievable frequency response, while adhesive or magnetic mounting introduces additional compliance that can reduce the effective usable bandwidth.
- **Cross-axis sensitivity**: Real instruments exhibit some sensitivity to vibration in directions other than their primary measurement axis, which must be accounted for in precision measurements.
- **Temperature effects**: Piezoelectric sensitivity and mechanical properties of instrument components can vary with temperature, requiring compensation or calibration for measurements across significant temperature ranges.

### Conclusion

Vibration measuring instruments are fundamentally built on the seismic mass-spring-damper principle, with the critical design parameter being the ratio of the instrument's own natural frequency to the frequency of the vibration being measured. Designing this ratio to be large (low instrument natural frequency) yields a vibrometer suited to direct displacement measurement, while designing it to be small (high instrument natural frequency) yields an accelerometer suited to wide-bandwidth acceleration measurement — the latter being, by a considerable margin, the dominant approach in modern vibration measurement practice due to the piezoelectric accelerometer's combination of ruggedness, wide frequency range, and the ability to derive velocity and displacement through signal integration when needed.

**Related Topics**

- Forced vibration and resonance (magnification factor theory underlying instrument response)
- Experimental modal analysis and frequency response function measurement
- Vibration isolation and transmissibility
- Signal processing techniques: integration, differentiation, and filtering of vibration signals
- Machinery condition monitoring and predictive maintenance using vibration analysis