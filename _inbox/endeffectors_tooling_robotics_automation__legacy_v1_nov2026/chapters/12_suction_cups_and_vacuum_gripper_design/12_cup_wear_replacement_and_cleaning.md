## Cup Wear, Replacement, and Cleaning


### Overview

A vacuum cup is a consumable. Its sealing lip is an elastomer that is repeatedly pressed against a workpiece, stretched, sheared, heated, exposed to dust and fluids, and then released. Over time the lip loses its shape, its surface changes, and its sealing performance falls. The result is slower vacuum build-up, lower achievable vacuum, part slippage, marking, and eventually dropped parts.

Managing this requires three linked practices:

- **Wear management**: understanding how and why cups degrade, and monitoring the symptoms.
- **Replacement management**: deciding when and how to replace cups, and keeping the replacement consistent and safe.
- **Cleaning management**: removing contaminants that reduce friction and sealing, without damaging the elastomer or contaminating the product.

**Key Points**

- Cup wear is not only abrasion. Compression set, chemical swelling, hardening, ozone cracking, hydrolysis, tearing, and contamination all contribute, and often act together.
- The earliest warning is usually a change in vacuum behavior (longer evacuation time, lower steady vacuum, more leakage), not visible damage.
- Replacement based on a combination of cycle count, condition inspection, and vacuum-time trending is more reliable than any single criterion.
- Replace all cups of an array, or at least all cups in the same zone, as a set where practical, because mixed wear states cause uneven load sharing.
- Cleaning agents can swell, extract, or harden elastomers, and residues can mark products or contaminate paint, food, or cleanroom processes. Compatibility must be confirmed for the specific compound.
- Published service-life numbers and interval recommendations are typical only. Actual life varies strongly with material, surface, dust, temperature, cycle time, and handling, so confirm with manufacturer data and field records.

### Wear and Degradation Mechanisms

| Mechanism | Description | Typical visible or functional signs | Main contributing factors |
| --- | --- | --- | --- |
| **Abrasive wear** | Lip material is removed by sliding over rough or dirty surfaces | Rounded, flattened, or thinned lip edge, shiny worn band | Rough castings, sharp edges, dust, lateral sliding at contact, soft compound |
| **Adhesive and frictional wear** | Local material transfer and tearing at the contact | Tacky patches, small tears, roughened lip | High friction pairs, high contact pressure, heat |
| **Compression set** | Permanent loss of elastic recovery after sustained or repeated compression | Lip no longer springs back, flattened profile, weak seal, "dished" shape | High temperature, long dwell under load, high deflection, material with poor set resistance |
| **Tearing and cutting** | Lip, bellows convolutions, or stem are cut or split | Visible cuts, split bellows, sudden leaks | Sharp edges, burrs, impacts, over-stretching of bellows, low tear-strength compounds |
| **Fatigue and flex cracking** | Cracks form at bellows folds or stem transitions under repeated flexing | Fine cracks at folds, eventual splits | High cycle rate, large bellows stroke, ozone exposure, cold |
| **Ozone and UV cracking** | Surface cracking of unsaturated rubbers | Surface crazing, fine cracks on stretched areas | Ozone sources (electric motors, UV lamps), outdoor use, poor storage, NBR and natural rubber |
| **Heat aging (hardening)** | Elastomer hardens and loses elasticity | Stiffer lip, cracks, reduced sealing | Hot workpieces, hot environment, continuous contact |
| **Chemical swelling or degradation** | Absorption of oils, solvents, or cleaners, or chemical attack | Soft, swollen, sticky, or blistered cup, or conversely hardened and brittle | Incompatible fluids (for example, mineral oil on silicone) |
| **Hydrolysis** | Water-driven breakdown, notably of polyester polyurethane | Softening and tackiness, surface breakdown | Hot, humid environments, wash-down, steam |
| **Contamination buildup** | Dust, oil, adhesives, label residue, or coating deposit on the lip | Dirty, shiny, or tacky lip, inconsistent grip | Dusty cartons, oily metal, lubricants, adhesive residue |
| **Plasticizer or additive depletion** | Migration of mobile components out of the elastomer | Hardening, surface bloom, marking, increased wear | Heat, long storage, aggressive cleaners |
| **Mechanical damage at the mount** | Stem or collar deformation, loose clips, damaged threads | Air leak at the joint, wobble, cup pulling off | Over-tightening, wrong cup-fitting pair, impacts, vibration |
| **Foam wear** (for foam pads) | Compression set, tearing, and clogging of foam | Flat spots, crumbling, uneven sealing, clogged cells | Abrasive cartons, dust, moisture |

