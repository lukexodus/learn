## Sliding contact bearing design


### Overview

Sliding contact bearings (also called plain bearings or journal bearings) support a rotating or reciprocating shaft through a conforming sliding surface rather than through discrete rolling elements (the subject of rolling-element/anti-friction bearing design). Design of a sliding contact bearing centers on managing the **lubrication regime** at the shaft-bushing interface, since the friction, wear, and load capacity of the bearing depend fundamentally on whether the surfaces are separated by a full fluid film, a partial film, or are in direct boundary contact.

### Lubrication Regimes

Sliding bearings operate in one of three broadly recognized lubrication regimes, distinguished by the **Stribeck curve** relating friction coefficient to a dimensionless bearing parameter:

- **Boundary lubrication:** at low speed, high load, or low viscosity, the lubricant film is too thin to fully separate the surfaces; asperity (surface roughness peak) contact dominates, friction is relatively high and wear-prone, and performance depends heavily on boundary additives and surface finish rather than fluid mechanics.
- **Mixed (partial) lubrication:** an intermediate regime where load is shared between a partial fluid film and residual asperity contact; friction decreases as speed increases through this regime.
- **Full-film (hydrodynamic) lubrication:** at sufficiently high relative sliding speed, the lubricant is drawn into the converging wedge between shaft and bushing, generating hydrodynamic pressure sufficient to fully separate the surfaces — friction drops to a minimum governed purely by viscous shear of the lubricant film, and (ideally) no asperity contact or wear occurs.

**Sommerfeld number** is the standard dimensionless bearing parameter used to characterize where a given bearing operates on the Stribeck curve:

$$S = \left(\frac{r}{c}\right)^2 \frac{\mu N}{P}$$

where $r$ is the shaft radius, $c$ is the radial clearance between shaft and bushing, $\mu$ is the lubricant's absolute viscosity, $N$ is the rotational speed (rev/s), and $P$ is the unit load (load per projected bearing area, $P = W/(Ld)$ for a bearing of length $L$ and diameter $d$ under load $W$).

[Inference] A higher Sommerfeld number generally corresponds to lighter loading and/or higher speed and/or higher viscosity, pushing the bearing toward the full-film hydrodynamic regime, while a low Sommerfeld number indicates conditions favoring boundary or mixed lubrication; the specific numeric threshold separating these regimes is bearing-geometry- and surface-finish-dependent, so the Sommerfeld number is best used as a comparative design parameter (checking against experimentally-derived design charts for the specific bearing type) rather than a single universal transition value.

### Hydrodynamic Journal Bearing Theory

**Physical mechanism:** as the shaft rotates within a bushing with radial clearance $c$, it does not run concentric with the bushing bore under load — it shifts to an eccentric position, dragging lubricant into a converging wedge-shaped gap on the loaded side. This wedge action generates hydrodynamic pressure (governed by the **Reynolds equation** for thin-film lubrication) sufficient to support the applied load without metal-to-metal contact, provided sufficient speed and lubricant supply are maintained.

**Reynolds equation (simplified 1-D form, infinitely long bearing approximation):**

$$\frac{d}{dx}\left(h^3 \frac{dp}{dx}\right) = 6\mu U \frac{dh}{dx}$$

where $h$ is the local film thickness, $p$ is the local film pressure, $U$ is the surface sliding velocity, and $x$ is the circumferential coordinate. This is the governing differential equation from which load capacity, minimum film thickness, and friction torque are derived for a given bearing geometry, typically solved via closed-form approximations (e.g., the Sommerfeld solution for an infinitely long or infinitely short bearing) or numerically for finite-length bearings.

**Eccentricity ratio:**

$$\epsilon = \frac{e}{c}$$

where $e$ is the actual eccentricity (distance between shaft center and bushing center under load) and $c$ is the radial clearance. As load increases (or speed decreases, or viscosity decreases), $\epsilon$ increases toward 1 (shaft approaching the bushing wall), while $\epsilon \to 0$ represents the shaft running concentric (very light load or very high speed/viscosity).

**Minimum film thickness:**

