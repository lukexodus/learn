## Process Chain Planning and Cost Trade Offs


### Definition and Scope

A **process chain** in additive manufacturing (AM) is the ordered set of activities that converts a design intent into a qualified, delivered part: data preparation, build, thermal and chemical treatment, material removal, surface finishing, inspection, and certification. **Process chain planning** is the engineering task of selecting, sequencing, and parameterizing those activities. **Cost trade-off analysis** quantifies how those choices shift cost, lead time, quality, and risk.

In hybrid manufacturing the chain mixes additive steps (Powder Bed Fusion, Directed Energy Deposition, Wire-Arc) with subtractive steps (milling, turning, grinding, EDM) and with conventional preforms (forgings, castings, bar stock). Because every step adds value and consumes capacity, a late-chain failure costs far more than an early one, and the cheapest build is rarely the cheapest part.

**Key Points**

- Build time is usually a minority of total chain time. Queueing, outsourced heat treatment, and inspection often dominate lead time.
- Cost is path dependent. Build orientation, support strategy, and machining allowance set the cost of every downstream step.
- The right chain depends on batch size, material value, geometric complexity, tolerance, and qualification burden. No single chain is optimal across all of these.
- Estimates from cost models are decision aids. Real values vary by machine, alloy, facility, and region, and the numbers in this reference are illustrative.

### Anatomy of a Metal AM Process Chain

| Stage | Purpose | Main Cost Drivers | Main Risks |
| --- | --- | --- | --- |
| Design for AM (DfAM) and data prep | Orientation, supports, nesting, slicing, simulation | Engineer hours, software licenses, simulation runs | Distortion or recoater collision discovered late |
| Build | Material consolidation | Machine hourly rate, build height, powder or wire consumption, inert gas | Lack of fusion, porosity, build crash |
| Depowdering and cleaning | Remove loose powder, especially from channels | Labor, extraction equipment, powder handling | Trapped powder, contamination |
| Stress relief (on plate) | Reduce residual stress before cutting free | Furnace time, inert atmosphere | Distortion if skipped |
| Part removal | Separate part from plate (wire EDM, band saw) | Machine time, plate surface regeneration | Damage, datum loss |
| Support removal | Remove supports mechanically or by machining | Manual labor, tool access | Surface damage, rework |
| Densification / heat treatment | Hot Isostatic Pressing (HIP), solution and aging | Batch furnace cost, outsourcing lead time | Distortion, scheduling delay |
| Machining | Critical faces, bores, threads, datums | CNC time, fixtures, probing, tooling | Datum error, thin-wall deflection |
| Surface finishing | Polishing, blasting, abrasive flow, chemical etching | Labor, media, cycle time | Geometry change, inconsistent finish |
| Inspection and non-destructive evaluation (NDE) | Dimensional, CT, ultrasonic, penetrant | CT time, CMM time, reporting | Escapes, over-inspection cost |
| Qualification and documentation | Material, process, and part certification | Test coupons, audits, records | Re-qualification after parameter changes |

[Inference] For metal Powder Bed Fusion, machine time and post-processing typically account for most of the per-part cost, while raw material is a smaller share unless the alloy is exotic or the part is dense. The actual split varies widely with part size, nesting efficiency, and finishing requirements.

### Planning Methodology

```mermaid
flowchart TD
    A["Requirements: function, tolerance, material, volume, certification"] --> B["Feature analysis: classify features by manufacturing difficulty"]
    B --> C{"Dominant geometry"}
    C -- "Prismatic, low complexity" --> D["Conventional chain: billet machining"]
    C -- "Complex near-net, internal features" --> E["Additive-first chain"]
    C -- "Large with local complex features" --> F["Preform plus additive features"]
    E --> G{"Accessibility of critical surfaces"}
    F --> G
    G -- "Reachable after build" --> H["Decoupled chain: AM then CNC"]
    G -- "Needs interlayer finishing" --> I["Integrated hybrid machine"]
    H --> J["Select orientation, supports, allowance, nesting"]
    I --> J
    D --> K["Cost and lead time model"]
    J --> K
    K --> L{"Meets cost, time, and quality targets?"}
    L -- "No" --> M["Revise: redesign, change sequence, outsource, or change process"]
    M --> B
    L -- "Yes" --> N["Freeze chain, define inspection gates, release for qualification"]
```

