## Single Pass Jetting and Production Scale Workflows


### Overview

**Binder jetting (BJ)** is an additive manufacturing process in which inkjet printheads selectively deposit a liquid binder onto a thin layer of powder. A **green part** is the as-printed, binder-bonded, unsintered object. It is fragile and porous, and surrounding loose powder supports it during the build. Metal and ceramic green parts must then be **debound** (binder removal) and **sintered** (densified by diffusion at high temperature). **Metal injection molding (MIM)** is the conventional process that uses similar fine powders, a binder, and sintering. It is the usual competitor for production-scale metal BJ.

**Single-pass jetting (SPJ)** is a printhead architecture in which a page-wide array of nozzles spans the whole bed width. Each layer is then printed in one traverse, instead of many raster swaths from a small scanning head. **Production-scale workflow** means the whole chain around the printer, not the printer alone: powder handling, build preparation, curing, depowdering, sintering, finishing, and quality control. In binder jetting, throughput is usually decided by that chain rather than by jetting speed.

This topic covers:

- Jetting architecture and the physics that set speed and quality
- Commercial single-pass and page-wide platforms
- The end-to-end workflow
- Capacity planning, cost modeling, quality systems, and troubleshooting

### Multi-Pass versus Single-Pass Jetting

In a **multi-pass (scanning) architecture**, a carriage with one or a few short printheads rasters across the bed in several swaths per layer. Layer time grows with the number of swaths and with the time to index between them.

In a **single-pass architecture**, a printbar that spans the printable width crosses the bed once per layer. Layer time is then close to bed length divided by traverse speed, plus overhead.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="Arial, sans-serif" font-size="12">
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14">Multi-Pass vs Single-Pass Jetting (svg_diagram)</text>
<text x="180" y="52" text-anchor="middle" font-weight="bold">Multi-pass (scanning carriage)</text>
<rect x="40" y="70" width="280" height="150" fill="#f0e6d2" stroke="#222" />
<polyline points="85,91 300,91 300,121 85,121 85,151 300,151 300,181 85,181" fill="none" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<rect x="60" y="80" width="50" height="22" fill="#4a6fa5" stroke="#222" />
<text x="85" y="95" text-anchor="middle" fill="#ffffff" font-size="10">Head</text>
<text x="180" y="242" text-anchor="middle">Narrow head, serpentine swaths</text>
<text x="180" y="260" text-anchor="middle">Layer time grows with swath count</text>
<text x="520" y="52" text-anchor="middle" font-weight="bold">Single-pass (page-wide printbar)</text>
<rect x="380" y="70" width="280" height="150" fill="#f0e6d2" stroke="#222" />
<rect x="370" y="95" width="300" height="18" fill="#4a6fa5" stroke="#222" />
<text x="520" y="108" text-anchor="middle" fill="#ffffff" font-size="11">Printbar (full bed width)</text>
<line x1="470" y1="125" x2="470" y2="205" stroke="#222" stroke-width="2" marker-end="url(#arrSP)" />
<line x1="570" y1="205" x2="570" y2="125" stroke="#222" stroke-width="2" marker-end="url(#arrSP)" />
<text x="520" y="170" text-anchor="middle" font-size="11">Bidirectional</text>
<text x="520" y="242" text-anchor="middle">One traverse per layer, either direction</text>
<text x="520" y="260" text-anchor="middle">Layer time set by bed length and speed</text>
<text x="350" y="305" text-anchor="middle" font-weight="bold">Approximate layer time = bed length / traverse speed + overhead</text>
</svg>

| Attribute | Multi-pass scanning | Single-pass / page-wide |
| --- | --- | --- |
| Printhead footprint | Small, few heads | Full-width array of staggered heads |
| Layer time | Several swaths plus indexing | One traverse plus overhead |
| Drops per pixel per pass | Can be accumulated over swaths | Limited to one pass (or two) of nozzle firing |
| Banding control | Interlacing across swaths | Nozzle redundancy and head overlap |
| Hardware cost and complexity | Lower | Higher (many nozzles, stitching, alignment) |
| Best fit | Large beds, foundry sand, flexible R&D | High-volume, repeatable production |
| Failure sensitivity | A bad nozzle is averaged over swaths | A bad nozzle becomes a fixed line unless compensated |

