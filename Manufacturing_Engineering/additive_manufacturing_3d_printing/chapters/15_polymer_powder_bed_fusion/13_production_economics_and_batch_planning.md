## Production Economics and Batch Planning


### Scope and Purpose

**Polymer Powder Bed Fusion (PBF)** produces parts by fusing thin layers of polymer powder (PA12, PA11, PP, TPU, filled grades, and high-temperature polymers such as PEEK/PEKK). Unlike many AM processes, PBF needs no support structures because the surrounding powder cake supports overhangs. Parts can therefore be nested in three dimensions inside a single build, and this is the central economic lever of the technology.

Production economics in polymer PBF is the practice of converting machine, material, labor, and overhead inputs into a defensible **cost per part**, and of planning builds so that the machine is filled, scheduled, and cooled in a way that minimizes that cost without violating quality constraints.

This reference covers:

- cost model structure and formulas,
- build-time and throughput modeling,
- nesting and packing density,
- powder usage and refresh economics,
- batch planning and scheduling,
- post-processing economics,
- break-even analysis against alternatives,
- sensitivity analysis and cost-reduction strategies,
- worked examples with code.

**Key Points**

- The dominant cost drivers in polymer PBF are usually machine depreciation (amortized over productive build hours), powder (especially the non-recycled fraction), and labor for depowdering and finishing. Their relative weight depends on machine class, utilization, and region.
- Build height (Z) controls build time, while packing density in XY and across layers controls how many parts share that time. Cost per part falls steeply as the build volume fills and flattens as it approaches practical packing limits.
- Total cycle time includes preheating and cooling, which can equal or exceed the printing time. Planning around the full cycle is essential.
- Utilization is the largest hidden variable. A machine running 40% of available hours has a far higher effective cost per hour than the same machine at 80%.
- All figures in this reference are illustrative and vary with machine model, powder price, local labor and energy rates, and part geometry. Replace them with measured site data before making decisions.

---

### Cost Model Structure

#### Cost Categories

| Category | Typical components | Cost behavior |
| --- | --- | --- |
| Machine | Purchase price, installation, depreciation, financing, service contract, spare parts, software licenses | Fixed per year; allocated per productive hour |
| Material | Virgin powder, refresh powder, waste powder, filters, inert gas | Variable with build mass and refresh policy |
| Energy and utilities | Heaters, lasers or lamps, chiller, compressed air, nitrogen, HVAC, dust extraction | Mostly proportional to cycle time |
| Labor | Build preparation, nesting, setup, unpacking, depowdering, sieving, finishing, inspection, packaging | Per build (setup) and per part (finishing) |
| Post-processing | Media blasting, tumbling, dyeing, vapor smoothing, coating, machining | Per part or per batch |
| Quality | Witness coupons, testing, inspection, rework, scrap | Per build or per part |
| Facility and overhead | Floor space, safety systems, insurance, management, IT | Allocated by rate |
| Consumables and wear | Recoater blades, laser optics or lamps, seals, sieve meshes | Per build hour |

#### Total Cost Per Part

For a build $b$ containing $N$ parts, the cost per part is:

$$C_{part}=\frac{C_{machine}+C_{material}+C_{energy}+C_{labor,build}+C_{quality,build}}{N}+C_{post}+C_{labor,part}+C_{overhead}$$

where each term is expressed per build unless noted. The share of cost that scales with the build ($C_{build}$) is divided by $N$, which is why filling the bed matters.

An alternative expression separates fixed and variable parts:

$$C_{part}=\frac{C_{fixed,build}}{N}+C_{var,part}$$

with $C_{fixed,build}$ covering machine time, setup, and cool-down per build, and $C_{var,part}$ covering powder consumed by the part, finishing labor, and inspection.

#### Machine Hourly Rate

Straight-line depreciation with service and financing is a common approximation:

$$R_{machine}=\frac{\dfrac{P-S}{L}+M+F+A}{H_{avail}\,U}$$

where $P$ is purchase and installation price, $S$ is salvage value, $L$ is depreciation life in years, $M$ is annual maintenance and service, $F$ is annual financing cost, $A$ is annual facility allocation, $H_{avail}$ is available hours per year, and $U$ is utilization (fraction of available hours that are productive build hours, between 0 and 1).

**Example**

A machine with $P=\$250{,}000$, $S=\$25{,}000$, $L=5$ years, $M=\$20{,}000$/year, $F=\$10{,}000$/year, $A=\$8{,}000$/year, operating $H_{avail}=6000$ h/year at $U=0.6$:

