## Multi Laser Systems and Stitching Zones


### Scope and Context

**Laser powder bed fusion of metals (L-PBF, ISO/ASTM 52900 designation PBF-LB/M)** melts thin powder layers with a focused laser beam. A **galvanometer scanner** (two small servo-driven mirrors) positions the beam, and an F-theta lens or a dynamic focus module keeps it in focus across the **scan field**. A single scanner can only serve a limited field before beam angle, spot distortion and focus error become unacceptable.

**Multi-laser systems** add several laser and scanner pairs to one machine. Each laser serves its own field, and neighboring fields usually overlap. Parts or part regions that two lasers must share are joined at a **stitching zone**, also called a **seam**. This is the interface where scan vectors from one laser end and vectors from another begin.

Two terms are used throughout:

- **Overlap zone**: the area of the bed that two or more scanner fields can both reach (machine geometry).
- **Seam or stitching zone**: the location on a given layer of a given part where exposure responsibility passes from one laser to another (process and software choice). The seam is placed inside an overlap zone.

Values below are typical or illustrative. Actual values depend on machine vendor, model, firmware, alloy and geometry.

**Key Points**

- Productivity scales as roughly $1/N$ for the exposure part of layer time only. Recoating, dosing and platform motion do not shrink, so they dominate layer time at high laser counts.
- Load balance determines real speedup. A multi-laser layer finishes only when the slowest laser finishes.
- Field geometry sets how many seams occur. Exclusive tiles minimize overlap, while fully overlapping fields maximize assignment freedom at the cost of larger beam angles.
- Seam quality is a registration problem. Overlay error between lasers must stay inside a tolerance window bounded by lack of fusion on one side and over-melting on the other.
- A Z error on an oblique beam creates a lateral error $\Delta x = \Delta z\tan\theta$, so platform and focus errors degrade stitching.
- The most robust strategy is to avoid seams: one part, one laser, with contours and critical features owned by a single laser. Where seams are unavoidable they are staggered layer to layer and kept away from critical features.
- Shared gas flow couples the lasers. One laser's plume and spatter can enter another laser's beam path or land in its work area.

---

### Why Multiple Lasers

L-PBF melting rate per laser is limited by the volumetric build rate:

$$\dot{V} = v\,h\,t$$

where $v$ is scan speed, $h$ is hatch spacing and $t$ is layer thickness. Raising $v$ or $h$ at fixed laser power lowers the energy density below the process window, and raising laser power runs into spatter, keyholing and cooling limits. Adding lasers raises throughput without moving every parameter out of its validated window.

| Parallelization approach | Description | Notes |
| --- | --- | --- |
| Multiple lasers, multiple scanners | Each laser has its own scan head. Fields are tiled or overlapped. | Most common production approach. Requires seam management. |
| Single laser, multiple spots | One source is divided into several spots by beam-shaping optics, and the spots are scanned together by one scanner. | Spots move together, so independence is limited. No inter-laser stitching, but spot spacing is fixed by the optics. |
| One higher-power laser with a larger spot or shaped beam | Scales melt rate by spot area and power | No stitching, but resolution drops and parameters must be requalified. |

Some systems use different lasers for different roles. A larger-spot laser can expose bulk infill while a finer-spot laser exposes contours. This reduces the number of seams that touch the surface, but support for it depends on the machine and software.

