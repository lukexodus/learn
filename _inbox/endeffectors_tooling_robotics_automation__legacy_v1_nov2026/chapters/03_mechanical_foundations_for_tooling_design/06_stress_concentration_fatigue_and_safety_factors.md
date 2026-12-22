## Stress Concentration, Fatigue, and Safety Factors


### Purpose and Scope

End-effectors are loaded thousands to millions of times per day by grip forces, payload inertia, process reactions, and occasional collisions. Their geometry is full of local features (pin holes, cross-drilled ports, shoulder fillets, threads, keyways, weld toes, clamp edges) that raise local stress well above the nominal value. Most structural failures in tooling are fatigue cracks that start at one of these features, at stresses far below yield, after many load cycles. This reference covers three linked topics:

- **Stress concentration:** how geometry amplifies local stress, and how to quantify and reduce it.
- **Fatigue:** how cyclic stress initiates and grows cracks, and how to predict life or endurance.
- **Safety factors:** how to turn calculated stress and strength into a defensible design margin, including probabilistic and code-based approaches.

**Key Points**

- The theoretical stress concentration factor $K_t$ is a purely geometric ratio of peak to nominal stress. The fatigue notch factor $K_f \le K_t$ accounts for the material's notch sensitivity and is the value used in fatigue calculations.
- Ductile metals under static load tolerate stress concentrations by local yielding. Fatigue loading and brittle materials do not.
- Fatigue strength depends on the alternating stress, the mean stress, the surface condition, the size, the load type, the temperature, the environment, and the required reliability. Each of these is quantified by a modification factor.
- Many materials, including all aluminum alloys, have no true endurance limit. Design to a stated fatigue strength at a stated cycle count.
- A safety factor is only meaningful together with the failure criterion, the load definition, and the strength definition it was computed from. Do not stack conservative assumptions without noting it.
- All formulas use a consistent unit set: N, mm, MPa ($1\ \text{MPa}=1\ \text{N/mm}^2$).

### Design Workflow

```mermaid
flowchart TD
    A[Define duty cycle and load spectrum] --> B[Compute nominal stresses at each critical section]
    B --> C[Identify stress raisers: holes, fillets, threads, welds, contacts]
    C --> D[Select Kt from charts, formulas, or FEA]
    D --> E[Convert Kt to Kf using notch sensitivity]
    E --> F[Compute corrected endurance limit with Marin factors]
    F --> G[Apply mean-stress criterion: Goodman, Gerber, ASME elliptic, Langer]
    G --> H[Compute nf, ny, and finite life if needed]
    H --> I{Margins meet required safety factors?}
    I -- No --> J[Reduce Kt, lower stress, improve surface, change material]
    J --> B
    I -- Yes --> K[Validate with FEA, strain gauges, and fatigue test]
    K --> L[Document assumptions, safety factors, and inspection plan]
```

### Stress Concentration

#### Definition and Nominal Stress

Nominal stress is the stress computed from elementary formulas as if the geometric feature were absent (or, for holes, using the net section). The theoretical stress concentration factor is the ratio of the peak local elastic stress to that nominal value:

$$K_t = \frac{\sigma_{max}}{\sigma_{nom}}, \qquad K_{ts} = \frac{\tau_{max}}{\tau_{nom}}$$

Elementary nominal stresses for each load type:

$$\sigma_{axial}=\frac{F}{A}, \qquad \sigma_{bend}=\frac{M\,c}{I}, \qquad \tau_{torsion}=\frac{T\,r}{J}$$

A separate $K_t$ applies to each load type (axial, bending, torsion), and each is defined against a specific nominal stress. Using a chart value with the wrong nominal-stress definition (gross section instead of net section, or outer fiber instead of mean) is a common source of error. Always confirm the basis the source uses.

#### Stress Flow and the Local Peak

Stress can be pictured as flow lines through the structure. A hole, notch, or abrupt change in section forces the lines to crowd together, and the local stress rises where they are closest. The peak is confined to a small region (St. Venant's principle), which is why a small crack-initiation site can control the life of a large part.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img">
<rect width="640" height="270" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Stress Flow Around a Circular Hole (svg_diagram)</text>
<rect x="120" y="60" width="400" height="160" fill="#f4f8fc" stroke="#444444" />
<path d="M120,75 C230,75 260,72 320,72 S410,75 520,75" fill="none" stroke="#1f77b4" stroke-width="2" />
<path d="M120,100 C230,100 255,88 320,88 S410,100 520,100" fill="none" stroke="#1f77b4" stroke-width="2" />
<path d="M120,125 C230,125 250,100 320,100 S410,125 520,125" fill="none" stroke="#1f77b4" stroke-width="2" />
<path d="M120,155 C230,155 250,180 320,180 S410,155 520,155" fill="none" stroke="#1f77b4" stroke-width="2" />
<path d="M120,180 C230,180 255,192 320,192 S410,180 520,180" fill="none" stroke="#1f77b4" stroke-width="2" />
<path d="M120,205 C230,205 260,208 320,208 S410,205 520,205" fill="none" stroke="#1f77b4" stroke-width="2" />
<circle cx="320" cy="140" r="30" fill="#ffffff" stroke="#444444" stroke-width="2" />
<circle cx="320" cy="110" r="5" fill="#c0392b" />
<circle cx="320" cy="170" r="5" fill="#c0392b" />
<line x1="118" y1="140" x2="62" y2="140" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowhead3)" />
<line x1="522" y1="140" x2="578" y2="140" stroke="#c0392b" stroke-width="3" marker-end="url(#arrowhead3)" />
<text x="62" y="128" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">σ nom</text>
<text x="536" y="128" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">σ nom</text>
<text x="320" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Red dots: peak stress at the hole edge, σ max = Kt · σ nom (Kt = 3 for a small hole in a wide plate)</text>
</svg>

#### Reference Values

