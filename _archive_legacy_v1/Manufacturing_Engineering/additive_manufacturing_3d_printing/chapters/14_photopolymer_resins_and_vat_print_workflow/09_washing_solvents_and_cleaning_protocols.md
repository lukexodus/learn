## Washing Solvents and Cleaning Protocols


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time against a transparent film at the bottom of the vat. The model hangs from the plate and comes out coated in uncured liquid resin.
- **Uncured resin:** Liquid monomers and oligomers plus photoinitiators that have not been exposed to enough light to gel. It is sticky, can sensitize skin, and must be removed from the part before final curing.
- **Post-cure:** Exposure of the washed part to UV light, often with mild heat, to complete polymerization and develop final mechanical properties.
- **Solvent:** A liquid that dissolves another substance. Here, a solvent dissolves uncured resin without dissolving the cured part.
- **Solubility and polarity:** "Like dissolves like." Uncured resin components are mostly organic and moderately polar, so polar organic solvents such as alcohols dissolve them well, and water alone generally does not unless the resin is formulated for it.
- **Terms used below:**
  - *Green part:* a printed part that has been removed from the printer but not yet post-cured.
  - *Swelling:* absorption of solvent into the cured polymer network, which softens the part and can distort it.
  - *Flash point:* the lowest temperature at which a liquid gives off enough vapor to ignite in air.

We need these first because washing is a chemistry problem with a time limit. The solvent must dissolve the sticky uncured layer on the surface while leaving the green part's cured network intact, because the green part is not fully cured and is more vulnerable to the solvent than a finished part.

### Why Washing Matters

A freshly printed part carries a film of uncured resin on every surface, including inside holes, channels and cavities. If that film is not removed:

- **Surface quality suffers.** Residue cures into a tacky, glossy or cloudy layer that blurs fine detail and fills small features.
- **Dimensional accuracy suffers.** Residual resin cures during post-cure and adds thickness to surfaces, which affects fits and tolerances.
- **Mechanical and optical properties suffer.** Under-washed parts can be sticky and may yellow, and clear parts can turn cloudy.
- **Safety suffers.** Uncured resin is a skin sensitizer, and handling under-washed parts transfers it to skin and surfaces.
- **Trapped liquid can cause failures.** Liquid resin or solvent in cavities can leak later or expand during post-cure heating.

Over-washing causes its own problems, covered in a later section.

### Solvent Chemistry

#### What a Wash Solvent Must Do

1. Dissolve or lift uncured resin quickly.
2. Leave the cured green part unharmed.
3. Evaporate cleanly and fully after washing.
4. Be reasonably safe to handle, store and dispose of.
5. Be affordable and available.

No solvent is best on every criterion, so choices are tradeoffs.

#### Common Wash Solvents

| Solvent | Typical use | Strengths | Limitations |
| --- | --- | --- | --- |
| **Isopropyl alcohol (IPA), ~90–99%** | The most common wash for standard (non-water-washable) resins | Effective on most resins, evaporates fairly quickly, widely available, inexpensive | Flammable, can cause swelling and surface crazing if soaked too long, becomes saturated with resin over time |
| **Ethanol / denatured alcohol** | Alternative to IPA | Similar performance, sometimes more available | Flammable, denaturants vary in composition, can behave differently on some resins |
| **Tripropylene glycol monomethyl ether (TPM)** | Cleaning agent recommended by some resin makers | Dissolves resin well, higher flash point than IPA | Slower evaporation, leaves residue if not rinsed, more expensive, may need a follow-up rinse |
| **Water (for water-washable resins)** | Resins formulated with hydrophilic components | Low cost, non-flammable, low odor | Only suits specific resins, contaminated water cannot be poured down the drain, may need drying time and can reduce cured properties of some resins if parts stay wet |
| **Branded resin cleaners** | Many printer and resin makers sell proprietary cleaners | Formulated for specific resins, may be less flammable | Composition often undisclosed, cost, check compatibility |
| **Acetone** | Sometimes used for cleaning tools and spills | Dissolves uncured resin very quickly | Strongly attacks green and cured parts, should generally not be used for washing parts, highly flammable and volatile |

[Unverified] Exact performance of each solvent varies by resin formulation. The resin's technical datasheet or safety data sheet (SDS) is the authoritative source for recommended solvents and wash times, so follow it where it differs from general guidance here.