#### Step-by-Step Planning Procedure

1. **Define requirements.** Capture tolerance classes, surface roughness, mechanical properties, certification regime, annual volume, and lead-time target.
2. **Decompose the part into features.** Tag each feature as additive-friendly (organic shapes, internal channels, lattices), subtractive-friendly (flat faces, bores, threads, sealing surfaces), or either.
3. **Generate candidate chains.** Typical candidates are billet machining, casting or forging plus machining, additive plus decoupled machining, preform plus DED plus machining, and integrated hybrid machine.
4. **Plan the datum chain.** Choose which features carry datums through the chain. Use machined or probed features, never as-built surfaces.
5. **Set allowances.** Allowance must cover surface waviness, the contaminated or oxidized skin, distortion, and positioning error.
6. **Sequence thermal and mechanical steps.** The order of stress relief, plate removal, HIP, and machining determines distortion and cost.
7. **Insert quality gates.** Place inspection where the value added so far is still low and where defects become hidden by later steps.
8. **Estimate cost and time for each candidate.** Run sensitivity analysis on the dominant drivers.
9. **Select and iterate.** Choose by weighted score or total landed cost, then re-plan when parameters or volumes change.

#### Typical Sequence Constraints

- **Stress relief before part removal.** Cutting a highly stressed part off its plate can distort it. Stress relief is usually done while the part is still attached, depending on alloy and geometry.
- **HIP before final machining.** HIP closes internal porosity but may shift dimensions, so finish machining of critical features follows it.
- **Support removal before machining of affected faces.** Residual support stubs corrupt probing and fixturing.
- **Interlayer machining before enclosure.** Internal surfaces that become inaccessible must be finished before deposition seals them.
- **Surface finishing last for non-critical surfaces.** Finishing before machining wastes effort when machining removes the same surface.

### Cost Model Fundamentals

#### General Chain Cost

For a chain of $m$ process steps:

$$C_{chain}=\sum_{i=1}^{m}R_i\,t_i+\sum_{j}p_j\,q_j+C_{setup}+C_{tool}+C_{qual}+C_{risk}$$

Here $R_i$ is the hourly rate of resource $i$, $t_i$ is its time on the part (or batch share), $p_j$ and $q_j$ are the price and quantity of material $j$, $C_{setup}$ is batch-level setup, $C_{tool}$ is fixtures and tooling, $C_{qual}$ is qualification and documentation, and $C_{risk}$ is expected cost of failure and rework.

#### Machine Hourly Rate

Capital cost is converted to an annual charge with the **capital recovery factor**:

$$\text{CRF}=\frac{i(1+i)^{N}}{(1+i)^{N}-1}$$



$$R_m=\frac{C_{cap}\,\text{CRF}+C_{ann}}{H_y\,u}$$

where $i$ is the discount rate, $N$ is the service life in years, $C_{cap}$ is the capital cost, $C_{ann}$ is annual cost for maintenance, energy, inert gas, floor space, service contracts, and labor, $H_y$ is available hours per year, and $u$ is utilization. The rate scales as $1/u$, so low utilization is a direct cost multiplier, and this is why shared or service-bureau capacity can beat owned capacity at low volume.

#### Build Time

For Powder Bed Fusion, build time has a height-driven term and a volume-driven term:

$$t_{build}=N_L\,t_r+\frac{V_{parts}+V_{supp}}{\dot V_{eff}},\qquad N_L=\frac{H_{max}}{h}$$

where $N_L$ is the layer count, $t_r$ is the recoat and dwell time per layer, $H_{max}$ is the tallest part in the build, $h$ is layer thickness, $V_{parts}$ and $V_{supp}$ are part and support volumes, and $\dot V_{eff}$ is the effective volumetric build rate. The tallest part sets the recoat term for the entire batch, so orientation that lowers height can shorten the whole build even if it increases support volume.