### Printbar Architecture

A single-pass printbar is built from many printheads mounted in a staggered pattern so that the nozzle arrays overlap at the edges and cover the full width without gaps. The main design elements are:

- **Printhead technology.** Piezoelectric heads tolerate a wider range of fluid viscosities and particle-laden binders. Thermal inkjet heads suit low-viscosity aqueous fluids and give high nozzle density at a low cost per nozzle.
- **Native resolution.** Resolution is stated in dots per inch (dpi), and pixel pitch follows $p = 25.4\,\mathrm{mm}/\mathrm{dpi}$. At 1200 dpi, $p \approx 21.17\,\mu m$.
- **Stitching zones.** Where two heads overlap, drop assignment is blended so seam density does not differ from the head interiors.
- **Nozzle redundancy.** Several nozzles can cover the same pixel line, so a failed nozzle can be compensated by its neighbors.
- **Drop-watching and maintenance.** Printbars use purge, wipe, and cap cycles, plus nozzle-health checks that feed a nozzle-substitution map.

**Redundancy and failure probability.** If each nozzle independently fails with probability $p_f$ and $R$ nozzles cover each pixel line, the probability that a line is completely uncovered is:

$$P_{uncovered} = p_f^{R}$$

| Redundancy $R$ | $P_{uncovered}$ at $p_f=0.005$ | Expected missing lines over 10,000 pixel lines |
| --- | --- | --- |
| 1 | 0.005 | 50 |
| 2 | 2.5e-5 | 0.25 |
| 3 | 1.25e-7 | 0.00125 |
| 4 | 6.25e-10 | 6.25e-6 |

The independence assumption is optimistic. In real systems, clogging is often clustered, for example by powder dust or a contaminated purge, so treat these values as a lower bound on defect rates [Inference].

### Throughput Physics

#### Layer Time and Build Rate

Let $L$ be the bed length along the traverse direction, $v$ the traverse speed, $t_L$ the layer thickness, and $A_{bed}$ the printable area:

$$t_{layer} = \frac{L}{v} + t_{overhead}$$



$$\dot V_{bed} = \frac{A_{bed}\,t_L}{t_{layer}}$$

$t_{overhead}$ collects turnaround, powder spreading and compaction (if separate), platform motion, and drying. The build time for a part stack of height $H$ is:

$$t_{build} = \frac{H}{t_L}\,t_{layer}$$

Because a single-pass bar crosses the whole bed regardless of how much is printed, **layer time is almost independent of printed area**. Throughput is therefore improved by nesting more parts per layer (high nesting fraction) and by minimizing stack height, not by shrinking the printed footprint. With $\eta_n$ the nesting fraction (part volume as a fraction of bed volume) and $V_p$ the part volume:

$$\dot N = \frac{\eta_n\,\dot V_{bed}}{V_p}$$

#### Printhead Frequency Limit

Each nozzle can fire at a maximum frequency $f$. With $n_d$ drops required per pixel along the scan direction, the maximum traverse speed is:

$$v_{max} = \frac{f\,p}{n_d}$$

If a single drop cannot supply enough binder, options include larger drops, multi-level (greyscale) drops, a second pass, or thicker layers.

#### Binder Saturation in a Single Pass

**Binder saturation** $S$ is the fraction of powder-bed pore volume filled with binder. With $n_d$ drops of volume $V_d$ per pixel, voxel volume $V_{vox}=p_x p_y t_L$, and powder bed packing fraction $\phi$:

$$S = \frac{n_d V_d}{V_{vox}\,(1-\phi)}$$

#### Drying Load

Binder solvent must be removed fast enough that the next powder layer does not wet or disturb the printed region. With $m_s$ the solvent mass per layer and $h_{fg}$ the latent heat of vaporization (about 2.26 kJ/g for water):

$$P_{dry} \approx \frac{m_s\,h_{fg}}{t_{layer}}$$

This ignores sensible heating of the powder and losses, so real heater demand is higher.

**Example**

