## Spur Gears and Tooth Geometry

### Overview

Spur gears are the most fundamental and widely used gear type, characterized by teeth cut straight and parallel to the axis of rotation on a cylindrical gear body, transmitting motion and power between parallel shafts. Their tooth geometry is governed almost universally by the involute curve, a specific mathematical profile chosen for its favorable meshing, manufacturing, and load-transmission properties. This topic builds on the general vocabulary established under gear terminology and nomenclature (pitch diameter, module, addendum/dedendum, pressure angle), applying it specifically to spur gear tooth profile design.

### The Involute Curve

#### Definition and Generation

An involute is the curve traced by the end of a taut string as it is unwound from a circle (the base circle). In gear tooth design, the working flank profile of nearly all modern spur gear teeth follows this involute curve, generated relative to a base circle smaller than the pitch circle.

$$x = r_b (\cos\theta + \theta \sin\theta), \quad y = r_b (\sin\theta - \theta \cos\theta)$$

Where $r_b$ is the base circle radius and $\theta$ is the roll angle parameter (in radians) that traces the curve.

**Key Points**

- The base circle radius relates to the pitch circle radius and pressure angle by $r_b = r \cos\phi$, where $\phi$ is the pressure angle; a smaller pressure angle produces a base circle closer in size to the pitch circle, while a larger pressure angle produces a relatively smaller base circle.
- The involute profile is chosen because it satisfies the fundamental law of gearing: the common normal to the tooth profiles at any point of contact must always pass through a fixed point (the pitch point) on the line connecting the two gear centers, which ensures a constant instantaneous velocity ratio (conjugate action) throughout the meshing cycle regardless of minor variations in center distance.
- A practical manufacturing advantage of the involute form is that it permits center-distance tolerance in assembly (small variations in actual center distance from the nominal design value) without violating the constant-velocity-ratio requirement, since the involute geometry remains conjugate across a range of center distances — a property not shared by all theoretically possible conjugate tooth-profile curves.

#### Pressure Angle Standards

| Standard Pressure Angle | Characteristics |
| --- | --- |
| 14.5° (older/legacy standard) | Smoother, quieter engagement; weaker tooth root due to a more undercut, narrower tooth base; largely superseded in new designs |
| 20° (current common standard) | Stronger tooth root (wider base), higher load capacity, somewhat higher friction/noise characteristics than 14.5°; now the dominant standard for new gear designs |
| 25° (specialized/high-load applications) | Even stronger tooth base for heavy-load applications, at the cost of increased radial (separating) force between mating gears and generally reduced contact ratio |

[Inference] The specific pressure angle selected for a given application involves tradeoffs among noise, efficiency, tooth strength, and radial bearing load that are application-specific; while 20° is presented here as the current common default, the optimal choice for a particular design should be verified against the applicable gear design standard and the specific load/speed/noise requirements of that application.

### Diagram: Involute Curve Generation from Base Circle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<title>Involute Curve Generated from a Base Circle (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Involute Curve Generation (svg_diagram)</text>
<circle cx="320" cy="220" r="90" fill="none" stroke="#1a56db" stroke-width="2" />
<text x="360" y="140" font-size="11" fill="#1a56db" font-family="Arial">Base Circle</text>


<path d="M410,220 L440,205 L455,175 L455,140 L440,110 L410,95" fill="none" stroke="`#d64545`" stroke-width="2.5" />

<text x="460" y="120" font-size="11" fill="`#d64545`" font-family="Arial">Involute Curve</text>


<line x1="320" y1="130" x2="410" y2="95" stroke="#666" stroke-width="1" stroke-dasharray="3,2" />
<line x1="320" y1="220" x2="410" y2="220" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />
<text x="180" y="215" font-size="10" fill="#666" font-family="Arial">"Taut string" tangent lines</text>
<text x="180" y="230" font-size="10" fill="#666" font-family="Arial">unwinding from base circle</text>
<circle cx="320" cy="220" r="3" fill="#000" />
<text x="300" y="245" font-size="10" font-family="Arial">Center</text>
</svg>

### Contact Ratio

#### Definition and Significance

The contact ratio is the average number of tooth pairs in simultaneous contact as gears mesh, calculated as the ratio of the length of the line of action (path of contact) to the base pitch.

$$m_c = \frac{\text{length of line of action}}{p_b}$$

Where $p_b$ is the base pitch (circular pitch measured along the base circle).

**Key Points**

- A contact ratio greater than 1.0 is required for continuous, uninterrupted power transmission, since it indicates that at least one pair of teeth remains engaged at all times, even as another pair is entering or leaving contact.
- Higher contact ratios (typically in the 1.4-2.0 range for standard involute spur gears, though the specific achievable value depends on tooth proportions, pressure angle, and tooth count) generally distribute load across more simultaneously-engaged tooth pairs, which can reduce per-tooth loading and improve smoothness, though the specific numeric contact ratio achieved for any real gear pair should be calculated for that pair's actual geometry rather than assumed from a general range.
- Contact ratio and pressure angle are related design tradeoffs: a lower pressure angle generally supports a higher contact ratio (more overlapping engagement) at the cost of a weaker tooth root, illustrating the interconnected nature of these tooth geometry parameters rather than independent, freely-optimizable variables.

### Interference and Undercutting

#### Interference

Involute tooth interference occurs when the tip of one gear's tooth attempts to engage a portion of the mating gear's tooth flank that lies inside the base circle, where the involute curve does not exist and the tooth profile would have to be a non-conjugate (non-involute) curve, causing binding or excessive wear if not corrected.

#### Undercutting

