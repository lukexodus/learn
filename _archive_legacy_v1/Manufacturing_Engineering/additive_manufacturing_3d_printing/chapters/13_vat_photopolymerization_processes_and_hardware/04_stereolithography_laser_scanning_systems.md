## Stereolithography Laser Scanning Systems

Stereolithography (SLA) laser scanning systems cure photopolymer resin by steering a focused ultraviolet or near-UV laser spot along vector paths in each layer. The subsystem has four parts: a laser source, beam-conditioning optics, a scan head that deflects the beam, and a focusing element that sets the spot size and focal plane. A controller synchronizes these with laser gating.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="900" height="350" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect width="900" height="350" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Laser Scanning Optical Train (svg_diagram)</text>
<rect x="20" y="70" width="110" height="60" rx="6" fill="#ede7f6" stroke="#6a1b9a" stroke-width="2" />
<text x="75" y="96" text-anchor="middle" fill="#111111">Laser</text>
<text x="75" y="114" text-anchor="middle" fill="#111111" font-size="11">355 / 405 nm</text>
<rect x="165" y="70" width="120" height="60" rx="6" fill="#ede7f6" stroke="#6a1b9a" stroke-width="2" />
<text x="225" y="96" text-anchor="middle" fill="#111111">Beam Expander</text>
<text x="225" y="114" text-anchor="middle" fill="#111111" font-size="11">+ aperture</text>
<rect x="320" y="70" width="110" height="60" rx="6" fill="#ede7f6" stroke="#6a1b9a" stroke-width="2" />
<text x="375" y="96" text-anchor="middle" fill="#111111">Shutter / AOM</text>
<text x="375" y="114" text-anchor="middle" fill="#111111" font-size="11">gating, power</text>
<rect x="465" y="70" width="120" height="60" rx="6" fill="#ede7f6" stroke="#6a1b9a" stroke-width="2" />
<text x="525" y="96" text-anchor="middle" fill="#111111">Galvo X/Y</text>
<text x="525" y="114" text-anchor="middle" fill="#111111" font-size="11">scan mirrors</text>
<rect x="620" y="70" width="120" height="60" rx="6" fill="#ede7f6" stroke="#6a1b9a" stroke-width="2" />
<text x="680" y="96" text-anchor="middle" fill="#111111">F-theta Lens</text>
<text x="680" y="114" text-anchor="middle" fill="#111111" font-size="11">flat-field focus</text>
<rect x="775" y="70" width="105" height="60" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="827" y="96" text-anchor="middle" fill="#111111">Resin</text>
<text x="827" y="114" text-anchor="middle" fill="#111111" font-size="11">cure plane</text>
<line x1="130" y1="100" x2="163" y2="100" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="285" y1="100" x2="318" y2="100" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="430" y1="100" x2="463" y2="100" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="585" y1="100" x2="618" y2="100" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arrOpt)" />
<line x1="740" y1="100" x2="773" y2="100" stroke="#6a1b9a" stroke-width="2" marker-end="url(#arrOpt)" />
<rect x="320" y="220" width="265" height="60" rx="6" fill="#f5f5f5" stroke="#555555" stroke-width="2" />
<text x="452" y="246" text-anchor="middle" fill="#111111">Scan Controller</text>
<text x="452" y="264" text-anchor="middle" fill="#111111" font-size="11">XY2-100 / analog + TTL laser gate</text>
<line x1="375" y1="220" x2="375" y2="134" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrCtl)" />
<line x1="525" y1="220" x2="525" y2="134" stroke="#555555" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrCtl)" />
<rect x="640" y="220" width="240" height="60" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="760" y="246" text-anchor="middle" fill="#111111">Power Meter / Beam Profiler</text>
<text x="760" y="264" text-anchor="middle" fill="#111111" font-size="11">calibration and diagnostics</text>
<line x1="827" y1="220" x2="827" y2="134" stroke="#f9a825" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrCtl)" />
<text x="450" y="324" text-anchor="middle" fill="#333333" font-size="12">Solid purple arrows: optical path. Dashed arrows: control and calibration. Post-objective designs add a dynamic z-focus module before the galvos.</text>
</svg>

