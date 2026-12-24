## Wear, Fatigue and Lifetime Estimation


### Introduction and Scope

Mechanical structures, joints, and transmissions in robots and automated machines degrade over time through cyclic loading, sliding and rolling contact, environmental attack, and thermal aging. **Lifetime estimation** predicts how long a component or assembly will perform to specification under a defined mission profile, with a stated reliability. It combines three disciplines:

- **Fatigue analysis:** progressive crack initiation and growth in material subjected to cyclic stress.
- **Wear analysis:** progressive loss of material or change in surface condition at contacting, moving surfaces.
- **Reliability statistics:** converting deterministic damage models and scattered test data into probabilistic life statements (for example B10 or L10 life, the time by which 10% of a population is expected to have failed).

In robotics and automation, a single machine mixes many life-limited elements: structural links, shafts, bearings, reduction gears, ball screws, linear guides, belts, springs, cables, seals, brakes, and end-of-arm tooling. System life is usually dictated by the shortest-lived element, or by accumulated drift (backlash, stiffness loss, positioning error) that makes the machine miss its specification long before anything breaks.

**Key vocabulary**

| Term | Meaning |
| --- | --- |
| Mission profile | Time history of loads, speeds, temperatures, and environment over the intended service life |
| Duty cycle | A repeating segment of the mission profile (for example one pick-and-place cycle) |
| Failure criterion | The condition that defines end of life (fracture, wear depth limit, backlash limit, noise, loss of accuracy) |
| Rating life ($L_{10}$, $B_{10}$) | Life reached or exceeded by 90% of a large population operating under stated conditions |
| Damage | A normalized measure of consumed life, with failure at a damage sum of about 1 |

### Failure Mechanisms of Mechanical Systems

| Mechanism | Driver | Typical robotic location | Typical end-of-life indicator |
| --- | --- | --- | --- |
| High-cycle fatigue (HCF) | Elastic cyclic stress over $10^4$ to $10^8$ cycles | Links, shafts, brackets, welds, bolts | Crack, fracture |
| Low-cycle fatigue (LCF) | Cyclic plastic strain, less than about $10^4$ cycles | Crash events, overload, thermal cycling | Crack, permanent deformation |
| Adhesive wear (galling, scuffing) | Metal-to-metal contact, high pressure, poor lubrication | Sliding bushings, gear flanks | Material transfer, seizure |
| Abrasive wear | Hard particles or asperities cutting a softer surface | Contaminated guides, seals, grippers | Scoring, dimensional loss |
| Surface fatigue (pitting, spalling) | Cyclic Hertzian contact stress | Rolling bearings, gear teeth, cam followers, ball screws | Pits, noise, vibration |
| Fretting and false brinelling | Micro-motion (a few micrometers) between nominally fixed surfaces | Flange joints, press fits, stationary or oscillating bearings | Fretting debris, indents in raceways, loosening |
| Corrosive and tribocorrosive wear | Moisture, chemicals, washdown | Food, pharma, outdoor robots | Pitting, rust, seal failure |
| Creep and relaxation | Sustained load and temperature | Polymer parts, bolted joints, belts | Loss of preload, deformation |
| Lubricant degradation | Temperature, shear, contamination, oxidation | All lubricated joints and gearboxes | Rising friction, temperature, wear debris |
| Electrical-mechanical wear | Flexing, bending cycles | Cables, hoses, slip rings | Conductor breakage, intermittent signals |

```mermaid
flowchart TD
    A["Mission profile: loads, speeds, temperature, environment"] --> B["Component stress and contact conditions"]
    B --> C{"Dominant damage process"}
    C --> D["Cyclic stress: fatigue crack initiation and growth"]
    C --> E["Sliding contact: adhesive and abrasive wear"]
    C --> F["Rolling contact: subsurface fatigue and pitting"]
    C --> G["Micro-motion: fretting and false brinelling"]
    C --> H["Environment: corrosion, lubricant aging, creep"]
    D --> I["Accumulated damage and drift"]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J["Failure criterion reached: fracture, wear limit, backlash, noise, accuracy loss"]
```

### Fatigue

#### Stress Cycle Definitions

For a cyclic stress with maximum $\sigma_{max}$ and minimum $\sigma_{min}$:

$$\sigma_a = \frac{\sigma_{max}-\sigma_{min}}{2}, \qquad \sigma_m = \frac{\sigma_{max}+\sigma_{min}}{2}, \qquad R = \frac{\sigma_{min}}{\sigma_{max}}$$

- $\sigma_a$ is the stress amplitude, $\sigma_m$ the mean stress, and $R$ the stress ratio.
- Fully reversed loading has $R = -1$ and $\sigma_m = 0$. A rotating shaft under steady bending is the classic example.
- Repeated tension has $R = 0$. A reciprocating link or a bolt under pulsating load behaves this way.

#### Stress-Life (S-N) Approach

The stress-life method relates stress amplitude to cycles to failure $N_f$, measured on smooth specimens (the S-N or Wöhler curve). In the high-cycle region, a straight line on log-log axes (Basquin relation) is a common approximation:

$$\sigma_a = \sigma_f' (2N_f)^b$$

where $\sigma_f'$ is the fatigue strength coefficient and $b$ the fatigue strength exponent (typically about $-0.05$ to $-0.12$ for metals). A practical engineering form passes a line through the point $(10^3, f\,S_{ut})$ and the point $(N_e, S_e)$:

$$\sigma_a = a\,N^{b}, \qquad b = -\frac{1}{\log_{10}(N_e/10^3)}\log_{10}\!\left(\frac{f\,S_{ut}}{S_e}\right), \qquad a = f\,S_{ut}\,(10^3)^{-b}$$

Here $S_{ut}$ is the ultimate tensile strength, $S_e$ the corrected endurance limit, $f$ a fraction of $S_{ut}$ at $10^3$ cycles (about 0.8 to 0.9 for many steels), and $N_e$ the knee of the curve (about $10^6$ for steels).