#### IPA Concentration

[Unverified] Many users report that higher concentrations (around 90% and above) wash more effectively than lower concentrations such as 70%. The balance of the lower-concentration product is water, which is a poor solvent for most standard resins. Water content can also leave a hazy residue on some parts. Check resin guidance for the recommended grade.

#### Solvent Saturation

Solvent dissolves resin until it becomes loaded with it. As dissolved resin accumulates:

- Cleaning efficiency drops.
- The solvent leaves a sticky film on parts as it evaporates.
- Parts can come out with a cloudy or tacky surface.

A useful rule is to keep a dirty wash bath and a clean rinse bath, covered below. [Unverified] A common community rule of thumb is to replace a bath when parts start to come out visibly tacky or cloudy, or after a set number of prints. The correct interval depends on part volume, resin and bath size.

#### Swelling and Time Limits

Solvent diffuses into the green part. Long exposure can:

- Soften and swell the part, which can distort thin features.
- Cause surface crazing, a network of tiny cracks, especially on tougher or more rigid resins.
- Leave solvent absorbed in the part, which may evaporate later and cause shrinkage or warping.

[Unverified] Typical wash times of a few minutes per bath are common for standard resins in IPA, and longer soaks are discouraged. Flexible, tough and engineering resins may have much tighter or looser limits, so follow the datasheet.

### Cleaning Methods

#### Manual Two-Bath Wash

The simplest and most flexible method uses two containers.

1. **Dirty bath:** removes most uncured resin.
2. **Clean bath:** rinses residual resin carried over from the first bath.

Steps:

1. Remove the build plate or part per the printer's instructions, and let excess resin drip back into the vat.
2. Place the part in the dirty bath. Agitate gently by swirling or with a soft brush.
3. Move the part to the clean bath and agitate again.
4. Flush holes and cavities with clean solvent from a syringe or squeeze bottle.
5. Remove the part and let it dry.
6. Inspect the part. If it is still tacky or has wet-looking patches, repeat the clean bath step.

#### Automated Wash Stations

Dedicated machines agitate the part in solvent using a rotating basket, magnetic stirrer or ultrasonic action.

- Reduce handling and splashing.
- Provide repeatable timing.
- Some can wash the part while it is still on the build plate.
- Cost more and still require periodic solvent change.

#### Ultrasonic Cleaners

An ultrasonic cleaner uses high-frequency sound to create tiny cavitation bubbles that scrub surfaces.

- Helpful for intricate parts with fine crevices.
- [Unverified] Users sometimes report that prolonged ultrasonic exposure can damage fine features or accelerate surface crazing on some resins. Use short cycles and check the resin's guidance.
- Use a sealed container inside the water-filled tank when using flammable solvents, since the tank's heating element and electrical parts create an ignition risk. Many cleaners are not designed for flammable solvents, so confirm the manufacturer's guidance before using IPA in one.

#### Water-Washable Resin Protocol

1. Rinse the part under running water or in a container of water, with gentle brushing.
2. Dry thoroughly, since remaining water can affect surface finish or cure.
3. Post-cure.
4. Dispose of wash water as uncured-resin-contaminated waste (see Waste Handling), not down the drain.

[Unverified] Some water-washable resins absorb water and may be sensitive to long soaks or high humidity. Check the datasheet.

#### Cleaning Cavities and Fine Features

- **Hollow parts:** flush through the holes with clean solvent until the outflow is clear. Do not soak. Dry before post-cure.
- **Narrow channels:** use a syringe, small brush or pipe cleaner. Compressed air can help clear liquid after flushing.
- **Fine surface detail:** use a soft brush with light pressure, since stiff bristles can damage a green part.

### Washing Workflow

```mermaid
flowchart TD
    A[Print complete] --> B[Drip-drain over vat]
    B --> C[Remove part from plate]
    C --> D[Dirty bath: agitate]
    D --> E[Clean bath: agitate]
    E --> F[Flush holes and cavities]
    F --> G{Surface dry-looking and non-tacky?}
    G -- No --> E
    G -- Yes --> H[Air-dry]
    H --> I[Remove supports if desired]
    I --> J[Post-cure]
    J --> K[Final inspection]
```

#### When to Remove Supports

