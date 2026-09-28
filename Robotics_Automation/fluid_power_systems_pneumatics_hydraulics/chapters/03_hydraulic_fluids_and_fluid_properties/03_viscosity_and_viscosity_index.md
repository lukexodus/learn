## Viscosity and Viscosity Index


### Definition of Viscosity

Viscosity is a fluid's resistance to shear deformation, or, more intuitively, its internal resistance to flow. In hydraulic fluid engineering, viscosity is arguably the single most important physical property, since it directly governs — often in competing directions — lubrication film strength, internal leakage past component clearances, pumping efficiency, and heat generation throughout the circuit, as established in the earlier discussion of hydraulic fluid functions.

**Dynamic Viscosity**

Dynamic (absolute) viscosity, denoted $\mu$, relates shear stress to shear rate in a fluid:

$$\tau = \mu \frac{dv}{dy}$$

where $\tau$ is shear stress, and $dv/dy$ is the velocity gradient perpendicular to the direction of flow. The SI unit of dynamic viscosity is the pascal-second (Pa·s), though the centipoise (cP) remains widely used in industry practice, where $1 \text{ cP} = 1 \text{ mPa·s} = 0.001 \text{ Pa·s}$.

**Kinematic Viscosity**

Kinematic viscosity, denoted $\nu$, is dynamic viscosity divided by fluid density:

$$\nu = \frac{\mu}{\rho}$$

The SI unit is $\text{m}^2/\text{s}$, though the centistoke (cSt) is the near-universal practical unit in hydraulic fluid specification, where $1 \text{ cSt} = 1 \text{ mm}^2/\text{s}$. Kinematic viscosity is the value most commonly quoted on hydraulic fluid datasheets and is the basis for the ISO viscosity grading system.

### The Role of Viscosity in System Performance

Viscosity sits at the center of several competing performance requirements, meaning correct viscosity selection is always a balance rather than a simple "more is better" or "less is better" choice:

- **Too low viscosity**: increased internal leakage past pump, valve, and cylinder clearances (reducing volumetric efficiency), inadequate lubricating film thickness (accelerating wear), and potential cavitation risk at pump inlet under certain conditions.
- **Too high viscosity**: increased pumping power requirement and friction losses, sluggish valve response, poor cold-start flow characteristics, increased risk of cavitation at pump inlet due to restricted suction flow, and elevated heat generation from internal friction.

This is why hydraulic system designers specify a target viscosity range (rather than a single value) appropriate to the specific pump type, operating pressure, and expected ambient/operating temperature range of the application.

### Temperature Dependence of Viscosity

A defining characteristic of all hydraulic fluids is that viscosity decreases as temperature increases — fluids flow more easily when warm and more sluggishly when cold. This relationship is nonlinear and is commonly modeled using the **Walther equation** (the basis of the ASTM D341 viscosity-temperature charts widely used in industry):

$$\log_{10}\log_{10}(\nu + 0.7) = A - B\log_{10}(T)$$

where $A$ and $B$ are fluid-specific constants and $T$ is absolute temperature. In practice, engineers rarely apply this equation directly, instead using ASTM D341 viscosity-temperature charts or manufacturer-supplied viscosity-vs-temperature curves to determine expected viscosity across the anticipated operating temperature range of the application.

### Viscosity Index: Quantifying Temperature Sensitivity

The **Viscosity Index (VI)** is a dimensionless, empirically defined number that quantifies how much a fluid's viscosity changes with temperature — specifically, how resistant the fluid is to viscosity change across a temperature range. A **higher VI indicates a more temperature-stable fluid** (viscosity changes less across a given temperature swing), while a **lower VI indicates a fluid whose viscosity changes more dramatically** with temperature.

**Historical and Standard Basis**

The VI scale was established (originally via ASTM D2270, itself building on earlier work referencing Pennsylvania crude oils as the high-VI reference and Gulf Coast crude oils as the low-VI reference) by comparing a test fluid's viscosity change over a standard temperature interval (traditionally 100°F to 210°F, or the equivalent 40°C to 100°C in the modern standard) against two reference fluid series: one assigned $VI = 0$ (historically, naphthenic crude oils with strong viscosity-temperature dependence) and one assigned $VI = 100$ (historically, paraffinic crude oils with comparatively stable viscosity-temperature behavior).

Modern fluids, particularly those blended with viscosity index improver (VII) polymer additives, routinely exceed $VI = 100$, sometimes reaching VI values of 150 or higher in premium multi-grade and synthetic hydraulic fluids, reflecting improvements in refining and additive technology since the original scale was established.

**Practical Significance of VI**

- A **high-VI fluid** is preferred in applications experiencing wide ambient/operating temperature swings — notably mobile equipment (construction, agriculture) operating outdoors across seasonal temperature ranges, or any application with significant startup-to-operating-temperature variation — since it maintains more consistent lubrication, leakage, and pumping performance across that range.
- A **standard-VI fluid** may be entirely adequate, and more cost-effective, for indoor industrial equipment operating within a narrow, controlled ambient temperature range.

### ISO Viscosity Grade (ISO VG) System

Hydraulic fluids are commercially specified using the **ISO VG (Viscosity Grade)** system (per ISO 3448), which classifies fluids by their kinematic viscosity at a reference temperature of 40°C, expressed in centistokes (cSt). Each ISO VG number represents the midpoint of a viscosity range, with the fluid's actual viscosity permitted to fall within ±10% of that midpoint.