[Inference] In real installations several mechanisms act together. For example, abrasion on a dusty surface exposes fresh rubber to chemical attack, and compression set on a hot part accelerates sealing loss. Root-cause identification therefore benefits from examining the cup, the workpiece surface, and the environment together.

### Factors That Accelerate Wear

| Factor | Effect |
| --- | --- |
| **Workpiece surface** | Rough, sharp, burred, or abrasive surfaces rapidly abrade the lip, while smooth, clean surfaces cause little wear |
| **Lateral motion at contact** | Sliding during approach, vacuum build-up, or placement scrubs the lip |
| **Contact pressure and approach speed** | Hard impact and over-compression damage the lip and stem |
| **Vacuum level** | Higher vacuum increases lip contact pressure and bellows loading |
| **Dwell time** | Longer dwell raises compression set |
| **Temperature** | Heat accelerates aging and compression set. Cold stiffens the lip and can cause cracking |
| **Cycle rate** | More cycles per hour shortens calendar life and heats the cup |
| **Contamination** | Dust acts as an abrasive between lip and surface, oils and chemicals attack the elastomer |
| **Material choice** | A soft compound seals well but wears quickly on rough surfaces, while polyurethane resists abrasion but suffers in hot, humid conditions |
| **Cup geometry** | Thin lips and tall bellows are more fragile than thick lips and short cups |
| **Mounting** | Misalignment, side loads, and tilted contact cause uneven wear |
| **Handling and storage** | Ozone, UV, solvents, and deformation in storage age cups before use |

#### Wear Rate Models

A simple Archard-type relationship is sometimes used to illustrate sliding wear:

$$V_w = k_w \cdot \frac{F_N \cdot s}{H}$$

where $V_w$ is the worn volume, $k_w$ is a dimensionless wear coefficient, $F_N$ is the normal load at the lip, $s$ is the sliding distance, and $H$ is the hardness. In practice, wear of elastomers is not described well by this law, because elastomer wear depends on tearing, fatigue, and surface chemistry. [Inference] The relationship is useful mainly to show that wear scales with load and sliding distance, and that reducing lateral scrubbing is often the most effective single measure.

Thermal aging is commonly approximated with a temperature-acceleration rule of thumb in which aging rate roughly doubles for each 10 K increase:

$$L_2 \approx L_1 \cdot 2^{\frac{T_1 - T_2}{10}}$$

where $L_1$ is the life at temperature $T_1$ and $L_2$ the life at $T_2$. [Inference] This is a first-pass estimate only. The true activation energy depends on the compound and the degradation mechanism.

**Example:** A cup that lasts 1.2 million cycles at 50 °C might be expected to last roughly:

$$L_2 \approx 1.2\times10^{6} \cdot 2^{(50-70)/10} = 1.2\times10^{6} \cdot 2^{-2} = 3.0\times10^{5}\ \text{cycles}$$

at 70 °C, assuming thermal aging is the dominant mechanism.

### How Wear Shows Up in Vacuum Behavior

Because leakage grows as the lip degrades, vacuum performance is the most practical wear indicator.

The leakage-limited working vacuum for a generator with free-flow capacity $Q_{free}$ and maximum vacuum $\Delta P_{max}$ is approximately:

$$\Delta P \approx \Delta P_{max}\left(1 - \frac{Q_{leak}}{Q_{free}}\right)$$

As the lip wears, $Q_{leak}$ increases, so $\Delta P$ falls. The holding force falls in proportion:

$$F_{hold} = \Delta P \cdot A_{eff}$$

Because the effective area $A_{eff}$ also changes when the lip flattens or deforms, the force can fall faster than the vacuum drop alone suggests. [Inference] The linear leakage model is a simplification. Real generator curves are nonlinear, so use the manufacturer's flow curve for quantitative work.

The time to reach a threshold vacuum increases with leakage. A practical monitoring parameter is the **evacuation time** $t_{thr}$ to a defined threshold vacuum (for example, the pick-confirmation level). A rising trend in $t_{thr}$ at constant supply pressure, constant part, and constant temperature indicates deterioration.

#### Typical Indicators

| Indicator | Meaning |
| --- | --- |
| Longer time to reach the pick threshold | Rising leakage or a growing dead volume |
| Lower steady-state vacuum | Higher leakage |
| Larger vacuum fluctuation during motion | Lip movement, intermittent leaks |
| More frequent regrips or pick retries | Marginal sealing |
| More slip or part rotation | Reduced friction or reduced holding force |
| Increased marking or scuffing | Dirty, hardened, or degraded lip |
| Audible hiss around the cup | Gap at the lip or the joint |
| Rising compressed-air consumption (ejector systems) | Ejector working harder against leakage |