**Key Points**

- The optical path is laser → expander → gate/attenuator → galvo mirrors → focusing optic → resin.
- Spot position is set by galvo angles and the focusing optic's mapping. Spot size and depth of focus are set by beam quality, input beam size, and focal length.
- Exposure per unit length depends on laser power divided by scan speed. The controller must therefore keep power and speed consistent, including at corners.

### Laser Sources

| Property | Industrial SLA (UV) | Desktop SLA (near-UV) |
| --- | --- | --- |
| Typical wavelength | 355 nm (frequency-tripled Nd:YVO₄ or Nd:YAG, DPSS) | 405 nm (laser diode) |
| Legacy wavelengths | 325 nm (HeCd), 351/364 nm (Ar-ion) | n/a |
| Typical output | Hundreds of mW to a few W | Roughly 50–250 mW |
| Operation | Pulsed (Q-switched, kHz–100s of kHz) or quasi-CW | CW, modulated by drive current |
| Beam quality | $M^2 < 1.3$ typical (TEM₀₀) | $M^2$ often 1.2–2, usually corrected with an anamorphic prism pair or aperture |

Typical values vary by machine and manufacturer.

**Pulsed laser consideration.** With a pulse repetition rate $f_p$ and scan speed $v$, the spacing between consecutive pulse centers is:

$$\Delta s = \frac{v}{f_p}$$

For continuous-looking lines, $\Delta s$ should be much smaller than the spot diameter. For example, at $v = 5$ m/s and $f_p = 80$ kHz, $\Delta s = 62.5$ µm. That is comparable to a typical spot, so pulse-to-pulse modulation can become visible at high speeds. [Inference: the severity depends on resin response and spot size.]

**Why 355 nm and 405 nm?** Photoinitiators absorb in the UV to near-UV range. 355 nm DPSS lasers give high power and a clean beam. 405 nm diodes are compact and inexpensive, which suits desktop machines.

### Beam Conditioning

A beam expander sets the beam diameter at the scanner entrance, an aperture trims the beam, and an acousto-optic modulator (AOM) or mechanical shutter gates the beam on and off. Power is controlled by an attenuator, by AOM drive amplitude, or by diode current.

**Focused spot size.** For a Gaussian beam of $1/e^2$ radius $W$ at a lens of focal length $f$:

$$w_0 = \frac{M^2 \lambda f}{\pi W}$$

**Depth of focus (Rayleigh range):**

$$z_R = \frac{\pi w_0^2}{M^2 \lambda}$$

The spot radius at distance $z$ from focus is:

$$w(z) = w_0 \sqrt{1 + \left(\frac{z}{z_R}\right)^2}$$

**Example.** For $\lambda = 355$ nm, $M^2 = 1.2$, $f = 400$ mm, and a target $w_0 = 100$ µm:

- Required input radius: $W = \dfrac{1.2 \times 355\times10^{-9} \times 0.4}{\pi \times 10^{-4}} \approx 0.54$ mm, or about 1.1 mm in diameter.
- Rayleigh range: $z_R = \dfrac{\pi (10^{-4})^2}{1.2 \times 355\times10^{-9}} \approx 74$ mm.

For a 405 nm diode with $M^2 = 1.5$ and $w_0 = 40$ µm, $z_R \approx 8.3$ mm. Small spots therefore tolerate far less focal-plane error, which matters in free-surface systems where resin level must be held tightly.

### Galvanometer Scan Heads

A galvanometer scanner is a limited-rotation motor with a position sensor and closed-loop servo driving a mirror. Two orthogonal mirrors (X and Y) deflect the beam in two axes.

**Key Points**