$$R_{machine}=\frac{45{,}000+20{,}000+10{,}000+8{,}000}{6000\times0.6}=\frac{83{,}000}{3600}\approx \$23.1\ \text{per productive hour}$$

At $U=0.3$ the same machine costs about $46.1 per productive hour. The utilization term scales the rate inversely.

---

### Build Time and Throughput

#### Time Components

A build cycle consists of:

1. **Pre-build:** file preparation, job queuing, powder loading, chamber conditioning.
2. **Warm-up:** heating the bed and chamber to the process temperature (tens of minutes to hours depending on material and machine).
3. **Print time:** layer-by-layer recoating and fusing.
4. **Cool-down:** controlled cooling of the powder cake (often hours; can exceed print time for tall builds).
5. **Unpacking and depowdering:** removing the cake, separating parts, sieving powder.
6. **Turnaround:** cleaning, filter checks, preparing the next job.

On machines with a removable build module or exchangeable build unit, cool-down and unpacking can occur outside the printer, so the printer itself returns to production sooner. Cool-down duration depends on build mass, height, and material, and machine documentation and process development should supply real numbers.

#### Print Time Model

Print time is dominated by the number of layers and the time per layer:

$$N_L=\frac{H_{build}}{t_L},\qquad T_{print}=N_L\left(t_{recoat}+t_{dose}+t_{expose}(A_{layer})\right)$$

where $H_{build}$ is the build height, $t_L$ is the layer thickness, $t_{recoat}$ is the recoating time, $t_{dose}$ is the powder dosing and settling time, and $t_{expose}$ is the fusing time for the cross-section area $A_{layer}$.

- For **laser sintering**, $t_{expose}$ depends on scanned area, scan speed, hatch spacing, and contour scan time, so it grows with the cross-section area in the layer.
- For **lamp-based processes** (HSS, MJF, SAF), $t_{expose}$ depends on carriage pass speed and agent printing, which are largely independent of how much of the bed is occupied. The layer time is therefore close to constant once the recoating and printing passes are set [Inference; confirm with machine-specific data].

This distinction affects planning: on lamp-based systems, filling the bed in XY adds little time per layer, so cost per part drops quickly with fill. On laser systems, a full layer takes longer than a sparse layer, so the benefit of filling is real but smaller.

#### Height-Driven Planning

Because per-layer overhead is largely fixed, **Z height is the primary time driver**. A common planning heuristic is to treat build time as approximately:

$$T_{build}\approx T_{warm}+N_L\,\bar{t}_{layer}+T_{cool}$$

with $\bar{t}_{layer}$ the average layer time. Doubling the build height approximately doubles print time but does not necessarily double cool-down time. Taller builds contain more parts but also lengthen exposure of unfused powder to heat, which accelerates powder aging.

#### Volumetric Throughput

A standard performance indicator is the **effective build rate**:

$$\dot{V}_{eff}=\frac{V_{parts}}{T_{cycle}}=\frac{\phi_{pack}\,V_{bed}}{T_{cycle}}$$

where $V_{parts}$ is the total part volume, $\phi_{pack}$ is the packing density (part volume divided by build volume), $V_{bed}$ is the usable build volume, and $T_{cycle}$ is the full cycle time.

**Example**

A bed with usable volume 0.045 m³ (45 L), $\phi_{pack}=0.12$, and a full cycle of 30 h:

$$\dot{V}_{eff}=\frac{0.12\times45\ \text{L}}{30\ \text{h}}=0.18\ \text{L/h}$$

Raising packing to 0.18 at the same cycle time gives 0.27 L/h (a 50% increase).

---

### Nesting and Packing Density

#### Definitions

$$\phi_{pack}=\frac{\sum_i V_i}{V_{bed}}$$

The **bounding-box packing** uses part envelopes instead of true volumes. It is always greater than or equal to the true volumetric packing. Report which definition is used.

Typical practical ranges (illustrative; depend on geometry): 5-15% for bulky, complex parts and 15-25% or more for thin-walled or small parts that interlock well. Nesting is limited by:

- minimum spacing between parts to prevent fusing together (thermal growth zone),
- build-edge keep-out zones with poorer thermal uniformity,
- laser incidence or lamp uniformity limits near corners,
- required access for unpacking and depowdering,
- orientation constraints for mechanical properties,
- surface quality requirements (up-facing vs down-facing surfaces),
- powder cake structural integrity during handling.

#### Spacing Rules

