## Undercutting in Gear Manufacturing

### Overview

Undercutting is the removal of material at the root of a gear tooth, below the theoretical base circle, that occurs when a generating-type cutter (rack cutter, hob, or shaper cutter) produces a tooth on a pinion whose tooth count falls below the geometric minimum required to avoid interference. It is the physical, manufacturing-side manifestation of the interference condition: where interference describes the geometric impossibility of valid involute contact beyond the interference points, undercutting describes what the cutting tool actually does to the workpiece to avoid violating that geometry during the generating motion itself.

### Mechanism of Undercutting During Generation

**Key Points**

- Generating processes (hobbing, rack-cutter shaping, and gear shaping with a pinion-type cutter) produce the involute tooth profile through a simulated meshing action between the cutter and the workpiece blank, rather than by tracing a fixed profile directly.
- If the workpiece (pinion) has too few teeth for the pressure angle in use, the cutter's addendum (tip) sweeps through a region of the workpiece that lies inside the pinion's base circle during this simulated meshing motion.
- Because the involute curve does not exist inside the base circle, the cutter cannot generate a true involute there; instead, the cutter tip physically carves away material at the tooth root as it passes through, leaving a concave, scooped-out region below the base circle.
- This process is self-limiting in a specific sense: the cutter removes exactly the material that *would* have caused interference had the tooth been generated without undercutting, so the resulting tooth is geometrically interference-free when meshed with its intended mating gear — but at the cost of a weakened and shortened tooth root profile.

### Consequences of Undercutting

**Reduced bending strength.** The undercut removes material precisely at the tooth root fillet, which is already the location of peak bending stress concentration in a loaded gear tooth. This combination of reduced material cross-section and geometry change at the highest-stress location makes undercut teeth measurably weaker in bending than equivalent non-undercut teeth. Gear design standards (e.g., AGMA methods) account for this through a geometry factor that decreases for undercut tooth forms, directly lowering the calculated allowable bending load.

**Shortened usable involute profile.** The undercut truncates the flank's valid involute curve above the point where it would otherwise continue to the theoretical base circle. This reduces the effective length of contact available on that flank, which can reduce the actual contact ratio achieved in service relative to the theoretical value computed from full-depth, non-undercut assumptions.

**Increased dynamic loading risk.** [Inference] A shortened, weakened root fillet combined with reduced contact ratio is generally understood to make undercut gears more susceptible to root fatigue cracking under repeated or shock loading, though the magnitude of this effect depends on the severity of the undercut, material, and load spectrum rather than following a single universal derating factor.

**No functional interference in service.** It is worth noting explicitly that an undercut gear, once manufactured, does *not* exhibit interference when run with its intended mating gear — the undercutting process is precisely what prevents that interference from occurring physically. The trade-off is entirely in strength and contact ratio, not in whether the gears will turn.

### Undercutting Threshold

The minimum tooth count to avoid undercutting is the same minimum tooth count that avoids interference, since undercutting is the direct manufacturing response to an interference condition (see interference and its avoidance):

$$N_{min} = \frac{2}{\sin^2\phi} \quad \text{(pinion generated against a rack-type cutter, standard full-depth addendum } a=m\text{)}$$

For standard $20°$ pressure angle: $N_{min} \approx 17.1$, rounded to $18$ teeth in common practice. For $14.5°$: $N_{min} \approx 32$ teeth. Tooth counts below these thresholds will be undercut if generated with a standard rack-type or hob cutter at standard addendum.

**Degree of undercut vs. tooth count.** [Inference] The severity of undercutting is generally understood to increase progressively as tooth count drops further below $N_{min}$, rather than appearing as an on/off condition exactly at the threshold — a pinion with, say, 10 teeth at $20°$ pressure angle will show substantially more root material removed than one with 16 teeth, though the precise depth-versus-tooth-count relationship depends on cutter addendum and pressure angle and is typically evaluated numerically or graphically rather than via a single closed-form severity metric.

### Cutting Process Sensitivity

- **Hobbing and rack-generation (form-cutting via simulated rack meshing):** Most susceptible to undercutting, since the cutting edge geometry directly mimics an infinite-radius mating gear (a rack), which is the most severe interference case.
- **Pinion-type shaper cutters:** Undercutting still occurs but the threshold and severity differ somewhat from rack-type generation, since the cutter itself has a finite (rather than infinite) radius, shifting the effective interference condition. [Inference] Shaper-cutter generation is generally considered to permit slightly lower tooth counts before undercutting becomes severe compared to rack-type generation, though the improvement is modest rather than eliminating the underlying interference geometry.
- **Form (non-generating) cutting:** Because form cutting does not simulate meshing action, it does not undercut in the same geometric sense — but a form cutter designed to approximate a true involute for a low tooth count will itself have been shaped with knowledge of the target tooth count's proportions, and is a separate manufacturing method from generation-based undercutting.

### Avoidance and Mitigation in Manufacturing