Support removal can happen before washing (green and soft, easier to cut but more delicate), after washing but before post-cure, or after post-cure (harder, more brittle). [Unverified] Practice varies by resin and user. Some resins become brittle after cure, which makes removal after cure risky for fine supports, and others are flexible enough to cut either way.

#### Drying

After washing, solvent must evaporate completely before post-cure.

- Air-dry in a ventilated area.
- Use compressed air gently through holes and over surfaces.
- [Unverified] Drying time depends on solvent, temperature, humidity and part geometry. Thick parts and enclosed cavities need longer.
- Verify dryness by inspecting for a wet sheen, solvent smell or white residue (dried resin film).

Curing a part that is still wet causes trapped solvent to bake in, may leave a hazy or sticky surface, and can crack parts during heated post-cure.

### Solvent Management

#### Estimating Bath Loading

A rough loading calculation helps plan solvent replacement. If a print contributes a film of uncured resin of mass $m_r$ to the bath per wash, and the bath holds solvent volume $V_s$, the dissolved resin concentration after $n$ washes is approximately:

$$c_n \approx \frac{n \cdot m_r}{V_s}$$

This assumes all resin carried by the part dissolves and none is removed between washes, so it is a simplified upper-bound estimate.

**Worked example.** Suppose each wash carries about 1.5 g of uncured resin into a 2 L bath.

- After 10 washes: $c_{10} = (10 \times 1.5) / 2 = 7.5\ \text{g/L}$
- After 40 washes: $c_{40} = (40 \times 1.5) / 2 = 30\ \text{g/L}$

At 30 g/L, the bath contains about 3% resin by mass (taking the solvent density as roughly 0.79 g/mL, so 2 L weighs about 1.58 kg). The correct replacement threshold depends on resin and quality requirements, so use the estimate to compare scenarios and calibrate it against observed part quality.

#### Reclaiming Solvent

Used solvent contains dissolved uncured resin. Resin in solution can be cured out by exposing the solvent to UV light, producing solid cured resin that settles.

1. Pour used solvent into a clear, UV-transparent container (such as clear plastic or glass, with a loosely fitted cap to avoid pressure build-up).
2. Expose to sunlight or a UV source for the time required to cure the dissolved resin.
3. Allow solids to settle, then filter the clear solvent through a coffee filter or fine mesh.
4. Reuse the filtered solvent as a dirty-bath liquid.

[Unverified] Cure time varies with resin, concentration and UV strength, and filtered solvent may still contain dissolved photoinitiators or partially reacted species. Reclaimed solvent is generally suited to the dirty bath, not the final clean rinse, so use fresh solvent for the final rinse.

Do not seal flammable-solvent containers tightly while in sunlight, because vapor pressure can build as temperature rises.

#### Storage

- Store in labelled, chemically compatible, tightly closed containers (except when curing out resin as noted above).
- Keep away from heat, sparks and open flame.
- Store IPA and other flammables in approved containers and in quantities consistent with local fire guidance.
- Keep out of reach of children and pets.

### Waste Handling

Never pour uncured resin, resin-contaminated solvent or resin-contaminated water down a drain or onto the ground.

| Waste | Handling |
| --- | --- |
| Used IPA/solvent with dissolved resin | Cure out resin under UV, filter, and either reuse or dispose per local hazardous-waste rules |
| Cured resin solids and filters | Once fully cured, generally treated as solid waste, but check local rules |
| Contaminated gloves, wipes and paper towels | Leave in sunlight or under UV to cure, then dispose as solid waste per local guidance |
| Uncured liquid resin | Cure completely in a thin layer or cure it in a container under UV before disposal, or treat as hazardous waste per local rules |
| Resin-contaminated water | Cure out resin, filter, and follow local rules, since it should not be drained untreated |

Rules differ by region. The resin's SDS and local environmental authority give the controlling requirements.

### Safety

- **Skin:** Uncured resin can cause allergic contact dermatitis, and sensitization can build with repeated exposure. Wear nitrile gloves (check that they suit both resin and solvent, as some solvents degrade thin gloves). Change gloves if contaminated.
- **Eyes:** Wear safety glasses or goggles, particularly when flushing cavities, using compressed air or cutting supports.
- **Ventilation:** Work in a ventilated space. Solvent and resin vapors can irritate airways, and some people react to the smell of resin.
- **Fire:** IPA and ethanol are flammable and their vapors can travel to ignition sources. Keep away from flames, hot surfaces and sparks. Avoid heated solvent baths unless equipment is rated for it.
- **Ultrasonic cleaners:** Do not place flammable solvent directly in a tank not rated for it.
- **UV exposure:** Do not look at UV sources when curing used solvent or parts. Use UV-blocking covers or glasses.
- **Cross-contamination:** Keep resin-contaminated tools, gloves and containers away from food preparation areas and household surfaces.
- **Labelling:** Label every container with its contents and hazard.