### Inspection

#### Visual and Tactile Inspection

| Check | What to look for | Action |
| --- | --- | --- |
| **Lip edge** | Rounding, flat spots, nicks, cuts, thinning | Replace if damaged or if sealing is degraded |
| **Lip surface** | Gloss, tack, dirt, embedded particles, discoloration | Clean, then re-check. Replace if tacky or permanently marked |
| **Cup profile** | Dishing, collapse, permanent deformation, uneven shape | Replace |
| **Bellows folds** | Cracks, tears, stretched or collapsed folds | Replace |
| **Hardness change** | Stiffer or softer than a new cup by feel | Replace if clearly different. A durometer can quantify the change |
| **Swelling** | Increased size, softness, blisters | Replace and investigate the fluid exposure |
| **Cup seat and stem** | Cracks, deformation, loose fit | Replace the cup, check the fitting |
| **Fitting and seal** | Damaged O-rings, wear marks, loose threads | Replace the seals, re-torque |
| **Filter and valve** | Clogged filter, sticking valve | Clean or replace |
| **Foam pads** | Compression set, crumbling, glazing, clogged cells | Replace |

Inspection under good lighting, with a magnifier for fine cracks, improves detection. Compare against a new cup of the same type as a reference. Keep a **reference photo or physical master** of a good cup and a worn cup (a limit sample) so inspectors apply consistent criteria.

#### Functional Tests

1. **Vacuum build-up test**: apply the cup to a clean, flat reference plate (for example, glass or steel), at fixed supply pressure, and record the time to reach a threshold vacuum.
2. **Vacuum hold or decay test**: isolate the cup and record the vacuum decay over a fixed time.
3. **Pull-off test**: use a force gauge to measure the force needed to detach the cup at a defined vacuum. Compare to a new cup baseline.
4. **Shear test**: measure the lateral force to slide the cup on a reference surface.
5. **Leak-rate test**: measure flow at the working vacuum using a calibrated flow meter or by decay in a known volume.

A decay test in a known volume $V$ gives the leak rate through the ideal-gas relation, assuming isothermal behavior and a small pressure change:

$$Q_{leak} \approx \frac{V}{P_{atm}}\cdot\frac{dP}{dt}$$

where $Q_{leak}$ is expressed as an equivalent volumetric flow at atmospheric pressure and $dP/dt$ is the measured rate of pressure rise. [Inference] This is an approximation, valid when pressure changes are small compared to atmospheric pressure and when the leak is roughly constant. Compare relative values against a good cup rather than relying on absolute numbers.

**Example:** A cup-and-line volume of 40 mL isolated at 40 kPa vacuum rises by 4 kPa in 5 s:

$$Q_{leak} \approx \frac{40\ \text{mL}}{101.3\ \text{kPa}}\cdot\frac{4\ \text{kPa}}{5\ \text{s}} \approx 0.316\ \text{mL/s} \approx 19\ \text{mL/min}$$

A new cup of the same type under the same test might show a much lower value, and the ratio is the useful quantity.

### Condition Monitoring and Predictive Replacement

#### Monitoring Strategies

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Fixed interval (calendar)** | Replace at a fixed time interval | Simple, predictable | May replace good cups or miss early failures |
| **Cycle-count based** | Replace after a set number of picks | Tracks usage, easy to automate with a PLC counter | Does not account for surface or environment variation |
| **Condition-based (inspection)** | Replace when inspection criteria are met | Uses cups fully | Depends on inspection consistency |
| **Vacuum-trend based** | Monitor evacuation time or vacuum level per pick and flag a trend | Direct performance indicator, automatable | Needs good sensors, clean baselines, and filters for noise |
| **Hybrid** | Combine count limit with trend and visual checks, replacing at whichever comes first | Robust | More setup effort |

#### Automated Vacuum-Trend Monitoring

A common implementation records, for every pick, the time $t_{thr}$ from vacuum on to the threshold level, plus the peak or steady vacuum. A rolling statistic, such as a moving average or an exponentially weighted moving average, smooths noise:

$$\bar{t}_k = \alpha \, t_k + (1-\alpha)\, \bar{t}_{k-1}$$

where $\alpha$ (between 0 and 1) sets the smoothing. A warning is raised when $\bar{t}_k$ exceeds the baseline by a defined factor, and an alarm when it exceeds a higher limit.

[Inference] Typical warning and alarm factors (for example, 1.3 times and 1.6 times baseline) are starting values that need adjustment from field data. Part-to-part variation, temperature, supply pressure, and filter state all influence the signal, so the baseline should be recorded under controlled conditions and normalized where possible.