- **Ferrous materials (steels, titanium)** usually show a knee near $10^6$ to $10^7$ cycles and an endurance limit below which cycles of constant amplitude do not cause failure. Corrosion, variable amplitude loading, and surface damage can erode this limit in service.
- **Aluminum and other non-ferrous alloys** have no true endurance limit. Their S-N curve continues to slope downward, so a fatigue strength at a stated life (for example at $5\times10^8$ cycles) is used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">S-N Curve with Endurance Limit (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="205" y1="40" x2="205" y2="300" />
<line x1="330" y1="40" x2="330" y2="300" />
<line x1="455" y1="40" x2="455" y2="300" />
<line x1="580" y1="40" x2="580" y2="300" />
<line x1="80" y1="60" x2="580" y2="60" />
<line x1="80" y1="132" x2="580" y2="132" />
<line x1="80" y1="228" x2="580" y2="228" />
</g>
<g stroke="#333333" stroke-width="2">
<line x1="80" y1="40" x2="80" y2="300" />
<line x1="80" y1="300" x2="580" y2="300" />
</g>
<g font-size="11" fill="#222222" text-anchor="middle">
<text x="80" y="316">10³</text>
<text x="205" y="316">10⁴</text>
<text x="330" y="316">10⁵</text>
<text x="455" y="316">10⁶</text>
<text x="580" y="316">10⁷</text>
</g>
<g font-size="11" fill="#222222" text-anchor="end">
<text x="72" y="304">100</text>
<text x="72" y="232">200</text>
<text x="72" y="136">500</text>
<text x="72" y="64">1000</text>
</g>
<text x="330" y="345" text-anchor="middle" font-size="12" fill="#222222">Cycles to failure N (log scale)</text>
<text transform="translate(24,170) rotate(-90)" text-anchor="middle" font-size="12" fill="#222222">Stress amplitude, MPa (log scale)</text>
<polyline points="80,124 455,238 580,238" fill="none" stroke="#1f5fbf" stroke-width="3" />
<line x1="455" y1="238" x2="580" y2="276" stroke="#b04a00" stroke-width="2" stroke-dasharray="6 4" />
<circle cx="399.5" cy="221" r="5" fill="#cc2222" />
<line x1="404" y1="217" x2="446" y2="166" stroke="#cc2222" stroke-width="1" />
<g font-size="11" fill="#222222">
<text x="90" y="112">0.9 Sut at 10³ cycles</text>
<text x="330" y="90">Failure expected (above curve)</text>
<text x="110" y="285">Survival (below curve)</text>
<text x="450" y="154" fill="#cc2222">Example: 214 MPa,</text>
<text x="450" y="167" fill="#cc2222">about 3.6×10⁵ cycles</text>
<text x="462" y="231" fill="#1f5fbf">Ferrous: endurance limit Se</text>
<text x="470" y="292" fill="#b04a00">Non-ferrous: still sloping</text>
</g>
</svg>

#### Endurance Limit Modification (Marin Factors)

Specimen data must be adjusted to the real part:

$$S_e = k_a\,k_b\,k_c\,k_d\,k_e\,k_f\,S_e'$$

For steels, a common estimate for the specimen limit is $S_e' \approx 0.5\,S_{ut}$ for $S_{ut} \le 1400$ MPa, capped at about 700 MPa for higher strengths.

| Factor | Effect | Typical values (Shigley-style correlations, $S_{ut}$ in MPa) |
| --- | --- | --- |
| $k_a$ surface | Roughness and surface process | $k_a = a\,S_{ut}^{\,b}$; ground $a=1.58$, $b=-0.085$; machined or cold-drawn $a=4.51$, $b=-0.265$; hot-rolled $a=57.7$, $b=-0.718$; as-forged $a=272$, $b=-0.995$ |
| $k_b$ size | Larger stressed volume, larger chance of flaw | $k_b = 1.24\,d^{-0.107}$ for $2.79 \le d \le 51$ mm in rotating bending; $1.51\,d^{-0.157}$ for $51 < d \le 254$ mm |
| $k_c$ load type | Bending vs axial vs torsion | Bending 1.0; axial about 0.85; torsion about 0.59 |
| $k_d$ temperature | Strength change with temperature | Near 1.0 at room temperature; check data at elevated temperature |
| $k_e$ reliability | Statistical target | 50%: 1.000; 90%: 0.897; 99%: 0.814; 99.9%: 0.753; 99.99%: 0.702 |
| $k_f$ miscellaneous | Corrosion, residual stress, plating, fretting | Case dependent; if stress concentrations are handled with $K_f$, avoid double counting |

#### Stress Concentration

Geometric discontinuities (shoulders, keyways, holes, threads, fillets) raise local stress. The theoretical factor $K_t$ comes from charts or finite element analysis. The fatigue notch factor accounts for notch sensitivity $q$ (0 to 1):

$$K_f = 1 + q\,(K_t - 1)$$

For ductile materials under fatigue, $K_f$ is applied to the alternating stress component (and often to the mean component only if the local stress remains elastic). Sharp notches in high-strength steels show high sensitivity ($q$ near 1), while cast irons are notch-insensitive due to internal flaws.

#### Mean Stress Effects

A tensile mean stress reduces allowable alternating stress. The classic failure criteria, expressed with a design factor $n$, are:

- **Modified Goodman:** $\dfrac{\sigma_a}{S_e} + \dfrac{\sigma_m}{S_{ut}} = \dfrac{1}{n}$ (conservative for ductile materials, a common default)
- **Gerber:** $\dfrac{n\,\sigma_a}{S_e} + \left(\dfrac{n\,\sigma_m}{S_{ut}}\right)^2 = 1$ (better fit to ductile metal data)
- **Soderberg:** $\dfrac{\sigma_a}{S_e} + \dfrac{\sigma_m}{S_y} = \dfrac{1}{n}$ (very conservative, includes yield)
- **Langer yield check:** $\sigma_a + \sigma_m \le \dfrac{S_y}{n}$ (prevents first-cycle yielding)

For bolted joints, the mean stress is dominated by preload, and the alternating bolt stress is only a fraction of the external load amplitude. With external load $P$ varying between 0 and $P_{max}$ and joint stiffness constant $C = \dfrac{k_b}{k_b+k_m}$ (bolt stiffness over total stiffness):

$$\sigma_a = \frac{C\,P_{max}}{2\,A_t}$$

where $A_t$ is the tensile stress area. A stiff clamped joint (small $C$) transfers little of the external fluctuation to the bolt, which is why proper preload is the primary fatigue protection for fasteners.

#### Multiaxial Stresses

For combined bending and torsion, convert to equivalent von Mises amplitude and mean values (applying $K_f$ to each component):