For DED:

$$t_{dep}=\frac{m_{dep}}{\dot m_{dep}}$$

with $m_{dep}$ the deposited mass and $\dot m_{dep}$ the deposition rate.

#### Per-Part Allocation

$$C_{mach}=\frac{R_m\,t_{build}}{n_p},\qquad n_p\approx\left\lfloor\frac{\eta_{pack}\,A_{plate}}{A_{part}}\right\rfloor$$

where $n_p$ is parts per build, $\eta_{pack}$ is the nesting packing efficiency, and $A_{plate}$ and $A_{part}$ are the plate and part footprint areas. For height-limited builds, nesting in three dimensions raises $n_p$ but increases the risk of part-to-part interference and recoater issues.

#### Material Cost and Buy-to-Fly

$$C_{mat}=m_{final}\,\phi\,p_m,\qquad \phi=\frac{m_{consumed}}{m_{final}}$$

where $\phi$ is the consumption ratio (the AM analogue of buy-to-fly) and $p_m$ is the material price per kilogram. Machining from billet can have $\phi$ well above 5 for complex aerospace titanium parts, while additive near-net builds are typically much closer to 1 plus support and non-recoverable powder loss. The gap matters most for expensive alloys.

#### Rolled Yield and Scrap Cost

$$Y=\prod_{k=1}^{m}Y_k,\qquad C_{good}=\frac{C_{chain}}{Y}$$

$Y_k$ is the yield at step $k$. Scrap at step $k$ destroys all value accumulated through that step:

$$C_{scrap,k}=(1-Y_k)\sum_{i=1}^{k}c_i$$

This accumulation is the quantitative reason to place inspection gates early and to use in-process monitoring.

#### Amortized Fixed and Qualification Cost

$$C_{unit}(n)=\frac{F}{n}+v$$

with $F$ the fixed cost (engineering, tooling, qualification), $v$ the variable cost per part, and $n$ the quantity. For two chains $A$ and $B$ the break-even quantity is:

$$n^{*}=\frac{F_B-F_A}{v_A-v_B}$$

#### Lead Time and Inventory Cost

$$T_{total}=\sum_i\left(t_{proc,i}+t_{queue,i}+t_{transport,i}\right)$$



$$C_{inv}=\iota\,C_{part}\,t_{hold}$$

where $\iota$ is the annual inventory carrying rate and $t_{hold}$ is the holding time in years. A chain with higher unit cost can still win on total landed cost when it removes tooling lead time and inventory.

#### Learning Effect