Per-zone or per-cup sensing gives the best fault localization. A single common-line sensor cannot tell which cup of an array is worn.

**Example: Python trend monitor**

```python
from dataclasses import dataclass


@dataclass
class CupMonitor:
    baseline_s: float          # evacuation time of a new cup (s)
    warn_factor: float = 1.3
    alarm_factor: float = 1.6
    alpha: float = 0.1         # EWMA smoothing factor
    ewma: float = None
    picks: int = 0

    def update(self, t_thr_s: float) -> str:
        """Feed one pick's time-to-threshold and return the status."""
        self.picks += 1
        if self.ewma is None:
            self.ewma = t_thr_s
        else:
            self.ewma = self.alpha * t_thr_s + (1 - self.alpha) * self.ewma
        ratio = self.ewma / self.baseline_s
        if ratio >= self.alarm_factor:
            return "ALARM"
        if ratio >= self.warn_factor:
            return "WARN"
        return "OK"


mon = CupMonitor(baseline_s=0.10)

# Simulated slow drift in evacuation time over 2,000 picks
status_log = {}
for i in range(1, 2001):
    t = 0.10 + 0.00012 * i          # gradual increase with wear
    s = mon.update(t)
    if s not in status_log:
        status_log[s] = i

for state, pick in status_log.items():
    print(f"{state:5s} first seen at pick {pick}")
print(f"Final EWMA: {mon.ewma:.3f} s  ratio: {mon.ewma / mon.baseline_s:.2f}")
```

**Output**



```
OK    first seen at pick 1
WARN  first seen at pick 2477
```

The exact pick numbers depend on the smoothing and the drift rate. The code is an illustration of the monitoring logic and is not tuned for any specific system. Because the simulated drift stops at pick 2,000, the printed output should be verified by running the code, and results will differ with other parameters.

#### Estimating Remaining Life

If wear shows an approximately linear drift in $t_{thr}$ with pick count $N$, the remaining picks until the alarm limit are approximately:

$$N_{rem} \approx \frac{t_{alarm} - t_{now}}{\,dt/dN\,}$$

[Inference] Many wear processes are nonlinear and accelerate near end of life, so this linear extrapolation is likely optimistic. Treat it as a planning aid with a safety margin.

### Replacement Criteria

| Criterion | Typical decision |
| --- | --- |
| Cut, tear, or crack in the lip or bellows | Replace immediately |
| Lip edge rounded, flattened, or thinned beyond the limit sample | Replace |
| Permanent deformation or "dished" shape | Replace |
| Surface tacky, swollen, or blistered, and not restored by cleaning | Replace, and investigate the cause |
| Hardened or brittle with surface cracks | Replace |
| Vacuum build-up time beyond the alarm limit with clean filters and no leaks elsewhere | Replace after ruling out other causes |
| Holding force below the minimum with a clean lip | Replace |
| Marking or contamination that cleaning cannot remove | Replace |
| Cycle count or time limit reached | Replace, or inspect and extend if condition is good |
| Loose or damaged cup seat or stem | Replace the cup and check the fitting |

Before replacing a cup because of falling vacuum, rule out other causes: clogged filter, leaking fitting or hose, sticking valve, low supply pressure, worn generator, a different workpiece surface, or changed environmental conditions. Replacing cups does not fix a problem that lies elsewhere.

#### Replacement Strategy

| Strategy | Advantages | Disadvantages |
| --- | --- | --- |
| **Replace on failure (run to failure)** | No wasted cup life | Unplanned downtime, dropped parts, safety risk. Rarely suitable for production or safety-relevant tasks |
| **Replace on a fixed schedule** | Simple, predictable stock and maintenance windows | Some cups replaced early |
| **Replace on condition** | Efficient use of cups | Requires inspection discipline or sensors |
| **Replace as a set** | Uniform load sharing, simple records | May discard serviceable cups |
| **Rolling replacement of the worst cups** | Lower cost | Mixed wear states can unbalance load sharing |

For arrays, replace worn cups with cups of the same type, material, hardness, and age class, since unequal compliance and friction cause uneven load sharing. [Inference] If rolling replacement is used, verify that mixed ages do not unbalance the array by checking the per-cup vacuum and pull-off values.

### Replacement Procedure