[Unverified] Some people use solvent on skin to remove resin. This is not recommended. Wash skin with soap and water, and seek medical advice for persistent irritation or rash.

### Troubleshooting

| Symptom | Possible cause | Action |
| --- | --- | --- |
| Part is sticky after washing | Under-washing or saturated solvent | Extend clean-bath rinse, replace solvent |
| White, cloudy or chalky film appears | Dried dissolved resin from saturated solvent, or water in low-grade IPA | Re-wash in fresh solvent, use higher-grade solvent |
| Surface crazing or fine cracks | Over-soaking, aggressive solvent or ultrasonic cycles | Reduce wash time, switch solvent, test on a sample |
| Part is soft or distorted after washing | Swelling from long immersion | Shorten wash, dry fully before handling, avoid soaking thin parts |
| Fine details lost or clogged | Resin residue in recesses | Brush gently, flush with clean solvent |
| Part cracks during post-cure | Trapped solvent expanding, or part not fully dry | Dry longer, flush cavities, ensure holes are open |
| Residue left from TPM-type cleaner | Slow-evaporating cleaner not rinsed | Follow with a rinse recommended by the resin maker |
| Wash solvent turns cloudy quickly | High loading, high-volume prints | Use a larger bath or two-bath routine, replace sooner |
| Strong resin smell after cure | Under-washed part or incomplete cure | Re-wash green parts, extend post-cure per datasheet |
| Skin irritation or rash | Resin contact | Wash with soap and water, review PPE, seek medical advice if persistent |

### Protocol Template

The following is an example starting protocol. Treat every time and quantity as a placeholder to validate for your resin and printer.

1. **Prepare:** Put on gloves and eye protection, and ensure ventilation. Fill dirty and clean baths with solvent.
2. **Drain:** Let resin drip from the part over the vat.
3. **Dirty bath:** Agitate for a short, resin-appropriate time, for example 1–3 minutes.
4. **Clean bath:** Agitate for a similar time.
5. **Flush:** Flush holes and cavities with fresh solvent from a syringe.
6. **Dry:** Air-dry until no wet sheen remains.
7. **Inspect:** Check for tackiness, white film and trapped liquid.
8. **Post-cure:** Cure per the resin datasheet.
9. **Clean up:** Cure out used solvent, filter, store or dispose per local rules. Cure contaminated paper and gloves before disposal.
10. **Log:** Record prints washed per bath to anticipate replacement.

**Key Points**

- Washing removes uncured resin so that surface quality, accuracy and safety are not compromised.
- IPA is the most common solvent for standard resins, but the resin datasheet is authoritative, and water-washable resins use water.
- Solvent saturates with dissolved resin, so use a dirty bath and a clean rinse bath and replace solvent when performance drops.
- Over-soaking can swell, soften or craze green parts, so keep wash times short and follow resin guidance.
- Dry thoroughly before post-cure, and flush cavities until the outflow is clear.
- Never pour resin-contaminated solvent or water down the drain. Cure out the resin, filter, and follow local disposal rules.
- Treat solvents as flammable and uncured resin as a skin sensitizer, and use gloves, eye protection and ventilation.
- Timing and concentration guidance given here is a starting point that varies by resin, printer and part.

**Conclusion**

Cleaning in vat printing is a balance between removing every trace of sticky uncured resin and avoiding damage to the delicate green part. A two-bath routine with fresh final rinse, short wash times, thorough drying and careful solvent management delivers consistent results while keeping the workflow safe and compliant.

**Related Topics**

- Post-curing, UV dose and thermal treatment
- Hollowing, escape holes and trapped volumes
- Resin chemistry, photoinitiators and monomers
- Support removal and surface finishing
- Resin safety data sheets and PPE selection
- Water-washable and specialty resins
- Ultrasonic cleaning and automated wash stations
- Waste curing, solvent recovery and disposal regulations