| ISO VG Grade | Viscosity at 40°C (cSt), midpoint | Typical Application Context |
| --- | --- | --- |
| ISO VG 22 | 22 | Low-temperature/cold-climate mobile hydraulics |
| ISO VG 32 | 32 | Common general industrial hydraulic systems |
| ISO VG 46 | 46 | Widely used general-purpose industrial/mobile grade |
| ISO VG 68 | 68 | Higher-load or elevated-temperature industrial applications |
| ISO VG 100 | 100 | Heavy industrial, high-temperature, or high-load applications |

[Inference: the specific ISO VG grade recommended for a given machine is always determined by the equipment/pump manufacturer's specification, based on pump type, operating pressure, and expected ambient temperature range — the table above shows typical general-purpose context rather than a substitute for manufacturer guidance.]

### Worked Example — Estimating Viscosity Change Impact

A hydraulic system uses an ISO VG 46 fluid with a Viscosity Index of 95. At 40°C, the fluid's kinematic viscosity is 46 cSt. Suppose an equivalent fluid formulated with VII additives to achieve VI = 150 is substituted, while maintaining the same 46 cSt reference viscosity at 40°C.

**Qualitative outcome**: At a low ambient startup temperature (e.g., 0°C), the standard VI = 95 fluid will exhibit a substantially higher viscosity (thicker, more sluggish flow) than the high-VI = 150 fluid, whose viscosity rises less steeply as temperature drops. Conversely, at a high operating temperature (e.g., 70°C), the standard-VI fluid's viscosity will drop more sharply (thinning further, worsening leakage and lubrication film strength) than the high-VI fluid's viscosity, which remains comparatively more stable.

[Inference: precise numerical viscosity values at other temperatures require either the fluid's specific ASTM D341 viscosity-temperature chart data or its VI-derived Walther equation constants; the example above illustrates the qualitative direction of the effect rather than a precise calculated value, since exact viscosity-temperature behavior is fluid-specific and generally obtained from manufacturer data rather than derived purely from the VI number alone.]

### Viscosity-Temperature Behavior by VI (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" font-family="Arial, sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Viscosity vs. Temperature by VI (svg_diagram)</text>
<line x1="80" y1="270" x2="680" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="270" x2="80" y2="50" stroke="#333" stroke-width="1.5" />
<text x="380" y="298" text-anchor="middle" font-size="12" fill="#333">Temperature →</text>
<text x="40" y="160" text-anchor="middle" font-size="12" fill="#333" transform="rotate(-90 40 160)">Viscosity →</text>
<path d="M 100,60 Q 300,100 400,180 Q 500,240 660,260" fill="none" stroke="#a53b3b" stroke-width="2.5" />
<text x="150" y="55" font-size="11" fill="#a53b3b" font-weight="bold">Low VI (steep drop)</text>
<path d="M 100,120 Q 300,150 400,190 Q 500,225 660,245" fill="none" stroke="#3b6ea5" stroke-width="2.5" />
<text x="150" y="105" font-size="11" fill="#3b6ea5" font-weight="bold">High VI (flatter curve)</text>
<line x1="380" y1="60" x2="380" y2="270" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<text x="380" y="285" text-anchor="middle" font-size="10" fill="#555">Reference: 40°C</text>
</svg>

### Viscosity Selection Logic Flow

```mermaid
flowchart TD
    A[Determine operating<br/>temperature range of application] --> B{Wide seasonal/ambient<br/>temperature swing?}
    B -->|Yes, e.g. mobile equipment| C[Select high-VI fluid<br/>VI greater than 130 typical]
    B -->|No, e.g. controlled indoor plant| D[Standard-VI fluid acceptable<br/>VI approximately 90-100]
    C --> E[Confirm ISO VG grade<br/>per pump manufacturer spec]
    D --> E
    E --> F[Verify viscosity at expected<br/>min and max operating temp<br/>via ASTM D341 chart or datasheet]
    F --> G{Within pump manufacturer's<br/>acceptable viscosity window?}
    G -->|Yes| H[Fluid selection confirmed]
    G -->|No| A
```

### Key Points

- Viscosity — expressed as dynamic viscosity ($\mu$, Pa·s or cP) or kinematic viscosity ($\nu$, m²/s or cSt) — governs the critical trade-off between lubrication/sealing performance and pumping efficiency/leakage in hydraulic systems.
- Viscosity always decreases with increasing temperature, a relationship modeled by the Walther equation and commonly referenced via ASTM D341 viscosity-temperature charts.
- Viscosity Index (VI) is a dimensionless number quantifying a fluid's resistance to viscosity change with temperature; higher VI means more stable viscosity across a temperature range, historically anchored to a 0–100 reference scale that modern additized fluids routinely exceed.
- High-VI fluids are preferred for mobile and outdoor equipment experiencing wide seasonal or operational temperature swings; standard-VI fluids are often adequate and more cost-effective for temperature-controlled indoor industrial applications.
- The ISO VG grading system (ISO 3448) classifies hydraulic fluids by kinematic viscosity at a 40°C reference point, with actual pump/manufacturer specifications — not the general table alone — determining the correct grade for a specific machine.

**Next Steps**

- ASTM D341 viscosity-temperature chart interpretation and application
- Viscosity index improver (VII) additive chemistry and shear stability considerations
- Pump manufacturer viscosity specification windows and cold-start startup procedures
- Fluid degradation effects on viscosity over service life (oxidation thickening, fuel/water dilution thinning)
- Relationship between viscosity and volumetric/mechanical efficiency in gear, vane, and piston pumps