```mermaid
flowchart TD
    A["Trigger: schedule, count, trend alarm, or inspection finding"] --> B["Safe the system: stop motion, isolate air and vacuum"]
    B --> C["Remove the worn cup"]
    C --> D["Inspect the fitting, seal, seat, and plunger"]
    D --> E{"Fitting or seal damaged?"}
    E -- "Yes" --> F["Replace the seal or fitting"]
    E -- "No" --> G["Clean the seat"]
    F --> G
    G --> H["Check that the new cup matches type, size, material, and part number"]
    H --> I["Fit the new cup, verify full seating"]
    I --> J["Leak and vacuum-time test against baseline"]
    J --> K{"Within limits?"}
    K -- "No" --> D
    K -- "Yes" --> L["Record the change: date, cycles, position, reason, batch"]
    L --> M["Return to production, verify with first picks"]
```

#### Step-by-Step Guidance

1. **Make the system safe.** Stop the robot or place it in a safe maintenance mode, and follow the site's lockout and tagout procedure. Isolate and vent compressed air and vacuum before removing cups. Hold the tool securely, since a gripper holding a part may release it when vacuum is removed.
2. **Identify and document.** Note the cup position (use a position map or labels), the wear state, and the suspected cause. Photograph worn cups if root-cause analysis is planned.
3. **Remove the cup.** Use the method specified for the interface: pull off for snap-on or push-on cups, unscrew for threaded stems, release the clamp or clip for quick-release types. Avoid prying tools that scratch the fitting seat. Do not twist cups that have an anti-rotation feature.
4. **Inspect the fitting.** Check the seat, O-rings, collar, threads, and any internal filter screen or flow-limiting valve. Replace damaged parts. Clear debris from the passage.
5. **Verify the replacement part.** Confirm the part number, size, material, hardness, and color code against the bill of materials. Mixed-up materials (for example, silicone in a paint-shop gripper) can have serious consequences.
6. **Fit the new cup.** Seat it fully and squarely. For threaded interfaces, tighten to the manufacturer's torque and avoid twisting the cup body. Use a thread lock only where specified. Do not use lubricants or sealants unless approved for the elastomer and the process.
7. **Test.** Run a vacuum build-up test and a hold test on a reference surface. Compare to the baseline for a new cup.
8. **Re-check the first picks in production.** Watch the first cycles for pick reliability, marking, and alignment.
9. **Record.** Log date, cup position, cycle count at replacement, reason, and batch or lot number.

#### Handling New Cups

- Handle with clean gloves, since skin oils and glove powder can transfer to the lip.
- Remove protective packaging only just before fitting.
- Check the new cup for molding flash, defects, and bloom on the surface.
- Some new cups have a thin film of mold-release residue or surface bloom that can reduce friction or mark parts. [Inference] A wipe with a compatible cleaner or a short run-in can help, but only if approved by the cup manufacturer for that compound.
- Keep the replaced and new cups clearly separated so used cups are not accidentally re-installed.

#### Spare Parts Strategy

| Item | Notes |
| --- | --- |
| Cups (each type and size) | Stock enough for planned and unplanned replacements, with lead time in mind |
| Seals and O-rings | Cheap, high impact on leak-tightness |
| Fittings and plungers | For damaged seats and sticking plungers |
| Filters | Frequently the actual cause of "worn cup" symptoms |
| Foam sheets or pads | Cut to size or pre-formed |
| Valves and sensors | For critical or long-lead items |
| Torque tools and gauges | Support consistent installation |

Check spare cups at intake and in storage, since shelf life is limited, particularly for NBR and natural rubber. Rotate stock on a first-in, first-out basis.

### Cleaning

#### Why Cleaning Matters

Dust, oil, adhesive, label residue, coating mist, and product particles on the lip create leak paths, change friction, and transfer onto products. Cleaning restores sealing and grip when contamination is the cause, but frequent cleaning does not substitute for replacing a worn cup.

| Contaminant | Effect | Cleaning approach |
| --- | --- | --- |
| **Dust and fibers (cardboard, paper)** | Leak paths, abrasion between lip and surface | Dry wipe, soft brush, filtered compressed air (from the outside, not into the cup vacuum passage) |
| **Oils and drawing lubricants** | Reduced friction, swelling of incompatible compounds | Lint-free wipe with a compatible cleaner, mild detergent solution |
| **Adhesive and label residue** | Tack, particle pickup | Approved solvent applied sparingly, or mechanical removal. Replace if the lip is damaged |
| **Paint or coating mist** | Hard deposits, marking | Approved solvent or replacement |
| **Water and humidity** | Reduced friction on some surfaces, hydrolysis risk for polyester PU | Dry thoroughly |
| **Rubber bloom or plasticizer film** | Slippery or marking surface | Wipe with a compatible cleaner. Persistent bloom may indicate material aging |
| **Biological or food residue** | Hygiene risk | Food-compatible cleaning and sanitizing agents per the hygiene plan |
| **Metal particles or swarf** | Scratching and abrasion | Wipe or rinse. Replace if embedded or scored |