Unit cost often declines with cumulative production according to a power law (Wright's law):

$$C_n=C_1\,n^{b},\qquad b=\log_2(\lambda)$$

with $\lambda$ the learning rate (for example $\lambda=0.9$ means cost falls 10% per doubling). [Inference] Early AM builds frequently show steeper learning than mature machining because parameters, orientation, and finishing sequences are still being optimized.

### Break-Even Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" aria-label="Break-even between additive and conventional chains">
<title>Break-Even of Additive vs Tooled Chain (svg_diagram)</title>
<rect x="5" y="5" width="630" height="350" fill="none" stroke="#555" stroke-width="1.5" rx="8" />
<text x="320" y="26" text-anchor="middle" font-size="14" font-family="sans-serif" font-weight="bold">Break-Even of Additive vs Tooled Chain (svg_diagram)</text>
<line x1="70" y1="300" x2="600" y2="300" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="300" stroke="#333" stroke-width="1.5" />
<polyline fill="none" stroke="#c0392b" stroke-width="2.5" points="70,42.6 113.3,120.6 156.7,159.6 243.3,198.6 278,207.8 416.7,229.8 590,243.2" />
<polyline fill="none" stroke="#2471a3" stroke-width="2.5" points="70,198.6 156.7,205.1 278,207.8 416.7,209 590,209.7" />
<line x1="278" y1="207.8" x2="278" y2="300" stroke="#777" stroke-width="1" stroke-dasharray="5,4" />
<circle cx="278" cy="207.8" r="5" fill="#222" />
<text x="286" y="196" font-size="12" font-family="sans-serif">Crossover n = 170</text>
<text x="120" y="90" font-size="12" font-family="sans-serif" fill="#c0392b">Tooled chain: high fixed, low variable</text>
<text x="330" y="262" font-size="12" font-family="sans-serif" fill="#2471a3">Additive chain: low fixed, high variable</text>
<text x="70" y="318" text-anchor="middle" font-size="11" font-family="sans-serif">50</text>
<text x="278" y="318" text-anchor="middle" font-size="11" font-family="sans-serif">170</text>
<text x="590" y="318" text-anchor="middle" font-size="11" font-family="sans-serif">350</text>
<text x="335" y="340" text-anchor="middle" font-size="12" font-family="sans-serif">Quantity n (parts)</text>
<text x="22" y="170" font-size="12" font-family="sans-serif" transform="rotate(-90 22 170)" text-anchor="middle">Cost per part (USD, illustrative)</text>
</svg>

The curves are plotted from $C_{unit}(n)=F/n+v$ with illustrative parameters: the tooled chain has $F=45000$ and $v=90$, and the additive chain has $F=2500$ and $v=340$. Below the crossover the additive chain is cheaper, and above it the tooled chain is cheaper.

**Example**

```python
def unit_cost(fixed, variable, n):
    return fixed / n + variable

F_AM, V_AM = 2500.0, 340.0      # additive: low fixed, high variable (USD)
F_CV, V_CV = 45000.0, 90.0      # tooled: high fixed, low variable (USD)

n_star = (F_CV - F_AM) / (V_AM - V_CV)
print(f"break-even quantity: {n_star:.0f}")
print(f"{'n':>5}  {'AM':>8}  {'Conv':>8}  cheaper")
for n in (50, 100, 170, 300):
    c_am = unit_cost(F_AM, V_AM, n)
    c_cv = unit_cost(F_CV, V_CV, n)
    if abs(c_am - c_cv) < 0.005:
        winner = "tie"
    else:
        winner = "AM" if c_am < c_cv else "conventional"
    print(f"{n:>5}  {c_am:>8.2f}  {c_cv:>8.2f}  {winner}")
```

**Output**

```text
break-even quantity: 170
    n        AM      Conv  cheaper
   50    390.00    990.00  AM
  100    365.00    540.00  AM
  170    354.71    354.71  tie
  300    348.33    240.00  conventional
```

The break-even point moves when a parameter changes. Redesign for AM that reduces part mass, lower qualification cost through repeat builds, and higher utilization all shift the crossover toward larger quantities. Tooling amortization, learning effects, and lower scrap on a mature conventional chain shift it the other way.

### Per-Part Cost Model for a Metal Powder Bed Fusion Chain

**Example**

```python
def cost_per_good_part(rate_h, build_h, parts, mass_kg, waste_factor,
                       powder_price, setup_batch, post_steps, yield_rate):
    machine  = rate_h * build_h / parts
    setup    = setup_batch / parts
    material = mass_kg * waste_factor * powder_price
    post     = sum(post_steps.values())
    subtotal = machine + setup + material + post
    return {
        "machine": machine,
        "setup": setup,
        "material": material,
        "post-processing": post,
        "subtotal": subtotal,
        "per good part": subtotal / yield_rate,
    }

post = {
    "stress relief": 15.0,
    "plate removal": 25.0,
    "support removal": 20.0,
    "machining": 60.0,
    "inspection": 30.0,
}

result = cost_per_good_part(
    rate_h=85.0, build_h=30.0, parts=12,
    mass_kg=0.25, waste_factor=1.15, powder_price=180.0,
    setup_batch=400.0, post_steps=post, yield_rate=0.95,
)
for k, v in result.items():
    print(f"{k:<16}{v:>9.2f}")
```

**Output**

```text
machine            212.50
setup               33.33
material            51.75
post-processing    150.00
subtotal           447.58
per good part      471.14
```

All values are USD per part and are illustrative. Real parameters depend on machine, alloy, geometry, and facility.

#### Sensitivity of the Worked Model

| Driver varied | Change | Effect on cost per good part (USD) |
| --- | --- | --- |
| Machine hourly rate | $\pm20\%$ | $\pm44.74$ |
| Post-processing cost | $\pm20\%$ | $\pm31.58$ |
| Material cost | $\pm20\%$ | $\pm10.89$ |
| Batch setup cost | $\pm20\%$ | $\pm7.02$ |
| Rolled yield | 0.95 to 0.90 | $+26.17$ |

In this configuration, machine time and post-processing dominate. A five-point yield loss costs about as much as a 12% rise in machine rate, which shows why process monitoring and build qualification pay back.

### Hybrid Machine vs Decoupled Chain

Integrated hybrid machines remove handoffs but tie an expensive machine-tool resource to slow deposition. A fair comparison counts spindle idle time during deposition:

$$C_{hybrid}=R_h\left(t_{dep}+t_{mill}+t_{idle}\right)$$



$$C_{decoupled}=R_{dep}\,t_{dep}+R_{cnc}\,t_{mill}+C_{xfer}$$

where $R_h$, $R_{dep}$, and $R_{cnc}$ are the hourly rates of the hybrid machine, a dedicated deposition cell, and a CNC; $t_{idle}$ covers probing, cooling dwell, and head changes; and $C_{xfer}$ covers transfer, refixturing, re-probing, and datum re-establishment.

**Example (illustrative values)**

| Quantity | Hybrid | Decoupled |
| --- | --- | --- |
| Deposition time | 6 h at USD 180/h | 6 h at USD 110/h |
| Milling time | 2 h at USD 180/h | 2 h at USD 95/h |
| Idle, probing, dwell | 1 h at USD 180/h | Included in transfer cost |
| Transfer and re-datum cost | 0 | USD 150 |
| **Total** | **USD 1620** | **USD 1000** |

The hybrid chain wins when the avoidable cost of the decoupled route (additional transfer cost, datum-error scrap, rework, and lost interlayer access) exceeds $1620-850=770$ USD per batch. Interlayer machining of enclosed features removes the decoupled option entirely, because the geometry cannot be finished afterward, and the hybrid machine becomes the only feasible chain rather than the more expensive one.

### Key Trade-Offs

#### Build Orientation

| Orientation choice | Cost effect | Quality effect |
| --- | --- | --- |
| Lower build height | Fewer layers, shorter recoat time, shorter builds | May need more supports on large flat faces |
| More supports | More material, more removal labor, more machining | Better heat conduction, less warping |
| Critical faces upward-facing | Less finishing | Better as-built surface on up-skin than down-skin |
| Aligned with load direction | May allow lower safety margins | Mechanical anisotropy depends on alloy and process |

#### Machining Allowance

Extra allowance increases material and cutting time but reduces scrap risk. A simple optimization minimizes:

$$C(a)=c_m\,a+P_{scrap}(a)\,C_{part}$$

where $c_m$ is the machining cost per unit allowance and $P_{scrap}(a)$ is the probability the part cannot be recovered, which decreases as allowance $a$ grows. The optimum is where the marginal machining cost equals the marginal reduction in expected scrap cost.

#### Batch Size and Nesting

- Large batches reduce machine cost per part and amortize setup.
- Large batches increase work-in-progress, delay first delivery, and concentrate risk, because one failed build loses the whole batch.
- Mixed-part builds improve plate fill but complicate scheduling and post-processing because different parts need different heat treatment or finishing.

#### Make vs Buy

- Owned capacity gives control, intellectual property protection, and short queues, but its rate scales as $1/u$.
- Service bureaus convert fixed cost to variable cost and suit low or erratic volume.
- Outsourced HIP and heat treatment are common because dedicated equipment is expensive. They add transport and queue time and raise chain-of-custody and traceability requirements.

#### Quality Level

- Over-specified inspection (100% CT on non-critical parts) can exceed the machine cost of the part.
- Under-inspection moves failures downstream where their cost is larger.
- Risk-based inspection plans tie the inspection level to part criticality and process maturity.

#### Lead Time vs Cost

- Tool-free AM can deliver first parts in days. A tooled process may need weeks or months for tooling.
- Expediting through premium machine slots and express outsourcing raises cost non-linearly.
- Landed cost includes inventory carrying cost and stock-out risk, which can favor on-demand additive supply even above the per-part break-even.

### Multi-Criteria Chain Selection

When cost is not the only criterion, use a **weighted decision matrix**:

$$S_k=\sum_{i=1}^{q}w_i\,s_{ik},\qquad \sum_{i=1}^{q}w_i=1$$

where $S_k$ is the total score of chain $k$, $w_i$ is the weight of criterion $i$, and $s_{ik}$ is the normalized score of chain $k$ on criterion $i$.

| Criterion | Weight | Billet machining | PBF plus CNC | DED plus CNC (decoupled) | Integrated hybrid |
| --- | --- | --- | --- | --- | --- |
| Unit cost at target volume | 0.30 | 4 | 3 | 3 | 2 |
| Lead time | 0.20 | 3 | 4 | 4 | 5 |
| Geometric capability | 0.20 | 2 | 5 | 3 | 4 |
| Tolerance and datum integrity | 0.15 | 5 | 3 | 3 | 4 |
| Qualification maturity | 0.15 | 5 | 3 | 2 | 2 |
| **Weighted score** | 1.00 | **3.75** | **3.60** | **3.00** | **3.30** |

Scores (1 to 5) and weights are illustrative. The ranking changes with part family, volume, and program constraints, so treat the matrix as a structured way to expose assumptions rather than as a source of objective answers. Check the sensitivity of the ranking by varying weights by $\pm0.1$ and observing whether the winner changes.

### Risk and Qualification Considerations

- **Process qualification cost** includes coupon testing, microstructure and property characterization, and process documentation. It is paid again when materials, machines, or critical parameters change, and it favors stable chains for long programs.
- **Chain-of-custody** requirements apply when parts leave the facility for HIP, coating, or testing.
- **Machine and software lock-in** limits supplier flexibility. Parameter sets often cannot move between machine models without requalification.
- **Standards.** ISO/ASTM 52900 defines AM terminology, and ISO/ASTM 52920 addresses qualification principles for industrial AM processes and production sites. Verify the current edition and applicability for a given industry, because aerospace, medical, and energy sectors add their own requirements.
- **Risk-adjusted cost** adds expected failure cost: $C_{risk}=\sum_k C_{scrap,k}$ over the chain. A cheaper chain with lower yield or weaker traceability can carry a higher risk-adjusted cost.

### Practical Planning Guidelines

- Compute cost per **good** part. Using raw per-part cost hides the effect of yield.
- Model the whole chain, not just the build. A 20% saving in build time is small if post-processing is half the cost.
- Tie interlayer machining decisions to accessibility. If finishing after the build is possible, a decoupled chain is usually cheaper.
- Place the first inspection gate before high-value steps such as HIP, finish machining, and coating.
- Design with the chain in mind: features that reduce support removal, avoid trapped powder, and expose datum faces often save more than build-parameter optimization.
- Re-run the model when volume, alloy price, machine utilization, or qualification status changes, because the optimal chain can change.

**Conclusion**

Process chain planning treats AM as one stage of a larger value-adding sequence. The economics are governed by machine utilization, build height and nesting, post-processing labor, rolled yield, fixed-cost amortization, and lead time, and these interact through orientation, allowance, and sequence decisions. Break-even analysis, per-good-part costing, hybrid-versus-decoupled comparisons, and multi-criteria scoring give a defensible basis for choosing among chains, provided the underlying parameters are measured on the actual facility and revisited as volumes and maturity change.

**Related Topics**

- Design for Additive Manufacturing and orientation optimization
- Capacity planning, scheduling, and nesting optimization for AM builds
- Total cost of ownership and machine utilization modeling
- Residual stress management and thermal post-processing sequencing
- Hybrid CAM toolpath strategies and stock-model synchronization
- In-process monitoring and yield improvement
- Qualification and certification of AM production
- Life cycle assessment and energy cost of AM chains