$$h_{\min} = c(1 - \epsilon)$$

This is the single most safety-critical design output of hydrodynamic bearing analysis: $h_{\min}$ must remain comfortably above the combined surface roughness of shaft and bushing (accounting for manufacturing tolerance and thermal/deflection effects) to avoid asperity contact and wear. Design charts (commonly Raimondi-Boyd charts in machine design references) relate Sommerfeld number to $h_{\min}/c$, friction variable, and other performance parameters for standard bearing length-to-diameter ($L/d$) ratios.

### Bearing Design Parameters and Selection

**Unit load (bearing pressure):**

$$P = \frac{W}{Ld}$$

Unit load must be kept below a material-specific allowable value (dependent on bushing material — babbitt, bronze, polymer, etc.) to avoid excessive local stress and film breakdown.

**Length-to-diameter ratio ($L/d$):** typical journal bearing designs use $L/d$ in the range of roughly 0.5 to 1.5. [Inference] A shorter bearing ($L/d < 1$) allows more end-leakage of lubricant, which reduces load capacity somewhat but improves cooling (fresh lubricant flow) and reduces sensitivity to shaft misalignment; a longer bearing ($L/d$ closer to or above 1) increases load capacity for a given diameter but is more sensitive to misalignment-induced edge loading, which is why the specific ratio chosen in practice reflects a trade-off tuned to the application's misalignment tolerance and cooling needs rather than a single universally optimal value.

**Clearance ratio ($c/r$):** typically on the order of 0.001 to 0.002 (i.e., radial clearance of roughly 0.1%–0.2% of shaft radius) for general machinery journal bearings. Too little clearance risks seizure from thermal expansion; too much clearance reduces hydrodynamic pressure generation and increases vibration/instability risk (including the well-known **oil whirl/whip** self-excited vibration phenomenon that can occur in lightly loaded, high-speed journal bearings with excessive clearance).

### Bushing Materials

- **Babbitt (white metal) alloys:** tin- or lead-based, excellent conformability and embeddability (able to absorb small hard particles without scoring the shaft) and good compatibility (resistance to seizure) with steel shafts, but relatively low load capacity and fatigue strength — commonly used as a thin lining bonded to a stronger steel or bronze backing shell rather than as a solid bearing material.
- **Bronze alloys:** higher load capacity and fatigue strength than babbitt, moderate embeddability, widely used for general-purpose bushings, often with oil-impregnated (sintered, self-lubricating) variants for maintenance-reduced applications.
- **Polymer bearings (PTFE-lined, acetal, nylon):** low friction, often capable of dry or boundary-lubricated operation (some designs require no external lubricant at all), lower load and temperature capacity than metallic bushings but valued for corrosion resistance and maintenance-free operation in light-duty applications.

### Worked Example — Journal Bearing Sizing Check

A journal bearing supports $W = 5{,}000\text{ N}$ radial load, shaft diameter $d = 50\text{ mm}$, bearing length $L = 40\text{ mm}$ (giving $L/d = 0.8$), rotating at $N = 1{,}800\text{ rpm} = 30\text{ rev/s}$, lubricated with an oil of absolute viscosity $\mu = 0.020\text{ Pa·s}$, and radial clearance $c = 0.05\text{ mm}$ ($r = 25\text{ mm}$, so $c/r = 0.002$).

**Step 1 — Unit load:**

$$P = \frac{5{,}000}{(0.040)(0.050)} = \frac{5{,}000}{0.002} = 2{,}500{,}000\text{ Pa} = 2.5\text{ MPa}$$

**Step 2 — Sommerfeld number:**

$$S = \left(\frac{r}{c}\right)^2\frac{\mu N}{P} = \left(\frac{0.025}{0.00005}\right)^2 \times \frac{(0.020)(30)}{2{,}500{,}000}$$



$$= (500)^2 \times \frac{0.60}{2{,}500{,}000} = 250{,}000 \times 2.4\times10^{-7} = 0.060$$