---

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" font-family="Arial, Helvetica, sans-serif">
<title>Four-Laser Field Layout and Stitching Zones (svg_diagram)</title>
<rect x="0" y="0" width="760" height="480" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Four-Laser Field Layout and Stitching Zones (svg_diagram)</text>
<rect x="60" y="50" width="360" height="360" fill="#f8fafc" stroke="#334155" stroke-width="2" />
<rect x="60" y="50" width="225" height="225" fill="#3b82f6" fill-opacity="0.18" stroke="#1d4ed8" stroke-width="1.5" />
<rect x="195" y="50" width="225" height="225" fill="#ef4444" fill-opacity="0.18" stroke="#b91c1c" stroke-width="1.5" />
<rect x="60" y="185" width="225" height="225" fill="#22c55e" fill-opacity="0.18" stroke="#15803d" stroke-width="1.5" />
<rect x="195" y="185" width="225" height="225" fill="#f59e0b" fill-opacity="0.18" stroke="#b45309" stroke-width="1.5" />
<rect x="195" y="185" width="90" height="90" fill="#7c3aed" fill-opacity="0.25" />
<line x1="240" y1="50" x2="240" y2="410" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="60" y1="230" x2="420" y2="230" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="70" y="70" font-size="12" font-weight="bold" fill="#1d4ed8">Laser 1</text>
<text x="410" y="70" text-anchor="end" font-size="12" font-weight="bold" fill="#b91c1c">Laser 2</text>
<text x="70" y="400" font-size="12" font-weight="bold" fill="#15803d">Laser 3</text>
<text x="410" y="400" text-anchor="end" font-size="12" font-weight="bold" fill="#b45309">Laser 4</text>
<circle cx="185" cy="175" r="4" fill="#1d4ed8" />
<text x="150" y="160" font-size="10" fill="#1d4ed8">scanner axis</text>
<rect x="60" y="414" width="225" height="0" fill="none" />
<line x1="60" y1="428" x2="285" y2="428" stroke="#1d4ed8" stroke-width="1.5" />
<line x1="60" y1="422" x2="60" y2="434" stroke="#1d4ed8" stroke-width="1.5" />
<line x1="285" y1="422" x2="285" y2="434" stroke="#1d4ed8" stroke-width="1.5" />
<text x="172" y="446" text-anchor="middle" font-size="11" fill="#111111">Field width 250 mm</text>
<line x1="195" y1="456" x2="285" y2="456" stroke="#7c3aed" stroke-width="1.5" />
<line x1="195" y1="450" x2="195" y2="462" stroke="#7c3aed" stroke-width="1.5" />
<line x1="285" y1="450" x2="285" y2="462" stroke="#7c3aed" stroke-width="1.5" />
<text x="240" y="474" text-anchor="middle" font-size="11" fill="#111111">Overlap 100 mm</text>
<text x="450" y="70" font-size="12" font-weight="bold" fill="#111111">Legend</text>
<rect x="450" y="82" width="14" height="14" fill="#f8fafc" stroke="#334155" />
<text x="472" y="94" font-size="11" fill="#111111">Bed 400 x 400 mm, four 250 x 250 mm fields</text>
<rect x="450" y="106" width="14" height="14" fill="#3b82f6" fill-opacity="0.3" stroke="#1d4ed8" />
<text x="472" y="118" font-size="11" fill="#111111">1-laser zone: 56.25 % of bed</text>
<rect x="450" y="130" width="14" height="14" fill="#a78bfa" fill-opacity="0.5" stroke="#7c3aed" />
<text x="472" y="142" font-size="11" fill="#111111">2-laser zone: 37.50 % of bed</text>
<rect x="450" y="154" width="14" height="14" fill="#7c3aed" fill-opacity="0.6" stroke="#7c3aed" />
<text x="472" y="166" font-size="11" fill="#111111">4-laser zone: 6.25 % of bed</text>
<line x1="450" y1="186" x2="464" y2="186" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="472" y="190" font-size="11" fill="#111111">Candidate seam lines (center of overlap)</text>
<text x="450" y="226" font-size="11" fill="#111111">Scanner axes at (125,125), (275,125),</text>
<text x="450" y="241" font-size="11" fill="#111111">(125,275) and (275,275) mm.</text>
<text x="450" y="266" font-size="11" fill="#111111">Beam incidence angle is largest at the</text>
<text x="450" y="281" font-size="11" fill="#111111">far corners of each field, which lie</text>
<text x="450" y="296" font-size="11" fill="#111111">inside the overlap zones.</text>
<text x="450" y="326" font-size="11" fill="#111111">Parts inside a 1-laser zone need no seam.</text>
<text x="450" y="341" font-size="11" fill="#111111">Parts crossing a dashed line are stitched.</text>
</svg>

#### Field Layout Options

| Layout | Description | Seams | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Exclusive tiles (minimal overlap) | Each laser owns one region, with fields abutting or overlapping by a few millimeters | Only at tile boundaries | Small scan angles, simple calibration | Load imbalance when parts cluster in one tile. Parts that cross a boundary must be stitched. |
| Partially overlapping fields | Strips or a central cross are reachable by two or more lasers | Placed anywhere inside overlap zones | Flexible seam location and some load balancing | More complex registration. Overlap zones lie at large scan angles. |
| Fully overlapping fields | Every laser can reach most or all of the bed | Placed anywhere, or avoided | Best load balancing, and possible laser redundancy | Largest scan angles, strongest edge-of-field effects, heaviest calibration. Gas flow interaction is strongest. |
| Linear array | Lasers arranged along one axis, with fields overlapping along that axis | Parallel seam lines | Seam orientation can be aligned to gas flow | Fewer degrees of freedom for balancing. |

Which layout a machine uses is a vendor design choice and is fixed by the optical hardware.

#### Field Geometry

For $N_x$ scanner fields of width $W_f$ in a row, with adjacent fields overlapping by $o$, the total covered width is:

$$W_{tot} = N_x W_f - (N_x - 1)\,o$$

For a $2\times2$ layout with $W_f = 250$ mm and $W_{tot} = 400$ mm, the overlap is $o = 2W_f - W_{tot} = 100$ mm per axis. The number of lasers that can reach a point is the product of the per-axis coverage counts, which gives:

| Zone | Area (mm²) | Share of bed |
| --- | --- | --- |
| Single-laser (both axes in single coverage) | $300\times300 = 90000$ | 56.25 % |
| Two-laser (one axis in overlap) | $2\times300\times100 = 60000$ | 37.50 % |
| Four-laser (both axes in overlap) | $100\times100 = 10000$ | 6.25 % |

A parts layout that keeps components inside the single-laser zones avoids seams entirely, but it uses the bed less flexibly.

#### Scan Angle, Focus and Parallax in Overlap Zones