- Optical scan angle is twice the mechanical mirror angle.
- Mirror aperture must exceed the beam diameter at the mirror, with margin for the beam walking across it. Larger mirrors have higher inertia and slower response.
- Typical small-step settling times are in the 100s of µs. Large jumps take milliseconds. [Inference: actual figures depend on mirror size and servo tuning.]
- Position sensors are typically capacitive or optical. Thermal drift on the order of tens of µrad/°C needs warm-up and periodic recalibration.
- Digital controllers commonly use the XY2-100 protocol (16-bit, 100 kHz update rate) or analog ±10 V signals.

**Positioning resolution example.** An f-theta lens with $f = 500$ mm, a maximum optical half-angle of 0.2 rad (field about 200 mm wide), and 16-bit commands gives a step size of:

$$\delta y = f \cdot \frac{2\theta_{max}}{2^{16}} = 500 \times \frac{0.4}{65536} \approx 3.05\ \mu\text{m}$$

Positioning resolution is therefore well below typical spot diameters. Absolute accuracy is limited by optical distortion and calibration, not by DAC resolution.

### Focusing Configurations

| Configuration | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Pre-objective (f-theta) | Lens after the scanner maps angle to position linearly, $y = f\theta$, on a flat field | Constant spot size over a flat field, simple calibration | Field size limited by lens aperture and cost, UV-grade fused silica is expensive |
| Post-objective (dynamic focus) | Moving lens (z-shifter) before the scanner adjusts focus as the beam deflects | Very large fields, constant spot with correction | More complex, extra moving axis must stay synchronized with the galvos |
| Fixed-lens, no f-theta | Simple focusing lens, distortion corrected in software | Low cost | Curved focal surface, spot varies off-axis, a tangent relationship $y = f\tan\theta$ requires correction |
| Translating optical engine | Scan head moves on a linear axis so the beam stays near-normal to the resin plane | Near-normal incidence over a large area with smaller optics | Added motion axis and mechanical tolerances |

**Oblique incidence effects.** If the beam strikes the resin plane at angle $\alpha$ from the normal, the spot elongates by a factor of about $1/\cos\alpha$ in the scan plane. The beam also refracts at the resin surface: with $n \approx 1.5$, the refracted angle is $\theta_r = \arcsin(\sin\alpha / n)$. Both effects alter line width and cure depth near field edges. Telecentric f-theta designs reduce this by keeping the chief ray near-normal.

### Distortion and Calibration

Scan fields exhibit systematic errors:

- Pincushion or barrel distortion from the scan geometry and lens
- Keystone (trapezoid) distortion from mirror separation
- X/Y gain mismatch and non-orthogonality
- Offset from the mechanical center

**Calibration procedure (typical):**

1. Scan a grid pattern on a calibration plate, either a laser-sensitive target or a camera-measured one.
2. Measure the actual spot positions against commanded positions at grid nodes.
3. Build a 2D correction table of the commanded-minus-actual errors.
4. Apply the table at run time using bilinear (or higher-order) interpolation between nodes.
5. Re-scan the grid to verify residual error.

Laser power should be measured at the vat plane with a power meter, since optics, window contamination, and laser aging all reduce delivered power. Spot size can be checked with a beam profiler or a knife-edge scan.

**Working curve calibration.** A windowpane test exposes squares at different energy doses, and the measured cured thickness gives the critical exposure $E_c$ and penetration depth $D_p$ of a given resin.

### Cure Physics and Exposure Control

For a Gaussian beam of power $P$, $1/e^2$ radius $w_0$, scanning at speed $v$, the peak exposure on the scan centerline is:

$$E_{max} = \sqrt{\frac{2}{\pi}} \cdot \frac{P}{w_0 \, v}$$

The Jacobs working curve gives the cure depth:

$$C_d = D_p \ln\left(\frac{E_{max}}{E_c}\right)$$

The cured line width at the surface is:

$$L_w = B \sqrt{\frac{C_d}{2 D_p}}$$

