## Spring Loaded Accumulators

### Overview

Spring loaded accumulators are hydraulic energy storage devices that use a mechanical spring, rather than compressed gas or dead weight, to apply force against stored hydraulic fluid. A piston, biased by one or more compression springs, is displaced as fluid enters the accumulator's cylinder; the spring's restoring force stores energy proportional to its compression and releases stored fluid under spring force when circuit demand draws fluid back out.

### Construction and Operating Principle

#### Basic Design

A spring loaded accumulator consists of a cylinder housing a piston connected to (or backed by) one or more compression springs, most commonly arranged coaxially within or around the cylinder body. Hydraulic fluid enters/exits through a port at one end; as fluid fills the chamber, the piston moves against the spring, compressing it and storing energy. As the circuit draws fluid, the compressed spring's stored energy pushes the piston back, expelling fluid under spring-generated pressure.

$$F = k \cdot x$$



$$P = \frac{F}{A} = \frac{k \cdot x}{A}$$

Where $F$ is spring force, $k$ is the spring's rate (stiffness), $x$ is spring compression displacement, $P$ is resulting fluid pressure, and $A$ is the piston's cross-sectional area.

**Key Points**

- Because spring force follows Hooke's Law (directly proportional to compression distance), a spring loaded accumulator's output pressure decreases linearly as fluid is discharged and the spring extends — a declining pressure-volume characteristic, but with a more predictable (linear) decay curve than the polytropic (exponential-like) decay of gas-charged accumulators.
- This linear pressure-volume relationship makes spring loaded accumulator behavior straightforward to predict and design around compared to the gas-law-governed behavior of bladder or piston-type gas-charged accumulators.
- Available usable volume is limited by the spring's compressible travel range and the physical packaging constraints of housing an adequately rated spring within the accumulator body.

### Pressure and Capacity Characteristics

**Key Points**

- Maximum achievable pressure is directly tied to spring rate and available compression length, and for higher-pressure applications, this typically requires either very stiff (high-rate) springs or nested/stacked spring arrangements, both of which increase size and cost.
- Typical spring loaded accumulators are limited to relatively small volumes and lower-to-moderate pressures compared to gas-charged accumulators, since achieving both high pressure and reasonable stored volume with a purely mechanical spring becomes impractical at larger scales.
- The linear pressure decay characteristic means spring loaded accumulators deliver progressively less pressure as they discharge, which must be accounted for in circuit design if a minimum operating pressure must be maintained throughout the discharge stroke.

### Advantages Over Gas-Charged Types

**Key Points**

- No gas charge to monitor, maintain, or lose over time through seal permeation — a spring's mechanical properties do not gradually leak away in the way gas can slowly permeate through a bladder or past seals over extended service periods.
- Simpler construction in small sizes, without the need for a gas charging valve, gas-side seals, or periodic pre-charge pressure verification required by gas-charged types.
- Performance is largely temperature-independent compared to gas-charged accumulators, since spring rate changes relatively little with temperature compared to the significant pressure-temperature sensitivity of a compressed gas volume. [Inference] Spring material properties do have some temperature dependence, but this effect is generally much smaller in practical terms than the gas law's direct temperature-pressure relationship in gas-charged types.

### Disadvantages and Limitations

**Key Points**

- Limited to smaller volumes and lower pressures than gas-charged accumulators, restricting practical application to smaller circuits or components rather than main system energy storage in larger industrial hydraulic systems.
- Linear pressure decay across the discharge stroke may be undesirable in applications requiring more consistent pressure throughout use, compared to the flatter output achievable with a weight loaded accumulator or the tunable decay profile of a gas-charged type.
- Spring fatigue over repeated cycling is a long-term reliability consideration, since compression springs subjected to continuous cyclic loading can experience gradual loss of spring rate (fatigue-related force reduction) over their service life. [Unverified] — specific fatigue life depends heavily on spring material, design, and duty cycle, and should be verified against manufacturer specifications for the intended application.

### Applications

**Key Points**

- Common in small-volume, low-pressure applications such as small mobile hydraulic circuits, pulsation dampening in compact systems, or maintaining minimal residual pressure in a sub-circuit between pump cycles.
- Used in some compact hydraulic tools and small automotive/mobile equipment applications where the simplicity of a spring mechanism outweighs the pressure/volume limitations relative to gas-charged alternatives.
- Less common as a primary energy-storage/flow-assistance accumulator in large industrial circuits, where gas-charged (bladder or piston type) accumulators dominate due to their superior pressure and volume capacity.

### Comparison of Accumulator Types

| Characteristic | Spring Loaded | Weight Loaded | Gas-Charged (Bladder/Piston) |
| --- | --- | --- | --- |
| Pressure vs. volume discharged | Linear decrease | Constant (flat) | Nonlinear decrease (gas law) |
| Typical pressure/volume capacity | Low-moderate | Low pressure, large volume possible | High (both pressure and volume) |
| Temperature sensitivity | Low | None | Moderate-high |
| Size for given capacity | Compact for small applications | Very large | Compact |
| Maintenance requirements | Minimal (no gas charge) | Minimal (mechanical only) | Periodic pre-charge verification |
| Modern prevalence | Niche, small applications | Rare, legacy/niche | Standard, dominant type |

### Common Design Pitfalls

**Key Points**

- Assuming constant pressure output (as with a weight loaded accumulator) when using a spring loaded type overlooks the linear pressure decay inherent to spring-based force generation, which can cause underperformance late in the discharge stroke if not accounted for in circuit design.
- Neglecting spring fatigue considerations in high-cycle applications can lead to gradually declining accumulator performance over the unit's service life, potentially going unnoticed until a circuit begins exhibiting symptoms of insufficient stored pressure/volume.
- Attempting to scale spring loaded accumulator design to larger industrial pressure/volume requirements typically results in impractically large and costly spring assemblies compared to an equivalent gas-charged solution.

### Conclusion

Spring loaded accumulators provide a mechanically simple, temperature-stable, and maintenance-minimal alternative to gas-charged accumulators for small-volume, low-to-moderate pressure applications, with the trade-off of a predictable but declining linear pressure output as they discharge. Their practical size and pressure limitations restrict their use to smaller circuits and specific applications where their advantages — no gas charge maintenance and temperature independence — outweigh the capacity constraints, while gas-charged accumulators remain the standard choice for larger industrial hydraulic energy storage needs.

**Related Topics**

- Gas-charged (bladder, piston, diaphragm) accumulator types
- Weight loaded accumulators
- Accumulator assisted circuits
- Spring fatigue and material selection in mechanical energy storage
- Accumulator sizing and selection criteria
- Pressure vessel safety codes and accumulator certification requirements