Overlap zones lie near the edges of each field, where beam quality is worst. For a post-objective (3-axis) scanner mounted at height $H$ above the bed, a point at radius $r$ from the scanner axis has:

$$\theta = \arctan\frac{r}{H}, \qquad \text{spot elongation} \approx \frac{1}{\cos\theta}, \qquad \Delta z_{focus} = \sqrt{H^2 + r^2} - H$$

The intensity on a tilted surface also falls by roughly $\cos\theta$. Pre-objective systems with F-theta lenses have different distortion characteristics, but incidence angle and spot shape still degrade toward the field edge.

An oblique beam also converts any Z error (focus offset or platform height error) into a lateral position error:

$$\Delta x = \Delta z\,\tan\theta$$

Because the two lasers reaching a seam arrive from opposite directions, a Z error shifts their spots in opposite directions on the bed. The relative error is therefore about twice the single-laser value, which is one reason Z accuracy matters for stitching.

---

### Multi-Laser Scheduling and Load Balancing

#### Layer Time Model

Let $T_i$ be the exposure time of laser $i$ on a layer (scan length divided by speed, plus jump and delay time). The recoater cannot start until the last laser finishes, so layer time is:

$$t_{layer} = \max_i T_i + t_{recoat} + t_{other}$$

Define the balance efficiency, where $\bar{T}$ is the mean laser exposure time:

$$\eta_{bal} = \frac{\bar{T}}{\max_i T_i}$$

If the single-laser exposure time is $T_{exp,1}$ and the non-exposure time is $t_{ne} = t_{recoat} + t_{other}$, then approximately:

$$t_{layer}(N) \approx \frac{T_{exp,1}}{N\,\eta_{bal}} + t_{ne}, \qquad S(N) = \frac{T_{exp,1} + t_{ne}}{t_{layer}(N)}$$

The speedup is bounded by $S_{max} = (T_{exp,1} + t_{ne})/t_{ne}$, no matter how many lasers are added. Layers with little exposed area (small parts, thin sections) are already dominated by $t_{ne}$, so extra lasers add little there.

#### Assignment Strategies

| Strategy | Description | Seams | Balance |
| --- | --- | --- | --- |
| Static field assignment | Each laser exposes whatever lies in its exclusive zone | None inside exclusive zones | Poor if parts cluster |
| Part-level assignment | Whole parts are assigned to lasers to equalize total exposure time | None | Good when there are many parts of varied size |
| Region-level assignment | Parts are divided into islands, stripes or zones assigned to different lasers | At every assignment boundary | Best, but creates the most seams |
| Dynamic or greedy assignment | A scheduler assigns the longest remaining task to the laser with the least load | Depends on task granularity | Good for fully overlapping fields |
| Layer-varying assignment | Assignment changes layer to layer so loads average out over the build | Seams shift between layers | Good, and it also staggers seams |

Part-level assignment is preferred wherever possible, because every seam is a potential defect location.

#### Concurrency and Exclusion Rules

Beyond balancing time, schedulers may impose rules on simultaneous exposure:

- **Barrier synchronization**: all lasers finish a layer, or a layer phase, before the next phase starts.
- **Minimum separation**: two lasers do not melt within a set distance of each other at the same time, so that heat, plume and spatter from one do not disturb the other. The distance is machine and alloy specific [Unverified].
- **Flow-aware ordering**: lasers avoid scanning through the plume of a laser located upstream in the shielding gas flow. The best orientation depends on machine and geometry [Unverified].
- **Minimum layer time**: for small cross-sections, the layer time is lengthened deliberately so that the part has time to cool between layers. Without this, faster multi-laser exposure shortens the interlayer time, and heat accumulation can enlarge melt pools and coarsen microstructure [Inference].

```mermaid
flowchart LR
    A["Recoat layer"] --> B["Layer job split into per-laser vector queues"]
    B --> C1["Laser 1 exposure"]
    B --> C2["Laser 2 exposure"]
    B --> C3["Laser N exposure"]
    C1 --> D["Barrier: wait for slowest laser"]
    C2 --> D
    C3 --> D
    D --> E["Lower platform and dose powder"]
    E --> A
```

---

### Registration and Calibration

#### Calibration Layers

Each laser needs its own calibration before inter-laser registration is meaningful:

1. **Power at the plate**: measured with a power meter in the build plane, because window contamination and thermal lensing make source power a poor proxy.
2. **Focus and spot size**: measured with a beam profiler or burn tests. Spot size differences between lasers change the melt pool width and depth for the same parameters.
3. **Field correction**: the commanded-to-actual position map of each scanner is measured on a grid and a correction table is applied.
4. **Inter-laser registration (overlay)**: each laser marks a pattern on a common reference plate, and offsets between the patterns are measured with a camera or microscope. A correction vector field is applied so the lasers share one coordinate system.
5. **Verification builds**: test artifacts that cross seams confirm that the calibration holds under process conditions.

Overlay RMS error over $n$ measurement points is:

$$\epsilon_{rms} = \sqrt{\frac{1}{n}\sum_{i=1}^{n}\left(\Delta x_i^2 + \Delta y_i^2\right)}$$