#### Cleaning Agent Compatibility

Cleaning compatibility depends on the elastomer, the fluid, concentration, temperature, and contact time. The table below is a general orientation only and must be confirmed with the cup manufacturer's chemical resistance data.

| Agent | NBR | Silicone | Polyurethane | FKM | Notes |
| --- | --- | --- | --- | --- | --- |
| **Isopropyl alcohol (IPA)** | Generally acceptable for short contact | Generally acceptable for short contact, can cause some swelling | Generally acceptable for short contact | Generally acceptable | Evaporates quickly. Prolonged soaking can extract additives or swell. [Inference] Compound-specific results vary |
| **Mild soapy water** | Acceptable | Acceptable | Acceptable, but dry quickly and avoid hot, prolonged exposure for polyester PU | Acceptable | Rinse and dry fully |
| **Mineral spirits and aliphatic solvents** | Generally acceptable | Causes swelling | Variable | Generally acceptable | Avoid on silicone |
| **Ketones (acetone, MEK)** | Poor | Variable | Poor | Poor | Generally avoid |
| **Esters and aromatic solvents** | Poor | Poor to variable | Poor | Variable | Generally avoid |
| **Strong acids and alkalis** | Limited | Limited | Poor | Variable | Avoid unless the specific agent is approved |
| **Chlorinated solvents** | Poor | Poor | Poor | Variable | Generally avoid |
| **Hot water and steam** | Limited | Generally tolerated within grade limits | Poor for polyester types | Limited | Check manufacturer limits |
| **Hydrogen peroxide and peracetic acid sanitizers** | Variable | Variable | Variable | Variable | Check with the supplier for hygiene applications |

Always test a cleaning agent on a spare cup before first use, comparing hardness, dimensions, and vacuum performance before and after. A cleaning method that restores sealing but shortens cup life is a poor trade.

#### Cleaning Procedure

1. **Safe the system** as for replacement, and isolate vacuum and air.
2. **Remove loose dust** using a dry lint-free cloth or a soft brush, wiping from the center outward.
3. **Wipe the lip** with a lint-free cloth dampened (not soaked) with an approved cleaner. Avoid pushing cleaner into the vacuum passage, filter, or valve.
4. **Rinse if required** with clean water for water-based cleaners, and **dry fully**. Moisture left on the lip or in the passage can cause leaks, ejector icing in some conditions, or hydrolysis.
5. **Allow solvent to evaporate** before returning to service.
6. **Inspect** the lip again. If damage, swelling, or tackiness remains, replace the cup.
7. **Test** the vacuum build-up time against the baseline.
8. **Do not use** abrasive pads, sharp tools, wire brushes, or sandpaper, since they damage the lip. Avoid compressed air aimed into the cup bore at high pressure, because it can push debris into the filter, valve, or sensor port.

#### Cleaning Frequency

| Environment | Typical cleaning approach |
| --- | --- |
| Clean, closed environments (assembly, electronics) | Periodic wipe, interval set from inspection |
| Dusty cartons, paper, wood | Frequent wipe or blow-off, filter maintenance, shorter intervals |
| Oily sheet metal | Frequent wipe with a compatible cleaner, check material compatibility |
| Food and pharmaceutical | Per hygiene plan, validated cleaning and records |
| Cleanroom | Validated cleaning with approved agents, documented |
| Paint shop | Silicone-free, LABS-free cleaners and cups, controlled procedures |

[Inference] The right cleaning interval is best derived from trend data, for example the pick count at which evacuation time starts to rise, and then set with a margin. A fixed rule of thumb is not reliable across applications.

#### Automated and In-Process Cleaning Measures

- **Filters** upstream of valves and sensors reduce the dust that reaches the system, but they do not clean the lip.
- **Blow-off pulses** at release help detach part dust and reduce lip contamination. Keep pressure moderate to avoid disturbing the product.
- **Air-knife or brush stations** can clean cups between cycles in dusty applications. [Inference] Their value depends on contamination type and cycle time.
- **Wipe or tacky-roller stations** (a cup pressed on a clean tacky pad) can remove loose dust. The pad material must be compatible with the cup and the process.
- **Part cleaning upstream** (for example, de-dusting cartons or washing oiled parts) can be more effective than cleaning cups afterward.
- **Enclosure or shielding** of the gripper in dusty environments reduces contamination of the tool.

### Special Environments

#### Food and Pharmaceutical