1. **Specify tooth count at or above $N_{min}$** for the intended pressure angle — the most direct avoidance, addressed at the design stage rather than the manufacturing stage.
2. **Apply positive profile shift (addendum modification)** on the cutter/workpiece relationship — shifting the cutter outward from the blank axis moves the generating action's effective pitch line away from the interference zone, eliminating undercutting without changing tooth count. This is the most common practical correction in modern gear manufacturing for low-tooth-count pinions.
3. **Increase pressure angle** at the design stage, since higher $\phi$ raises $\sin\phi$ and lowers $N_{min}$ — a design-side fix that manufacturing then simply executes.
4. **Use a stub-tooth proportion system** with reduced cutter addendum — reduces how far the cutter tip can penetrate toward the base circle, at the cost of reduced whole depth and contact ratio.
5. **Verify via generation simulation or CMM inspection** — modern gear-design software can simulate the hobbing/generating process for a given tooth count, module, and pressure angle to confirm whether undercutting will occur before cutting, and root-form inspection after cutting confirms the actual profile produced.

### Worked Example

Given: A pinion with $N_1 = 12$ teeth is to be hobbed at standard $20°$ pressure angle, full-depth ($a = m$) proportions.

- $N_{min} = \dfrac{2}{\sin^2(20°)} \approx 17.1$
- Since $12 < 17.1$, undercutting **will occur** if the pinion is hobbed without profile shift.

Minimum profile shift coefficient to eliminate undercutting (rack-type generation, standard formula):

$$x_{min} = 1 - \frac{N_1\sin^2\phi}{2} = 1 - \frac{12 \times \sin^2(20°)}{2} \approx 1 - \frac{12 \times 0.1170}{2} \approx 1 - 0.702 = 0.298$$

**Output:** A profile shift coefficient of approximately $x = 0.30$ (i.e., the cutter is displaced outward by roughly $0.30m$ from the standard reference position) is required to just eliminate undercutting for a $12$-tooth pinion at $20°$ pressure angle. [Unverified] As with the interference-avoidance shift formula, this specific coefficient form is one of several conventions in use; the shift value should be confirmed against the governing standard (AGMA, DIN 3960/3992, or ISO 21771) before being applied to an actual manufacturing drawing, since sign conventions and reference addendum assumptions differ between them.

### Diagram: Undercut Tooth Root Profile

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Undercut vs. Standard Tooth Root (svg_diagram)</text>


<text x="170" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Standard (no undercut)</text>

<circle cx="170" cy="280" r="130" fill="none" stroke="`#2266cc`" stroke-width="1" stroke-dasharray="3,2" />

<text x="170" y="145" font-size="9" text-anchor="middle" font-family="sans-serif" fill="`#2266cc`">Base circle</text>

<path d="M 140,150 L 150,100 L 190,100 L 200,150 L 195,190 L 145,190 Z" fill="#e8eef5" stroke="#111" stroke-width="1.5" />
<text x="170" y="215" font-size="9" text-anchor="middle" font-family="sans-serif">Full fillet, root intact</text>


<text x="470" y="55" font-size="12" text-anchor="middle" font-family="sans-serif" font-weight="bold">Undercut (N below Nmin)</text>

<circle cx="470" cy="280" r="130" fill="none" stroke="`#cc4422`" stroke-width="1" stroke-dasharray="3,2" />

<text x="470" y="145" font-size="9" text-anchor="middle" font-family="sans-serif" fill="`#cc4422`">Base circle</text>

<path d="M 440,150 L 450,100 L 490,100 L 500,150 C 505,170 495,175 490,185 C 470,200 465,175 450,182 C 445,175 440,165 440,150 Z" fill="#f5e8e8" stroke="#cc0000" stroke-width="1.5" />
<text x="470" y="225" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#cc0000">Scooped root — material</text>
<text x="470" y="238" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#cc0000">removed below base circle</text>
<line x1="490" y1="185" x2="540" y2="200" stroke="#111" stroke-width="0.75" />
<text x="580" y="205" font-size="9" text-anchor="middle" font-family="sans-serif">Undercut notch</text>
</svg>

### Undercutting Response Flow

```mermaid
flowchart TD
    A[Specify pinion tooth count N1, module m, pressure angle phi] --> B[Compute Nmin = 2 / sin^2(phi)]
    B --> C{N1 >= Nmin?}
    C -->|Yes| D[Standard generation: no undercut expected]
    C -->|No| E[Undercut will occur with standard rack-type generation]
    E --> F[Compute minimum profile shift xmin = 1 - N1 sin^2(phi)/2]
    F --> G[Apply positive shift to cutter/workpiece setup]
    G --> H[Simulate or trial-cut generation with shift applied]
    H --> I{Undercut eliminated in simulation/trial?}
    I -->|Yes| J[Proceed to production with shifted profile]
    I -->|No| K[Re-evaluate: increase shift, increase phi, or increase N1]
```

**Conclusion**

Undercutting is the tooling-side consequence of gear tooth interference, arising whenever a generating cutter is forced to remove root material to avoid producing a geometrically invalid profile on a low-tooth-count pinion; while it prevents functional interference in service, it does so by weakening the tooth root and shortening the usable flank profile, making profile shift, increased pressure angle, or increased tooth count the standard manufacturing-stage remedies.

**Related Topics**

- Interference and its avoidance (the geometric root cause of undercutting)
- Profile shift (addendum modification) coefficient conventions across AGMA, DIN, and ISO
- AGMA geometry factor $J$ and its dependence on root fillet form
- Hobbing vs. shaping vs. form-cutting process differences in generated tooth roots
- Root fillet fatigue and stress concentration factor determination