#### Sources of Seam Misregistration

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| Residual field-correction error | Imperfect calibration grid or fit | Denser grids, camera-based correction, periodic re-verification |
| Thermal drift | Mirror and optics heating shifts beam position as the machine warms up | Warm-up routines, stable chiller temperature, drift compensation |
| Z (focus or platform) error with oblique beams | $\Delta x = \Delta z\tan\theta$ | Platform leveling, focus checks, calibrate at the working height |
| Protective window contamination | Absorbs and refracts, so power and focus shift per laser | Window replacement schedule, per-laser power checks |
| Mechanical shift of a scan head | Mounting or thermal expansion | Re-registration after service, stable mechanical design |
| Laser-to-laser difference in beam quality or spot size | Different melt pool for the same parameters | Spot-size matching, per-laser parameter offsets |
| Mirror or controller timing differences | Different delays between lasers shift line ends | Common timing configuration per scanner type |

**Example**

A Z error of 0.05 mm at 20° incidence gives a lateral error of about 18.2 µm. A Z error of 0.20 mm gives about 72.8 µm. The larger error exceeds a typical stitching tolerance on its own, which is why platform flatness and focus verification are part of seam quality.

---

### Stitching Zones

#### Seam Geometry and Hatch Mathematics

Let $h$ be the nominal hatch spacing and $w_f$ the effective fusion width of a track, meaning the largest spacing between adjacent track centerlines that still gives full fusion. Let $o_p$ be the programmed seam overlap between the last hatch line of one laser and the first hatch line of the other. The programmed seam spacing and the actual spacing, with a signed registration error $\epsilon$ (positive meaning a gap), are:

$$s = h - o_p, \qquad s_{act} = s + \epsilon$$

Local energy density at the seam follows from the same expression as the bulk:

$$E_{V,seam} = \frac{P}{v\,s_{act}\,t}$$

Two failure limits bound the allowable registration error:

- **Lack of fusion** if $s_{act} \ge w_f$ (the gap is too wide for adjacent tracks to fuse).
- **Over-melting** (keyholing, excess remelt and heat input) if $s_{act} \le s_{min}$, where $s_{min}$ is a minimum spacing that depends on alloy and parameters [Unverified].

The tolerance window is therefore:

$$-(s - s_{min}) < \epsilon < w_f - s$$

Its total width is $w_f - s_{min}$ and does not depend on $o_p$. The programmed overlap only recenters the window. The window is centered when $s = (w_f + s_{min})/2$. The only way to widen it is to widen the process window itself, with a wider fusion width or a higher over-melt threshold, or to reduce registration error.

**Example**

With $w_f = 130$ µm, $s_{min} = 50$ µm and a hatch spacing of $h = 110$ µm, an overlap of $o_p = 20$ µm gives $s = 90$ µm, which centers the window at $\pm40$ µm. At $P = 200$ W, $v = 1000$ mm/s and $t = 0.03$ mm, the bulk energy density is 60.6 J/mm³, and the seam density rises to 74.1 J/mm³ at zero registration error. A seam therefore always carries some local overheating, which is the cost of tolerance.

#### Stitching Strategies

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Butt seam (no overlap) | Laser A ends exactly where laser B begins | Minimal extra energy | Any gap produces lack of fusion, and any overlap produces local over-melting. Tolerance equals the full window. |
| Programmed overlap | Vectors of both lasers overlap by $o_p$ | Centers the tolerance window | Local remelt and excess heat in the overlap band |
| Staggered or zigzag seam | The boundary is a sawtooth or wave rather than a straight line | Avoids a single planar interface | More seam length, and more complex vector clipping |
| Layer-to-layer seam shifting | Seam position is shifted or randomized each layer | Prevents seams from stacking into one plane through the part | Requires overlap zone width to allow shifts |
| Interleaved hatching | Within a band of width $b$, alternate hatch vectors are assigned to alternate lasers | Distributes mismatch rather than concentrating it in one line | Multiplies the number of laser-to-laser boundaries and does not remove the registration error |
| Single-laser contours | One laser exposes the entire contour (and optionally the first inner hatches) of a part | Seam-free surface and edge | Constrains which laser can serve the part |
| Whole-part assignment | No part crosses a laser boundary | No seams at all | Limits layout and balance |

Practice for a given seam:

- Align the **hatch rotation and stripe or island pattern** across lasers so that vectors continue consistently over the seam.
- Place the seam on a stripe or island boundary rather than through a stripe.
- Keep the seam **out of thin walls, small holes, sealing surfaces, threads and highly stressed regions**, as far as the geometry allows. The preferred orientation relative to the loading direction depends on the application [Unverified].
- Allow a **keep-out margin from the field edge**, where spot elongation and focus error are largest.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Seam Geometry Options (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Seam Geometry Options (svg_diagram)</text>
<rect x="20" y="50" width="110" height="180" fill="#3b82f6" fill-opacity="0.25" stroke="#1d4ed8" />
<rect x="130" y="50" width="110" height="180" fill="#ef4444" fill-opacity="0.25" stroke="#b91c1c" />
<line x1="30" y1="70" x2="125" y2="70" stroke="#1d4ed8" />
<line x1="30" y1="100" x2="125" y2="100" stroke="#1d4ed8" />
<line x1="30" y1="130" x2="125" y2="130" stroke="#1d4ed8" />
<line x1="30" y1="160" x2="125" y2="160" stroke="#1d4ed8" />
<line x1="30" y1="190" x2="125" y2="190" stroke="#1d4ed8" />
<line x1="30" y1="210" x2="125" y2="210" stroke="#1d4ed8" />
<line x1="135" y1="70" x2="230" y2="70" stroke="#b91c1c" />
<line x1="135" y1="100" x2="230" y2="100" stroke="#b91c1c" />
<line x1="135" y1="130" x2="230" y2="130" stroke="#b91c1c" />
<line x1="135" y1="160" x2="230" y2="160" stroke="#b91c1c" />
<line x1="135" y1="190" x2="230" y2="190" stroke="#b91c1c" />
<line x1="135" y1="210" x2="230" y2="210" stroke="#b91c1c" />
<line x1="130" y1="50" x2="130" y2="230" stroke="#111111" stroke-width="2" stroke-dasharray="6 4" />
<text x="130" y="252" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">(a) Straight seam, top view</text>
<text x="130" y="268" text-anchor="middle" font-size="11" fill="#111111">Single planar interface</text>
<polygon points="270,50 380,50 390,80 370,110 390,140 370,170 390,200 380,230 270,230" fill="#3b82f6" fill-opacity="0.25" stroke="#1d4ed8" />
<polygon points="490,50 380,50 390,80 370,110 390,140 370,170 390,200 380,230 490,230" fill="#ef4444" fill-opacity="0.25" stroke="#b91c1c" />
<polyline points="380,50 390,80 370,110 390,140 370,170 390,200 380,230" fill="none" stroke="#111111" stroke-width="2" stroke-dasharray="6 4" />
<text x="380" y="252" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">(b) Zigzag seam, top view</text>
<text x="380" y="268" text-anchor="middle" font-size="11" fill="#111111">Longer, non-planar interface</text>
<rect x="520" y="200" width="110" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="630" y="200" width="110" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="170" width="125" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="645" y="170" width="95" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="140" width="98" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="618" y="140" width="122" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="110" width="130" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="650" y="110" width="90" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="80" width="102" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="622" y="80" width="118" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="50" width="120" height="30" fill="#3b82f6" fill-opacity="0.35" stroke="#ffffff" />
<rect x="640" y="50" width="100" height="30" fill="#ef4444" fill-opacity="0.35" stroke="#ffffff" />
<rect x="520" y="50" width="220" height="180" fill="none" stroke="#334155" stroke-width="1.5" />
<text x="630" y="252" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">(c) Layer-shifted seam, side view</text>
<text x="630" y="268" text-anchor="middle" font-size="11" fill="#111111">Seam does not stack in one plane</text>
<rect x="150" y="296" width="14" height="14" fill="#3b82f6" fill-opacity="0.4" stroke="#1d4ed8" />
<text x="172" y="308" font-size="11" fill="#111111">Laser A exposure</text>
<rect x="320" y="296" width="14" height="14" fill="#ef4444" fill-opacity="0.4" stroke="#b91c1c" />
<text x="342" y="308" font-size="11" fill="#111111">Laser B exposure</text>
<line x1="490" y1="303" x2="514" y2="303" stroke="#111111" stroke-width="2" stroke-dasharray="6 4" />
<text x="522" y="308" font-size="11" fill="#111111">Programmed seam</text>
</svg>

```mermaid
flowchart TD
    A["Part or feature to place"] --> B{"Fits inside one laser's exclusive field?"}
    B -->|"Yes"| C["Assign whole part to one laser, no seam"]
    B -->|"No"| D{"Reachable by 2 or more lasers in an overlap zone?"}
    D -->|"No"| E["Re-nest or reorient the part"]
    D -->|"Yes"| F["Choose seam location away from critical features"]
    F --> G["Assign contours to a single laser where possible"]
    G --> H["Select seam type: overlap, zigzag or interleaved"]
    H --> I["Shift seam position layer to layer"]
    I --> J["Verify with seam test artifacts and CT"]
```

#### Defects and Property Effects at Seams

| Defect or effect | Cause | Detection |
| --- | --- | --- |
| Lack-of-fusion line along the seam | Gap exceeds $w_f - s$ because of registration error | CT scanning, metallographic sections |
| Porosity or keyhole traces in the overlap band | Local energy density too high from excess overlap | CT, metallography, coaxial melt-pool signal |
| Dimensional step or offset at the seam | Lateral misregistration between lasers | Coordinate measurement, optical scanning |
| Visible seam line or ridge on contours | Two lasers meeting on a surface, or contour overlap | Visual and roughness inspection |
| Different grain texture or microstructure near the seam | Different local thermal history from overlap and exposure timing | Metallography, EBSD |
| Reduced fatigue life or ductility | Local porosity, residual stress, microstructural change | Mechanical testing of specimens across seams |

Studies generally find that well-calibrated seams can approach bulk strength, while fatigue and elongation are more sensitive to seam defects. The magnitude depends on alloy, machine and parameters [Unverified].

The time offset between laser A and laser B exposing the two sides of a seam can range from fractions of a second to many seconds. The first side has already solidified and cooled when the second side is melted against it. This is a thermal history difference that single-laser stripe boundaries do not have to the same extent [Inference].

---

### Gas Flow and Process Interaction

Shielding gas crosses the bed from an inlet to an outlet, carrying plume, condensate and spatter away from the beam path. In a multi-laser machine this flow is shared.

- **Plume attenuation**: transmission along a beam path of length $L$ with attenuation coefficient $\alpha$ is $e^{-\alpha L}$. A laser located downstream can scan through the plume produced by an upstream laser.
- **Spatter redeposition**: spatter generated by one laser can land in another laser's working area on the same layer, causing inclusions and lack of fusion on the next pass.
- **Load scaling**: total emitted fume and filter loading rise with total laser power and exposed area, so the gas system and filters are sized for the full laser count [Inference].
- **Layout interaction**: the orientation of the fields relative to the flow direction determines which lasers see fresh gas and which see plume. Seams parallel to the flow behave differently from seams across the flow, and the preferred choice is machine specific [Unverified].

---

### Control, Monitoring and Redundancy

- **Control architecture**: a supervisory controller sequences the layer. One scanner control card per laser, driven from a common clock, streams vectors and gates each laser. Per-laser delay settings (jump, mark, laser-on and laser-off delays) should be identical for identical scanner types, or line-end positions will differ between lasers.
- **Per-laser monitoring**: each laser typically has its own power monitor and may have coaxial photodiodes or thermal sensors. Comparing melt-pool signals between lasers on identical geometry exposes laser-to-laser differences before they show up as seam defects.
- **Layerwise imaging**: powder-bed cameras detect recoating faults and, in some cases, gross spatter deposition.
- **Redundancy**: where fields overlap enough, a failed laser's work may be reassigned to another. Support for this, and the requalification it requires, depends on the vendor and the process certification [Unverified].
- **Data record**: a build log stores per-laser power, exposure time, seam positions and calibration state, which supports traceability for critical applications.

---

### Verification of Seam Quality

| Test artifact or method | What it checks |
| --- | --- |
| Cross-pattern burn on a plate | Overlay offset between lasers, measured by microscope or camera |
| Step or lattice dimensional artifact spanning a seam | Dimensional continuity across the seam |
| Tensile bars crossing the seam, in several orientations | Strength and elongation of stitched material against single-laser material |
| Fatigue specimens crossing the seam | Seam sensitivity of fatigue life |
| Density cubes or CT of seam regions | Lack-of-fusion and over-melting porosity at the seam |
| Metallographic sections | Local microstructure, melt-pool overlap, defects |
| Surface roughness of contours near the seam | Contour continuity |

Process and machine qualification practice for critical L-PBF applications is described in ISO/ASTM 52904, and machine acceptance tests for aerospace laser metal PBF machines are described in ISO/ASTM 52941. Frequency and acceptance limits are vendor and user specific.

---

### Worked Example

**Example**

The script below computes the quantities in this item using illustrative values.

```python
import math

# ---- 1. Field layout: 2 x 2 scanners, 250 mm fields on a 400 mm bed ----
W_f, W_bed = 250.0, 400.0
o = 2 * W_f - W_bed
single_1d = W_bed - o
total = W_bed ** 2
A1 = single_1d ** 2
A2 = 2 * single_1d * o
A4 = o ** 2
print(f"Overlap width per axis: {o:.0f} mm")
print(f"Reachable by 1 laser: {A1/total*100:.2f} %")
print(f"Reachable by 2 lasers: {A2/total*100:.2f} %")
print(f"Reachable by 4 lasers: {A4/total*100:.2f} %")

# ---- 2. Incidence angle and focus shift (post-objective geometry, H = 0.5 m) ----
H = 0.5
for label, r in [("overlap center", math.hypot(0.075, 0.075)),
                 ("field edge midpoint", 0.125),
                 ("overlap far corner", math.hypot(0.125, 0.125))]:
    theta = math.degrees(math.atan(r / H))
    print(f"{label:20s} r={r*1e3:6.1f} mm  incidence={theta:5.2f} deg  "
          f"elongation={math.sqrt(1 + (r/H)**2):.3f}  "
          f"focus shift={(math.sqrt(H**2 + r**2) - H)*1e3:5.1f} mm")

# ---- 3. Lateral error caused by a Z error on an oblique beam ----
theta = math.radians(20.0)
for dz_mm in (0.05, 0.20):
    print(f"Z error {dz_mm:.2f} mm at 20 deg incidence -> lateral error "
          f"{dz_mm * math.tan(theta) * 1e3:.1f} um")

# ---- 4. Seam spacing, fusion margin and local energy density (integer um) ----
P, v, t = 200.0, 1000.0, 0.03            # W, mm/s, mm
w_fuse, s_min, h, o_prog = 130, 50, 110, 20
s_nom = h - o_prog
E_bulk = P / (v * (h / 1000) * t)
print(f"Bulk energy density: {E_bulk:.1f} J/mm^3, nominal seam spacing: {s_nom} um, "
      f"tolerance window: {s_min - s_nom} to +{w_fuse - s_nom} um")
for eps in (-40, -20, 0, 20, 40):
    s_act = s_nom + eps
    E = P / (v * (s_act / 1000) * t)
    if s_act <= s_min:
        status = "over-melt risk"
    elif s_act >= w_fuse:
        status = "lack-of-fusion risk"
    else:
        status = "OK"
    print(f"registration error {eps:+4d} um -> spacing {s_act:3d} um, "
          f"E_V={E:6.1f} J/mm^3 ({E/E_bulk:.2f}x bulk), {status}")

# ---- 5. Overlay measurement and error budget ----
offsets = [(12, -8), (-5, 14), (20, 3), (-9, -11), (6, 17)]   # um
mags = [math.hypot(dx, dy) for dx, dy in offsets]
rms = math.sqrt(sum(m**2 for m in mags) / len(mags))
print(f"Overlay RMS: {rms:.1f} um, max: {max(mags):.1f} um")
budget = {"calibration residual": rms, "thermal drift": 10.0,
          "Z parallax (0.05 mm)": 0.05 * math.tan(theta) * 1e3, "mechanical": 8.0}
rss = math.sqrt(sum(x**2 for x in budget.values()))
print(f"RSS error budget: {rss:.1f} um vs window half-width {w_fuse - s_nom} um")

# ---- 6. Load balancing: static field assignment vs greedy longest-first ----
static = [150, 120, 80, 50]
tasks = [90, 70, 60, 55, 40, 35, 30, 20]
loads = [0] * 4
for task in sorted(tasks, reverse=True):
    loads[loads.index(min(loads))] += task
for name, L in (("Static field assignment", static), ("Greedy longest-first", loads)):
    print(f"{name:24s} loads={L}  max={max(L)} s  balance={sum(L)/len(L)/max(L):.3f}")
print(f"Exposure time reduction: {(max(static)-max(loads))/max(static)*100:.1f} %")

# ---- 7. Layer-time scaling with laser count ----
A, h_mm, v_mm, jump, t_ne = 40000.0, 0.11, 1000.0, 0.15, 10.0
T1 = A / (h_mm * v_mm) * (1 + jump)
t_ref = T1 + t_ne
for N, eta in ((1, 1.00), (2, 0.95), (4, 0.90), (8, 0.85), (12, 0.80)):
    t_layer = T1 / (N * eta) + t_ne
    print(f"N={N:2d} eta={eta:.2f} layer={t_layer:6.1f} s  "
          f"speedup={t_ref/t_layer:4.2f}  non-exposure={t_ne/t_layer*100:4.1f} %")
```

**Output**

```text
Overlap width per axis: 100 mm
Reachable by 1 laser: 56.25 %
Reachable by 2 lasers: 37.50 %
Reachable by 4 lasers: 6.25 %
overlap center       r= 106.1 mm  incidence=11.98 deg  elongation=1.022  focus shift= 11.1 mm
field edge midpoint  r= 125.0 mm  incidence=14.04 deg  elongation=1.031  focus shift= 15.4 mm
overlap far corner   r= 176.8 mm  incidence=19.47 deg  elongation=1.061  focus shift= 30.3 mm
Z error 0.05 mm at 20 deg incidence -> lateral error 18.2 um
Z error 0.20 mm at 20 deg incidence -> lateral error 72.8 um
Bulk energy density: 60.6 J/mm^3, nominal seam spacing: 90 um, tolerance window: -40 to +40 um
registration error  -40 um -> spacing  50 um, E_V= 133.3 J/mm^3 (2.20x bulk), over-melt risk
registration error  -20 um -> spacing  70 um, E_V=  95.2 J/mm^3 (1.57x bulk), OK
registration error   +0 um -> spacing  90 um, E_V=  74.1 J/mm^3 (1.22x bulk), OK
registration error  +20 um -> spacing 110 um, E_V=  60.6 J/mm^3 (1.00x bulk), OK
registration error  +40 um -> spacing 130 um, E_V=  51.3 J/mm^3 (0.85x bulk), lack-of-fusion risk
Overlay RMS: 16.5 um, max: 20.2 um
RSS error budget: 27.7 um vs window half-width 40 um
Static field assignment  loads=[150, 120, 80, 50]  max=150 s  balance=0.667
Greedy longest-first     loads=[110, 100, 95, 95]  max=110 s  balance=0.909
Exposure time reduction: 26.7 %
N= 1 eta=1.00 layer= 428.2 s  speedup=1.00  non-exposure= 2.3 %
N= 2 eta=0.95 layer= 230.1 s  speedup=1.86  non-exposure= 4.3 %
N= 4 eta=0.90 layer= 126.2 s  speedup=3.39  non-exposure= 7.9 %
N= 8 eta=0.85 layer=  71.5 s  speedup=5.99  non-exposure=14.0 %
N=12 eta=0.80 layer=  53.6 s  speedup=7.99  non-exposure=18.7 %
```

How to read the results:

- The overlap far corner is the worst-case location in the layout: 19.47° incidence and a 30.3 mm focus shift for the post-objective geometry assumed.
- Programmed overlap of 20 µm centers the seam in a ±40 µm window, at the price of 22 % extra local energy density at zero error.
- The RSS error budget of 27.7 µm fits inside the window, but it assumes independent, zero-mean error terms. Systematic errors add linearly and can consume the window.
- Greedy balancing recovers 26.7 % of exposure time only because the tasks can be freely assigned. With exclusive fields, the static assignment applies.
- Twelve lasers deliver a speedup of 7.99, not 12, because balance efficiency falls and non-exposure time grows to 18.7 % of layer time.

Behavior in real machines varies with vendor, firmware and alloy, so treat these numbers as illustrations of the relationships rather than machine specifications.

---

### Troubleshooting Matrix

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Porosity line along a seam in CT | Gap from registration error, or too little programmed overlap | Re-run overlay calibration, adjust $o_p$, check Z and focus |
| Over-melted or keyholed band at the seam | Excess overlap or positive overlap error | Reduce $o_p$, verify registration, check melt-pool signals |
| Visible step or offset across a seam | Lateral misregistration between lasers | Recalibrate inter-laser overlay, check thermal warm-up |
| Seam drifts between builds | Thermal drift, window change, scan-head shift | Warm-up protocol, re-registration after service |
| Different melt-pool signals between lasers | Power or spot-size mismatch, window contamination | Power at the plate check, beam profiling, window replacement |
| One laser consistently finishes early | Static field assignment with clustered parts | Redistribute parts, enable dynamic assignment, rebalance layout |
| Little speedup from extra lasers | Layer time dominated by recoating and dosing | Reduce recoat time, increase exposed area per layer |
| Spatter defects near a downstream laser | Plume or spatter from an upstream laser | Review gas flow orientation, scheduling order and filter condition |
| Surface line on contours | Two lasers sharing a contour | Assign contours to a single laser |
| Local overheating on small parts | Interlayer time shortened by fast multi-laser exposure | Apply a minimum layer time |
| Reduced fatigue life of stitched parts | Seam porosity or stress concentration in critical region | Move the seam, use whole-part assignment, verify with fatigue tests |

---

### Safety Considerations

- **Laser radiation**: each laser source is Class 4 under IEC 60825-1, and a multi-laser machine multiplies the optical power. The machine is designed as an enclosed Class 1 system with interlocked doors and laser-safe windows, and interlocks must not be bypassed. Related machine guidance appears in ISO 11553-1.
- **Combustible metal dust**: fume and spatter generation scales with total power, and fine powders of Ti, Al and Mg alloys can form explosive dust clouds. Good practice includes bonding and grounding, ignition control and inert handling, following NFPA 484 and NFPA 652.
- **Filter loading and pyrophoric fines**: filters load faster on high-laser-count machines, and captured fines can be pyrophoric. Filter changes follow site passivation procedures.
- **Fire response**: Class D extinguishing media are used for metal fires, and water must not be used on combustible metal fires.
- **Inert gas asphyxiation**: argon and nitrogen displace oxygen, and argon pools in low spaces. Oxygen monitoring and ventilation are required, and the chamber must be verified safe before entry.
- **Thermal and electrical loads**: more lasers mean more chiller and power demand. Cooling failures can damage optics.
- **General EHS practice for metal additive manufacturing** appears in ISO/ASTM 52931.

---

**Conclusion**

Multi-laser L-PBF raises throughput by splitting each layer's exposure among several lasers, but the gain is bounded by non-exposure time and by how evenly the work can be divided. Every laser-to-laser boundary is a potential defect location. Its quality depends on registration error, Z accuracy, laser-to-laser matching and the seam strategy, and it must stay inside a tolerance window bounded by lack of fusion on one side and over-melting on the other. The most reliable designs avoid seams through whole-part and single-laser-contour assignment, and stagger the unavoidable seams from layer to layer. Calibration, monitoring and seam-crossing test specimens keep the system inside that window over time.

**Related Topics**

- Scanner field calibration and camera-based correction
- Galvanometer dynamics, skywriting and jump-delay optimization
- Beam shaping, spot-size matching and multi-core fiber profiles
- Scan strategies: stripes, islands and hatch rotation
- Scheduling algorithms, bin packing and plume-aware ordering
- Shielding gas flow design, CFD of multi-laser spatter transport
- Heat accumulation, interlayer time and minimum layer time
- Melt-pool monitoring and cross-laser signal comparison
- Seam characterization: CT, metallography, tensile and fatigue testing
- Machine acceptance and qualification (ISO/ASTM 52941, ISO/ASTM 52904)
- Large-format L-PBF machine design and 12-laser class systems
- Laser, combustible dust and inert-gas safety standards