- Use cup materials with the required food or pharmaceutical compliance, and keep certificates by batch.
- Define cleaning and replacement intervals as part of the hygiene or validation plan, and record each action.
- Cups should be free of cracks and crevices where product residue can collect. Replace cracked cups immediately.
- Cleaning and sanitizing agents must be compatible with the elastomer and must not leave harmful residues. Rinse and dry as specified.
- Consider color-coded or metal-detectable cups where plant policy requires fragment detection. [Inference] Availability varies by manufacturer.

#### Paint Shop and Surface-Sensitive Processes

- Use silicone-free, LABS-free cups and cleaners. Silicone contamination from a cup, a cleaning cloth, or a spray can cause paint defects.
- Dedicate tools and cloths to the area, and keep silicone-containing products out of the zone.
- Replace cups at the first sign of tack or shedding, since particles and film transfer to surfaces.

#### Cleanroom and Electronics

- Use low-particle, low-outgassing cups, and clean them with approved lint-free materials and agents.
- Particle shedding rises as cups wear, so cleanroom lines usually use shorter replacement intervals. [Inference] The correct interval depends on the cleanroom class and process requirements.
- ESD-conductive cups need their resistance verified after cleaning, because residues can raise surface resistance, and wear can change it.

#### Hot, Wet, or Chemically Aggressive Environments

- Hot parts accelerate compression set and hardening, so inspect more often and consider a higher-temperature compound.
- Wet environments increase hydrolysis risk for polyester PU. Consider a polyether PU, silicone, or NBR.
- Where fluids swell the cup, change the material rather than increase replacement frequency alone.

### Storage and Shelf Life

| Practice | Reason |
| --- | --- |
| Store in the original sealed packaging, in the dark | Limits UV and ozone exposure |
| Keep cool and dry, away from heat sources | Slows aging |
| Keep away from ozone sources (electric motors, welders, UV lamps) | Prevents ozone cracking, especially in NBR |
| Keep away from solvents, oils, and greases | Prevents swelling and contamination |
| Do not stack heavy items on the cups or store them deformed | Prevents permanent set |
| Rotate stock first-in, first-out | Keeps cups within shelf life |
| Record the delivery date and batch | Supports traceability |

Guidance on rubber storage is given in standards such as ISO 2230, and actual shelf-life limits depend on the compound and the manufacturer's recommendations.

### Life-Cycle Cost

The total cost of cup use includes more than the purchase price.

$$C_{total} = C_{cup} + C_{labor} + C_{downtime} + C_{scrap}$$

per replacement event, and the cost per cycle is:

$$c_{cycle} = \frac{C_{total}}{N_{life}}$$

where $N_{life}$ is the number of cycles per cup life.

**Example:** A cup costs $12. Replacement takes 10 minutes at a labor cost of $30 per hour, and a planned stop costs $100 in lost production. Scrap cost is negligible for a planned change.

$$C_{total} = 12 + 5 + 100 + 0 = \$117$$

If the cup lasts 400,000 cycles:

$$c_{cycle} = \frac{117}{400000} \approx \$2.9\times10^{-4}\ \text{per cycle}$$

In this example, downtime dominates. A longer-life cup at a higher price can therefore be cheaper per cycle, and replacing cups during planned stops costs less than unplanned failures. [Inference] The figures are illustrative. Use the real costs of the production line.

A comparison of two options:

| Option | Cup price | Life (cycles) | Downtime cost per change | Cost per cycle |
| --- | --- | --- | --- | --- |
| Standard cup | $12 | 400,000 | $105 | $2.9 × 10⁻⁴ |
| Premium cup | $30 | 1,000,000 | $105 | $1.4 × 10⁻⁴ |

The premium cup, even at a higher price, lowers cost per cycle here, because the downtime and labor share is spread across more cycles. [Inference] Actual life improvements depend on the application and must be demonstrated by trial.

### Wear Reduction Measures