**Step 3 — Interpretation:** [Inference] A Sommerfeld number of approximately 0.06 at this $L/d = 0.8$ would be cross-referenced against a Raimondi-Boyd design chart (or equivalent finite-bearing solution) for this specific $L/d$ ratio to read off the corresponding minimum film thickness ratio $h_{\min}/c$ and friction variable; without consulting the specific chart, this value alone does not confirm adequate film thickness; a full check requires comparing the resulting $h_{\min}$ against the combined shaft/bushing surface roughness with appropriate margin, which is chart-dependent and should not be estimated from the Sommerfeld number in isolation.

### Comparison — Sliding vs. Rolling-Element Bearings (Context)

| Feature | Sliding Contact Bearing | Rolling-Element Bearing |
| --- | --- | --- |
| Friction at startup | Higher (boundary lubrication until film establishes) | Lower (rolling friction dominant even at low speed) |
| Friction at design speed (full-film) | Very low (viscous shear only) | Low (rolling friction) |
| Load capacity per size | High for large, slow, continuously-running shafts | High for compact, moderate-speed applications |
| Shock/vibration tolerance | Good (damping from oil film) | Lower (point/line contact more sensitive to shock) |
| Maintenance | Requires reliable lubrication supply/monitoring | Often sealed/greased-for-life in smaller sizes |
| Typical application | Large turbines, engine crankshafts, heavy rotating machinery | General machinery, motors, gearboxes, most compact rotating equipment |

### Illustration — Hydrodynamic Wedge and Eccentricity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="26" text-anchor="middle" font-size="17" font-weight="bold">Hydrodynamic Journal Bearing Eccentricity (svg_diagram)</text>
<circle cx="320" cy="190" r="110" fill="#eceff1" stroke="#333" stroke-width="2" />
<circle cx="290" cy="210" r="80" fill="#ffcc80" stroke="#a84300" stroke-width="2" />
<line x1="320" y1="190" x2="290" y2="210" stroke="#c0392b" stroke-width="2" stroke-dasharray="3,2" />
<text x="300" y="185" font-size="11" fill="#c0392b">e (eccentricity)</text>
<circle cx="320" cy="190" r="3" fill="#333" />
<circle cx="290" cy="210" r="3" fill="#333" />
<text x="320" y="175" text-anchor="middle" font-size="10">bushing center</text>
<text x="290" y="315" text-anchor="middle" font-size="10">shaft center</text>
<path d="M 210 210 Q 230 250 290 290" fill="none" stroke="#2b5d8a" stroke-width="3" />
<text x="230" y="260" font-size="11" fill="#2b5d8a">converging wedge (thick film → h_min)</text>
<line x1="200" y1="150" x2="230" y2="150" stroke="#333" stroke-width="2" marker-end="url(#jarr1)" />
<text x="205" y="140" font-size="10">shaft rotation</text>
</svg>

### Bearing Design Process Flow

```mermaid
flowchart TD
    A[Determine load W, speed N, shaft diameter d] --> B[Select L/d ratio and clearance ratio c/r]
    B --> C[Compute unit load P = W / (L d)]
    C --> D[Select lubricant viscosity mu for operating temperature]
    D --> E[Compute Sommerfeld number S]
    E --> F[Consult design chart for L/d: obtain h_min/c, friction variable]
    F --> G{h_min exceeds combined surface roughness with margin?}
    G -->|No| H[Increase clearance, reduce load, increase speed, or increase viscosity]
    H --> C
    G -->|Yes| I[Verify unit load P below bushing material allowable]
    I --> J{P within material limit?}
    J -->|No| K[Increase bearing L or d, or change bushing material]
    K --> C
    J -->|Yes| L[Finalize bearing design, specify lubrication supply system]
```

**Related Topics**

- Reynolds equation derivation and finite-bearing numerical solutions
- Raimondi-Boyd design chart methodology and application
- Oil whirl and oil whip self-excited vibration in journal bearings
- Bushing material selection (babbitt, bronze, polymer) and embeddability
- Lubricant viscosity-temperature relationships and viscosity grade selection
- Rolling-element (anti-friction) bearing design and life rating