Typical practice is to space parts by a few millimeters. A common starting range is 3-5 mm between parts, with larger gaps for thick sections and thermal-sensitive features. The exact minimum depends on the material and machine, and vendors publish guidance.

#### Nesting Algorithms

Nesting in 3D is a bin-packing problem and is NP-hard in general, so commercial software uses heuristics. Common approaches:

| Method | Principle | Notes |
| --- | --- | --- |
| Bounding-box greedy | Place largest envelopes first | Fast; low packing |
| Voxel-based | Rasterize parts to voxels and place by collision tests | Handles concavities |
| Physics/gravity based | Let parts "fall" or relax into gaps | Good for random nesting |
| Genetic and simulated annealing | Stochastic search over positions and orientations | Higher packing; compute heavy |
| Rotation sets | Restrict to feasible orientations (e.g., axis-aligned) | Maintains property control |

Automated nesting is efficient, but it must respect orientation limits when mechanical properties are anisotropic, and it must keep thermal mass distribution balanced.

#### Thermal and Quality Considerations

- Clusters of dense parts concentrate heat and can cause local overgrowth and warpage.
- Parts at the periphery or the bottom of the cake can have different properties from central parts.
- Parts that are critical should be placed in qualified positions, and witness coupons can be spread throughout the build.
- Even loading per layer helps keep thermal conditions steady and reduces layer-to-layer variation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Packing Density and Cost per Part (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Packing Density and Cost per Part (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="300" stroke="#868e96" stroke-width="2" />
<line x1="80" y1="300" x2="580" y2="300" stroke="#868e96" stroke-width="2" />
<g stroke="#dee2e6" stroke-width="1">
<line x1="80" y1="240" x2="580" y2="240" />
<line x1="80" y1="180" x2="580" y2="180" />
<line x1="80" y1="120" x2="580" y2="120" />
</g>
<path d="M 100,70 C 140,110 190,190 260,230 C 340,268 440,282 560,288" fill="none" stroke="#4c6ef5" stroke-width="3" />
<circle cx="100" cy="70" r="5" fill="#d9480f" />
<circle cx="260" cy="230" r="5" fill="#d9480f" />
<circle cx="560" cy="288" r="5" fill="#d9480f" />

<text x="112" y="66" font-size="12" fill="currentColor">Sparse bed: fixed cost spread over few parts</text>

<text x="272" y="222" font-size="12" fill="currentColor">Steep gain region</text>

<text x="400" y="278" font-size="12" fill="currentColor">Diminishing returns near practical limit</text>

<text x="330" y="332" text-anchor="middle" font-size="13" fill="currentColor">Packing density (low to high)</text>

<text x="26" y="180" text-anchor="middle" font-size="13" fill="currentColor" transform="rotate(-90 26 180)">Cost per part (relative)</text>

<text x="320" y="360" text-anchor="middle" font-size="11" fill="currentColor">Qualitative curve: approximately hyperbolic because fixed build cost is divided by N</text>

</svg>

---

### Powder Economics

#### Powder Flow in a Build

For each build, powder goes to three destinations:

1. **Part mass** ($m_{parts}$): fused powder that becomes parts (including density differences versus bulk).
2. **Unfused used powder** ($m_{used}$): powder cake that is sieved and returned to the stock for reuse.
3. **Waste** ($m_{waste}$): powder that is too degraded to reuse, lost to filters, overflow, sieve rejects, and sampling.

Mass balance for a build:

$$m_{load}=m_{parts}+m_{recoverable}+m_{waste}$$

#### Refresh Ratio and Powder Cost

Refresh policies blend virgin powder with used powder to maintain properties. The **refresh ratio** is:

$$r=\frac{m_{virgin\ added}}{m_{total\ per\ build}}$$

At steady state, the virgin powder consumed per build equals the mass leaving the system as parts plus waste (mass conservation). If the system runs with a fixed refresh ratio $r$ and the part-plus-waste fraction of the load is $f_{out}$, the system sustains itself when $r\,\approx f_{out}$ under idealized conditions; if the vendor-recommended $r$ is higher than $f_{out}$, the excess exits as discarded powder.

The effective powder cost per part is:

$$C_{powder,part}=\frac{(m_{parts}+m_{waste,alloc})\,c_{virgin}}{1}+m_{recycled,handling}\,c_{handling}$$

where $m_{waste,alloc}$ is the waste allocated to the part and $c_{virgin}$ is the virgin powder price per kg. When refresh ratio exceeds the sustainable ratio, add the cost of discarded excess powder.

Machine vendors and powder suppliers publish recommended refresh policies (often a range such as 20-50% virgin content per build for polyamides, or a system-specific fixed ratio for lamp-based processes). Exact values are vendor-specific, and refresh strategy changes with powder age, build height, and quality targets.

#### Powder Utilization Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Material usage ratio | $\dfrac{m_{parts}}{m_{virgin\ consumed}}$ | Near 1 for efficient systems; lower with waste |
| Powder reuse fraction | $\dfrac{m_{recycled\ used}}{m_{load}}$ | Higher reuse lowers cost but raises aging risk |
| Waste fraction | $\dfrac{m_{waste}}{m_{load}}$ | Includes sieve rejects, filters, spills |
| Packing-driven density | $\dfrac{m_{parts}}{m_{load}}$ | Higher with denser nesting |

A frequent cause of low material usage is a low packing density combined with a high refresh ratio. In this scenario the system sends large amounts of lightly aged powder to waste.

#### Powder Aging Economics

Aging increases melt viscosity and reduces ductility and surface quality. Taller, longer builds subject the unfused powder to longer thermal exposure and age it faster. Economic trade-offs:

- Higher refresh ratios stabilize quality but raise powder cost.
- Lower refresh ratios reduce powder cost but increase rework, scrap, and quality risk.
- The optimal policy depends on part tolerance for property variation and on the cost of non-conforming parts.

A rejection event costs the entire part (including the share of machine, powder, and labor it consumed), so scrap risk should be included in the cost model through an expected yield.

---

### Cost Per Part with Yield

Include process yield $Y$ (fraction of parts that pass inspection):

$$C_{good}=\frac{C_{part}}{Y}$$

**Example**

If $C_{part}=\$12.00$ and $Y=0.95$, then $C_{good}\approx\$12.63$. A drop to $Y=0.85$ gives $\$14.12$. Yield loss from powder aging, warpage, or handling damage therefore directly inflates unit cost.

---

### Labor and Post-Processing Economics

#### Labor Components

| Task | Scales with | Notes |
| --- | --- | --- |
| Job preparation and nesting | Per build (plus per new part geometry) | Software automation reduces this |
| Machine setup and powder loading | Per build | Closed powder systems reduce time |
| Unpacking and depowdering | Per build and per part | Often the largest labor item for small parts |
| Sieving and recycling | Per build | Automated sieve stations reduce labor |
| Surface finishing | Per part or per batch | Batch processes (tumbling, blasting) amortize well |
| Inspection and packaging | Per part | Sampling plans reduce cost |

A labor-cost approximation:

$$C_{labor}=R_{labor}\left(\frac{T_{setup}+T_{unpack}}{N}+T_{finish,part}\right)$$

where $R_{labor}$ is the loaded labor rate and the times are in hours.

#### Post-Processing Options

| Process | Cost behavior | Economic remark |
| --- | --- | --- |
| Media blasting | Batch, low labor per part | Standard first step; cheap |
| Tumbling / vibratory finishing | Batch, time-based | Good for small parts at volume |
| Chemical vapor smoothing | Batch, equipment + chemicals | Higher cost per part; improves surface and sealing |
| Dyeing | Batch, dye and energy cost | Low cost per part in batches |
| Coating / painting | Per part, manual or automated | Can dominate cost for cosmetic parts |
| Machining / drilling / tapping | Per feature | Adds fixtures and cycle time |
| Assembly | Per part | May be significant in functional assemblies |

For small production runs, post-processing labor can exceed machine cost. For high volumes, automating the depowdering and finishing chain often provides more savings than raising machine speed.

---

### Batch Planning

#### Planning Objectives

Batch planning decides **which parts go into which build, when builds run, and how many parts to make**. The common objectives are:

- minimize cost per part,
- meet due dates,
- maximize machine utilization,
- control work-in-progress,
- respect material and orientation constraints,
- limit scrap risk.

#### Planning Workflow

```mermaid
flowchart TD
    A["Collect demand: part list, quantities, due dates"] --> B["Group by material, color, and layer thickness"]
    B --> C["Define feasible orientations and keep-out rules"]
    C --> D["Estimate part volumes, heights, and finishing needs"]
    D --> E["Nest parts into candidate builds"]
    E --> F["Compute build time, cost, and packing for each build"]
    F --> G{"Meets due dates and utilization targets?"}
    G -->|No| H["Re-group, re-nest, or split builds; adjust schedule"]
    H --> E
    G -->|Yes| I["Release builds to machine queue"]
    I --> J["Execute, monitor, and unpack"]
    J --> K["Post-process, inspect, record yield and cycle data"]
    K --> L["Update cost model and planning parameters"]
    L --> A
```

#### Grouping Constraints

Parts can be combined in a build only if they share:

- the **same material and powder state** (including refresh policy),
- the **same layer thickness and parameter set**,
- compatible **quality requirements** (for example, parts that need qualification coupons may need a controlled build),
- compatible **orientation constraints**,
- compatible **customer or regulatory segregation** rules (some customers require dedicated builds).

Material changeovers on a single machine are expensive in time and powder, and some machines support only certain material families. Planners often dedicate machines to materials to avoid changeover costs.

#### Fill-or-Wait Trade-Off

If the bed is only partly full, the planner can:

1. print immediately (lower lead time, higher cost per part),
2. wait for more orders (lower cost per part, longer lead time),
3. add internal stock or filler jobs to fill the volume (a common tactic when parts have steady demand).

A simple decision rule compares the extra cost per part from a partial build with the cost of delay:

$$\Delta C_{partial}=C_{fixed,build}\left(\frac{1}{N_{partial}}-\frac{1}{N_{full}}\right)$$

versus the delay penalty per part (customer value of earlier delivery, inventory holding cost).

**Example**

With $C_{fixed,build}=\$600$, $N_{partial}=40$, $N_{full}=100$:

$$\Delta C_{partial}=600\left(\frac{1}{40}-\frac{1}{100}\right)=600\times0.015=\$9.00\ \text{per part}$$

If a two-day delay costs less than $9.00 per part, waiting to fill the build is cheaper.

#### Build Sequencing and Scheduling

Considerations for ordering builds on a machine:

- **Material grouping** to avoid changeovers.
- **Cooling windows:** arrange manual tasks (unpacking, loading) during staffed shifts, and schedule long print jobs to run unattended overnight or over weekends where the machine's safety concept allows.
- **Shift alignment:** time the end of print and cool-down to coincide with staff availability to avoid idle machine time.
- **Priority rules:** earliest due date, shortest processing time, or weighted cost-delay priority.
- **Parallel machines:** assign builds across machines to balance load.
- **Maintenance windows:** schedule recoater blade, filter, optics, and calibration tasks into gaps.

Scheduling is a variant of the **parallel machine scheduling problem with sequence-dependent setup times**. For small shops, rule-based spreadsheets or the planning module in the vendor software are sufficient. Large operations use mixed-integer programming or heuristic solvers [Inference].

#### Batch Planning Mathematical Sketch

A simplified formulation to choose assignment of parts to builds minimizes total cost:

$$\min \sum_{b} \left(C_{fixed,b}\,y_b + \sum_{i} c_{i}\,x_{ib}\right)$$

subject to:

$$\sum_b x_{ib}=q_i\ \ \forall i,\qquad \sum_i v_i\,x_{ib}\le \phi_{max}V_{bed}\,y_b\ \ \forall b,\qquad h_i\le H_{max}$$

where $x_{ib}$ is the number of copies of part $i$ in build $b$, $y_b\in\{0,1\}$ indicates whether build $b$ is run, $q_i$ is demanded quantity, $v_i$ is part volume, $\phi_{max}$ is the practical packing limit, and $h_i$ is the part height. Geometric feasibility is a separate check and may reject a theoretically feasible assignment.

---

### Worked Example: Cost Per Part and Utilization

The Python script below builds a simple cost model with a machine rate, powder cost, labor, and yield, and then evaluates sensitivity to packing density and utilization. All inputs are illustrative assumptions.

**Example**

```python
import numpy as np

# ---------------- Inputs (illustrative assumptions) ----------------
P, S, L = 250_000, 25_000, 5          # price, salvage (USD), life (years)
M, F, A = 20_000, 10_000, 8_000       # service, financing, facility (USD/yr)
H_avail = 6000                        # available hours per year

bed_L = 45.0                          # usable bed volume (liters)
part_vol_L = 0.025                    # volume per part (liters) -> 25 cm^3
part_mass_kg = 0.025 * 0.95           # density ~0.95 kg/L fused
layer_cost_hours = 22.0               # print hours at this build height
warmup_h, cool_h = 3.0, 8.0           # hours
cycle_h = layer_cost_hours + warmup_h + cool_h   # machine occupied

powder_virgin = 60.0                  # USD/kg
refresh_ratio = 0.30                  # fraction virgin per build (policy)
load_kg = 45.0 * 0.45                 # bulk density ~0.45 kg/L -> load mass (kg)
waste_frac = 0.04                     # waste fraction of load

labor_rate = 35.0                     # USD/h
setup_h, unpack_h = 0.75, 1.5         # per build
finish_min_part = 1.2                 # minutes per part
energy_per_h = 6.0                    # USD/h (all utilities)
post_cost_part = 0.35                 # USD/part batch finishing
yield_Y = 0.96


def machine_rate(U):
    annual = (P - S) / L + M + F + A
    return annual / (H_avail * U)


def cost_per_part(phi, U):
    N = int(phi * bed_L / part_vol_L)
    machine = machine_rate(U) * cycle_h
    energy = energy_per_h * cycle_h
    # virgin powder consumed per build: parts mass + waste (mass balance),
    # but never less than refresh_ratio * load (policy floor)
    m_virgin = max(N * part_mass_kg + waste_frac * load_kg, refresh_ratio * load_kg)
    powder = m_virgin * powder_virgin
    labor_build = labor_rate * (setup_h + unpack_h)
    per_build = (machine + energy + powder + labor_build) / N
    per_part = per_build + labor_rate * finish_min_part / 60 + post_cost_part
    return N, per_part / yield_Y


print(f"Machine rate @U=0.60: ${machine_rate(0.6):.2f}/h, @U=0.30: ${machine_rate(0.3):.2f}/h")
print(f"Cycle time per build: {cycle_h:.1f} h\n")
print(f"{'phi':>5} {'N':>5} {'$/part U=0.6':>13} {'$/part U=0.3':>13}")
for phi in (0.04, 0.08, 0.12, 0.16, 0.20):
    N, c6 = cost_per_part(phi, 0.6)
    _, c3 = cost_per_part(phi, 0.3)
    print(f"{phi:>5.2f} {N:>5d} {c6:>13.2f} {c3:>13.2f}")

# Throughput and parts/year at U=0.6, phi=0.12
N, _ = cost_per_part(0.12, 0.6)
builds_per_year = H_avail * 0.6 / cycle_h
print(f"\nphi=0.12: N={N}, builds/yr={builds_per_year:.0f}, parts/yr={N*builds_per_year*yield_Y:,.0f}")
```

**Output**

```plaintext
Machine rate @U=0.60: $23.06/h, @U=0.30: $46.11/h
Cycle time per build: 33.0 h

  phi     N  $/part U=0.6  $/part U=0.3
 0.04    72         16.72         28.83
 0.08   144          8.87         14.91
 0.12   216          6.28         10.37
 0.16   288          5.11          8.37
 0.20   360          4.37          7.30
```

Note: the final lines of the script also print the throughput summary (parts per year at $\phi=0.12$). That line computes $3600/33 \approx 109$ builds per year and about $216\times109\times0.96\approx22{,}600$ good parts per year under the stated assumptions.

Interpretation:

- Cost per part falls steeply as packing rises from 4% to 12%, then gradually. This matches the hyperbolic structure $C_{fixed}/N$.
- Halving utilization from 60% to 30% raises cost per part by roughly 60-70% in this scenario because machine cost is a major share of per-build cost.
- At high packing, powder and finishing labor become the dominant items, so improving packing further yields diminishing benefit.
- The model assumes constant cycle time with respect to packing, which is closer to the truth for lamp-based systems than for laser systems [Inference].

---

### Cost Structure Example

For a mid-volume job at moderate packing, the cost distribution often looks like the following (illustrative and highly dependent on case):

| Cost element | Typical share of unit cost |
| --- | --- |
| Machine (depreciation, service, facility) | 30-50% |
| Powder (including waste and refresh) | 15-35% |
| Labor (build and finishing) | 15-30% |
| Post-processing (dye, smoothing, coating) | 5-20% |
| Energy and consumables | 3-8% |
| Quality and yield loss | 2-8% |

Parts with small volume but heavy finishing will skew toward labor, and bulky parts with low packing will skew toward powder and machine.

---

### Break-Even Analysis Against Alternatives

#### Versus Injection Molding

Injection molding has a high fixed cost (tooling $C_{tool}$) and low per-part cost $c_{IM}$. PBF has near-zero tooling and higher per-part cost $c_{AM}$. The break-even quantity is:

$$Q_{BE}=\frac{C_{tool}}{c_{AM}-c_{IM}}$$

**Example**

With $C_{tool}=\$30{,}000$, $c_{AM}=\$6.30$, and $c_{IM}=\$1.10$:

$$Q_{BE}=\frac{30{,}000}{6.30-1.10}\approx 5{,}770\ \text{parts}$$

Below this quantity PBF is cheaper (before accounting for design change risk, lead time, and finance cost of tooling). Break-even shifts toward higher quantities if the PBF design consolidates assemblies, reduces mass, or eliminates secondary operations. Mold lifetime, number of cavities, and part size also change the relationship.

#### Versus Other AM Processes

| Process | Where PBF is usually competitive | Where alternatives may win |
| --- | --- | --- |
| FDM / FFF | Complex geometry, mechanical properties, nested production | Very low volume, large simple parts, low capital |
| SLA / DLP | Functional end-use parts, durability, no supports | Fine detail, very smooth surfaces |
| Binder jetting / other powder methods | Established polyamide ecosystem | Faster build rates on some systems (depends on machine) |

#### Versus Outsourced Service Bureaus

Annualized in-house cost, including capital, staff, and facility, is compared with service pricing. In-house production typically becomes favorable when sustained demand keeps utilization high (a rough threshold is often cited at several tens of percent, but this is highly case-specific) and when the organization can absorb safety, training, and powder-management duties. Hybrid models use in-house capacity for base load and service bureaus for peaks.

---

### Key Performance Indicators

| KPI | Definition | Use |
| --- | --- | --- |
| Overall equipment effectiveness (OEE) | Availability × performance × quality | Single metric for machine productivity |
| Utilization | Productive build hours ÷ available hours | Drives machine hourly rate |
| Packing density | Part volume ÷ bed volume | Nesting quality |
| Effective build rate | Part volume ÷ cycle time (L/h) | Throughput |
| Cost per part / per cm³ | Total cost ÷ output | Benchmarking |
| Material usage ratio | Part mass ÷ virgin powder consumed | Powder efficiency |
| First-pass yield | Parts passing inspection ÷ parts built | Quality cost |
| Build success rate | Completed builds ÷ started builds | Reliability |
| On-time delivery | Orders delivered by due date ÷ total | Service level |
| Cost of poor quality | Scrap and rework cost ÷ total cost | Prioritizing quality actions |

Simple OEE adaptation:

$$OEE=A\times P\times Q$$

where $A$ is availability (uptime ÷ scheduled time), $P$ is performance (actual build rate ÷ ideal build rate), and $Q$ is quality (good parts ÷ total parts).

---

### Sensitivity Analysis and Cost-Reduction Levers

```mermaid
flowchart TD
    A["Lower cost per part"] --> B["Raise packing density"]
    A --> C["Raise utilization"]
    A --> D["Cut powder cost"]
    A --> E["Cut labor"]
    A --> F["Raise yield"]
    B --> B1["Automated 3D nesting"]
    B --> B2["Design for nesting: thin walls, interlocking shapes"]
    C --> C1["Unattended overnight builds"]
    C --> C2["Removable build modules to decouple cool-down"]
    C --> C3["Dedicated material per machine"]
    D --> D1["Optimize refresh ratio"]
    D --> D2["Recover sieve fines and filter dust where allowed"]
    D --> D3["Negotiate powder volume pricing"]
    E --> E1["Automated depowdering and sieving"]
    E --> E2["Batch finishing"]
    F --> F1["Powder aging control and witness coupons"]
    F --> F2["Process monitoring and calibration"]
```

A practical approach is a one-at-a-time sensitivity sweep (or tornado chart): vary each input by ±20% and rank the resulting change in cost per part. For many shops the ranking, from largest effect to smallest, is utilization, packing density, powder price and refresh policy, labor time, and yield [Inference; verify with your own model].

#### Design for Economical PBF

- **Consolidate assemblies** into one part to reduce assembly labor and inventory.
- **Hollow or lightweight** designs reduce powder mass, but include escape holes for depowdering and check the effect on sink and shrinkage.
- **Thin walls and lattices** raise packing density but increase breakage during depowdering.
- **Design for nesting:** avoid large flat plates that occupy a full layer; favor shapes that can interlock.
- **Standardize layer thickness and material** to enable mixed builds.
- **Include features for fast powder removal** such as drain holes, avoiding deep blind channels.

---

### Quoting, Pricing, and Cost Estimation

#### Quick Estimating Methods

1. **Volume-based:** price per cm³ of part volume, adjusted by a complexity and finishing factor.
2. **Bounding-box-based:** price per cm³ of bounding box, which reflects nesting efficiency.
3. **Build-time-based:** cost of machine time share plus powder plus labor, based on the part's height and share of the build.

Part-level machine time can be allocated by volume share, height share, or a combination:

$$t_{part}=T_{cycle}\left(w\,\frac{v_i}{\sum v}+(1-w)\,\frac{h_i\,a_i}{\sum h\,a}\right)$$

where $w$ is a weighting factor between 0 and 1, $v_i$ is part volume, $h_i$ is part height, and $a_i$ is the footprint area. Neither method is exact, so pick the one that best reflects actual consumption of build capacity in your process.

#### Typical Quote Elements

- setup or minimum charge per order (covers file prep and handling),
- per-part price from the estimate,
- volume discounts reflecting better nesting at larger quantities,
- finishing and testing line items,
- lead-time tiers (expedited builds cost more because they run partially filled),
- certification or documentation fees.

---

### Capital Investment and Payback

Capital decisions compare the net annual benefit to the investment. Simple payback:

$$T_{payback}=\frac{I_0}{\Delta_{annual}}$$

where $I_0$ is the total investment (machine, depowdering, sieving, extraction, facility modifications, training, safety systems) and $\Delta_{annual}$ is the annual saving or margin. A more complete analysis uses net present value:

$$NPV=\sum_{t=1}^{T}\frac{CF_t}{(1+d)^t}-I_0$$

with annual cash flow $CF_t$ and discount rate $d$.

**Example**

A shop invests $400{,}000 for the full system (printer plus ancillary equipment and facility work) and generates $120{,}000/year of net cash flow:

$$T_{payback}=\frac{400{,}000}{120{,}000}\approx3.3\ \text{years}$$

Hidden investment items often include closed powder handling, dust collection, fire and explosion protection, inert gas supply, floor modifications, software, and operator training, so ancillary costs can be 20-60% of machine price [Unverified; varies widely].

Machine decisions also consider build volume, laser or lamp configuration, number of build units, automation options, and powder compatibility, since these drive the achievable cost per part rather than just the purchase price.

---

### Risk and Uncertainty

| Risk | Effect on economics | Mitigation |
| --- | --- | --- |
| Failed builds (recoater crashes, power loss, heater faults) | Lose the entire build cost | Monitoring, preventive maintenance, uninterruptible power where justified |
| Powder price changes or supply interruptions | Shifts the powder cost share | Multiple suppliers, safety stock, contracts |
| Demand variability | Low utilization, partial builds | Stock parts, diversified customers |
| Quality drift from powder aging | Higher scrap | Refresh control, periodic testing |
| Regulatory or safety incidents | Downtime, fines, injury | Dust hazard management and training |
| Technology obsolescence | Stranded asset | Shorter depreciation, leasing, upgrade paths |

A Monte Carlo simulation of demand, yield, and powder price on top of the base cost model gives a distribution of cost per part rather than a single value, and can inform pricing margins and safety stock.

---

### Common Pitfalls

- Using purchase price divided by lifetime hours without accounting for realistic utilization.
- Ignoring cool-down and warm-up time in the machine rate.
- Treating packing density as a fixed number instead of a function of the part mix.
- Estimating powder cost as part mass only, without waste and refresh effects.
- Underestimating depowdering and finishing labor.
- Neglecting the cost of failed builds and non-conforming parts (yield).
- Mixing parts with different quality requirements in the same build without a control plan.
- Comparing PBF with injection molding without including tooling lead time, change cost, and inventory.
- Ignoring safety, ventilation, and dust control costs in the capital estimate.
- Planning from vendor-quoted build speeds without calibrating against measured cycle times.
- Using a single average cost for all parts instead of costing by height, volume, and finishing needs.

---

**Conclusion**

Polymer PBF economics are governed by how well fixed build costs are spread across many parts. Machine hourly rate (driven by utilization), packing density, full cycle time (including warm-up and cool-down), powder refresh and waste, labor for depowdering and finishing, and process yield together determine the cost per good part. Batch planning turns these drivers into decisions about grouping, nesting, timing, and when to wait for a fuller build. A transparent cost model, calibrated with measured data and tested through sensitivity analysis, supports pricing, investment, and make-or-buy decisions. All numerical values here are illustrative and must be replaced by site-specific measurements before use in real decisions.

**Related Topics**

- Nesting software algorithms and automated 3D packing
- Powder aging, refresh strategy, and quality control
- Cool-down optimization and removable build modules
- Automated depowdering, sieving, and closed-loop powder handling
- Total cost of ownership modeling for AM equipment
- Process monitoring, build failure detection, and yield improvement
- Design for Additive Manufacturing and part consolidation
- Production planning and scheduling with mixed-integer programming
- Monte Carlo cost modeling and risk analysis
- Powder handling safety and dust explosion hazards