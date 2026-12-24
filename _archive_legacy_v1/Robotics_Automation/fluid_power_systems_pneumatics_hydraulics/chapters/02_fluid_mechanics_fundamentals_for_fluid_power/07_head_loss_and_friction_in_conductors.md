## Head Loss and Friction in Conductors


### Physical Basis: Energy Dissipation in Real Flow

Head loss is the reduction in total mechanical energy (expressed as "head," in units of length) that occurs as real fluid flows through a conductor — pipe, hose, tube, or fitting — due to viscous friction and turbulent dissipation. It is the quantitative correction term that converts the idealized, lossless Bernoulli equation into the realistic **extended (engineering) Bernoulli equation**:

$$\frac{P_1}{\rho g} + \frac{v_1^2}{2g} + h_1 = \frac{P_2}{\rho g} + \frac{v_2^2}{2g} + h_2 + h_L$$

where $h_L$ represents the total head loss between points 1 and 2. Physically, this lost mechanical energy is converted into heat within the fluid — a direct reason why hydraulic systems with excessive flow velocity, undersized conductors, or poorly designed circuits run hotter than well-designed equivalents.

Head loss in fluid power circuits is conventionally divided into two categories: **major losses**, arising from distributed friction along straight lengths of conductor, and **minor losses**, arising from localized disturbances at fittings, bends, valves, and sudden area changes.

### Major Losses: The Darcy-Weisbach Equation

Major head loss along a straight run of pipe or hose is calculated using the Darcy-Weisbach equation:

$$h_L = f \times \frac{L}{D} \times \frac{v^2}{2g}$$

where:

- $f$ = dimensionless Darcy friction factor
- $L$ = length of the conductor
- $D$ = internal diameter of the conductor
- $v$ = average fluid velocity
- $g$ = gravitational acceleration

Expressed in pressure-drop form (multiplying through by $\rho g$), this becomes:

$$\Delta P = f \times \frac{L}{D} \times \frac{\rho v^2}{2}$$

This is the form most directly useful in hydraulic and pneumatic circuit analysis, since system designers typically work in pressure units rather than head (length) units.

### Determining the Friction Factor

The friction factor $f$ depends on the flow regime (per the Reynolds number) and, in turbulent flow, on the relative roughness of the conductor's inner wall.

**Laminar Flow**

For laminar flow ($Re < 2{,}000$), the friction factor has an exact analytical solution derived from the Hagen-Poiseuille equation:

$$f = \frac{64}{Re}$$

Substituting this into the Darcy-Weisbach equation and simplifying yields the Hagen-Poiseuille pressure drop relationship directly in terms of viscosity, a form often used directly for laminar hydraulic oil flow calculations:

$$\Delta P = \frac{128 \mu L Q}{\pi D^4}$$

This form is particularly useful because it shows explicitly that laminar pressure drop scales with the **fourth power of diameter in the denominator** — meaning even small reductions in conductor diameter produce dramatic increases in pressure loss, a key reason undersized hydraulic hose is disproportionately costly in wasted pump energy.

**Turbulent Flow**