where $B = 2w_0$ is the $1/e^2$ beam diameter. Solving for the speed required to reach a target cure depth:

$$v = \sqrt{\frac{2}{\pi}} \cdot \frac{P}{w_0 E_c} \, e^{-C_d / D_p}$$

**Key Points**

- Cure depth is logarithmic in exposure, so doubling the speed reduces $C_d$ by only $D_p \ln 2$.
- Cure depth normally exceeds layer thickness by some overcure margin so that layers bond.
- To keep linear energy density constant through accelerations, laser power can be scaled with instantaneous speed:

$$P(t) \propto v(t)$$

### Scan Strategies

A layer is converted into vector paths by the slicing software:

- **Borders (contours):** vectors tracing the outline, offset inward by half the line width ($L_w/2$) so the cured edge lands on the nominal boundary. This is called beam compensation.
- **Hatch:** parallel vectors filling the interior, with spacing $h_s$ no larger than the line width so lines overlap. Hatch direction typically alternates between layers.
- **Skin fill:** denser fill on up-facing and down-facing surfaces for a smooth, sealed skin.
- **Legacy styles:** early WEAVE styles produced a lattice of cured lines with uncured pockets, relying on post-cure to solidify them. Later styles (for example ACES) offset hatch vectors between layers to give nearly solid parts with reduced curl and warpage.

```mermaid
flowchart TD
    A[3D Model - STL/3MF] --> B[Slice into Layers]
    B --> C[Extract Contours]
    C --> D[Generate Hatch and Skin Fill Vectors]
    D --> E[Apply Beam Compensation]
    E --> F[Order Vectors and Jumps]
    F --> G[Apply Scan Calibration Table]
    G --> H[Controller Streams Galvo Commands]
    H --> I[Laser Gate and Power Control]
    I --> J[Layer Cured]
    J --> K{More Layers?}
    K -- Yes --> L[Recoat or Peel and Reposition]
    L --> B
    K -- No --> M[Part Complete]
```

### Controller Timing and Delays

Because galvos and laser gates respond with finite lag, controllers expose timing parameters:

| Parameter | Purpose | Symptom if mistuned |
| --- | --- | --- |
| Jump delay | Wait after a rapid reposition before marking | Streaks or hooks at vector starts if too short, longer build time if too long |
| Mark delay | Wait after each mark segment | Corner rounding or overshoot |
| Polygon delay | Wait at corners between connected segments | Rounded corners if too short, overcure at corners if too long |
| Laser-on delay | Compensates gate and mirror lag at start | Missing or weak line starts |
| Laser-off delay | Keeps laser on until the mirror finishes the move | Short or truncated line ends |

**Corner overexposure.** Mirrors decelerate at sharp corners, raising exposure per unit length. Mitigations are speed-synchronized power modulation, corner delays, and corner-rounding in the vector generator.

### Resin Interface and Machine Geometry

**Top-down (free surface).** The laser scans onto the resin surface from above. A recoater blade levels the resin, and a level sensor holds the surface at the focal plane. Level error $\delta z$ changes the spot size according to $w(z)$ and so changes cure width and depth.

**Bottom-up (constrained surface).** The laser scans through a transparent window (often FEP or PDMS) at the tank bottom. The focal plane is fixed at the window, and no recoater is needed. Peel forces between cured layer and window must be managed, and window contamination or wear degrades the beam.

### Build Time Model

$$t_{layer} = \frac{L_{total}}{v_{mark}} + N_{jumps}\, t_{jump} + t_{overhead}$$

where hatch length is $L_{hatch} = A / h_s$ and $L_{total} = L_{hatch} + L_{contour}$.

Because layer time scales with cross-sectional area, laser scanning is efficient for small or sparse layers and slower for large solid ones. Mask-projection systems have constant per-layer exposure time. Alternative scanners such as acousto-optic deflectors, polygon mirrors, and MEMS mirrors trade off speed, field size, and optical efficiency against galvos.

### Python Example