Closed-form results exist for simple geometries. Most practical features use published charts (Peterson's Stress Concentration Factors is the standard reference), curve fits to those charts, or finite element analysis.

| Feature | Loading | $K_t$ | Basis and notes |
| --- | --- | --- | --- |
| Small circular hole in a wide plate | Uniaxial tension | 3.0 | Peak occurs on the hole edge perpendicular to the load |
| Same | Equal biaxial tension | 2.0 |  |
| Same | Pure shear | 4.0 | Peak is a tensile stress at 45° to the shear |
| Elliptical hole | Tension perpendicular to the long axis | $1 + 2a/b$ | $a$ = semi-axis perpendicular to load, $b$ = semi-axis parallel to load |
| Sharp notch or crack-like slot | Tension | $\approx 1 + 2\sqrt{a/\rho}$ | $a$ = notch depth, $\rho$ = tip radius; $K_t$ becomes very large as $\rho \to 0$ |
| Circular hole, finite width $w$ | Tension | $3.00 - 3.14\lambda + 3.667\lambda^2 - 1.527\lambda^3$ | $\lambda = d/w$; based on net-section stress $F/((w-d)t)$ |

Finite-width plate with a central hole, using the net-section stress:

| $d/w$ | 0.1 | 0.2 | 0.3 | 0.4 | 0.5 |
| --- | --- | --- | --- | --- | --- |
| $K_t$ (net section) | 2.72 | 2.51 | 2.35 | 2.23 | 2.16 |

First-estimate values for steel shafts (use before the geometry is finalized, and refine with charts or FEA):

| Feature | Bending | Torsion | Axial |
| --- | --- | --- | --- |
| Shoulder fillet, sharp ($r/d = 0.02$) | 2.7 | 2.2 | 3.0 |
| Shoulder fillet, well rounded ($r/d = 0.1$) | 1.7 | 1.5 | 1.9 |
| End-milled keyseat | 2.14 | 3.0 | n/a |
| Sled-runner keyseat | 1.7 | n/a | n/a |
| Retaining-ring groove | 5.0 | 3.0 | 5.0 |

A representative curve fit to published charts for a stepped round shaft in bending with $D/d = 1.5$ is $K_t \approx 0.93836\,(r/d)^{-0.25759}$. It gives about 2.57, 2.03, 1.70, and 1.42 for $r/d$ of 0.02, 0.05, 0.10, and 0.20. Confirm any fit against a current chart reference before final design.

Other features common in tooling:

- **Pin-loaded lugs and clevis holes:** $K_t$ is higher than for an open hole and depends on the pin fit and the load distribution. Use lug-specific charts (such as Peterson or ESDU data) or FEA.
- **Threaded holes and threads:** thread roots are strong stress raisers. Fatigue values for threaded fasteners are normally given directly as $K_f$ or as a fully corrected endurance limit (see the fasteners section below).
- **Intersecting bores (cross-drilled manifold ports):** these are high-$K_t$ sites. Blend the intersection with a radius and avoid sharp burrs.
- **Weld toes and roots:** local $K_t$ values are geometry-dependent and commonly large. Fatigue is normally assessed by the detail-category method (see the welds section).
- **Press fits and clamped hubs:** fretting at the interface reduces fatigue strength severely, and published fatigue strength reduction factors are commonly around 1.8 to 2.5 or higher [Inference: use test data for the actual interface and surface conditions].
- **Contact points:** locating pins, serrations, and tool-changer locking balls are governed by Hertz contact stress (subsurface and surface fatigue), not by $K_t$ as defined above.

#### Fatigue Notch Factor and Notch Sensitivity

Real materials are less sensitive to a notch than elastic theory predicts, because the stress gradient is steep and a finite volume of material must be stressed before a crack forms. The fatigue notch factor is:

$$K_f = 1 + q\,(K_t - 1), \qquad K_{fs} = 1 + q_s\,(K_{ts} - 1)$$

where $q$ is the notch sensitivity ($0 \le q \le 1$). Neuber's form is:

$$q = \frac{1}{1 + \sqrt{a}/\sqrt{r}}$$

where $r$ is the notch radius in mm and $\sqrt{a}$ is the Neuber constant in $\sqrt{\text{mm}}$. For steels, with $S_{ut}$ in MPa:

$$\sqrt{a}_{\,bend/axial} = 1.24 - 2.25\times10^{-3}S_{ut} + 1.60\times10^{-6}S_{ut}^2 - 4.11\times10^{-10}S_{ut}^3$$



$$\sqrt{a}_{\,torsion} = 0.958 - 1.83\times10^{-3}S_{ut} + 1.43\times10^{-6}S_{ut}^2 - 4.11\times10^{-10}S_{ut}^3$$

These cubic fits involve large cancelling terms, so keep several decimal places in the coefficients. For $S_{ut}=600$ MPa, $\sqrt{a}\approx0.377\ \sqrt{\text{mm}}$.

Behavior to remember:

- $q \to 1$ as the notch radius grows, so large radii give $K_f \approx K_t$. Very small radii give $q \to 0$, but only to a point, because sharp notches behave like cracks.
- Higher-strength steels are more notch-sensitive (larger $q$ at a given radius).
- A common simplification for cast irons is $q \approx 0.2$ for all notches, because of their internal flaws and graphite structure.
- Aluminum, titanium, printed metals, and composites need published or tested notch data. High-strength aluminum and titanium alloys are generally notch-sensitive, so assume $K_f$ close to $K_t$ unless test data show otherwise.
- For a first estimate when no sensitivity data exist, use $K_f = K_t$ (conservative).

#### Static Loading, Local Plasticity, and Neuber's Rule

- **Ductile metal, static load:** local yielding redistributes stress, so $K_t$ is usually not applied to the static yield check. Apply it to the net section stress to check gross yielding, and to the fatigue check.
- **Brittle material (cast iron, ceramics, many printed resins, CFRP):** apply the full $K_t$ against ultimate strength, because no yielding relieves the peak.
- **Low temperature or high strain rate:** ductile steels can behave in a brittle manner near the ductile-to-brittle transition. Treat notches as brittle concentrators there.
- **Overloads (for example, collisions):** when the elastic peak $K_t\sigma_{nom}$ exceeds yield, the actual local stress and strain deviate from the elastic prediction. Neuber's rule relates the local stress $\sigma$ and strain $\varepsilon$ to the nominal elastic stress $S$ and the concentration factor:

$$\sigma\,\varepsilon = \frac{(K_t\,S)^2}{E}$$

Solving this together with the material's stress–strain curve (for example, Ramberg–Osgood) gives the local elastic–plastic response. After an overload, residual stress remains at the notch and shifts the mean stress in later cycles. It is beneficial when it is compressive in the tension-loaded direction, and detrimental when the sign is reversed.

#### Design Measures to Reduce Stress Concentration

| Measure | Effect |
| --- | --- |
| Increase fillet radius at shoulders, finger roots, and internal corners | Reduces $K_t$ sharply; the most cost-effective change |
| Use a relief groove, undercut, or elliptical fillet | Lowers peak stress where space limits the radius |
| Taper transitions gradually; avoid abrupt section changes | Smooths stress flow |
| Add a stress-relief hole at a slot end | Replaces a sharp tip with a radius (only if the hole itself is well located and finished) |
| Place holes away from high-stress edges and from each other; keep edge distance of at least about 1.5 to 2 hole diameters | Prevents overlapping stress fields |
| Reduce eccentricity and misalignment | Removes secondary bending |
| Move features to low-stress regions (neutral axis, low-moment zones) | Lowers nominal stress where the concentrator sits |
| Use shot peening, cold rolling, or hole cold-expansion | Introduces compressive residual stress; raises fatigue strength |
| Polish or finish-machine the notch surface | Removes tool marks that act as micro-notches |
| Avoid stacked concentrators (a hole in a fillet, a thread in a groove) | Combined $K_t$ can exceed the product of the individual values |

### Fatigue Fundamentals

#### Mechanism

Fatigue failure progresses in three stages:

1. **Crack initiation:** cyclic slip at the surface or at a flaw (inclusion, pore, machining mark, weld toe) forms a microcrack, usually at a stress raiser.
2. **Crack propagation:** the crack grows a small increment each cycle, and the effective section shrinks.
3. **Final fracture:** the remaining section can no longer carry the load, and sudden fracture or large deformation follows.

Fracture surfaces typically show a smooth, beach-marked growth region and a rough final-fracture region. In welded structures and parts with initial flaws, initiation is short and nearly the entire life is propagation.

#### Stress Cycle Parameters

For a cycle between $\sigma_{min}$ and $\sigma_{max}$:

$$\sigma_a = \frac{\sigma_{max}-\sigma_{min}}{2}, \qquad \sigma_m = \frac{\sigma_{max}+\sigma_{min}}{2}, \qquad \Delta\sigma = \sigma_{max}-\sigma_{min}, \qquad R = \frac{\sigma_{min}}{\sigma_{max}}$$

| Cycle type | $R$ | Typical end-effector source |
| --- | --- | --- |
| Fully reversed | $-1$ | Rotating shafts under bending, resonant vibration, alternating inertial loads |
| Zero to maximum (pulsating tension) | 0 | Gripper finger loaded then released each pick; link plates in a pneumatic gripper |
| Tension–tension with preload | $0 < R < 1$ | Preloaded bolts, clamped joints with a varying external load |
| Constant amplitude with variable mean | varies | Payload changes between cycles |

#### Life Regimes and Analysis Approaches

| Regime | Approximate life | Governing behavior | Common approach |
| --- | --- | --- | --- |
| Low-cycle fatigue | below about $10^3$ to $10^4$ cycles | Plastic strain at the notch | Strain–life method |
| High-cycle fatigue | about $10^4$ to $10^7$ cycles | Mostly elastic nominal stress | Stress–life (S–N) method |
| Very-high-cycle fatigue | above about $10^7$ cycles | Initiation at small internal or surface defects; endurance limit may not exist | Fatigue strength at stated life, tested data |

The strain–life relation (Coffin–Manson with Basquin) for total strain amplitude is:

$$\frac{\Delta\varepsilon}{2} = \frac{\sigma_f'}{E}(2N)^{b} + \varepsilon_f'(2N)^{c}$$

where $\sigma_f'$ and $b$ are the fatigue strength coefficient and exponent, $\varepsilon_f'$ and $c$ are the fatigue ductility coefficient and exponent, and $2N$ is the number of reversals. Fracture-mechanics methods (below) apply when crack-like flaws exist or when inspection intervals must be set.

#### S–N Curve and the Endurance Limit

The S–N curve plots alternating stress against cycles to failure. Many steels show a knee at roughly $10^6$ to $10^7$ cycles, below which a smooth specimen does not fail (the endurance limit $S_e$). For small, polished, rotating-beam specimens of steel, the baseline estimate is:

$$S_e' \approx 0.5\,S_{ut}\quad (S_{ut}\le 1400\ \text{MPa}), \qquad S_e' \approx 700\ \text{MPa}\quad (S_{ut}>1400\ \text{MPa})$$

This is a scatter-band estimate and not a guarantee. Real endurance limits scatter, and the estimate is reduced by the modification factors below. Aluminum alloys, many other nonferrous metals, corrosive environments, and very-high-cycle regimes have no true endurance limit, so a fatigue strength at a stated cycle count is used instead. Typical handbook rotating-beam values (verify against supplier data) are about 96.5 MPa for 6061-T6 and about 159 MPa for 7075-T6, both at $5\times10^8$ cycles.

#### Counting Cycles in End-Effector Duty

Estimate the lifetime cycle count from the duty cycle. For a 4 s cycle, 16 h/day, 300 days/year, over 8 years:

$$N = \frac{3600}{4}\times16\times300\times8 \approx 3.5\times10^{7}\ \text{cycles}$$

| Source | Stress ratio | Typical cycles |
| --- | --- | --- |
| Gripper open–close | about 0 | $10^6$ to $10^8$ |
| Payload acceleration/deceleration | varies with direction | $10^6$ to $10^8$ |
| Rotating spindle or drive shaft | $-1$ | $10^8$ and above |
| Vibration at a structural resonance | about $-1$ | Accrues very quickly: a 36 Hz resonance accumulates about $1.3\times10^8$ cycles per 1000 h of excitation |
| Collision or crash | single events | $10^0$ to $10^3$ over the life, treated as overloads |

Count each independent stress reversal. For irregular histories, use rainflow cycle counting (see ASTM E1049) to reduce the record to a set of amplitude–mean pairs.

### Endurance Limit Modification (Marin) Factors

The endurance limit of an actual part is the baseline value adjusted for how the part differs from the test specimen:

$$S_e = k_a\,k_b\,k_c\,k_d\,k_e\,k_f\,S_e'$$

| Factor | Meaning | Values (steel correlations; $S_{ut}$ in MPa) |
| --- | --- | --- |
| $k_a$ | Surface finish | $k_a = a\,S_{ut}^{\,b}$: ground $a=1.58,\ b=-0.085$; machined or cold-drawn $a=4.51,\ b=-0.265$; hot-rolled $a=57.7,\ b=-0.718$; as-forged $a=272,\ b=-0.995$ |
| $k_b$ | Size (bending and torsion) | $1.24\,d_e^{-0.107}$ for $2.79\le d_e\le51$ mm; $1.51\,d_e^{-0.157}$ for $51<d_e\le254$ mm; 1 for $d_e<8$ mm. Axial loading: $k_b=1$ |
| $k_c$ | Load type | Bending 1; axial 0.85; torsion 0.59. For combined loading analyzed with an equivalent von Mises stress, use 1 |
| $k_d$ | Temperature | 1 at room temperature; see the table below |
| $k_e$ | Reliability | See the table below |
| $k_f$ | Miscellaneous | Corrosion, plating, residual stress, fretting; use test data, otherwise 1 with a stated reason |

Equivalent diameter for non-rotating sections: $d_e = 0.37\,d$ for a round section and $d_e = 0.808\sqrt{h\,b}$ for a rectangular section.

Temperature effect on steel tensile strength, as the ratio of strength at temperature to room-temperature strength (applying this ratio as $k_d$ is a common approximation):

| Temperature (°C) | 20 | 50 | 100 | 150 | 200 | 250 | 300 | 350 | 400 | 450 | 500 | 550 | 600 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $k_d$ | 1.000 | 1.010 | 1.020 | 1.025 | 1.020 | 1.000 | 0.975 | 0.943 | 0.900 | 0.843 | 0.768 | 0.672 | 0.549 |

Reliability factors (assuming a normal distribution of endurance limits with a standard deviation near 8% of the mean):

| Reliability | 50% | 90% | 95% | 99% | 99.9% | 99.99% | 99.999% | 99.9999% |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $k_e$ | 1.000 | 0.897 | 0.868 | 0.814 | 0.753 | 0.702 | 0.659 | 0.620 |

The correlations above are for steel. For aluminum, titanium, composites, and printed materials, use data for the specific alloy or process, with published fatigue strength at the target life as the baseline. Surface-condition and size effects exist for those materials too but are application-specific [Inference: do not carry over the steel coefficients without test justification].

### Mean Stress Effects

A tensile mean stress lowers the allowable alternating stress; a compressive mean stress generally raises it. Failure criteria in the $\sigma_m$–$\sigma_a$ plane (with fatigue safety factor $n_f$):

| Criterion | Equation | Character |
| --- | --- | --- |
| Modified Goodman | $\dfrac{1}{n_f}=\dfrac{\sigma_a}{S_e}+\dfrac{\sigma_m}{S_{ut}}$ | Conservative, widely used for design |
| Soderberg | $\dfrac{1}{n_f}=\dfrac{\sigma_a}{S_e}+\dfrac{\sigma_m}{S_y}$ | Most conservative; combines fatigue and yield |
| Gerber | $n_f\dfrac{\sigma_a}{S_e}+\left(n_f\dfrac{\sigma_m}{S_{ut}}\right)^2=1$ | Fits ductile-metal data on average |
| ASME elliptic | $\left(\dfrac{n_f\sigma_a}{S_e}\right)^2+\left(\dfrac{n_f\sigma_m}{S_y}\right)^2=1$ | Fits data well and includes the yield limit |
| Langer (first-cycle yield) | $n_y=\dfrac{S_y}{\sigma_a+\sigma_m}$ | Protects against yielding on the first cycle |

The Gerber safety factor has the closed form:

$$n_f=\frac{1}{2}\left(\frac{S_{ut}}{\sigma_m}\right)^2\frac{\sigma_a}{S_e}\left[-1+\sqrt{1+\left(\frac{2\,\sigma_m S_e}{S_{ut}\,\sigma_a}\right)^2}\right]$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Fatigue Diagram: Goodman and Langer Lines (svg_diagram)</text>
<polygon points="70,250 70,150 220,200 270,250" fill="#e8f5e9" />
<line x1="70" y1="250" x2="430" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="70" y1="250" x2="70" y2="40" stroke="#333333" stroke-width="1.5" />
<line x1="220" y1="200" x2="370" y2="250" stroke="#1f77b4" stroke-width="2" stroke-dasharray="6,4" />
<line x1="70" y1="150" x2="220" y2="200" stroke="#1f77b4" stroke-width="3" />
<line x1="70" y1="50" x2="220" y2="200" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<line x1="220" y1="200" x2="270" y2="250" stroke="#c0392b" stroke-width="3" />
<line x1="70" y1="250" x2="145" y2="175" stroke="#2e7d32" stroke-width="2" stroke-dasharray="5,3" />
<circle cx="108" cy="212" r="4" fill="#2e7d32" />
<circle cx="145" cy="175" r="4" fill="#1f77b4" />
<text x="96" y="228" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">A</text>
<text x="150" y="170" font-family="Arial, sans-serif" font-size="12" fill="#1f77b4">B</text>
<text x="40" y="154" font-family="Arial, sans-serif" font-size="12" fill="#333333">Se</text>
<text x="40" y="54" font-family="Arial, sans-serif" font-size="12" fill="#333333">Sy</text>
<text x="270" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Sy</text>
<text x="370" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Sut</text>
<text x="250" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Mean stress σm</text>
<text x="18" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333" transform="rotate(-90 18 150)">Alternating stress σa</text>
<text x="440" y="80" font-family="Arial, sans-serif" font-size="11" fill="#1f77b4">Goodman: σa/Se + σm/Sut = 1/n</text>
<text x="440" y="100" font-family="Arial, sans-serif" font-size="11" fill="#c0392b">Langer: σa + σm = Sy/n</text>
<text x="440" y="120" font-family="Arial, sans-serif" font-size="11" fill="#2e7d32">Green: load line, A = operating point</text>
<text x="440" y="140" font-family="Arial, sans-serif" font-size="11" fill="#333333">B = where the load line meets failure</text>
<text x="440" y="160" font-family="Arial, sans-serif" font-size="11" fill="#333333">n_f = OB / OA</text>
<text x="440" y="180" font-family="Arial, sans-serif" font-size="11" fill="#333333">Shaded: safe region</text>
</svg>

Practical notes:

- Apply the notch factor $K_f$ to the alternating stress, and to the mean stress when no local yielding occurs (that is, when $K_f\sigma_{max,nom}<S_y$). When local yielding does occur, the notch mean stress is reduced by relaxation, and a reduced mean-stress factor $K_{fm}$ may be justified. Using $K_f$ on both is conservative.
- A compressive mean stress ($\sigma_m<0$) is conservatively treated as $\sigma_m=0$ in Goodman-type criteria.
- The load line depends on how stresses vary together. Proportional loading (constant $\sigma_a/\sigma_m$) is common. A preloaded bolt, by contrast, has a fixed mean and a varying amplitude, which needs a different load line.
- For brittle materials, use criteria such as Smith–Dolan or Coulomb–Mohr-based fatigue criteria, and apply the full $K_t$ or a tested $K_f$.
- Strain-life mean-stress corrections for finite life include Morrow, $\sigma_{ar}=\sigma_a/(1-\sigma_m/\sigma_f')$ (for steels, $\sigma_f'\approx S_{ut}+345$ MPa is a common approximation [Inference]), and Smith–Watson–Topper (SWT), $\sigma_{ar}=\sqrt{\sigma_{max}\,\sigma_a}$.

### Finite Life and Variable Amplitude

#### Basquin Relation

Between roughly $10^3$ and $10^6$ cycles, the S–N curve for steel is approximately a straight line on log–log axes:

$$S_f = a_B\,N^{b_B}, \qquad a_B=\frac{(f\,S_{ut})^2}{S_e}, \qquad b_B=-\frac{1}{3}\log_{10}\!\left(\frac{f\,S_{ut}}{S_e}\right)$$

where $f$ is the fraction of $S_{ut}$ at which the fatigue strength sits at $10^3$ cycles (roughly 0.77 to 0.9 for steels, with about 0.9 typical for $S_{ut}$ below 490 MPa). Solving for life under a fully reversed equivalent stress $\sigma_{ar}$:

$$N=\left(\frac{\sigma_{ar}}{a_B}\right)^{1/b_B}$$

For a stress with a mean, first convert to a fully reversed equivalent $\sigma_{ar}$ (for example, with the Goodman line: $\sigma_{ar}=\sigma_a/(1-\sigma_m/S_{ut})$).

#### Palmgren–Miner Damage Accumulation

For a spectrum of stress levels, each with $n_i$ applied cycles and a life $N_i$ at that level:

$$D=\sum_i\frac{n_i}{N_i}$$

Failure is predicted when $D$ reaches a critical value, nominally 1. Because real damage depends on load sequence and scatter, many codes and practices use a smaller critical value, for example 0.5 to 0.7 [Inference: follow the governing standard]. Notes:

- High stress levels applied early followed by low levels can give $D_{crit}<1$, and the reverse order $D_{crit}>1$.
- Cycles below the original endurance limit can still cause damage once larger cycles have initiated a crack. The Haibach modification extends the S–N curve below the knee with a shallower slope $m'=2m-1$.
- Use rainflow counting to build the spectrum, and include rare overloads as separate bins.

#### Equivalent Life and Stress Margins

Because the S–N curve is steep, a modest stress safety factor corresponds to a large margin in life. A stress factor $n$ corresponds to a life factor:

$$n_{life}=n^{1/\lvert b_B\rvert}$$

With $b_B=-0.155$, a stress factor of 1.5 corresponds to a life factor of about 14. For welded details with an S–N slope $m=3$, a stress factor of 1.5 corresponds to a life factor of only $1.5^3\approx3.4$. The shallower the S–N curve, the less a given stress margin protects the life.

### Multiaxial and Combined Loading

For proportional combined loading of ductile metals, form equivalent von Mises alternating and mean stresses with the fatigue notch factor applied separately to each load type:

$$\sigma_a'=\sqrt{\left(K_f\,\sigma_{a,bend}+K_{f,ax}\dfrac{\sigma_{a,ax}}{0.85}\right)^2+3\left(K_{fs}\,\tau_{a}\right)^2}$$



$$\sigma_m'=\sqrt{\left(K_f\,\sigma_{m,bend}+K_{f,ax}\,\sigma_{m,ax}\right)^2+3\left(K_{fs}\,\tau_{m}\right)^2}$$

The factor of 0.85 on the axial alternating term is the axial load factor $k_c$ moved to the stress side, so the endurance limit uses $k_c=1$. Then evaluate the chosen mean-stress criterion with $\sigma_a'$ and $\sigma_m'$.

Non-proportional loading (principal directions rotate during the cycle) is not captured by the von Mises amplitude approach, and critical-plane methods (such as Findley or Dang Van) are more appropriate [Inference: apply when stress axes rotate significantly].

### Fatigue Crack Growth and Damage Tolerance

When a crack-like flaw exists, or inspection intervals must be set, crack growth is predicted with the Paris law:

$$\frac{da}{dN}=C\,(\Delta K)^m, \qquad \Delta K=Y\,\Delta\sigma\sqrt{\pi a}$$

where $a$ is the crack length, $Y$ is a geometry factor (about 1.12 for a small edge crack in a wide plate), $\Delta\sigma$ is the stress range, and $C$ and $m$ are material constants (the exponent $m$ is typically between about 2 and 4 for metals, and $C$ must come from test data in consistent units). Below a threshold $\Delta K_{th}$ a crack does not grow, and the threshold depends on material and $R$ (roughly 2 to 3 MPa$\sqrt{\text{m}}$ for aluminum alloys and 3 to 8 MPa$\sqrt{\text{m}}$ for steels at low $R$ [Inference]). For constant $Y$ and $m\ne2$, integrating gives:

$$N=\frac{a_f^{\,1-m/2}-a_i^{\,1-m/2}}{\left(1-\frac{m}{2}\right)C\,\left(Y\,\Delta\sigma\sqrt{\pi}\right)^m}$$

Final crack length $a_f$ is set by fracture toughness ($K_c$) or by net-section yielding. Design philosophies:

- **Safe-life:** the part is retired before the predicted fatigue life, using a scatter factor on life. No cracks are expected.
- **Fail-safe:** redundant load paths ensure that one failed member does not cause collapse.
- **Damage-tolerant:** an assumed initial flaw is grown to critical size, and inspection intervals are set so cracks are found first.

### Surface, Process, and Environmental Effects

| Factor | Effect on fatigue | Practice |
| --- | --- | --- |
| Machining marks, scratches, burrs | Micro-notches lower strength | Specify finish at critical fillets; deburr; avoid stamped part numbers near stress raisers |
| Shot peening, cold rolling, burnishing, hole cold-expansion | Compressive residual stress raises fatigue strength | Use at fillets, holes, and thread roots; verify the process control |
| Nitriding, carburizing, induction hardening | Hard, compressive surface layer raises strength; core strength sets the limit if cracks start below the case | Control case depth; protect notches |
| Grinding burn, EDM recast layer, hard chrome plating, hard anodizing | Tensile residual stress or brittle layers can reduce strength | Control or remove with finishing, peening, or stress relief [Inference: reduction depends on process and alloy] |
| Weld residual stress | Often near yield magnitude in the weld region, so mean stress is effectively high | Use detail-category S–N data based on stress range; apply post-weld improvement if justified |
| Fretting (press fits, clamped joints, bolted flanges with slip) | Severe reduction; cracks start at the contact edge | Avoid micro-slip; use preload; apply coatings; stiffen joints |
| Corrosion fatigue | No endurance limit; life shortens with exposure | Use corrosion-resistant materials or coatings; seal; account with $k_f$ or test data |
| Elevated temperature | Strength and creep effects | Use temperature-adjusted data |
| Additively manufactured metals | Surface roughness, porosity, anisotropy, and residual stress can substantially reduce fatigue strength | Machine critical surfaces; heat treat or hot isostatic press where needed; test coupons [Inference: knockdown is process- and machine-specific] |
| Polymers (including printed) | Strength and stiffness depend on time, temperature, humidity, and orientation; creep and stress relaxation occur | Use time-dependent data; keep working stresses a small fraction of short-term strength; test in the printed orientation |
| Composites | Delamination and matrix cracking dominate; highly layup-dependent | Use laminate-level data; design against interlaminar stress at holes and inserts |

### Bolted Joints and Welds

#### Preloaded Bolts

Bolt fatigue is driven by the alternating portion of the bolt load, a small fraction $C$ (the joint stiffness constant, typically about 0.1 to 0.3) of the external load variation when the joint stays clamped. For an external load cycling between 0 and $P_{max}$, with bolt stress area $A_t$ and preload $F_i$:

$$\sigma_a=\frac{C\,P_{max}}{2A_t}, \qquad \sigma_i=\frac{F_i}{A_t}, \qquad \sigma_m=\sigma_a+\sigma_i$$



$$n_f=\frac{S_e\,(S_{ut}-\sigma_i)}{S_{ut}\,\sigma_a+S_e\,(\sigma_m-\sigma_i)}$$

Fully corrected endurance limits for rolled-thread ISO metric bolts (M5 to M36), representative values: about 129 MPa for class 8.8, 162 MPa for class 10.9, and 190 MPa for class 12.9. These already include the thread-root stress concentration and the surface condition, so do not apply $K_f$ a second time. For threaded-fastener fatigue strength reduction factors given separately, typical values are about 2.2 (rolled) and 2.8 (cut) for lower-strength classes, and 3.0 (rolled) and 3.8 (cut) for 6.6 to 10.9, with about 2.1 to 2.3 under the head fillet. Loss of preload is the main cause of bolt fatigue in tooling joints. It lets the bolt carry the full alternating load, so verify preload and use locking features or controlled tightening. Guidelines such as VDI 2230 provide detailed joint analysis methods.

#### Welded Details

Welded joints are assessed by the detail-category (nominal stress range) method. Standards such as IIW recommendations, Eurocode 3 (EN 1993-1-9), and Eurocode 9 (EN 1999-1-3 for aluminum) give S–N curves for standard details:

$$N=2\times10^6\left(\frac{FAT}{\Delta\sigma}\right)^{m}, \quad m=3\ \text{for normal stress}$$

where $FAT$ is the detail category (the stress range in MPa at $2\times10^6$ cycles for the standard survival probability). Key points:

- Weld fatigue strength depends on the stress range and the detail, and is nearly independent of base-metal strength. Higher-strength steel does not improve weld fatigue life.
- Weld residual stresses make the effect of mean stress small, so the stress range is used.
- Aluminum detail categories are substantially lower than steel for the same detail, and the heat-affected zone of heat-treated aluminum alloys is weaker than the parent T6 material.
- The effective notch stress approach (reference radius 1 mm) uses a single curve per material (FAT 225 for steel, FAT 71 for aluminum are commonly quoted values) with a finite element model of the weld toe or root.
- Post-weld treatments (toe grinding, TIG dressing, high-frequency peening) can raise the detail category, but credit must follow the governing standard.

### Safety Factors

#### Definitions

A safety factor (factor of safety, design factor) is the ratio of capacity to demand:

$$n=\frac{\text{capacity}}{\text{demand}}$$

For linear problems, a stress-based factor $n=S/\sigma$ and a load-based factor $n=F_{fail}/F_{applied}$ are the same. For nonlinear cases (buckling, preloaded joints, contact), apply the factor to load, not stress. Aerospace practice uses the margin of safety:

$$MS=\frac{\text{allowable load}}{FS\times\text{applied limit load}}-1$$

so $MS\ge0$ means the requirement is met. Always state:

- which load (limit, ultimate, peak inertial, rated),
- which strength (yield, ultimate, fatigue strength at a stated life and reliability), and
- which failure criterion (von Mises, Goodman, buckling, etc.) the factor refers to.

#### What the Factor Must Cover

| Source of uncertainty | Examples |
| --- | --- |
| Loads | Payload variation, peak acceleration, collisions, process forces, misuse |
| Material | Property scatter, batch variation, anisotropy, effects of heat treatment and processing |
| Analysis | Idealized boundary conditions, mesh effects, neglected joint compliance, simplified stress concentrations |
| Manufacturing | Dimensional tolerance, surface finish, weld quality, assembly preload |
| Environment and aging | Corrosion, temperature, wear, creep, relaxation |
| Consequence of failure | Dropped part, damaged robot, injury risk, downtime |

#### Indicative Values

The ranges below reflect common engineering practice and widely cited guidelines, not regulatory limits [Inference: confirm against the governing standard or company design rules]:

| Situation | Typical factor | Basis |
| --- | --- | --- |
| Static, ductile metal, accurately known loads, controlled quality | 1.25 to 1.5 | Yield |
| Static, ductile metal, average loads and analysis | 1.5 to 2 | Yield |
| Static, uncertain loads or severe consequences | 2 to 3 | Yield |
| Brittle material (cast iron, ceramics, CFRP) | 3 to 4 or more | Ultimate or first-ply failure |
| Infinite-life fatigue, with $K_f$ and Marin factors applied | 1.5 to 2.5 | Goodman or ASME elliptic |
| Finite life, variable amplitude | Scatter factor on life, often 3 to 10, or code-specified | Life |
| Buckling | 2 to 3, with allowance for imperfections | Critical load |
| Preloaded bolts | Separate checks on proof load, joint separation, and fatigue | See joint analysis |
| Gripper holding force (friction, vacuum) | Often 2 or more; follow vendor and application guidance | Force |
| Overhead lifting, personnel-critical, pressure-retaining | Governed by applicable standards, usually considerably higher | Code |

#### Probabilistic (Stress–Strength Interference) Approach

When both the applied stress and the strength are random, the reliability follows from their distributions. For independent normal distributions with means $\mu_S,\mu_\sigma$ and standard deviations $s_S,s_\sigma$:

$$z=\frac{\mu_S-\mu_\sigma}{\sqrt{s_S^2+s_\sigma^2}}=\frac{\bar n-1}{\sqrt{\bar n^2C_S^2+C_\sigma^2}}, \qquad R=\Phi(z)$$

where $\bar n=\mu_S/\mu_\sigma$ is the central safety factor, $C=s/\mu$ is the coefficient of variation, and $\Phi$ is the standard normal cumulative distribution function.

| $z$ | 1.28 | 1.64 | 2.33 | 3.09 | 3.72 |
| --- | --- | --- | --- | --- | --- |
| Reliability $R$ | 0.90 | 0.95 | 0.99 | 0.999 | 0.9999 |

For example, $\bar n=1.5$, $C_S=0.08$, $C_\sigma=0.15$ gives $z\approx2.60$ and $R\approx0.995$. The same central factor with larger load scatter ($C_\sigma=0.30$) gives $z\approx1.4$ and $R\approx0.92$. Scatter in the load, not the nominal factor, often drives reliability.

#### Partial-Factor (Limit-State) Design

Design codes apply separate factors to loads and resistances rather than one global factor:

$$S_d=\gamma_F\,S_k, \qquad R_d=\frac{R_k}{\gamma_M}, \qquad \text{require } S_d\le R_d$$

where $\gamma_F$ amplifies characteristic loads (larger for variable loads than for well-known permanent loads) and $\gamma_M$ reduces characteristic resistance. This allocates margin where uncertainty actually sits. Use the factors in the governing standard (for example Eurocode 3 for steel structures, EN 13001 for cranes, or ASME BTH-1 for below-the-hook lifting devices) and do not mix factors from different systems.

#### Practical Rules for End-Effectors

1. **Include inertia.** Use $m(g+a)$ with the worst-case acceleration, not static weight. A suddenly applied load gives a dynamic amplification of 2, and an impact from a drop height $h$ onto a structure with static deflection $\delta_{st}$ gives $1+\sqrt{1+2h/\delta_{st}}$.
2. **Do not stack hidden conservatism.** A worst-case load, a conservative $K_t$, a low reliability factor, and a safety factor of 2 can combine to give an unnecessarily heavy tool. Record each assumption.
3. **Design a deliberate weak link for collisions.** A breakaway or overload coupling should trip below the load that damages the tool or the robot flange, and the structure behind it should have capacity above the trip load plus a margin [Inference: a margin of about 1.5 on trip load is a common starting point].
4. **Apply factors consistently.** If $K_f$ and Marin factors are already included in the strength, a safety factor on top covers only the remaining uncertainty.
5. **Check every failure mode separately.** Report the minimum of yield, fatigue, buckling, bolt separation, bearing, and contact-stress factors, and identify the governing one.
6. **Safety-related functions** (retaining the load on loss of power or air pressure, controlled behavior of sharp or moving tool parts) are addressed in robot safety standards such as ISO 10218 and, for collaborative applications, ISO/TS 15066. Check the current edition for your jurisdiction.

### Worked Calculations

**Example: Steel Link Plate with a Lightening Hole (Fatigue with Notch Factor)**

Design data:

- Flat link of AISI 1045-class cold-drawn steel: $S_{ut}=630$ MPa, $S_y=530$ MPa, machined finish.
- Width $w=30$ mm, thickness $t=6$ mm, unloaded circular hole $d=8$ mm.
- Axial load cycling from 0 to $F_{max}=6000$ N ($R=0$). Required reliability: 99%.

Step 1: Nominal net-section stress.

$$\sigma_{max,nom}=\frac{6000}{(30-8)\times6}=45.45\ \text{MPa}, \qquad \sigma_a=\sigma_m=22.73\ \text{MPa}$$

Step 2: Theoretical concentration, with $\lambda=d/w=0.267$.

$$K_t=3.00-3.14(0.267)+3.667(0.267)^2-1.527(0.267)^3\approx2.39$$

Step 3: Notch sensitivity and fatigue notch factor, with $r=d/2=4$ mm. For $S_{ut}=630$ MPa, $\sqrt{a}\approx0.355\ \sqrt{\text{mm}}$:

$$q=\frac{1}{1+0.355/\sqrt{4}}\approx0.849, \qquad K_f=1+0.849(2.39-1)\approx2.18$$

Step 4: Corrected endurance limit. $S_e'=0.5\times630=315$ MPa. Marin factors: $k_a=4.51\times630^{-0.265}\approx0.817$, $k_b=1$ (axial), $k_c=0.85$, $k_d=1$, $k_e=0.814$ (99%).

$$S_e=0.817\times1\times0.85\times1\times0.814\times315\approx178\ \text{MPa}$$

Step 5: Goodman, with $K_f$ applied to both alternating and mean stress ($K_f\sigma_{max,nom}=99$ MPa is far below $S_y$, so no local yielding is expected).

$$\frac{1}{n_f}=\frac{2.18\times22.73}{178}+\frac{2.18\times22.73}{630}=0.2787+0.0788\ \Rightarrow\ n_f\approx2.8$$

Step 6: First-cycle yield (Langer): $n_y=530/(2\times49.6)\approx5.3$.

Interpretation: the part has about $n_f=2.8$ against fatigue at 99% reliability for the assumed conditions. Ignoring the hole ($K_f=1$) would give $n_f\approx6.1$, overstating the margin by a factor of more than 2. Fatigue governs, not yield.

**Example: Stepped Shaft with Combined Bending and Torsion**

Design data:

- Steel shaft: $S_{ut}=700$ MPa, $S_y=550$ MPa, machined finish. Smaller diameter $d=20$ mm, shoulder fillet $r=2$ mm ($r/d=0.1$, $D/d=1.5$).
- Fully reversed bending moment amplitude $40$ N·m (rotating shaft). Steady torque $60$ N·m.
- Required reliability: 99%.

Step 1: Nominal stresses.

$$\sigma_{a}=\frac{32\times40{,}000}{\pi\,20^3}=50.93\ \text{MPa}, \qquad \tau_m=\frac{16\times60{,}000}{\pi\,20^3}=38.20\ \text{MPa}$$

Step 2: Concentration factors. First-estimate values for a well-rounded fillet: $K_t=1.7$ (bending), $K_{ts}=1.5$ (torsion). For $S_{ut}=700$ MPa: $\sqrt{a}_{bend}\approx0.308$, $\sqrt{a}_{tors}\approx0.237$ (in $\sqrt{\text{mm}}$).

$$q=\frac{1}{1+0.308/\sqrt2}\approx0.821, \qquad K_f=1+0.821(0.7)\approx1.575$$



$$q_s=\frac{1}{1+0.237/\sqrt2}\approx0.857, \qquad K_{fs}=1+0.857(0.5)\approx1.428$$

Step 3: Equivalent von Mises stresses (bending alternating, torsion steady).

$$\sigma_a'=K_f\sigma_a=1.575\times50.93=80.20\ \text{MPa}$$



$$\sigma_m'=\sqrt3\,K_{fs}\,\tau_m=\sqrt3\times1.428\times38.20=94.50\ \text{MPa}$$

Step 4: Endurance limit. $S_e'=350$ MPa; $k_a=4.51\times700^{-0.265}=0.795$; $k_b=1.24\times20^{-0.107}=0.900$; $k_c=1$ (combined loading analyzed with von Mises); $k_d=1$; $k_e=0.814$.

$$S_e=0.795\times0.900\times1\times1\times0.814\times350\approx204\ \text{MPa}$$

Step 5: Fatigue safety factor by several criteria.

| Criterion | $n_f$ |
| --- | --- |
| Soderberg | 1.77 |
| Modified Goodman | 1.89 |
| Gerber | 2.30 |
| ASME elliptic | 2.33 |

First-cycle yield (Langer): $n_y=550/(80.20+94.50)=3.15$. The more conservative Goodman value is typically used for design, and the spread between criteria (1.77 to 2.33) is a reminder that the mean-stress model contributes real uncertainty.

**Example: Variable-Amplitude Life by Miner's Rule**

Use the shaft endurance limit above ($S_e\approx204$ MPa, $S_{ut}=700$ MPa) and assume $f=0.85$. Then $a_B=(0.85\times700)^2/204\approx1737$ MPa and $b_B=-\tfrac13\log_{10}(595/204)\approx-0.155$. One load block contains:

| Equivalent reversed stress (MPa) | Cycles per block $n_i$ | Life $N_i$ | $n_i/N_i$ |
| --- | --- | --- | --- |
| 300 | 10,000 | $8.3\times10^4$ | 0.121 |
| 250 | 50,000 | $2.7\times10^5$ | 0.187 |
| 220 | 200,000 | $6.1\times10^5$ | 0.328 |

Damage per block is $D\approx0.636$, so $D=1$ is reached after about 1.6 blocks. With a critical damage sum of 0.7, the predicted life is about 1.1 blocks. The result is sensitive to the assumed S–N curve and the critical damage value, so the calculation should be treated as an estimate and supported by testing.

**Example: Crack Growth with the Paris Law**

An edge crack with $Y=1.12$ grows from $a_i=1$ mm to $a_f=10$ mm under $\Delta\sigma=100$ MPa. Assume $m=3$ and $C=10^{-11}$ (with $a$ in m, $\Delta K$ in MPa$\sqrt{\text{m}}$, and $da/dN$ in m/cycle) [illustrative values, not material data]. Then $\Delta K$ rises from about 6.3 to 19.9 MPa$\sqrt{\text{m}}$, and:

$$N\approx\frac{(0.01)^{-0.5}-(0.001)^{-0.5}}{(-0.5)(10^{-11})(1.12\times100\times\sqrt\pi)^3}\approx5.5\times10^{5}\ \text{cycles}$$

Most of the cycles are spent while the crack is small, which is why early detection or crack-free design matters.

### Python Reference Implementation

The code implements the examples above. Results depend on the inputs and assumptions entered, so verify against independent calculations before using them for design.

```python
import math

# ---------- Stress concentration ----------
def kt_open_hole_net(d, w):
    """Kt for a central circular hole in a finite-width plate (net-section stress)."""
    lam = d / w
    return 3.00 - 3.14 * lam + 3.667 * lam**2 - 1.527 * lam**3

def kt_shoulder_bending_D1p5(r_over_d):
    """Representative chart fit: stepped round shaft, bending, D/d = 1.5."""
    return 0.93836 * r_over_d ** -0.25759

def sqrt_a_bend_axial(Sut):
    """Neuber constant (sqrt(mm)) for steel in bending/axial; Sut in MPa."""
    return 1.24 - 2.25e-3 * Sut + 1.60e-6 * Sut**2 - 4.11e-10 * Sut**3

def sqrt_a_torsion(Sut):
    return 0.958 - 1.83e-3 * Sut + 1.43e-6 * Sut**2 - 4.11e-10 * Sut**3

def notch_q(r_mm, sqrt_a):
    return 1.0 / (1.0 + sqrt_a / math.sqrt(r_mm))

def fatigue_Kf(Kt, q):
    return 1.0 + q * (Kt - 1.0)

# ---------- Endurance limit ----------
MACHINED = (4.51, -0.265)

def ka(Sut, surf=MACHINED):
    a, b = surf
    return a * Sut**b

def kb_round(d):
    if d <= 8.0:
        return 1.0
    if d <= 51.0:
        return 1.24 * d**-0.107
    if d <= 254.0:
        return 1.51 * d**-0.157
    raise ValueError("diameter outside tabulated range")

def endurance(Sut, ka_, kb_, kc_, kd_, ke_):
    Se_prime = min(0.5 * Sut, 700.0)
    return ka_ * kb_ * kc_ * kd_ * ke_ * Se_prime

# ---------- Mean-stress criteria ----------
def n_goodman(sa, sm, Se, Sut):   return 1.0 / (sa / Se + sm / Sut)
def n_soderberg(sa, sm, Se, Sy):  return 1.0 / (sa / Se + sm / Sy)
def n_asme(sa, sm, Se, Sy):       return 1.0 / math.sqrt((sa / Se)**2 + (sm / Sy)**2)
def n_langer(sa, sm, Sy):         return Sy / (sa + sm)

def n_gerber(sa, sm, Se, Sut):
    r = sa / Se
    return 0.5 * (Sut / sm)**2 * r * (-1.0 + math.sqrt(1.0 + (2.0 * sm * Se / (Sut * sa))**2))

# ---------- Finite life ----------
def basquin_ab(Sut, Se, f):
    a = (f * Sut)**2 / Se
    b = -math.log10(f * Sut / Se) / 3.0
    return a, b

def life(sig_ar, a, b):
    return (sig_ar / a) ** (1.0 / b)

# ---------- Reliability and crack growth ----------
def reliability(n_bar, Cs, Csig):
    z = (n_bar - 1.0) / math.sqrt((n_bar * Cs)**2 + Csig**2)
    return z, 0.5 * (1.0 + math.erf(z / math.sqrt(2.0)))

def paris_cycles(C, m, Y, dsig, a_i, a_f):
    """a in metres, dsig in MPa, C in m/cycle per (MPa*sqrt(m))^m; m != 2."""
    k = 1.0 - m / 2.0
    return (a_f**k - a_i**k) / (k * C * (Y * dsig * math.sqrt(math.pi))**m)

if __name__ == "__main__":
    # ---- Example A: link plate with hole ----
    Sut, Sy = 630.0, 530.0
    w, d, t, Fmax = 30.0, 8.0, 6.0, 6000.0
    sig_net = Fmax / ((w - d) * t)
    Kt = kt_open_hole_net(d, w)
    q = notch_q(d / 2.0, sqrt_a_bend_axial(Sut))
    Kf = fatigue_Kf(Kt, q)
    Se = endurance(Sut, ka(Sut), 1.0, 0.85, 1.0, 0.814)
    sa = sm = 0.5 * sig_net
    print(f"A: sigma_net = {sig_net:.2f} MPa, Kt = {Kt:.3f}, q = {q:.3f}, Kf = {Kf:.3f}")
    print(f"A: Se = {Se:.1f} MPa")
    print(f"A: n_f (Goodman, with Kf) = {n_goodman(Kf*sa, Kf*sm, Se, Sut):.2f}")
    print(f"A: n_y (Langer)           = {n_langer(Kf*sa, Kf*sm, Sy):.2f}")
    print(f"A: n_f ignoring the hole  = {n_goodman(sa, sm, Se, Sut):.2f}")

    # ---- Example B: shaft shoulder, bending + torsion ----
    Sut, Sy = 700.0, 550.0
    d, r = 20.0, 2.0
    Mb, Tm = 40e3, 60e3                      # N*mm
    sig_b = 32.0 * Mb / (math.pi * d**3)
    tau_m = 16.0 * Tm / (math.pi * d**3)
    Kt_b, Kt_s = 1.70, 1.50
    Kf_b = fatigue_Kf(Kt_b, notch_q(r, sqrt_a_bend_axial(Sut)))
    Kf_s = fatigue_Kf(Kt_s, notch_q(r, sqrt_a_torsion(Sut)))
    sa_vm = Kf_b * sig_b
    sm_vm = math.sqrt(3.0) * Kf_s * tau_m
    Se_B = endurance(Sut, ka(Sut), kb_round(d), 1.0, 1.0, 0.814)
    print(f"B: Kt fit (D/d=1.5, r/d=0.1) = {kt_shoulder_bending_D1p5(0.1):.2f}")
    print(f"B: sigma_b = {sig_b:.2f} MPa, tau_m = {tau_m:.2f} MPa")
    print(f"B: Kf = {Kf_b:.3f}, Kfs = {Kf_s:.3f}")
    print(f"B: sigma_a' = {sa_vm:.2f} MPa, sigma_m' = {sm_vm:.2f} MPa")
    print(f"B: Se = {Se_B:.1f} MPa")
    print("B: n_f Goodman / Soderberg / Gerber / ASME = "
          f"{n_goodman(sa_vm, sm_vm, Se_B, Sut):.2f} / "
          f"{n_soderberg(sa_vm, sm_vm, Se_B, Sy):.2f} / "
          f"{n_gerber(sa_vm, sm_vm, Se_B, Sut):.2f} / "
          f"{n_asme(sa_vm, sm_vm, Se_B, Sy):.2f}")
    print(f"B: n_y (Langer) = {n_langer(sa_vm, sm_vm, Sy):.2f}")

    # ---- Example C: Miner's rule ----
    a_B, b_B = basquin_ab(Sut, Se_B, f=0.85)
    spectrum = [(300.0, 1e4), (250.0, 5e4), (220.0, 2e5)]
    print(f"C: Basquin a = {a_B:.0f} MPa, b = {b_B:.4f}")
    D = 0.0
    for s, n in spectrum:
        N = life(s, a_B, b_B)
        D += n / N
        print(f"C: {s:.0f} MPa: N = {N:.3g}, n/N = {n/N:.3f}")
    print(f"C: D per block = {D:.3f}; blocks to D=1: {1.0/D:.2f}; at D_crit=0.7: {0.7/D:.2f}")

    # ---- Reliability and crack growth ----
    z, R = reliability(1.5, 0.08, 0.15)
    print(f"Reliability: z = {z:.2f}, R = {R:.4f}")
    N_p = paris_cycles(C=1e-11, m=3.0, Y=1.12, dsig=100.0, a_i=1e-3, a_f=1e-2)
    print(f"Paris-law cycles (illustrative constants): {N_p:.3g}")
```

**Output**

Approximate values, rounded (small differences can arise from rounding and platform):

```plaintext
A: sigma_net = 45.45 MPa, Kt = 2.394, q = 0.849, Kf = 2.184
A: Se = 178.1 MPa
A: n_f (Goodman, with Kf) = 2.80
A: n_y (Langer)           = 5.34
A: n_f ignoring the hole  = 6.11
B: Kt fit (D/d=1.5, r/d=0.1) = 1.70
B: sigma_b = 50.93 MPa, tau_m = 38.20 MPa
B: Kf = 1.575, Kfs = 1.428
B: sigma_a' = 80.20 MPa, sigma_m' = 94.50 MPa
B: Se = 203.8 MPa
B: n_f Goodman / Soderberg / Gerber / ASME = 1.89 / 1.77 / 2.30 / 2.33
B: n_y (Langer) = 3.15
C: Basquin a = 1737 MPa, b = -0.1551
C: 300 MPa: N = 8.26e+04, n/N = 0.121
C: 250 MPa: N = 2.68e+05, n/N = 0.187
C: 220 MPa: N = 6.1e+05, n/N = 0.328
C: D per block = 0.636; blocks to D=1: 1.57; at D_crit=0.7: 1.10
Reliability: z = 2.60, R = 0.9954
Paris-law cycles (illustrative constants): 5.53e+05
```

### Verification: FEA, Measurement, and Testing

- **Finite element analysis:** refine the mesh at fillets and holes until the peak stress converges. Sharp re-entrant corners and point loads are singularities whose stress grows without bound with mesh refinement, so do not read peak values there. Model a rounded corner or use a hot-spot, structural-stress, or notch-stress method defined by the governing standard.
- **Boundary conditions and joints:** bolted and contact interfaces should use contact, preload, or calibrated springs. Fully fixed faces over-stiffen the model and underpredict stress at the load path's transition.
- **Submodeling:** analyze the global structure with a coarse model, then drive a fine submodel of the notch region with the global displacements.
- **Strain gauges:** measure real operating strains near stress raisers, including during crashes and mispicks, to confirm load assumptions. Record the strain history and extract rainflow cycles.
- **Fatigue testing:** run prototype or coupon tests at the real load spectrum. Staircase methods estimate the endurance limit, and run-outs near $10^7$ cycles are common for steel. For aluminum and printed parts, test to the target life with enough samples to estimate scatter.
- **Crack detection and inspection:** dye penetrant, magnetic particle, eddy current, or ultrasonic methods for fatigue-critical components; set intervals from crack-growth predictions.
- **Photoelasticity or digital image correlation:** useful to validate stress-flow patterns around unusual geometry.

### Common Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Crack at finger or arm root | Sharp fillet, high alternating bending | Increase radius and depth; peen or polish; check $K_f$ |
| Crack from a pin or clevis hole | Pin-loaded hole stress, fretting, burr | Use lug charts or FEA; fit pins with proper interference or clearance; deburr and ream |
| Crack at a thread root | Insufficient preload, high alternating load share | Verify preload; use rolled threads; stiffen the joint |
| Crack at a weld toe | Toe geometry, residual stress, poor detail category | Improve weld profile; apply post-weld treatment; relocate the weld away from high stress |
| Crack at a keyway or groove | $K_t$ of 2 to 5 | Use larger radii; shift the feature; use splines or interference fits |
| Fretting crack at a press fit or clamped joint | Micro-slip, high contact pressure | Preload, coat, or add relief features |
| Failure after a crash | Overload beyond the structure's capacity, local yielding | Fit a breakaway coupling set below the damage load; verify residual capacity |
| Premature failure of a printed part | Anisotropy, porosity, creep, stress concentration at sharp corners | Add generous radii; orient layers to the load; use metal inserts; test |
| Crack from a corrosion pit | Corrosion fatigue | Use corrosion-resistant materials, coatings, and seals |
| Repeated small cracks after a design change | Changed resonance, increased mean stress, new stress raiser | Re-run frequency, mean-stress, and notch checks after any geometry change |

### Design Checklist

1. List all load cases (static, peak inertial, process, collision) and the cycle count and spectrum for each.
2. Compute nominal stresses at every critical section, using the net section for holes.
3. Identify every stress raiser and assign $K_t$ from charts, formulas, or FEA, matching the nominal-stress definition.
4. Convert to $K_f$ with a justified notch sensitivity, or use $K_f=K_t$ when data are lacking.
5. Compute the corrected endurance limit (or fatigue strength at the target life) with surface, size, load, temperature, and reliability factors.
6. Apply a mean-stress criterion appropriate to the material, and include a first-cycle yield check.
7. For variable loading, build a rainflow spectrum and sum damage; use a critical damage sum consistent with the governing standard.
8. For bolts and welds, use the specific joint or detail methods rather than general formulas.
9. Select safety factors and state their basis; verify the governing failure mode.
10. Validate with FEA, strain gauges, and fatigue testing; document assumptions, margins, and inspection requirements.

**Conclusion**

Stress concentration decides where a tooling structure will fail, fatigue decides when, and safety factors decide how much margin remains. The reliable approach is to compute nominal stresses, apply a justified fatigue notch factor at every stress raiser, correct the endurance limit for surface, size, load type, temperature, and reliability, and evaluate the mean-stress effect with an appropriate criterion alongside a first-cycle yield check. Safety factors are meaningful only when tied to a stated load, strength, and failure criterion, and the steepness of S–N curves means that small changes in stress or notch geometry cause large changes in life. Generous radii, good surface finish, preloaded joints, and carefully chosen weld details are usually the most effective improvements, and testing on the real structure under the real duty cycle closes the remaining uncertainty.

**Related Topics**

- Beam deflection and stiffness of tooling structures
- Fracture mechanics and crack-growth life prediction
- Residual stress, shot peening, and surface treatments
- Bolted joint design and preload analysis (VDI 2230)
- Weld design and fatigue detail categories (IIW, Eurocode 3 and 9)
- Hertz contact stress and wear in locating features and tool changers
- Fatigue of additively manufactured metals and printed polymers
- Composite laminate fatigue and delamination
- Finite element methods for fatigue (hot-spot, notch-stress, and critical-plane approaches)
- Collision protection and overload device sizing
- Reliability engineering and probabilistic design
- Safety standards for robot end-effectors (ISO 10218, ISO/TS 15066)