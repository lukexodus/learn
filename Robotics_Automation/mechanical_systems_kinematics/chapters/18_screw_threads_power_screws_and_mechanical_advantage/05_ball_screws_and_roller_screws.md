## Ball screws and roller screws


### Overview and Motivation

Ball screws and roller screws are precision linear-motion mechanisms that replace the sliding friction of a conventional (Acme or trapezoidal) power screw with **rolling-element contact**, dramatically reducing friction losses and enabling high efficiency, high speed, and long service life in demanding motion-control applications (CNC machine tools, robotics, aerospace actuators, electric vehicle brake actuators, injection molding machines).

Both mechanisms convert rotary motion to linear motion via a helical raceway, but differ in the geometry and load-carrying rolling elements:

- **Ball screws** use recirculating **spherical balls** riding in matched helical grooves between the screw shaft and nut.
- **Roller screws** use **cylindrical rollers** (either straight or with a slight helix of their own) that contact the screw and nut along a line rather than a point, giving substantially higher load capacity per unit size.

### Ball Screw Architecture

A ball screw assembly consists of:

1. **Screw shaft** — a precision-ground shaft with a helical groove of Gothic-arch or circular-arc cross-section.
2. **Ball nut** — surrounds the shaft, with a matching internal helical groove; balls ride in the channel formed between shaft and nut grooves.
3. **Recirculation system** — end caps, return tubes, or deflectors that guide balls out of the load-bearing helical path at the end of the nut and return them to the entry point, forming a closed loop so the same set of balls recirculates continuously as the nut travels.
4. **Preload mechanism** (optional but common) — achieved via oversized balls, a preloaded double-nut arrangement, or an offset lead in a single nut, used to eliminate backlash and increase axial stiffness.

**Contact geometry:** Because the contact between ball and groove is nominally a point (Hertzian point contact), ball screws exhibit low friction ($\mu \approx 0.001$–$0.01$ effective rolling friction coefficient, contrasted with $\mu \approx 0.1$–$0.2$ for sliding Acme threads) but correspondingly lower load capacity per unit contact area than line-contact designs, since stress concentrates over a small elliptical contact patch (Hertzian contact stress scales unfavorably for point contact compared to line contact under equivalent load).

### Roller Screw Architecture

Roller screws replace balls with **helical or straight cylindrical rollers**, arranged around the screw shaft like planet gears around a sun gear, each roller meshing with both the screw and the nut's internal thread. Two primary configurations exist:

- **Planetary roller screw (PRS):** rollers are threaded with the *same lead* as the nut (not the screw) and are synchronized by ring gears at each end, forcing all rollers to rotate in unison as they orbit the screw shaft. The screw's thread interacts with each roller via a shallow-angle contact, and the mechanism functions similarly to a planetary gear train combined with a thread engagement.
- **Recirculating roller screw:** rollers do not orbit continuously in a fixed planetary cage; instead they follow a helical path and are recirculated similarly to ball screws, trading some load capacity for simpler nut construction.

**Contact geometry:** roller-to-shaft and roller-to-nut contact is **line contact** rather than point contact, distributing load over a much larger contact area for a given roller diameter. [Inference] This is generally cited as the primary reason planetary roller screws achieve dynamic load ratings several times higher than a ball screw of comparable shaft diameter, at the cost of higher unit cost, more complex manufacturing (multiple synchronized rollers and ring gears), and typically higher minimum friction than a ball screw, though generally still much lower than a sliding Acme thread.

### Efficiency Comparison

| Mechanism | Typical Friction Coefficient (effective) | Typical Efficiency (single-start, load-dependent) |
| --- | --- | --- |
| Acme/trapezoidal sliding screw | 0.10 – 0.20 | 20% – 40% |
| Ball screw | 0.001 – 0.01 (rolling) | 85% – 95% |
| Planetary roller screw | 0.01 – 0.03 (rolling, line contact) | 80% – 90% |

[Unverified] These ranges are representative figures drawn from standard mechanical design references and manufacturer catalogs; actual efficiency for a specific product depends on preload level, lubrication, lead angle, and manufacturing tolerance class, and should be confirmed against the specific manufacturer's datasheet for any design-critical calculation.

Because friction is so low, **both ball screws and most roller screws are generally overhauling** (non-self-locking) per the lead-angle/friction-angle criterion — i.e., $\mu < \tan\lambda$ typically holds — meaning a vertical or back-driven load will rotate the screw unless a separate brake, self-locking gear stage, or motor holding torque is added. This is an important safety design consideration distinguishing them from traditional Acme power screws, which are often deliberately designed to be self-locking.

### Load and Life Rating (Analogous to Rolling Bearings)

Ball and roller screws are rated using an L10 dynamic life model directly analogous to rolling-element bearing life calculations:

$$L_{10} = \left(\frac{C}{F_a}\right)^{p}$$

where:

- $L_{10}$ = rated life in millions of revolutions (90% reliability)
- $C$ = dynamic load rating (catalog value, specific to the screw)
- $F_a$ = applied axial load
- $p = 3$ for ball screws (point contact, same exponent convention as ball bearings)
- $p = 10/3$ for roller screws (line contact, same exponent convention as roller bearings)

This mirrors the standard rolling-bearing life exponent convention (ball bearings use $p=3$, roller bearings use $p=10/3$), which is a direct consequence of both mechanisms sharing the same Hertzian-contact fatigue physics as rolling bearings.