```python
def pixel_pitch_um(dpi):
    return 25400.0 / dpi

def max_speed_m_s(fire_khz, dpi, drops_per_pixel=1):
    return fire_khz * 1e3 * pixel_pitch_um(dpi) * 1e-6 / drops_per_pixel

def saturation(drop_pl, dpi, layer_um, packing, drops_per_pixel=1):
    voxel_pl = pixel_pitch_um(dpi) ** 2 * layer_um / 1000.0  # 1 pL = 1000 um^3
    return drops_per_pixel * drop_pl / (voxel_pl * (1.0 - packing))

def drying_power_w(bed_x_mm, bed_y_mm, layer_um, printed_frac, packing,
                   sat, solvent_frac, layer_time_s, h_fg_kj_per_g=2.26):
    bed_cm3 = bed_x_mm * bed_y_mm * (layer_um / 1000.0) / 1000.0
    binder_cm3 = bed_cm3 * printed_frac * (1.0 - packing) * sat
    solvent_g = binder_cm3 * solvent_frac * 1.0  # assume density 1 g/cm3
    return solvent_g * h_fg_kj_per_g / layer_time_s * 1000.0

bed_len_mm = 490.0
v = max_speed_m_s(30.0, 1200)
print(f"Pixel pitch (um):       {pixel_pitch_um(1200):.2f}")
print(f"Max scan speed (m/s):   {v:.3f}")
print(f"Pass time, 490 mm (s):  {bed_len_mm / 1000.0 / v:.3f}")
print(f"Saturation at 10 pL:    {saturation(10.0, 1200, 50.0, 0.5) * 100:.1f} %")
print(f"Drying power (W):       "
      f"{drying_power_w(490, 380, 50, 0.30, 0.5, 0.5, 0.8, 3.0):.1f}")
```

**Output**

```text
Pixel pitch (um):       21.17
Max scan speed (m/s):   0.635
Pass time, 490 mm (s):  0.772
Saturation at 10 pL:    89.3 %
Drying power (W):       420.8
```

All inputs here (firing frequency, drop volume, layer thickness, packing, solvent fraction, layer time) are illustrative assumptions, not specifications of any machine. Two lessons follow:

- A single 10 pL drop per 1200 dpi pixel at a 50 µm layer and 50% bed porosity already gives high saturation. Modulating saturation in one pass therefore relies on drop-volume control, coarser addressing, or layer thickness.
- Drying demand scales with printed fraction. Dense nesting increases the latent-heat load per layer.

**Example: nesting and throughput**

```python
def parts_per_hour(bed_x_mm, bed_y_mm, layer_um, layer_time_s,
                   nest_fraction, part_cm3, oee=1.0):
    bed_cm2 = bed_x_mm * bed_y_mm / 100.0
    layers_per_h = 3600.0 / layer_time_s
    bed_cc_per_h = bed_cm2 * (layer_um / 10000.0) * layers_per_h
    return oee * nest_fraction * bed_cc_per_h / part_cm3, bed_cc_per_h

ideal, bed_rate = parts_per_hour(490, 380, 50, 3.0, 0.30, 5.0)
real, _ = parts_per_hour(490, 380, 50, 3.0, 0.30, 5.0, oee=0.6)
print(f"Bed volume rate (cc/h): {bed_rate:,.0f}")
print(f"Ideal parts/h:          {ideal:.1f}")
print(f"Parts/h at 60% OEE:     {real:.1f}")
```

**Output**

```text
Bed volume rate (cc/h): 11,172
Ideal parts/h:          670.3
Parts/h at 60% OEE:     402.2
```

This is a theoretical printing-only ceiling for a 3 s layer cycle, a 50 µm layer, 30% nesting, and 5 cm³ parts. It excludes setup, cooldown, depowdering, and any downstream bottleneck, which is why the sintering chain and not the printer is usually the true limit.

### Layer-Cycle Integration

A single-pass system must complete several physical steps inside one short layer cycle:

1. **Powder delivery and spreading** (roller, blade, or vibrating or wave-spreading mechanisms).
2. **Compaction** to raise bed packing density, which sets green density and shrinkage.
3. **Binder jetting** with ballistic control.
4. **Drying or partial cure** (lamps, heated platens, convective or vacuum assist).
5. **Platform lowering** by one layer thickness.