| Measure | Benefit |
| --- | --- |
| Choose the right material for the surface (for example, polyurethane for rough surfaces) | Longer life |
| Select a cup with a thicker or reinforced lip for abrasive duty | Slower lip wear |
| Reduce lateral sliding at contact by vertical approach and good alignment | Less scrubbing |
| Use spring plungers or compliant mounts to cushion the contact | Lower impact load |
| Lower the working vacuum to the minimum needed | Lower lip contact pressure |
| Reduce approach speed near the surface | Lower impact |
| Keep the cup axis normal to the surface | Even wear |
| Filter the vacuum line and keep the work area clean | Protects the system and reduces abrasives |
| Use blow-off to release cleanly | Less dragging and sticking |
| Limit exposure to heat, ozone, and incompatible fluids | Slows chemical aging |
| Use more cups at lower vacuum rather than fewer cups at deep vacuum | Spreads the load |
| Maintain consistent pick positions on clean areas of the workpiece | Avoids seams, burrs, and rough spots |
| Train staff on correct handling and replacement | Prevents installation damage |

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Vacuum builds slowly | Worn lip, dirty lip, clogged filter, leaking fitting | Clean the lip, replace filters, leak-test the fittings, replace the cup if worn |
| Vacuum drops during motion | Lip damage, compression set, slipping seal | Inspect the lip, replace the cup, reduce acceleration |
| Cup leaks despite a clean lip | Flattened or dished lip, cuts, cracked bellows | Replace the cup |
| Part slips on a clean cup | Hardened or glazed lip, low-friction compound, oil film | Clean with a compatible agent, replace the cup, consider a higher-friction material |
| Cup surface sticky or swollen | Incompatible fluid or cleaner | Replace, identify the fluid, change the material or the cleaner |
| Cup cracked or crazed | Ozone, heat aging, old stock | Replace, improve storage, consider a more resistant material |
| PU cup soft and tacky | Hydrolysis in hot, humid conditions | Switch to polyether PU, silicone, or NBR |
| Marking on workpieces | Dirty lip, bloom, carbon-black transfer, hardened cup | Clean, replace, or change to a nonmarking grade |
| Short life on rough parts | Abrasion | Use polyurethane or a harder compound, reduce sliding, change the pick location |
| Short life at high temperature | Heat aging and compression set | Use silicone or FKM as appropriate, lower dwell, reduce contact temperature |
| Bellows splits at folds | Over-stretching, flex fatigue, ozone | Limit stroke, use a spring plunger, change the material |
| Cup pulls off the fitting | Worn collar, wrong cup-fitting pair, loose clip | Replace the cup and the fitting, use matched parts |
| New cup performs worse than expected | Wrong material or size, mold-release residue, an unrelated leak | Verify the part number, wipe with an approved cleaner, leak-test the system |
| Evacuation time rises across all cups | Filter, generator, supply pressure, or system leak | Check these causes before replacing cups |
| Only one cup in an array shows wear | Misalignment, uneven loading, a rough spot on the part | Check alignment, plunger action, and the pick pattern |
| Cleaning restores grip only briefly | Embedded contamination, hardened or aged compound | Replace the cup |
| ESD cup resistance has risen | Surface contamination, wear, additive depletion | Clean with an approved agent, re-measure, replace if out of limits |

### Documentation and Records

Records support predictive maintenance, warranty claims, audit trails, and continuous improvement.

| Record | Content |
| --- | --- |
| **Cup position map** | Location, type, material, and part number for each cup |
| **Replacement log** | Date, position, cycles at replacement, reason, batch or lot, person |
| **Inspection log** | Condition findings, photos, measurements |
| **Vacuum baseline** | Evacuation time and steady vacuum for a new cup under controlled conditions |
| **Vacuum trend data** | Per-pick or per-shift values, alarms |
| **Cleaning log** | Date, agent, method, result |
| **Supplier certificates** | Material compliance, batch traceability |
| **Failure analyses** | Photos and root-cause notes for premature failures |

A failure analysis of premature wear should compare the failed cup with a new cup, check the workpiece surface, record temperature and fluids, and review recent changes in the process or the material supplier.

**Conclusion**

Cup wear, replacement, and cleaning are routine maintenance activities that have a direct effect on pick reliability, product quality, and uptime. Wear arises from abrasion, compression set, chemical attack, aging, and contamination, and it shows up first as a drift in vacuum behavior. Reliable operation combines inspection against defined criteria, vacuum-trend monitoring, and a replacement strategy that fits the cost of downtime and the risk of dropped parts. Cleaning restores performance only when contamination is the cause, and it must use agents compatible with the elastomer and the process. Replacement should be carried out under safe, documented procedures with matched parts and a verification test. Because life and compatibility vary with material, surface, environment, and supplier, intervals and procedures should be confirmed with manufacturer data and refined from recorded field results.

**Related Topics**

- Cup materials: NBR, silicone, polyurethane, and FKM
- Nonmarking and conductive cup options
- Cup mounting fittings and spring plungers
- Vacuum filters and contamination control
- Vacuum sensing, grip verification, and error handling
- Predictive maintenance and condition monitoring for end-effectors
- Foam gripper pads and cellular materials
- Blow-off design and release control
- Hygienic design and validated cleaning of food-grade end-effectors