**Worked example:** A ball screw has a dynamic load rating $C = 15{,}000\text{ N}$ and is subjected to an axial load $F_a = 3{,}000\text{ N}$.

$$L_{10} = \left(\frac{15{,}000}{3{,}000}\right)^3 = 5^3 = 125 \text{ million revolutions}$$

If the screw operates at a lead of 10 mm/rev and an average speed corresponding to 500 rev/min continuous duty:

$$\text{Life (hours)} = \frac{125 \times 10^6 \text{ rev}}{500 \text{ rev/min} \times 60 \text{ min/hr}} \approx 4{,}167 \text{ hours}$$

### Preload and Backlash Control

Because rolling elements have finite clearance by manufacturing necessity, **preload** is applied to remove backlash and increase positioning accuracy and axial stiffness — critical in CNC and servo-positioning applications where reversing direction under zero preload would otherwise cause a "dead band" (lost motion) before the nut re-engages the opposite groove flank.

Common preload methods:

- **Oversized ball/roller preload:** elements slightly larger than the nominal groove clearance are forced in, creating continuous contact on both flanks.
- **Double-nut preload:** two nuts on a common shaft are axially offset and clamped or spring-loaded apart, each contacting opposite flanks.
- **Lead-offset single nut:** the nut's internal lead is manufactured with a slight offset from the screw's lead, producing built-in preload without needing two nuts.

[Inference] Excess preload increases friction, heat generation, and reduces achievable life for a given load and speed, so preload level is typically selected as a trade-off between stiffness/backlash requirements and thermal/life budget rather than maximized outright.

### Roller Screw vs. Ball Screw — Selection Criteria

| Criterion | Ball Screw | Planetary Roller Screw |
| --- | --- | --- |
| Load capacity per diameter | Lower | Higher (often 2–5×) |
| Max speed (DN value) | Generally higher | Generally lower to comparable, mechanism-dependent |
| Shock/impact tolerance | Lower (point contact more sensitive) | Higher (line contact distributes shock loading) |
| Cost | Lower | Significantly higher |
| Precision/repeatability | High | High |
| Typical application | General CNC axes, 3D printers, light robotics | Heavy presses, aerospace actuators, high-load/high-cycle industrial actuators |

### Illustration — Ball Recirculation Path vs. Planetary Roller Arrangement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Ball Screw Recirculation vs. Planetary Roller Screw (svg_diagram)</text>

<g>
<text x="150" y="55" text-anchor="middle" font-size="14" font-weight="bold">Ball Screw</text>
<line x1="70" y1="200" x2="230" y2="200" stroke="#555" stroke-width="10" stroke-linecap="round" />
<rect x="110" y="160" width="80" height="80" rx="10" fill="#dde8f5" stroke="#2b5d8a" stroke-width="2" />
<circle cx="120" cy="180" r="6" fill="#2b5d8a" />
<circle cx="135" cy="195" r="6" fill="#2b5d8a" />
<circle cx="150" cy="210" r="6" fill="#2b5d8a" />
<circle cx="165" cy="225" r="6" fill="#2b5d8a" />
<circle cx="180" cy="180" r="6" fill="#2b5d8a" />
<path d="M 120 180 Q 100 200 120 220" fill="none" stroke="#c0392b" stroke-width="1.5" stroke-dasharray="2,2" />
<text x="150" y="270" text-anchor="middle" font-size="11">Recirculating balls</text>
<text x="150" y="285" text-anchor="middle" font-size="11">(point contact)</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="14" font-weight="bold">Planetary Roller Screw</text>
<circle cx="480" cy="200" r="18" fill="#90a4ae" stroke="#333" />
<text x="480" y="205" text-anchor="middle" font-size="9" fill="#fff">Screw</text>
<circle cx="480" cy="155" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="518" cy="178" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="518" cy="222" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="480" cy="245" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="442" cy="222" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="442" cy="178" r="10" fill="#ffcc80" stroke="#a84300" />
<circle cx="480" cy="200" r="55" fill="none" stroke="#1a7a3c" stroke-width="2" stroke-dasharray="4,2" />
<text x="480" y="285" text-anchor="middle" font-size="11">Rollers orbit screw, synchronized</text>
<text x="480" y="300" text-anchor="middle" font-size="11">by ring gears (line contact)</text>
</g>
</svg>

### Design Selection Flow

```mermaid
flowchart TD
    A[Determine axial load, speed, and life requirements] --> B{High load capacity per diameter needed?}
    B -->|Yes| C[Select planetary roller screw: line contact, higher C rating]
    B -->|No| D[Select ball screw: point contact, lower cost, higher speed]
    C --> E[Verify DN speed limit and lubrication regime]
    D --> E
    E --> F{Backlash-free positioning required?}
    F -->|Yes| G[Specify preload: oversized element, double-nut, or lead-offset nut]
    F -->|No| H[Standard clearance nut acceptable]
    G --> I[Confirm overhauling behavior: specify holding brake if needed]
    H --> I
```

**Related Topics**

- Rolling-element bearing life (L10) methodology and Weibull reliability basis
- Hertzian contact stress theory (point vs. line contact)
- Self-locking and overhauling screw behavior (contrast with sliding Acme threads)
- Servo motor sizing and inertia matching for ball/roller screw axes
- DN value and critical speed (whirling) limits in long unsupported screw shafts
- Lubrication regimes for recirculating rolling-element linear actuators