**Drop impact and powder ejection.** A droplet landing on loose powder can eject particles ("splash") or form a small crater. The Weber number, with $\rho$ the fluid density, $v_d$ the drop velocity, $d$ the drop diameter, and $\gamma$ the surface tension, indicates how much inertia dominates surface tension:

$$We = \frac{\rho\,v_d^{2}\,d}{\gamma}$$

Reducing drop velocity and standoff distance, or conditioning the powder surface, lowers ejecta. Ejected particles can land on printheads and cause clogging or misfires, which is one reason production platforms add ballistic-suppression features.

**Bidirectional registration.** When a bar prints in both directions, each drop carries the horizontal velocity of the head. The landing offset in the traverse direction, with $v_s$ the scan speed, $h$ the printhead standoff, and $v_d$ the drop speed, is:

$$\Delta x = \frac{v_s\,h}{v_d}$$

**Example:** For $v_s=0.635$ m/s, $h=1.5$ mm, and $v_d=7$ m/s, the flight time is 0.214 ms and $\Delta x \approx 136\,\mu m$. Opposite traverse directions would differ by about 272 µm, many pixel pitches, if uncompensated. Firing-delay calibration between forward and reverse passes is therefore mandatory. These values are illustrative assumptions.

### Commercial Landscape

#### Desktop Metal Production System (Single Pass Jetting)