```python
import math

def emax(P_w, w0_mm, v_mm_s):
    """Peak exposure on the scan centerline (J/mm^2)."""
    return math.sqrt(2 / math.pi) * P_w / (w0_mm * v_mm_s)

def cure_depth(P_w, w0_mm, v_mm_s, Ec, Dp):
    return Dp * math.log(emax(P_w, w0_mm, v_mm_s) / Ec)

def line_width(B_mm, Cd_mm, Dp_mm):
    return B_mm * math.sqrt(Cd_mm / (2 * Dp_mm))

def speed_for_cd(P_w, w0_mm, Ec, Dp, Cd):
    return math.sqrt(2 / math.pi) * P_w / (w0_mm * Ec) * math.exp(-Cd / Dp)

# Illustrative parameters
P   = 0.100    # W
w0  = 0.040    # mm, 1/e^2 radius (80 um diameter)
Ec  = 1.0e-4   # J/mm^2 (10 mJ/cm^2)
Dp  = 0.100    # mm
v   = 1000.0   # mm/s

print(f"Emax: {emax(P, w0, v):.3e} J/mm^2")
cd = cure_depth(P, w0, v, Ec, Dp)
print(f"Cure depth at {v:.0f} mm/s: {cd:.3f} mm")
print(f"Line width: {line_width(2*w0, cd, Dp):.3f} mm")

target_cd = 0.150
v_t = speed_for_cd(P, w0, Ec, Dp, target_cd)
print(f"Speed for Cd = {target_cd} mm: {v_t:.0f} mm/s")

A, hs = 2500.0, 0.1   # mm^2, mm
print(f"Hatch layer time: {(A/hs)/v_t:.2f} s")
```

**Output**

```plaintext
Emax: 1.995e-03 J/mm^2
Cure depth at 1000 mm/s: 0.299 mm
Line width: 0.098 mm
Speed for Cd = 0.15 mm: 4451 mm/s
Hatch layer time: 5.62 s
```

All parameter values are illustrative, not from any specific resin or machine.

### Common Faults and Remedies

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Dimensional error growing toward field edges | Distortion table out of date | Re-run grid calibration |
| Line width varies across the platform | Defocus, oblique incidence | Check focal plane, use telecentric optics or dynamic focus |
| Overcured corners | Mirror deceleration | Speed-synchronized power, tune polygon delay |
| Missing line starts or truncated ends | Laser-on/off delay mismatch | Tune delays against a test pattern |
| Gradual undercure over time | Laser aging, optic or window contamination | Measure power at the vat, clean or replace optics |
| Position drift during a long build | Galvo thermal drift | Warm up scanner, recalibrate, monitor temperature |
| Banding in pulsed systems | Pulse spacing too large at speed | Lower speed or raise repetition rate |

### Laser Safety

Industrial SLA lasers are Class 3B or Class 4 sources. Machines are built as interlocked enclosures, which makes the product Class 1 in normal operation. Maintenance and alignment need appropriate eyewear, beam dumps, and controlled access, following IEC 60825-1 or ANSI Z136.1. UV-filtering viewing windows block scattered radiation, and interlocks must be tested periodically.

**Conclusion**

Laser scanning performance depends on the whole chain: beam quality sets achievable spot size, galvo dynamics and controller timing set path fidelity, and calibration sets accuracy. Cure physics ties these to part quality through energy per unit length. Consistent power at the vat, accurate focus, and tuned delays matter more in practice than any single component specification.

**Related Topics**

- Photopolymer chemistry and the Jacobs working curve
- Galvanometer servo tuning and controller protocols (XY2-100, SL2-100)
- Telecentric f-theta lens design
- Dynamic focus and large-format SLA
- Recoating and level control in free-surface systems
- Peel mechanics in bottom-up vats
- Scan-path optimization and stress-reducing hatch strategies
- DLP and LCD mask projection systems
- Two-photon polymerization scanning systems
- Laser safety classification and enclosure design