For turbulent flow ($Re > 4{,}000$), no simple closed-form solution exists; the friction factor depends on both Reynolds number and relative roughness ($\varepsilon/D$, the ratio of the conductor's internal surface roughness to its diameter), and is generally obtained from:

- The **Colebrook equation** (implicit, requires iterative solution):

$$\frac{1}{\sqrt{f}} = -2 \log_{10}\left(\frac{\varepsilon/D}{3.7} + \frac{2.51}{Re\sqrt{f}}\right)$$

- The **Moody chart**, a graphical representation of the Colebrook relationship across a wide range of Reynolds numbers and relative roughness values, widely used for quick engineering estimation without iterative calculation.
- Explicit approximations (such as the Swamee-Jain equation), which avoid the need for iteration while closely matching Colebrook results across most practical ranges.

### Minor Losses: Fittings, Valves, and Bends

Minor losses occur at any point where flow direction, velocity, or cross-sectional area changes abruptly — elbows, tees, unions, valves, sudden expansions/contractions, and entrance/exit points. Despite the name, "minor" losses can in practice constitute a substantial fraction of total circuit head loss in hydraulic systems with many fittings and valves in a short conductor run, so the terminology should not be taken to imply these losses are always negligible.

Minor losses are calculated using empirically determined **loss coefficients** ($K$), specific to each fitting type and geometry:

$$h_{L,minor} = K \times \frac{v^2}{2g} \quad \text{or, in pressure terms:} \quad \Delta P_{minor} = K \times \frac{\rho v^2}{2}$$

Representative $K$ values commonly cited in engineering references include (approximate, geometry-dependent):

| Fitting Type | Typical K Value |
| --- | --- |
| 90° standard elbow | ~0.5–0.9 |
| 45° elbow | ~0.3–0.4 |
| Tee (flow through run) | ~0.2–0.4 |
| Tee (flow through branch) | ~1.0–1.5 |
| Gate valve (fully open) | ~0.1–0.2 |
| Globe valve (fully open) | ~4–10 |
| Sudden contraction | ~0.3–0.5 (depends on area ratio) |
| Sudden expansion | ~depends strongly on area ratio |

[Inference: loss coefficient values vary meaningfully by manufacturer, exact fitting geometry, and surface finish; the ranges shown are representative engineering-reference figures rather than universal fixed constants, and manufacturer-specific $C_v$/$K_v$ flow coefficients should be used where precision matters.]

For a circuit containing multiple fittings, total minor loss is the sum of the individual fitting losses (an application of the same superposition logic used for major losses along multiple pipe segments):

$$h_{L,minor,total} = \sum K_i \times \frac{v_i^2}{2g}$$

### Total Head Loss in a Circuit

The total head loss between two points in a real fluid power circuit is the sum of all major and minor losses along the path:

$$h_{L,total} = \sum_{segments} \left(f \frac{L}{D} \frac{v^2}{2g}\right) + \sum_{fittings} \left(K \frac{v^2}{2g}\right)$$

This total loss directly determines the required pump output pressure (in hydraulics) or compressor output pressure (in pneumatics): the pump/compressor must supply enough pressure to overcome both the useful work done at the actuator and the parasitic pressure loss consumed by the circuit's conductors and fittings.

### Worked Example — Combined Major and Minor Loss Calculation

Hydraulic oil ($\rho = 870 \text{ kg/m}^3$, $\nu = 46 \times 10^{-6} \text{ m}^2/\text{s}$) flows at $Q = 60 \text{ L/min}$ through a pressure line of internal diameter $D = 0.019 \text{ m}$, length $L = 8 \text{ m}$, containing two 90° elbows ($K = 0.75$ each).

**Step 1 — Calculate velocity:**

$$A = \frac{\pi (0.019)^2}{4} = 2.835 \times 10^{-4} \text{ m}^2$$



$$Q = 60 \text{ L/min} = 1.0 \times 10^{-3} \text{ m}^3/\text{s}$$



$$v = \frac{Q}{A} = \frac{1.0 \times 10^{-3}}{2.835 \times 10^{-4}} \approx 3.53 \text{ m/s}$$

**Step 2 — Calculate Reynolds number and confirm regime:**

$$Re = \frac{vD}{\nu} = \frac{3.53 \times 0.019}{46 \times 10^{-6}} \approx 1{,}458$$

Since $Re < 2{,}000$, flow is laminar, so $f = 64/Re = 64/1458 \approx 0.0439$.

**Step 3 — Calculate major (friction) pressure loss:**

$$\Delta P_{major} = f \times \frac{L}{D} \times \frac{\rho v^2}{2} = 0.0439 \times \frac{8}{0.019} \times \frac{870 \times 3.53^2}{2}$$



$$= 0.0439 \times 421.05 \times 5{,}430.4 \approx 100{,}370 \text{ Pa} \approx 1.004 \text{ bar}$$

**Step 4 — Calculate minor (fitting) pressure loss for both elbows:**

$$\Delta P_{minor} = 2K \times \frac{\rho v^2}{2} = 2 \times 0.75 \times \frac{870 \times 3.53^2}{2} = 1.5 \times 5{,}430.4 \approx 8{,}146 \text{ Pa} \approx 0.081 \text{ bar}$$

**Step 5 — Calculate total head loss (pressure form):**

$$\Delta P_{total} = \Delta P_{major} + \Delta P_{minor} \approx 1.004 + 0.081 = 1.085 \text{ bar}$$

This total represents the pressure the pump must supply purely to overcome friction in this section — pressure available to do useful work at the actuator is the pump output pressure minus this and all other circuit losses.

### Head Loss Components in a Circuit (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 280" font-family="Arial, sans-serif">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Head Loss Along a Hydraulic Circuit (svg_diagram)</text>
<line x1="40" y1="150" x2="300" y2="150" stroke="#3b6ea5" stroke-width="10" />
<text x="170" y="130" text-anchor="middle" font-size="11" fill="#1a1a1a">Straight run — major loss</text>
<text x="170" y="185" text-anchor="middle" font-size="11" fill="#1a3a5c">f · (L/D) · (v²/2g)</text>
<path d="M 300,150 Q 340,150 340,110 L 340,90" fill="none" stroke="#a53b3b" stroke-width="10" />
<text x="345" y="70" font-size="11" fill="#5c1a1a">Elbow — minor loss</text>
<text x="345" y="55" font-size="10" fill="#5c1a1a">K · (v²/2g)</text>
<line x1="340" y1="90" x2="340" y2="150" stroke="#3b6ea5" stroke-width="10" />
<line x1="340" y1="150" x2="600" y2="150" stroke="#3b6ea5" stroke-width="10" />
<text x="470" y="130" text-anchor="middle" font-size="11" fill="#1a1a1a">Straight run — major loss</text>
<rect x="600" y="130" width="60" height="40" fill="#cc9a3b" />
<text x="630" y="200" text-anchor="middle" font-size="11" fill="#5c4a1a">Valve — minor loss (K high)</text>

<text x="380" y="250" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1a1a1a`">Total loss = Σ major + Σ minor</text>

</svg>

### Head Loss Calculation Workflow

```mermaid
flowchart TD
    A[Determine flow rate Q<br/>and conductor geometry] --> B[Calculate velocity v = Q/A]
    B --> C[Calculate Reynolds number]
    C --> D{Flow regime?}
    D -->|Laminar| E[f = 64 / Re<br/>exact analytical]
    D -->|Turbulent| F[f from Colebrook eq.<br/>or Moody chart]
    E --> G[Major loss via Darcy-Weisbach<br/>per straight segment]
    F --> G
    A --> H[Identify all fittings<br/>elbows, tees, valves]
    H --> I[Apply K coefficient<br/>per fitting: minor loss]
    G --> J[Sum all major + minor losses<br/>= total head loss]
    I --> J
    J --> K[Determine required<br/>pump/compressor output pressure]
```

### Key Points

- Head loss represents mechanical energy dissipated as heat due to friction and turbulence in real (non-ideal) fluid flow, and is the correction term added to the ideal Bernoulli equation to model real circuit behavior.
- Major losses (distributed friction along straight conductor runs) are calculated via the Darcy-Weisbach equation, with the friction factor obtained analytically in laminar flow ($f = 64/Re$) or empirically (Colebrook equation/Moody chart) in turbulent flow.
- Minor losses (localized losses at fittings, valves, and bends) use empirically determined loss coefficients ($K$) specific to each fitting geometry, and despite the name can constitute a substantial share of total circuit loss.
- Laminar pressure drop scales with the fourth power of diameter in the denominator (Hagen-Poiseuille form), meaning small reductions in conductor diameter cause disproportionately large pressure loss increases.
- Total circuit head loss directly determines the additional pressure margin a pump or compressor must supply beyond the useful working pressure required at the actuator.

**Next Steps**

- Moody chart interpretation and the Swamee-Jain explicit friction factor approximation
- Manufacturer flow coefficient ($C_v$/$K_v$) specifications for valve pressure-drop sizing
- Cavitation risk analysis in suction-side head loss calculations
- System curve construction: combining pump performance curves with circuit head-loss curves
- Energy efficiency implications of head loss: heat generation and cooling system sizing