- The P-50 jets binder bidirectionally with eight piezoelectric printheads totaling 16,384 nozzles, and folds powder application, spreading, compaction, ballistic suppression, and binder deposition into one traverse over the whole build area. [production-to-go](https://production-to-go.com/en/manufacturers/desktop-metal/production-system-p-50/overview)
- The vendor quotes print speeds up to 12,000 cc/h, an inert build chamber that supports reactive metals, real-time optical bed inspection, and printhead redundancy to counter banding. [puzzlebox3d](https://puzzlebox3d.com/product/metal-desktop-production-system/)
- The maximum build volume is 490 x 380 x 260 mm. [3dnatives](https://3dnatives.com/3D-compare/en/3d-printers/p-50-production-system)
- The platform uses an open material approach based on low-cost powders of the kind used in MIM, and the vendor claims speeds up to 100 times those of legacy powder bed fusion. Treat speed multiples as vendor claims; independent benchmarking varies by part geometry and nesting [Unverified]. [globalspec](https://insights.globalspec.com/article/16784/desktop-metal-qualifies-4140-via-metal-binder-jetting-for-mass-production)
- A vendor example for a nested herringbone gear in 4140 low-alloy steel cites 120 parts per build, 200,000 parts per year, up to 690,000 parts per year, and a cost as low as $0.28 per cubic centimeter of sintered material. These are marketing figures tied to specific assumptions [Unverified]. [todaysmotorvehicles](https://www.todaysmotorvehicles.com/article/desktop-metal-qualifies-4140-via-metal-binder-jetting/)
- Qualified materials for the platform include 17-4 PH stainless steel, 316L stainless steel, and 4140 low-alloy steel. [todaysmotorvehicles](https://www.todaysmotorvehicles.com/article/desktop-metal-qualifies-4140-via-metal-binder-jetting/)
- **Ownership status:** Desktop Metal filed for Chapter 11 protection in July 2025, and Arc Impact Acquisition Corp. acquired core assets, including ExOne's metal binder jetting technology, for $7 million in a sale finalized on September 4, 2025. The acquired intellectual property includes the Production System and X-Series platforms. [Unverified] Current product availability, service terms, and roadmap should be confirmed directly with the vendor before planning a production line around these machines. [metal-am](https://www.metal-am.com/arc-impact-to-acquire-desktop-metal-and-exone-assets-fo-7m/)[3dprintingindustry](https://3dprintingindustry.com/news/desktop-metal-assets-acquired-by-arc-impact-to-focus-on-advanced-manufacturing-244464/)

#### HP Metal Jet S100

- The solution is modular, letting build units move among stations so production can run continuously, with an automated powder removal station, while sintering equipment comes from third parties. The workflow runs from powder management through printing, curing, and powder removal. [metal-am](https://www.metal-am.com/hp-launches-modular-metal-jet-s100-solution-for-binder-jet-3d-printing/)[3dprint](https://3dprint.com/294142/hp-metal-jet-s100-3d-printer-kicks-off-metal-binder-jetting-battle/)
- The printer offers native 1200 x 1200 dpi resolution and up to four-fold nozzle redundancy. It uses thermal inkjet printheads to deliver a water-based, polymer-containing binding agent. [newequipment](https://www.newequipment.com/product-directory/3d-printing/metal-printers/binder-jetting/product/55099420/73220-hp-inc-metal-jet-s100-3d-printer-for-mass-production)[hp](https://www.hp.com/content/dam/sites/garage-press/press/press-kits/2022/hp-metal-jet-s100-solution/Metal%20Jet%20Tech%20White%20Paper_Final.pdf)
- Binder for each layer is jetted in two passes to improve penetration into the powder, and cured parts contain only about 1.5% binder by weight, depending on geometry. In classification terms, this is a page-wide architecture that trades some single-pass speed for stronger green parts [Inference]. [additivemanufacturing](https://www.additivemanufacturing.media/articles/understanding-hps-metal-jet-beyond-part-geometry-now-its-about-modularity-automation-and-scale)
- The average build takes between ten and eleven hours. [pim-international](https://www.pim-international.com/articles/hp-metal-jet-growing-momentum-and-new-applications-as-binder-jetting-comes-of-age/)
- Effective build volumes are 430 x 309 x 170 mm for the S100 configuration, 430 x 309 x 100 mm for S100P, and 430 x 309 x 40 mm for S100D. [hp](https://www.hp.com/us-en/printers/3d-printers/products/metal-jet.html)
- The vendor states that its latex binder chemistry produces strong green parts and avoids a separate debinding step. Whether a dedicated debinding hold is needed still depends on your furnace profile and part geometry. [newequipment](https://www.newequipment.com/product-directory/3d-printing/metal-printers/binder-jetting/product/55099420/73220-hp-inc-metal-jet-s100-3d-printer-for-mass-production)

#### Other Systems

Scanning-head binder jetting systems remain common for foundry sand, large-format work, and R&D. Selection criteria for any platform are covered in the Machine Selection Criteria table below.

### Production-Scale Workflow

```mermaid
flowchart TD
    A["Design for BJ and shrinkage compensation"] --> B["Build preparation: nesting, orientation, job file"]
    B --> C["Powder management: blend, sieve, load"]
    C --> D["Single-pass or page-wide printing"]
    D --> E["Binder curing"]
    E --> F["Depowdering and powder recovery"]
    F --> G["Green inspection and loading onto setters"]
    G --> H["Debinding and sintering"]
    H --> I["Optional HIP, sizing, machining, heat treatment"]
    I --> J["Final inspection and traceability record"]
    F -. "recovered powder" .-> C
    J -. "dimensional data" .-> A
```

#### Stage 1: Design for Binder Jetting

- **Shrinkage compensation.** Sintered metal parts typically shrink on the order of 15–20% linearly [approximate; alloy and powder dependent]. Scale factor $k = (\rho_f/\rho_g)^{1/3}$, where $\rho_g$ is green relative density and $\rho_f$ is final relative density. For $\rho_g=0.55$ and $\rho_f=0.98$, $k \approx 1.212$, so linear shrinkage is about 17.5%.
- **Uniform wall thickness** to limit differential densification and distortion.
- **Support during sintering.** Long spans, overhangs, and thin features can sag under gravity at sintering temperature. Design flat bearing surfaces or plan ceramic setters.
- **Powder escape paths** for internal channels, with holes sized for depowdering and cleaning.
- **Consolidation.** Merge assemblies into single parts where the geometry freedom pays off, since BJ has no tooling cost.

#### Stage 2: Build Preparation

- **Nesting.** Fill the bed footprint to maximize $\eta_n$, keeping minimum clearances for powder flow, drying, and depowdering access.
- **Orientation.** Orient to control Z-direction shrinkage anisotropy, to keep critical surfaces away from the bed floor and top, and to manage gravity effects during sintering.
- **Stack height.** Because layer time is nearly area-independent for a printbar, reduce stack height by arranging parts across the bed where possible.
- **Sacrificial features.** Add witness coupons, density cubes, and tensile bars in each build for lot-level verification.
- **Job file and recipe control.** Lock process parameters (layer thickness, saturation, heater setpoints, powder lot) under revision control.

#### Stage 3: Powder Management

- **Feedstock.** Fine, spherical, gas- or water-atomized powders, commonly MIM-grade, are typical for metal BJ. Particle size distribution, flowability, and tap density are acceptance criteria.
- **Blending virgin and recovered powder** to hold a stable size distribution as fines accumulate and coarse particles are removed.
- **Sieving** before loading to remove agglomerates and ejecta contamination.
- **Atmosphere and humidity control.** Reactive alloys call for an inert chamber, and moisture affects flow and drying for any alloy.
- **Traceability.** Record powder lot, blend ratio, reuse count, and oxygen/nitrogen content where applicable.

Relevant standards include ISO/ASTM 52907 (metal powder characterization for AM) and ASTM F3049 (powder property characterization). Check current editions with the standards bodies.

#### Stage 4: Printing

The recipe defines layer thickness, saturation (drop volume and count), compaction, heater profile, and traverse speed. In-situ monitoring typically includes bed-surface imaging after each spread, nozzle-health checks, and environmental logging.

#### Stage 5: Curing

Curing heats the whole powder bed (often inside the build unit) to drive off remaining solvent and set the polymer binder. Strength develops here, so under-cure causes breakage during handling while over-cure can hinder depowdering. Soak time and temperature depend on the binder, part mass, and bed thickness, so qualify them experimentally [approximate].

#### Stage 6: Depowdering and Powder Recovery

- Use brushing, vibration, air or vacuum, and automated stations. Thin features and delicate lattices need low-energy removal.
- Recover loose powder to the management loop. Vendors describe high reusability for some systems, but actual reuse limits depend on the alloy and contamination control [Unverified for any specific process].
- Inspect for powder trapped in internal channels, since trapped powder sinters into the part.

#### Stage 7: Debinding and Sintering

- **Debinding** removes organic binder by thermal decomposition, using slow heating through the decomposition window to avoid blistering and cracking. A binder removed in the sinter cycle needs no separate step, but the schedule must still include controlled burnout.
- **Sintering** uses vacuum or controlled atmospheres (hydrogen, nitrogen-hydrogen, argon) depending on the alloy. Carbon and oxygen control are critical for steels and stainless steels.
- **Loading.** Parts sit on ceramic setters or in setter trays, with powder or stencil supports for distortion control.
- **Batch furnaces** dominate production. Furnace cycle length is often several multiples of print time, so the furnace is frequently the bottleneck.

#### Stage 8: Secondary Operations

- **Hot isostatic pressing (HIP)** to close residual porosity for fatigue-critical parts.
- **Heat treatment** to achieve the target microstructure and hardness.
- **Sizing, machining, grinding, polishing, coating** for critical dimensions and surface finish.
- **Final inspection** with CMM, optical or CT scanning, density, and mechanical testing.

### Capacity Planning

Because stages have very different cycle times, balance them as a line. For each stage, annual capacity in cycles is $uptime \times 8760 / t_{cycle}$, and annual part capacity is cycles times parts per cycle. Little's law relates inventory to throughput and lead time: $WIP = \lambda \, W$, where $\lambda$ is throughput and $W$ is average time in the system.

**Example: printer-to-furnace balance**

```python
import math

HOURS_PER_YEAR = 8760

def cycles_per_year(cycle_h, uptime):
    return uptime * HOURS_PER_YEAR / cycle_h

printer_builds = cycles_per_year(10.5, 0.85)
parts_printed = printer_builds * 120

furnace_loads = cycles_per_year(28.0, 0.90)
parts_per_furnace = furnace_loads * 300

furnaces_needed = math.ceil(parts_printed / parts_per_furnace)
furnace_util = parts_printed / (furnaces_needed * parts_per_furnace)

print(f"Printer builds/yr:        {printer_builds:.1f}")
print(f"Green parts/yr:           {parts_printed:,.0f}")
print(f"Furnace loads/yr (each):  {furnace_loads:.1f}")
print(f"Parts/yr per furnace:     {parts_per_furnace:,.0f}")
print(f"Furnaces required:        {furnaces_needed}")
print(f"Furnace utilization:      {furnace_util * 100:.1f} %")
```

**Output**

```text
Printer builds/yr:        709.1
Green parts/yr:           85,097
Furnace loads/yr (each):  281.6
Parts/yr per furnace:     84,471
Furnaces required:        2
Furnace utilization:      50.4 %
```

This hypothetical line assumes a 10.5 h build with 120 parts per build, an 85% printer uptime, a 28 h furnace cycle holding 300 parts, and 90% furnace uptime. The first scenario in the throughput section used a different machine class and part size, so the two examples should not be compared directly. Note the quantization effect: demand exceeds one furnace by under 1%, so a second furnace is required and sits at about half utilization. Planning should include yield loss, maintenance windows, and demand variability.

#### Cost Model

$$C_{part} = \frac{C_{mach} + C_{powder} + C_{binder} + C_{labor} + C_{sinter} + C_{QA}}{N \cdot Y}$$

Here $N$ is parts produced and $Y$ is first-pass yield. Machine amortization $C_{mach}$ includes printer, stations, furnaces, and automation. Yield loss is often the largest hidden driver, since a scrapped sintered part carries its full process cost.

**Break-even against MIM tooling.** If MIM requires tooling cost $C_{tool}$ and has marginal per-part cost $c_{MIM}$ while BJ has marginal cost $c_{BJ}$ and no tooling:

$$Q_{be} = \frac{C_{tool}}{c_{BJ} - c_{MIM}}$$

**Example:** With $80,000 tooling, $4.50 per BJ part, and $1.20 per MIM part, $Q_{be} = 80{,}000/3.30 \approx 24{,}200$ parts. Below that volume, BJ is cheaper in this hypothetical case. Design iterations, tool changes, and geometry complexity shift the break-even point.

### Dimensional Control

Process capability indices compare the spread of a process with its tolerance band. With specification limits $USL$ and $LSL$, mean $\mu$, and standard deviation $\sigma$:

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

**Example:** For a 10.000 ± 0.100 mm feature with measured mean 10.020 mm and $\sigma=0.025$ mm, $C_p = 0.200/0.150 = 1.33$ and $C_{pk} = 0.080/0.075 \approx 1.07$. The spread is acceptable but the process is off-center, so a compensation update would improve $C_{pk}$ more than reducing variation would.

```mermaid
flowchart LR
    A["Measure sintered parts: CMM or scan"] --> B["Compute per-axis shrinkage"]
    B --> C["Update compensation factors"]
    C --> D["Regenerate CAD and job file"]
    D --> E["Print and sinter next lot"]
    E --> A
```

Anisotropy is the main complication. Z shrinkage often differs from XY because of layer-wise packing, and distortion varies with position in the furnace. Calibrate per axis, per alloy, per powder lot, and per furnace profile, and control for setter and loading pattern.

### Quality Systems and Monitoring

| Control point | Measurement | Purpose |
| --- | --- | --- |
| Powder acceptance | Size distribution, flow, chemistry | Stable bed packing and sintering |
| Printbar health | Nozzle test pattern, drop imaging | Detect missing nozzles and banding |
| Spread quality | Bed-surface camera | Detect streaks, voids, ejecta |
| Environment | Oxygen, humidity, temperature | Powder consistency and safety |
| Green part | Weight, dimensions, visual | Early scrap detection |
| Furnace | Thermocouple logs, atmosphere dew point | Repeatable sintering |
| Sintered part | Density (Archimedes), dimensions, hardness | Lot release |
| Mechanical | Tensile coupons, fatigue where required | Material qualification |

Useful references include ASTM B962 (density by Archimedes method) and MPIF Standard 35 (MIM material properties, often used as a benchmark for BJ metals). Verify current editions and applicability for your alloy. Maintain a **digital thread** linking powder lot, job file, machine logs, furnace cycle, and inspection results to each serial number. Regulated sectors such as automotive, medical, and aerospace require this record for qualification (for example PPAP or first-article inspection).

### Machine Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Throughput | What is the real layer time with your drying and compaction settings? |
| Resolution and feature size | Native dpi, minimum wall, minimum feature in your alloy |
| Nozzle redundancy | How many nozzles cover each line, and how are failures compensated? |
| Materials | Which alloys are qualified, and can you use open-market powders? |
| Automation | Build-unit transport, powder handling, depowdering integration |
| Furnace compatibility | Third-party sintering supported, atmosphere and profile support |
| Service and ownership | Vendor stability, spare parts, software updates [Unverified for any specific vendor] |
| Total cost | Cost per sintered part, not cost per printed bed volume |

### Defects and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Fixed lines of low density (banding) | Failed or weak nozzles; stitching mismatch | Nozzle substitution, redundancy, head alignment, purge cycle |
| Visible seam at head overlaps | Poor stitching blend | Recalibrate overlap and drop assignment |
| Doubled edges in alternating directions | Bidirectional registration error | Recalibrate firing delay for forward and reverse passes |
| Craters or powder ejecta on bed | Drop impact too energetic | Reduce drop velocity, adjust standoff, condition powder surface |
| Layer shifting or smearing | Spreading shear; poor layer bonding; insufficient drying | Adjust spreading, raise saturation, optimize drying |
| Curled edges or warped layers | Uneven drying or thermal gradients | Tune heater profile and layer time |
| Weak green parts | Under-saturation or under-cure | Raise saturation, extend cure |
| Hard-to-remove powder in channels | Over-cure; narrow channels | Adjust cure, widen channels, add escape holes |
| Cracks or blisters in debinding | Heating too fast | Slow ramp in the decomposition window |
| Sagging during sintering | Unsupported spans; non-uniform density | Setters, orientation changes, geometry changes |
| Low sintered density | Low green density; poor powder quality | Improve packing and powder, adjust sintering |
| Lot-to-lot dimensional drift | Powder aging; furnace variation | SPC, compensation updates, powder lot control |

### Safety Considerations

- **Combustible dust and reactive metals.** Fine metal powders can ignite or form explosive dust clouds. Follow applicable standards (for example NFPA 484 for combustible metals and NFPA 652 for dust hazard analysis) and local codes.
- **Respiratory exposure.** Use local exhaust ventilation, closed depowdering, and appropriate respirators.
- **Furnace hazards.** Hydrogen-containing atmospheres require gas safety interlocks and purge procedures, and hot surfaces require burn protection.
- **Binder and solvent handling.** Consult safety data sheets for each fluid.
- **Powder storage and waste.** Use inert or dry storage where required and document disposal routes.

Behavior and limits vary by alloy, binder, furnace, and jurisdiction, so qualify procedures with your safety officer.

**Key Points**

- Single-pass jetting uses a page-wide printbar so each layer needs about one traverse. Layer time is approximately $L/v$ plus overhead, and it is nearly independent of printed area.
- Throughput is raised by high nesting fraction and low stack height. Peak vendor rates are theoretical ceilings.
- Nozzle redundancy, stitching, bidirectional registration, and drying integration determine print quality at speed.
- Binder saturation in one pass depends on drop volume and addressing, so $S = n_d V_d/(V_{vox}(1-\phi))$.
- Sintering and secondary operations typically limit the line, so capacity must be balanced across printer, furnaces, and finishing.
- Closed-loop shrinkage compensation, SPC ($C_p$, $C_{pk}$), and a digital thread are required for production-grade repeatability.
- Platform availability and vendor status change over time, so verify current support and roadmaps before committing.

**Conclusion**

Single-pass jetting turns binder jetting into a high-throughput process by crossing the bed once per layer. Realizing that speed in production requires the whole system to keep pace: powder handling, drying, nozzle health, curing, depowdering, furnace capacity, and measurement-driven compensation. The economic case rests on cost per sintered, qualified part, and on volumes above the break-even point against MIM or other conventional routes.

**Related Topics**

- Printhead physics: piezoelectric versus thermal inkjet, waveform tuning
- Powder spreading and compaction mechanics
- Binder chemistry and drying kinetics
- Debinding kinetics and thermogravimetric analysis
- Sintering furnace design, atmospheres, and setter engineering
- Sintering simulation and distortion prediction
- Statistical process control and process capability in AM
- Powder lifecycle management and recycling limits
- Hot isostatic pressing for binder-jetted metals
- Cost modeling and break-even analysis versus MIM and casting
- Automation, MES integration, and digital thread for AM
- Combustible dust safety for metal AM facilities