When a gear is manufactured with a low tooth count (particularly pinions with a small number of teeth relative to the cutting tool's theoretical rack profile), the generating cutting process can remove material below the base circle at the tooth root to avoid theoretical interference, weakening the tooth by reducing its effective base width and root fillet strength.

**Key Points**

- The minimum tooth count to avoid undercutting for a given pressure angle and gear ratio is a standard, calculable threshold; for a 20° pressure angle full-depth involute system meshing with a rack (or a very large gear approximating a rack), the commonly cited minimum tooth count to avoid undercutting is 17 teeth, though this specific number is a special-case result of the standard full-depth 20° system meshing with an effectively infinite mating gear (a rack) and the precise minimum varies with actual mating gear tooth count, pressure angle, and any profile modification applied — so it should be calculated for the specific gear pair in question rather than treated as a universal fixed number for all 20° gears.
- Undercutting can be avoided or reduced through profile shifting (addendum modification), where the gear-cutting tool is deliberately offset from the standard theoretical position, at the cost of altering the resulting tooth's addendum, dedendum, and tip thickness from standard proportions.

### Diagram: Interference and Undercutting Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<title>Undercutting at the Tooth Root on a Low-Tooth-Count Pinion (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="Arial" font-weight="bold">Undercutting Comparison (svg_diagram)</text>

<path d="M140,80 L155,110 L162,160 L155,220 L125,220 L118,160 L125,110 Z" fill="#eef4ff" stroke="#000" stroke-width="2" />
<path d="M118,160 Q140,175 125,220" fill="none" stroke="#1a56db" stroke-width="1" />
<text x="80" y="250" font-size="10" font-family="Arial">Normal Fillet (adequate tooth count)</text>

<path d="M440,80 L455,110 L462,150 L440,190 L420,150 L425,110 Z" fill="#fff0f0" stroke="#000" stroke-width="2" />
<path d="M425,150 Q440,140 420,150" fill="none" stroke="#d64545" stroke-width="2" />
<text x="380" y="250" font-size="10" font-family="Arial">Undercut Root (low tooth count)</text>
<text x="385" y="265" font-size="9" fill="#d64545" font-family="Arial">Narrowed base, reduced strength</text>
<line x1="280" y1="150" x2="310" y2="150" stroke="#000" stroke-width="1" marker-end="url(#arrow2)" />
</svg>

### Tooth Strength Considerations

#### Lewis Bending Stress Equation (Foundational Reference)

A foundational, widely referenced (though simplified) formula for estimating bending stress at the tooth root, treating a gear tooth as a cantilever beam under load:

$$\sigma = \frac{F_t}{b \times m \times Y}$$

Where $\sigma$ is bending stress, $F_t$ is transmitted tangential force, $b$ is face width, $m$ is module, and $Y$ is the Lewis form factor (a dimensionless value dependent on tooth shape/tooth count, tabulated for standard tooth systems).

**Key Points**

- The Lewis equation is a foundational, historically significant model that provides a first-order estimate of bending stress; modern gear design practice (per AGMA or ISO standards) uses substantially more comprehensive formulas incorporating dynamic load factors, load distribution factors, size factors, and stress concentration factors beyond the basic Lewis form, so the Lewis equation alone should be treated as an introductory/estimating tool rather than a sufficient basis for final production gear design.
- [Inference] Whether a simplified Lewis-based estimate is adequate for a given design task versus requiring a full AGMA/ISO rating calculation depends on the criticality, load, speed, and required design life of the specific application, and should be determined according to the applicable engineering standard or organizational design practice for that context.

### Spur Gear Design Summary Workflow

```mermaid
flowchart TD
    A["Define Required Ratio,
Torque, and Speed"] --> B["Select Module/Diametral Pitch
and Pressure Angle
(per standard system)"]
    B --> C["Determine Tooth Counts
for Pinion and Gear
to Achieve Ratio"]
    C --> D{"Pinion Tooth Count
Below Undercut
Threshold?"}
    D -->|Yes| E["Apply Profile Shift
or Increase Tooth Count"]
    D -->|No| F["Calculate Pitch Diameters
and Center Distance"]
    E --> F
    F --> G["Verify Contact Ratio
> 1.0 (Preferably with Margin)"]
    G --> H["Perform Bending and
Contact Stress Analysis
(Lewis and/or AGMA/ISO Method)"]
    H --> I{"Stress Within
Allowable Limits
for Material/Life?"}
    I -->|No| J["Increase Module, Face Width,
or Change Material/Heat Treatment"]
    I -->|Yes| K["Finalize Spur Gear
Specification"]
    J --> H
```

### Advantages and Limitations of Spur Gears

| Aspect | Characteristic |
| --- | --- |
| Manufacturing | Relatively simple to manufacture and inspect compared to helical or bevel gears; widely available from standard catalogs |
| Efficiency | Generally high mechanical efficiency due to pure rolling/sliding contact without the added axial-thrust-related losses present in helical gears |
| Noise/vibration | Higher noise and vibration at a given speed/load compared to helical gears, since spur gear teeth engage and disengage across their full face width simultaneously rather than progressively |
| Axial thrust | None generated by tooth engagement itself (unlike helical gears), simplifying bearing selection |
| Speed limitation | [Inference] Generally considered less suitable than helical gears for very high-speed applications due to the abrupt, full-face tooth engagement pattern, though the specific maximum recommended speed for a given spur gear design depends on tooth accuracy grade, lubrication, and dynamic load factors particular to that gear, and should be verified against the applicable design standard rather than assumed as a fixed universal speed ceiling |

**Related Topics**

- Gear Terminology and Nomenclature
- Helical Gears and Axial Thrust Considerations
- Gear Train Configurations (Simple, Compound, Planetary)
- AGMA/ISO Gear Rating Standards and Stress Analysis
- Profile Shifting and Addendum Modification Techniques
- Gear Material Selection and Heat Treatment