$$\sigma_a' = \sqrt{\sigma_{a}^2 + 3\tau_{a}^2}, \qquad \sigma_m' = \sqrt{\sigma_{m}^2 + 3\tau_{m}^2}$$

then apply a mean-stress criterion. Non-proportional loading (principal axes rotating during a cycle) needs critical-plane methods, because von Mises can be non-conservative.

#### Variable Amplitude Loading and Damage Accumulation

Real mission profiles rarely have constant amplitude. The workflow is:

1. Record or simulate the stress (or load) time history at the critical location.
2. **Rainflow cycle counting** reduces it to a set of closed hysteresis cycles, each with a range and a mean (the standard method, for example ASTM E1049).
3. For each cycle block $i$ with $n_i$ cycles at amplitude $\sigma_{a,i}$, find the cycles to failure $N_i$ from the S-N curve.
4. Sum the damage with the **Palmgren–Miner linear damage rule**:

$$D = \sum_i \frac{n_i}{N_i}$$

Failure is predicted at $D \approx 1$. Experimental scatter is large (observed critical sums commonly span roughly 0.3 to 3), so designs carry a margin, for example a target of $D \le 0.5$ or an explicit scatter factor on life.

Two Miner variants differ in how they treat cycles below the knee: the **elementary** rule extends the S-N slope below the endurance limit and counts those cycles, while the **Haibach modified** rule uses a shallower slope (typically $2m-1$) below the knee. Both are more conservative than ignoring small cycles, which matters because small cycles do contribute once larger cycles have initiated cracks. Linear damage summation ignores load sequence effects, so overload retardation and early high loads that change residual stresses are not captured.

#### Strain-Life Approach

For low-cycle fatigue or notches with local plasticity, the strain-life (Coffin–Manson–Basquin) relation uses total strain amplitude:

$$\frac{\Delta\varepsilon}{2} = \frac{\sigma_f'}{E}(2N_f)^b + \varepsilon_f'(2N_f)^c$$

where $E$ is Young's modulus, $\varepsilon_f'$ the fatigue ductility coefficient, and $c$ the fatigue ductility exponent (about $-0.5$ to $-0.7$). The first term dominates at long life (elastic), the second at short life (plastic). Neuber or equivalent-strain-energy rules estimate local notch strains from nominal elastic stresses. Mean stress corrections (such as Morrow or Smith–Watson–Topper) are applied.

#### Fatigue Crack Growth (Fracture Mechanics)

When flaws are present (casting defects, weld toes, scratches), or when inspection intervals must be set, crack propagation is modeled with the Paris law:

$$\frac{da}{dN} = C\,(\Delta K)^m, \qquad \Delta K = Y\,\Delta\sigma\sqrt{\pi a}$$

where $a$ is crack length, $\Delta K$ the stress intensity factor range, $Y$ a geometry factor, and $C$ and $m$ material constants (for steels $m$ is often about 3). Integrating from initial size $a_0$ to critical size $a_c$ for constant $Y$ and $m \ne 2$:

$$N = \frac{a_c^{\,1-m/2} - a_0^{\,1-m/2}}{C\,(1-m/2)\,\left(Y\,\Delta\sigma\sqrt{\pi}\right)^m}$$

The critical crack length comes from the fracture toughness $K_{Ic}$:

$$a_c = \frac{1}{\pi}\left(\frac{K_{Ic}}{Y\,\sigma_{max}}\right)^2$$

Because $N$ depends strongly on $a_0$ and on the exponent $m$ (a 10% stress error changes life by about 30% for $m=3$), crack-growth predictions are used for inspection planning and damage-tolerant design, not for precise life guarantees.

#### Welds, Castings, and Composites

- **Welded joints** are usually assessed by nominal-stress or hot-spot detail classes (for example the IIW approach), where a FAT class gives the stress range at $2\times10^6$ cycles and the slope is typically $m=3$. Mean stress has little effect because of high tensile residual stresses at the weld.
- **Castings** include porosity, so scatter is higher and notch sensitivity is lower. Design with larger safety margins and verify with prototype testing.
- **Fiber composites** fatigue by matrix cracking and delamination rather than single dominant cracks, with strongly direction-dependent S-N behavior. Test-based design is standard.

**Example**

A steel shaft carries a fully reversed bending moment in a robot joint. Given:

- $S_{ut} = 600$ MPa, diameter $d = 20$ mm, machined surface
- Reliability target 99%
- Shoulder fillet with $K_t = 1.8$ and notch sensitivity $q = 0.85$
- Bending moment amplitude $M = 60$ N·m

Corrected endurance limit:

- $S_e' = 0.5 \times 600 = 300$ MPa
- $k_a = 4.51 \times 600^{-0.265} \approx 0.828$
- $k_b = 1.24 \times 20^{-0.107} \approx 0.900$
- $k_c = 1$, $k_d = 1$, $k_e = 0.814$

$$S_e = 0.828 \times 0.900 \times 0.814 \times 300 \approx 182\ \text{MPa}$$

Local stress amplitude:

$$K_f = 1 + 0.85(1.8 - 1) = 1.68, \qquad \sigma_{nom} = \frac{32M}{\pi d^3} = \frac{32 \times 60}{\pi (0.020)^3} \approx 76.4\ \text{MPa}$$



$$\sigma_a = K_f\,\sigma_{nom} \approx 1.68 \times 76.4 \approx 128\ \text{MPa}$$



$$n = \frac{S_e}{\sigma_a} \approx \frac{182}{128} \approx 1.42$$

The shaft has infinite-life capability at 99% reliability with a design factor of about 1.4.

Now consider a more severe case with $M = 100$ N·m. Then $\sigma_{nom} \approx 127.3$ MPa and $\sigma_a \approx 1.68 \times 127.3 \approx 214$ MPa, which exceeds $S_e$, so life is finite. Take $f = 0.9$ (an approximate value), so $f\,S_{ut} = 540$ MPa:

$$b = -\frac{1}{3}\log_{10}\!\left(\frac{540}{182}\right) \approx -0.157, \qquad a = 540 \times (10^3)^{0.157} \approx 1602\ \text{MPa}$$



$$N = \left(\frac{214}{1602}\right)^{1/b} = (0.1335)^{-6.35} \approx 3.6\times10^{5}\ \text{cycles}$$

**Conclusion of the example:** a 67% increase in moment moves the shaft from infinite life to roughly $3.6\times10^5$ cycles, which illustrates the steepness of the S-N relationship (a 10% change in stress changes life by about a factor of two in this example).

### Wear

#### Wear Mechanisms and Laws

Wear behavior depends on the entire tribological system (materials, surface finish, load, speed, temperature, lubricant, contamination), not on material hardness alone. Wear rates measured on one test rig should be transferred to another system only with caution.

The **Archard wear law** relates worn volume $V$ to normal load $F_N$, sliding distance $s$, and hardness $H$ of the softer surface:

$$V = k\,\frac{F_N\,s}{H} = k_w\,F_N\,s$$

where $k$ is a dimensionless wear coefficient and $k_w = k/H$ the specific wear rate (commonly in mm³/(N·m)). Dividing by the apparent contact area $A$ gives the linear wear depth:

$$h = \frac{V}{A} = k_w\,p\,s$$

with contact pressure $p = F_N/A$. The model assumes steady-state wear with a stable mechanism. It does not capture the high initial run-in rate, abrupt transitions (for example from mild to severe wear above a critical pressure and speed), or third-body effects, so specific wear rates should come from tests close to the real operating conditions.

#### PV Limit for Plain Bearings

For plain (sliding) bearings and bushings, the pressure-velocity product combines contact pressure $P$ and sliding speed $V$ as a heat-generation indicator:

$$P = \frac{F}{d\,L}, \qquad PV = P \times V$$

where $d$ is the bore diameter and $L$ the length. Suppliers publish maximum $P$, maximum $V$, and maximum $PV$ for each material (self-lubricating polymer, sintered bronze, composite). Exceeding $PV$ raises interface temperature, softens polymers, and accelerates wear sharply. Also check that the wear rate at the operating $PV$ is acceptable, because staying inside the limit does not by itself guarantee long life.

#### Lubrication Regimes

The film thickness ratio compares the minimum lubricant film to surface roughness:

$$\lambda = \frac{h_{min}}{\sqrt{R_{q1}^2 + R_{q2}^2}}$$

| Regime | Condition | Behavior |
| --- | --- | --- |
| Boundary | $\lambda < 1$ | Asperity contact dominates, high wear, additives and surface layers matter |
| Mixed | $1 \le \lambda \le 3$ | Load shared between asperities and film |
| Full film (hydrodynamic or elastohydrodynamic) | $\lambda > 3$ | Surfaces separated, wear very low |

The Stribeck curve plots friction against speed-viscosity-load. Robot joints often operate at low speed, with frequent reversals and standstill, so they spend much of their life in boundary or mixed lubrication where wear and stick-slip dominate. This is why grease selection, seal friction, and break-in behavior matter for joint reducers and bearings.

Grease life also depends on temperature. A commonly cited rule of thumb is that grease life roughly halves for every 15 °C rise above about 70 °C (and roughly doubles for each equal drop, within limits). This is a rule of thumb and should be replaced with manufacturer data. More generally, thermally driven aging follows an Arrhenius form:

$$\text{life} \propto \exp\!\left(\frac{E_a}{k_B\,T}\right)$$

with activation energy $E_a$, Boltzmann constant $k_B$, and absolute temperature $T$.

#### Hertzian Contact Stress

Rolling bearings, gear teeth, cam followers, and ball screws transmit loads through very small contact areas. Contact mechanics for elastic bodies uses the effective modulus and radius:

$$\frac{1}{E^*} = \frac{1-\nu_1^2}{E_1} + \frac{1-\nu_2^2}{E_2}, \qquad \frac{1}{R^*} = \frac{1}{R_1} + \frac{1}{R_2}$$

For a sphere on a flat or two spheres (point contact):

$$a = \left(\frac{3\,F\,R^*}{4\,E^*}\right)^{1/3}, \qquad p_0 = \frac{3F}{2\pi a^2}$$

For a cylinder (line contact) of length $L$ under load $F$:

$$p_0 = \sqrt{\frac{F\,E^*}{\pi\,L\,R^*}}$$

The maximum shear stress occurs below the surface (about $0.3\,p_0$ at a depth of roughly half the contact half-width). Repeated stressing initiates subsurface cracks that propagate to the surface as pits or spalls. Because contact stress rises with the cube root of load for a point contact, and life varies with a high power of stress, small load increases cause large life reductions. This is the physical origin of the cubic load-life relations used for bearings, ball screws, and linear guides.

#### Fretting and False Brinelling

Small relative displacements (micrometers) between nominally stationary surfaces break up protective films and generate debris, leading to wear scars and, under cyclic stress, fretting fatigue, where the endurance limit can drop by a large fraction. False brinelling is a similar process in rolling bearings that oscillate through small angles or sit under vibration (including during transport): the rolling elements wipe lubricant from the contact, and the raceway develops indentation-like marks without any overload.

Mitigation options:

- Increase preload or clamp force so micro-slip stops.
- Add compliant interlayers or coatings (for example DLC, solid lubricants).
- Use grease formulated for oscillation, and make oscillation amplitude large enough to re-supply lubricant.
- Lock rotors during transport and apply periodic joint motion strategies for idle robots.

**Example**

A self-lubricating bushing supports an oscillating robot joint:

- Journal diameter $d = 12$ mm, length $L = 10$ mm, so projected area $A = 120$ mm²
- Radial load $F = 600$ N
- Oscillation of $\pm 30°$ (60° stroke) at 2 cycles per second
- Allowable wear depth 0.1 mm
- Assumed specific wear rate $k_w = 5\times10^{-7}$ mm³/(N·m) (illustrative, to be replaced by test data)

Sliding distance per cycle (one forward and one return stroke):

$$s_{cycle} = 2 \times \pi d \times \frac{60}{360} = 2 \times 6.283 \approx 12.57\ \text{mm} = 0.01257\ \text{m}$$

Wear volume per cycle and depth per cycle (assuming load spread uniformly over the projected area):

$$V_{cycle} = k_w\,F\,s_{cycle} = 5\times10^{-7} \times 600 \times 0.01257 \approx 3.77\times10^{-6}\ \text{mm}^3$$



$$h_{cycle} = \frac{V_{cycle}}{A} = \frac{3.77\times10^{-6}}{120} \approx 3.14\times10^{-8}\ \text{mm}$$



$$N_{wear} = \frac{0.1}{3.14\times10^{-8}} \approx 3.2\times10^{6}\ \text{cycles}$$

At 2 cycles per second this is about $1.6\times10^6$ s, or roughly 440 hours of continuous oscillation.

PV check: $P = 600/120 = 5$ MPa, mean sliding speed $= 0.01257 \times 2 \approx 0.0251$ m/s, so $PV \approx 0.126$ MPa·m/s. This value must be compared with the supplier's rated PV limit.

**Conclusion of the example:** if the requirement is tens of thousands of operating hours, this design misses the target by a large margin. Options are a larger projected area (lower $p$), a material with lower $k_w$, a rolling bearing for this joint, or a replaceable wear sleeve with a defined service interval.

### Lifetime of Robotic Components

#### Rolling Bearings

The basic rating life (ISO 281) for a bearing under constant load, with 90% reliability, is:

$$L_{10} = \left(\frac{C}{P}\right)^p \quad \text{(millions of revolutions)}$$

where $C$ is the basic dynamic load rating, $P$ the equivalent dynamic load, and $p = 3$ for ball bearings and $10/3$ for roller bearings. With rotational speed $n$ in rpm:

$$L_{10h} = \frac{10^6}{60\,n}\left(\frac{C}{P}\right)^p$$

The equivalent load combines radial and axial components: $P = X\,F_r + Y\,F_a$, with factors $X$ and $Y$ from the bearing catalog. The modified rating life adds factors for reliability, lubrication, contamination, and fatigue load limit:

$$L_{nm} = a_1\,a_{ISO}\,L_{10}$$

where $a_1$ adjusts for reliability levels other than 90% and $a_{ISO}$ accounts for lubrication condition and contamination (check the current edition of ISO 281 and the bearing manufacturer's tools).

For varying load and speed, use the load-averaged equivalent load:

$$P_m = \left(\frac{\sum_i P_i^{\,p}\,n_i\,t_i}{\sum_i n_i\,t_i}\right)^{1/p}$$

**Robot-specific cautions:**

- Slow-speed, oscillating bearings (small angular travel) do not follow the continuous-rotation assumptions behind $L_{10}$. Manufacturers give separate guidance (static load rating checks, equivalent revolutions, or oscillating-bearing methods).
- Shock loads and collision events can exceed the static capacity $C_0$ and leave permanent raceway dents. Check peak loads against $C_0$ with a safety factor.
- Moment loads on cross-roller bearings and four-point contact bearings require the equivalent-load formulas from the vendor.

**Example**

A ball bearing with $C = 12.7$ kN carries an equivalent load $P = 3.0$ kN at $n = 60$ rpm:

$$L_{10} = \left(\frac{12.7}{3.0}\right)^3 \approx 75.9\ \text{million revolutions}$$



$$L_{10h} = \frac{75.9\times10^6}{60 \times 60} \approx 21{,}100\ \text{hours}$$

Raising the load by 20% to 3.6 kN reduces life by a factor of $1.2^3 \approx 1.73$, to about 12,200 hours.

#### Strain-Wave (Harmonic) Gears, Cycloidal, and Planetary Reducers

Reduction gears in robot joints are rated by the manufacturer against rated torque, rated speed, and a rated life (typically as $L_{10}$ in hours, for strain-wave gears the limiting elements are the flexspline and the wave-generator bearing). A commonly used averaging and life adjustment (follow the supplier's exact formulation and symbols) is:

$$T_{av} = \left(\frac{\sum_i n_i\,t_i\,|T_i|^3}{\sum_i n_i\,t_i}\right)^{1/3}, \qquad L_{10} = L_n\left(\frac{T_r}{T_{av}}\right)^3\left(\frac{N_r}{N_{av}}\right)$$

where $L_n$ is the catalog rated life at rated torque $T_r$ and rated speed $N_r$, and $N_{av}$ is the time-averaged input speed over the cycle (dwell handling differs between vendors). Besides this average-torque check, each gear must also pass limits for peak torque at start and stop, momentary peak (collision) torque, maximum average input speed, and allowable tilting moment on the output bearing.

Wear in reducers shows up as increased backlash, lost motion, torsional stiffness change, noise, and temperature rise, so these are used as practical end-of-life indicators.

**Example (illustrative values)**

A joint reducer sees a 4-second cycle at the gear input:

| Phase | Torque $T_i$ (N·m) | Input speed $n_i$ (rpm) | Time $t_i$ (s) |
| --- | --- | --- | --- |
| Acceleration | 60 | 1000 | 0.5 |
| Constant velocity | 25 | 2000 | 2.0 |
| Deceleration | 50 | 1000 | 0.5 |
| Dwell (holding) | 5 | 0 | 1.0 |

$$\sum n_i t_i = 500 + 4000 + 500 = 5000, \qquad \sum n_i t_i T_i^3 = 108{,}000{,}000 + 62{,}500{,}000 + 62{,}500{,}000 = 233{,}000{,}000$$



$$T_{av} = \left(\frac{233{,}000{,}000}{5000}\right)^{1/3} = (46{,}600)^{1/3} \approx 36.0\ \text{N·m}$$



$$N_{av} = \frac{5000}{4.0} = 1250\ \text{rpm}$$

Assume a catalog life $L_n = 7000$ h at $T_r = 60$ N·m and $N_r = 2000$ rpm (hypothetical values):

$$L_{10} = 7000 \times \left(\frac{60}{36}\right)^3 \times \frac{2000}{1250} = 7000 \times 4.63 \times 1.6 \approx 51{,}900\ \text{hours}$$

This corresponds to roughly $4.7\times10^7$ four-second cycles. The acceleration torque of 60 N·m must still be checked against the vendor's allowable peak-torque limit.

#### Ball Screws and Linear Guides

Both use rolling elements in recirculating paths and obey cubic load-life relations:

- **Ball screws:** $L_{10} = \left(\dfrac{C_a}{F_m}\right)^3 \times 10^6$ revolutions, where $C_a$ is the dynamic load rating and $F_m$ the cubic-mean load $F_m = \left(\dfrac{\sum F_i^3 n_i t_i}{\sum n_i t_i}\right)^{1/3}$. Travel life is revolutions times lead.
- **Linear guides:** $L = \left(\dfrac{C}{F_m}\right)^3 \times 50$ km for a 50 km basis rating (some manufacturers use 100 km; verify the basis in the catalog). Preload, moment loads, and contamination reduce life.

**Example:** a ball screw with $C_a = 18$ kN and $F_m = 3$ kN has $L_{10} = 6^3 \times 10^6 = 216$ million revolutions. With a 10 mm lead, that is $2.16\times10^9$ mm, or about 2160 km of travel.

#### Other Life-Limited Elements

| Element | Life-limiting mechanism | Typical life model or indicator |
| --- | --- | --- |
| Timing belts | Tooth shear, tensile cord fatigue, wear, tension loss | Rated by power capacity and tension; vendor service-life factors |
| Chains | Joint wear (elongation), pin fatigue | Elongation limit, often about 2% to 3% of pitch length |
| Springs | Fatigue (shear stress amplitude and mean) | Goodman or Gerber on shear stress; shot-peened springs last longer |
| Flexible cables and hoses | Conductor fatigue from bending, abrasion | Vendor-rated bend cycles at a given bend radius ratio and travel |
| Seals | Lip wear, elastomer aging, compression set | Hours at temperature and speed; leakage |
| Couplings, clutches, brakes | Friction lining wear, element fatigue, thermal damage | Energy-based or wear-depth-based limits |
| End-of-arm tooling | Finger wear, suction cup aging, pneumatic seal wear | Cycle counts; inspection intervals |
| Fasteners | Fatigue, loosening, relaxation | Joint design (VDI 2230 style) and preload retention |

### Reliability Statistics for Lifetime

#### Weibull Model

Life data for wear-out mechanisms are commonly fitted with a two-parameter Weibull distribution with reliability function:

$$R(t) = \exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right]$$

where $\eta$ is the characteristic life (63.2% failed) and $\beta$ the shape parameter:

- $\beta < 1$: failure rate decreases with time (early-life or infant mortality failures).
- $\beta \approx 1$: roughly constant failure rate (random failures).
- $\beta > 1$: failure rate increases with time (wear-out); fatigue and wear typically show $\beta$ of about 1.5 to 4 or more, and rolling bearings are often fitted around 1.1 to 1.5 (varies by source and data set).

The $L_{10}$ life relates to the Weibull parameters by:

$$L_{10} = \eta\,(-\ln 0.9)^{1/\beta} = \eta\,(0.10536)^{1/\beta}$$

**Example:** with $\beta = 1.5$ and $L_{10} = 20{,}000$ h, $\eta = 20{,}000/(0.10536)^{0.667} \approx 89{,}600$ h. The median life is $\eta\,(\ln 2)^{1/\beta} \approx 70{,}200$ h, about 3.5 times $L_{10}$. This is why a design quoted at "average life" is not the same as one quoted at $L_{10}$.

#### Series Systems

A system fails when any critical element fails. Assuming independent elements:

$$R_{sys}(t) = \prod_i R_i(t)$$

**Example:** a six-axis arm where each joint has a reliability of 0.98 over the mission has $R_{sys} = 0.98^6 \approx 0.886$. A seemingly good per-joint reliability yields only about 88.6% at the system level, so component reliability targets must be set from the system target (apportionment) rather than assumed.

#### Test Planning and Confidence

A zero-failure (success-run) test demonstrates reliability $R$ at confidence $C$ with $n$ samples, each tested to the target life:

$$n = \frac{\ln(1-C)}{\ln R}$$

For $R = 0.90$ and $C = 0.90$: $n = \ln 0.1 / \ln 0.9 \approx 21.9$, so 22 units. If each unit is tested to a multiple $k$ of the target life and the Weibull shape $\beta$ is known (or conservatively assumed), the sample size reduces (bogey testing):

$$n = \frac{\ln(1-C)}{\ln R\cdot k^{\beta}}$$

With $k = 2$ and $\beta = 2$: $n \approx 21.9/4 \approx 5.5$, so 6 units. The result depends directly on the assumed $\beta$, so an optimistic $\beta$ gives an unconservative test plan.

#### Accelerated Testing

- **Load acceleration:** apply higher stress and extrapolate using the inverse power law $N \propto S^{-k}$, where $k$ follows from the S-N slope ($k = 1/|b|$ for metal fatigue; $k \approx 3$ for rolling contact life).
- **Thermal acceleration:** use the Arrhenius form with a defined activation energy $E_a$ for lubricant or polymer aging:

$$AF = \exp\!\left[\frac{E_a}{k_B}\left(\frac{1}{T_{use}} - \frac{1}{T_{test}}\right)\right]$$

- Accelerating factors must not change the failure mechanism. A test run at a temperature that melts the lubricant or a load that causes plastic deformation tests a different failure mode than service.

### Mission Profile and Load Spectrum Development

Reliable life estimates start with a realistic load spectrum:

1. **Define use cases:** payloads, reach, speed and acceleration limits, cycle times, duty (hours per day), environment, and expected service life (for example 10 years at 16 h/day).
2. **Generate dynamic loads:** multibody or rigid-body dynamics simulation for each motion profile gives joint torques, bearing forces, and structural loads. Include payload variation, end-effector process forces, and abnormal events (emergency stops, collisions).
3. **Resolve to local stress:** use finite element analysis (FEA) or load-to-stress transfer functions at critical locations.
4. **Count cycles and build the histogram:** rainflow counting for structural stress, load-speed-time bins for bearings, gears, and screws.
5. **Scale to lifetime:** multiply the damage per duty cycle by the number of duty cycles.
6. **Include rare events:** crash or overload cycles can dominate fatigue damage at stress concentrations even when infrequent.
7. **Account for scatter and uncertainty:** use design factors or probabilistic methods covering load estimation errors, material scatter, manufacturing variation, and model uncertainty.

### Structural Dynamics and Vibration Fatigue

Lightweight robot structures have low-frequency modes that amplify load cycles. Two practical approaches:

- **Time-domain:** simulate or measure stress histories (strain gauges) and apply rainflow counting and Miner's rule.
- **Frequency-domain (random vibration):** for broadband excitation, such as from vehicles (mobile robots) or machine-mounted equipment, use a power spectral density (PSD) description. Miles' equation gives the RMS response of a single-degree-of-freedom system to flat random input:

$$G_{rms} = \sqrt{\frac{\pi}{2}\,f_n\,Q\,W(f_n)}$$

where $f_n$ is the natural frequency, $Q$ the amplification factor, and $W(f_n)$ the input acceleration spectral density at $f_n$ (in g²/Hz). A common three-band simplification (Steinberg) assumes the response exceeds 1σ about 68.3% of the time, 2σ about 27.1%, and 3σ about 4.3%, and sums damage over those levels. Spectral methods such as Dirlik's estimate rainflow range distributions directly from the stress PSD.

Resonance control (stiffness, damping, avoiding excitation frequencies) is usually the cheapest life-extension measure for vibration-limited structures.

### Design Measures for Durability

| Strategy | Measures |
| --- | --- |
| Reduce stress | Generous fillets, smooth section transitions, relief grooves, symmetric load paths, avoid notches in high-stress areas, increase section where bending peaks |
| Improve surface condition | Fine machining, shot or laser peening (compressive residual stress), cold rolling of fillets and threads, nitriding or case hardening |
| Reduce wear | Harder or compatible material pairs, coatings (hard anodize for aluminum, DLC, PVD, hard chrome), sacrificial replaceable wear parts, solid lubricants |
| Manage contact | Larger contact area, preloaded joints to stop micro-slip, controlled alignment, avoid edge loading (crowned rollers, proper mounting tolerances) |
| Control the environment | Seals and wipers, labyrinths, positive-pressure housings, filtration, corrosion protection, thermal management |
| Lubrication | Correct grease or oil type for temperature and speed, relubrication intervals, quantity control, periodic joint motion for idle robots |
| Fasteners | Adequate preload, torque-angle control, locking features, tolerance on joint stiffness, avoid bolts in shear |
| Materials | Select for fatigue strength, toughness, and cleanliness; avoid mixing materials that galvanically couple |
| Redundancy and derating | Operate at a fraction of rated loads, speeds, and temperatures; increase margin on critical joints |
| Maintainability | Design service access, modular replaceable joints and cable sets, indicators for wear |

### Validation, Testing, and Condition Monitoring

#### Test Standards and Methods (verify current editions)

- Fatigue testing of materials: ASTM E466 (force-controlled), ASTM E606 (strain-controlled), ASTM E647 (crack growth).
- Wear testing: ASTM G99 (pin-on-disk), ASTM G133 (linear reciprocating ball-on-flat).
- Design guidelines: ISO 281 (rolling bearing rating life), ISO 76 (static load rating), ISO 6336 (gear load capacity), DIN 743 (shaft load capacity), VDI 2230 (bolted joints), IIW recommendations (welded joints), FKM guideline (analytical strength assessment).
- Component testing: reducer endurance runs on dynamometers, joint-level cycling with representative duty cycles, robot-level accelerated mission tests, and accelerated vibration and thermal tests.

#### Condition Monitoring Indicators

| Indicator | Detects | Notes |
| --- | --- | --- |
| Vibration spectrum and envelope analysis | Bearing and gear defects | Look for defect frequencies and harmonics |
| Motor current signature | Gear mesh faults, load changes, friction increase | Uses existing drive data |
| Temperature (motor, gearbox, bearing) | Lubrication degradation, overload, seal drag | Normalize against load and ambient |
| Torque ripple and friction estimate | Wear, contamination, lubricant aging | Trend per joint over time |
| Backlash and lost-motion measurement | Gear wear, loose joints | Periodic test motions at standstill |
| Oil or grease analysis | Debris, ferrous particles, viscosity | Off-line sampling, limited for sealed-for-life units |
| Acoustic emission | Crack growth, severe wear | Specialist use |

Rolling bearing defect frequencies for shaft speed $f_r$ (Hz), $n$ rolling elements, ball diameter $d$, pitch diameter $D$, and contact angle $\varphi$:

$$\text{BPFO} = \frac{n}{2}f_r\left(1-\frac{d}{D}\cos\varphi\right), \qquad \text{BPFI} = \frac{n}{2}f_r\left(1+\frac{d}{D}\cos\varphi\right)$$



$$\text{FTF} = \frac{f_r}{2}\left(1-\frac{d}{D}\cos\varphi\right), \qquad \text{BSF} = \frac{D}{2d}f_r\left[1-\left(\frac{d}{D}\cos\varphi\right)^2\right]$$

(BPFO and BPFI are the ball pass frequencies of the outer and inner race, FTF the cage frequency, BSF the ball spin frequency.)

**Example:** a bearing with $n=9$ balls, $d=7.94$ mm, $D=39$ mm, $\varphi=0$, running at 1500 rpm ($f_r=25$ Hz) gives $d/D=0.2036$, so BPFO $= 4.5 \times 25 \times 0.7964 \approx 89.6$ Hz and BPFI $= 4.5 \times 25 \times 1.2036 \approx 135.4$ Hz. Peaks in the envelope spectrum at these frequencies and their harmonics point to outer-race or inner-race damage respectively.

#### Remaining Useful Life (RUL) Estimation

Prognostics combine a health indicator (for example growing backlash or vibration energy) with a degradation model:

- **Threshold extrapolation:** fit a trend (linear, exponential) and extrapolate to the failure threshold, with confidence bounds.
- **Stochastic processes:** Wiener or gamma processes model random degradation paths, giving a distribution of time to threshold crossing.
- **Physics-informed or particle-filter methods:** update model parameters (for example wear coefficient) as measurements arrive.
- **Data-driven methods:** regression or neural models trained on run-to-failure data (which is scarce for high-reliability components, so transfer from test benches is common).

Whichever method is used, state the uncertainty, and choose maintenance actions (predictive, preventive, or run-to-failure for non-critical items) according to failure consequence and cost.

### Lifetime Estimation Workflow

```mermaid
flowchart TD
    A["Define requirements: service life, reliability target, failure criteria"] --> B["Build mission profile and duty cycles"]
    B --> C["Dynamic simulation: joint torques, bearing and structural loads"]
    C --> D["Component sizing and stress analysis, FEA at critical locations"]
    D --> E{"Mechanism per component"}
    E --> F["Structural fatigue: S-N, rainflow, Miner, fracture mechanics"]
    E --> G["Rolling elements: L10 with load averaging"]
    E --> H["Sliding contacts: Archard wear, PV limit, lubrication"]
    E --> I["Reducers and screws: catalog life with duty-cycle torque"]
    F --> J["Apply scatter factors and reliability adjustment"]
    G --> J
    H --> J
    I --> J
    J --> K["System reliability: series model and apportionment"]
    K --> L{"Targets met?"}
    L -->|No| M["Redesign: geometry, material, surface, lubrication, derating"]
    M --> D
    L -->|Yes| N["Validation tests: component, joint, robot-level accelerated tests"]
    N --> O["Deploy with condition monitoring and maintenance plan"]
    O --> P["Field data feeds back into load spectra and models"]
```

### Reference Implementation

The following Python sketch combines the S-N line, rainflow counting, Miner's rule, and a Weibull conversion. It uses the third-party `rainflow` package (`pip install rainflow`), whose `count_cycles` function returns `(range, count)` pairs. Mean stress correction, notch factors, and scatter factors are deliberately omitted and must be added for real assessments.

```python
import math
import rainflow  # pip install rainflow


def sn_life(sigma_a, S_ut, S_e, f=0.9, N_e=1e6):
    """Cycles to failure from a straight S-N line through (1e3, f*S_ut) and (N_e, S_e).
    Returns inf at or below the endurance limit (ferrous-type behavior)."""
    if sigma_a <= S_e:
        return math.inf
    b = -math.log10(f * S_ut / S_e) / math.log10(N_e / 1e3)
    a = f * S_ut * (1e3) ** (-b)
    return (sigma_a / a) ** (1.0 / b)


def miner_damage(stress_history, S_ut, S_e, repeats=1.0):
    """Palmgren-Miner damage for a stress history repeated 'repeats' times.
    The history is a sequence of local stress values (MPa), already including K_f."""
    damage = 0.0
    for stress_range, count in rainflow.count_cycles(stress_history):
        sigma_a = stress_range / 2.0
        N = sn_life(sigma_a, S_ut, S_e)
        if math.isfinite(N):
            damage += count * repeats / N
    return damage


def equivalent_load(loads, speeds, times, p=3.0):
    """Load-averaged equivalent load (p=3 for ball bearings, screws, guides)."""
    num = sum((F ** p) * n * t for F, n, t in zip(loads, speeds, times))
    den = sum(n * t for n, t in zip(speeds, times))
    return (num / den) ** (1.0 / p)


def bearing_l10h(C, P, rpm, p=3.0):
    """Basic rating life in hours (90% reliability), constant load and speed."""
    return 1e6 / (60.0 * rpm) * (C / P) ** p


def weibull_eta_from_l10(l10, beta):
    """Characteristic life eta from an L10 value and shape parameter beta."""
    return l10 / (-math.log(0.9)) ** (1.0 / beta)


def weibull_reliability(t, eta, beta):
    return math.exp(-((t / eta) ** beta))


if __name__ == "__main__":
    # Shaft example from the text: sigma_a = 214 MPa, S_ut = 600 MPa, S_e = 182 MPa
    print(f"{sn_life(214.0, 600.0, 182.0):.2e}")           # approximately 3.6e5 cycles
    print(f"{bearing_l10h(12.7, 3.0, 60):.0f} h")          # approximately 21,100 h
    print(f"{weibull_eta_from_l10(20000, 1.5):.0f} h")     # approximately 89,600 h
```

Treat these numbers as consistency checks against the worked examples above, not as validated design values.

### Common Pitfalls

- Using catalog $L_{10}$ for oscillating, low-speed, shock-loaded, or moment-loaded joints without the vendor's method for those conditions.
- Applying specimen S-N data without Marin factors, notch factors, and size effects.
- Ignoring rare overload events and collision loads that dominate local fatigue damage or exceed the static capacity of bearings.
- Treating the Miner sum of exactly 1 as a safe limit instead of applying scatter and reliability margins.
- Averaging torques arithmetically instead of with the cubic-mean (or $p$-th power) weighting appropriate to the failure mechanism.
- Assuming a single wear coefficient from a different material pair, surface finish, or lubricant, and ignoring run-in and transitions in wear regime.
- Specifying "mean life" or MTBF for wear-out components instead of $B_{10}$ or $L_{10}$, which hides the early-failure tail.
- Neglecting the system view: many individually reliable components still give a low system reliability in series.
- Accelerating tests so far that a different failure mechanism appears.
- Treating condition-monitoring thresholds as universal rather than normalizing for load, speed, and temperature.

**Key Points**

- Fatigue life depends steeply on local stress amplitude, so corrections for stress concentration, surface, size, mean stress, and reliability are essential; a 10% stress change can alter life by a factor of two or more.
- Variable-amplitude loading is handled by rainflow counting plus linear damage accumulation (Palmgren–Miner), with margin for the scatter of the damage sum.
- Wear is a system property. Archard's law gives first-order wear depth estimates ($h = k_w\,p\,s$), but wear coefficients must come from representative tests, and plain bearings also need a PV check.
- Rolling-contact elements (bearings, ball screws, linear guides) follow cubic load-life laws derived from Hertzian contact fatigue; reducers use duty-cycle torque averaging against catalog ratings plus separate peak-torque checks.
- Reliability statistics (Weibull, $B_{10}$/$L_{10}$, series systems, success-run testing) convert deterministic life predictions into probabilistic statements and drive test planning and apportionment.
- Realistic mission profiles, including rare events, are the foundation of any credible lifetime estimate.
- Condition monitoring and field feedback close the loop and allow predictive maintenance and model updates.

**Conclusion**

Lifetime estimation turns a mechanical design into a quantified service promise. The approach is to define failure criteria and a realistic mission profile, identify the dominant damage mechanism for each element, apply the matching life model with proper corrections and scatter factors, and aggregate component results into a system-level reliability. Calculations then need to be backed by testing, and field monitoring should refine the models over time. Doing this early in the architecture phase lets designers trade stiffness, mass, cost, and maintainability against durability instead of discovering wear-out and fatigue limits during operation. The formulas and example values in this reference are for engineering orientation, and real designs should use verified material data, manufacturer ratings, and the current editions of the applicable standards.

**Related Topics**

- Finite element fatigue analysis (nodal, hot-spot, and critical-plane methods)
- Residual stress and surface engineering (peening, case hardening, coatings)
- Bolted joint design and preload management
- Gear and transmission design (ISO 6336 pitting and bending life)
- Tribology and lubrication selection for robot joints
- Thermal design and temperature-dependent aging
- Cable and hose management for dynamic applications
- Reliability engineering (FMEA, fault trees, reliability allocation)
- Accelerated life testing and design of experiments
- Prognostics and health management for robotic systems