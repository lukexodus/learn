## Troubleshooting Delamination, Overcure and Failed Prints


### Prerequisites

Each prerequisite below is a concept this reference builds on.

- **Vat photopolymerization (SLA, DLP, MSLA/LCD):** A build plate dips into a vat of liquid photopolymer resin. Light cures one thin layer at a time against a transparent film at the bottom of the vat (typically FEP or nFEP). The plate lifts, peeling the new layer off the film, and the model hangs upside down from the plate.
- **Layer adhesion:** Each new layer is exposed deeper than its own thickness so that it chemically bonds to the layer above it (in the printer's frame, the layer already attached to the plate). Adhesion between layers depends on this overlap.
- **Cure depth ($C_d$) and the working curve:** Cure depth follows the Jacobs working curve:

$$C_d = D_p \ln\left(\frac{E}{E_c}\right)$$

where $D_p$ is the resin's penetration depth, $E$ is the exposure dose (irradiance multiplied by time) and $E_c$ is the critical dose at which the resin gels. A layer bonds correctly only when $C_d$ is greater than the layer height $h$.

- **Peel force:** The force required to separate a freshly cured layer from the film. It grows with the cross-sectional area of the layer, with resin viscosity and with lift speed, and it is increased by suction in concave regions.
- **Overcure (over-exposure):** Exposure beyond what is needed for the target cure depth. It enlarges features, closes small gaps and makes parts brittle.
- **Undercure (under-exposure):** Exposure too low to give reliable layer bonding or sufficient strength.
- **Bottom layers:** The first few layers, exposed far longer than normal so the part bonds firmly to the build plate.
- **Terms used below:**
  - *Delamination:* separation between layers or between the part and its supports or plate.
  - *Island:* a feature whose first layer appears disconnected from everything already printed.
  - *Green part:* a printed part that has not yet been washed and post-cured.

We need these first because nearly every failure in vat printing is a competition between two forces: the adhesion of each layer to the layer above it and the plate, versus the forces trying to pull it away (peel force, suction, gravity and stress). Troubleshooting means finding which side of that balance went wrong.

### The Core Model of Print Failure

A print succeeds when, for every layer:

$$F_{adhesion} > F_{peel} + F_{suction} + F_{weight}$$

where $F_{adhesion}$ is the combined strength of the bond to the plate, supports and previous layers, $F_{peel}$ is the force from separating the new layer from the film, $F_{suction}$ is any additional pull from sealed concave regions, and $F_{weight}$ is the weight of the hanging part. This is a conceptual balance, not a calculable formula for a given print, because each term depends on many variables.

Failures fall into three families:

| Family | What goes wrong | Typical result |
| --- | --- | --- |
| **Adhesion too low** | Layer, support or plate bond is weaker than it needs to be | Part falls off plate, layers split, supports detach |
| **Pull force too high** | Peel or suction exceeds what the bonds can carry | Part ripped from plate, torn layers, film damage |
| **Cure out of control** | Too much or too little exposure, or uneven light | Oversized features, brittleness, soft prints, lost detail |

### Systematic Diagnostic Method

Guessing wastes resin. Use a structured approach.

1. **Observe the failure precisely.** Note where it failed (first layers, mid-print, at a particular height), what remains on the plate, what is in the vat, and what the print looks like.
2. **Classify the failure** using the symptom tables below.
3. **Form one hypothesis** and change one variable at a time.
4. **Run a small test print** instead of repeating a large failing print.
5. **Record results** in a log of resin, temperature, exposure, orientation and outcome.

```mermaid
flowchart TD
    A[Print failed] --> B{Is anything attached to the plate?}
    B -- Nothing --> C[Bottom layer adhesion failure]
    B -- Part present, incomplete --> D{Where did it stop?}
    B -- Complete but damaged --> I[Quality or cure defect]
    D -- Early layers --> C
    D -- Mid-print at a feature --> E[Island, support or peel-force failure]
    D -- Mid-print, layers split --> F[Delamination between layers]
    C --> G[Check plate level, bottom exposure, plate surface, resin temperature]
    E --> H[Check supports, orientation, suction cups, lift speed]
    F --> J[Check exposure, layer height, resin temperature, film condition]
    I --> K[Check overcure, undercure, light bleed, post-process]
    G --> L[Change one variable and test]
    H --> L
    J --> L
    K --> L
```

### Understanding Delamination

**Delamination** is separation of cured material that should be bonded. It appears in several forms:

| Form | Description |
| --- | --- |
| **Layer-to-layer split** | A horizontal crack or full separation between two layers, often at a consistent height |
| **Part separating from supports** | The model detaches from its supports, falling into the vat or leaving a missing section |
| **Supports separating from raft or plate** | Entire support structure drops |
| **Raft separating from plate** | Everything detaches from the build plate at the start |
| **Post-print delamination** | Layers split during washing, curing or storage |

#### Causes of Layer-to-Layer Delamination

| Cause | Mechanism | Remedy |
| --- | --- | --- |
| **Under-exposure** | $C_d$ is too close to or below layer height, so adjacent layers bond weakly | Increase normal exposure, run an exposure calibration |
| **Layer height too large for resin** | $C_d$ barely exceeds $h$ | Reduce layer height or raise exposure |
| **Cold resin** | High viscosity increases peel force, and low temperature slows reaction | Warm the resin and room to the temperature the datasheet recommends |
| **Excessive peel force** | Large cross-sections or poor film condition pull layers apart | Slow lift speed, tilt the part, reduce area, check film |
| **Light intensity loss** | Aging LED or LCD reduces delivered dose | Measure irradiance or re-run exposure test |
| **Dirty or cloudy film or LCD** | Cured debris or fogging scatters or blocks light | Clean and inspect, replace if clouded |
| **Resin contamination or settled pigment** | Pigment or filler sinks, leaving thin or uneven resin | Stir thoroughly before printing |
| **Wrong resin profile** | Settings from a different resin do not match this resin | Use calibrated settings for the specific resin |
| **Previous layer disturbed** | Cured debris floating in the vat interrupts bonding | Filter resin and clear the vat |
| **Insufficient wait times** | Resin does not have time to flow back under large areas | Add rest time after lift for viscous resins |
| **Vibration or loose mechanics** | Z-axis wobble shifts layers | Check lead screw, nut, plate lock and printer stability |

[Unverified] Many users report that delamination at a repeated height often points to a specific geometry event (for example, a sudden increase in cross-section) rather than a general exposure fault. Inspect the layer preview at that height.

#### Using the Working Curve to Reason About Delamination

For the same resin and light intensity, cure depth grows with the logarithm of exposure time. If you know two cure depth measurements, you can estimate $D_p$ and $E_c$.

**Worked example.** Suppose cure depth tests of a resin at constant irradiance give $C_{d1} = 0.10$ mm at 2.0 s and $C_{d2} = 0.20$ mm at 4.0 s. Subtracting the working-curve equation at the two times:

$$C_{d2} - C_{d1} = D_p \ln\left(\frac{t_2}{t_1}\right)$$



$$0.10 = D_p \ln(2) \quad\Rightarrow\quad D_p = \frac{0.10}{0.693} \approx 0.144\ \text{mm}$$

Then find the critical time $t_c$ at which $C_d = 0$:

$$0.10 = 0.144 \ln\left(\frac{2.0}{t_c}\right) \quad\Rightarrow\quad \ln\left(\frac{2.0}{t_c}\right) = 0.693 \quad\Rightarrow\quad t_c = 1.0\ \text{s}$$

For a layer height of $h = 0.05$ mm, a commonly used rule of thumb is that $C_d$ should be a multiple of $h$ (roughly two to three times) so that adjacent layers overlap strongly. Using the target $C_d = 0.10$ mm gives $2h$, which is at the lower end. This calculation is only illustrative: real MSLA printers also have light bleed, film effects and lamp variation, so confirm with a test print. [Unverified] The "two to three times layer height" guideline is a common community starting point, not a universal rule.

### Understanding Overcure

**Overcure** means the resin received more exposure than the design called for. Because cure width (lateral growth) increases with exposure as well as cure depth, overcure shows up in both dimensions.

#### Symptoms of Overcure

| Symptom | Explanation |
| --- | --- |
| Features larger than designed | Cured width grows beyond the pixel boundary |
| Small holes and gaps closed or too small | Light bleed fills fine voids |
| Loss of fine detail and rounded sharp edges | Spreading cure blurs edges |
| Elephant foot at the base | Long bottom exposure bulges the first layers |
| Brittle, easily cracking parts | Excess crosslinking and stress |
| Yellowing | Initiator by-products and heat |
| Strong adhesion to the film | High cure depth and bond strength to the film raise peel force |
| Surface "blooming" around bright features | Scattering of light |
| Support tips fused deeply into the model | Hard-to-remove, damaging supports |
| Parts warp or curl after post-cure | Greater shrinkage and stress |

#### Causes of Overcure

- Exposure time set too high for the resin and layer height.
- Wrong resin profile applied, especially from a faster resin.
- Bottom layer exposure and count too high.
- Light intensity higher than assumed (new LED, high-power setting).
- Warm resin or room temperature raising reactivity.
- Thin, transparent resins with high penetration depth.
- Very small anti-aliasing or grayscale settings that enlarge features.
- Post-cure dose too high or too long.

#### Remedies for Overcure

1. **Run an exposure calibration** using a standard test model, then choose the lowest exposure that gives reliable adhesion and the best detail.
2. **Reduce normal exposure** gradually, in small steps.
3. **Reduce bottom exposure and bottom layer count** to the minimum that keeps the part on the plate.
4. **Apply XY compensation** or an outline offset in the slicer to shrink over-grown outlines.
5. **Use anti-aliasing and grayscale sensibly,** since some settings thicken edges.
6. **Control temperature,** and keep the resin and room stable.
7. **Reduce post-cure time or dose,** and cure under water or inert gas to limit tackiness without extra dose.

#### Balancing Overcure and Undercure

The two failures sit at opposite ends of one exposure axis, so the correct strategy is to bracket the working range.

| Exposure | Typical outcome |
| --- | --- |
| **Too low** | Weak layer bonding, delamination, soft or missing features |
| **Optimal** | Reliable adhesion, accurate dimensions, good detail |
| **Too high** | Oversize features, closed gaps, brittleness, high peel force |

A good setting is usually slightly above the minimum that prints reliably, not as high as the printer can reach.

### Bottom Layer and Plate Adhesion Failures

If nothing is attached to the build plate after a failed print, the bond to the plate was the weak link.

| Cause | Mechanism | Remedy |
| --- | --- | --- |
| **Plate not level or Z-zero wrong** | Gap too large, so first layers do not bond | Re-level and re-set Z-zero per the printer's procedure |
| **Plate surface too smooth** | Weak mechanical grip | Lightly roughen the plate, per the manufacturer's guidance |
| **Plate contaminated** | Oil, fingerprints or old resin residue | Clean plate with solvent and dry fully |
| **Bottom exposure too low** | Insufficient cure at the plate interface | Increase bottom exposure |
| **Too few bottom layers** | Thin bonding region | Increase bottom layer count |
| **Resin too cold** | High viscosity, slow cure | Warm the resin |
| **Raft too thin or small** | Weak spread of adhesion | Use a thicker, wider raft |
| **Part orientation puts large flat area on raft** | High peel force at start | Tilt the part, reduce initial area |
| **Film too tight or too loose** | Stress on first layers | Adjust film tension per the printer's guidance |
| **Plate screws loose** | Plate shifts during print | Retighten after levelling |

[Unverified] Plate-roughening methods, solvents and grit sizes differ by printer and are specified by some manufacturers. Follow the printer manual before modifying the plate.

### Film and Vat Problems

The release film is a consumable, and its condition strongly affects peel force and light transmission.

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Print stuck to film, vat full of cured sheet | Failed layer bonded to film | Remove cured sheet carefully with a plastic scraper, filter resin, inspect film |
| Film cloudy or scratched | Wear, solvent damage, cured debris | Replace film |
| Film too slack | Increased suction and peel | Re-tension per the printer guidance |
| Film too tight | Higher stress, risk of tearing | Adjust tension, avoid over-tightening |
| Small pinhole leaks | Punctures from cured debris or tools | Replace film, never use metal tools to scrape |
| Film attached with poor seal | Resin leaks beneath the film | Re-seat film, replace gaskets |
| Hazy spots in prints | Contamination on film or LCD | Clean carefully with a soft cloth and recommended solvent |

**Cured debris in the vat** is a very common source of repeated failure. Small cured fragments left on the film absorb light, scatter light and press against new layers. After any failed print, remove the debris, filter the resin and inspect the film before restarting.

### Peel Force, Suction and Support Failures

#### Suction Cups

A concave region facing the film traps resin and air against the film and resists refilling during the lift. The theoretical upper bound on extra force is:

$$F_{max} \approx P_{atm} \cdot A$$

For an enclosed area of 707 mm$^2$ (a 30 mm diameter cup):

$$F_{max} \approx 101325 \times 7.07 \times 10^{-4} \approx 72\ \text{N}$$

This is a ceiling that assumes a perfect seal and vacuum. Real forces are lower, but they can still be enough to tear a part from its supports or the plate. Reorient the part, or add vent and drain holes so that resin and air can move.

#### Support Failures

| Symptom | Cause | Remedy |
| --- | --- | --- |
| Missing sections of the model | Unsupported island | Add supports at all local high points, check the layer preview |
| Supports detach from the model | Tips too small or too few | Increase tip size and density |
| Supports detach from raft | Pillar too thin, raft weak | Thicken pillars and the raft |
| Model leans or shifts | Uneven support, high peel forces | Balance support, reorient, slow lift |
| Heavy parts fall off | Insufficient support for weight | Add robust trunk supports to heavy regions |
| Thin vertical features break | Lack of lateral stability | Add bracing or a branch support |
| Large flat layers rip off | High peel force from flat area | Tilt the part to spread the peel force |

#### Lift and Retract Settings

Peel force rises with lift speed, particularly in the first part of the lift.

- **Slow the initial lift** so the layer separates gradually.
- **Use a multi-stage lift** (slow start, then faster) if the printer or slicer supports it.
- **Add a rest period** before the lift for large layers, so the cured layer has time to bond.
- **Add a wait after the lift** for viscous resin to flow back under the plate.
- [Unverified] Optimal lift distances and speeds depend on the printer's film, resin and geometry. Start from the manufacturer's profile for the resin.

### Resin Condition Problems

| Problem | Symptom | Remedy |
| --- | --- | --- |
| **Cold resin** | Higher viscosity, slower reaction, weak adhesion | Warm to the datasheet temperature |
| **Settled pigment or filler** | Uneven color and cure, soft prints | Stir or shake thoroughly before use |
| **Contaminated resin** | Floating debris, cloudiness | Filter, discard if heavily contaminated |
| **Old or expired resin** | Slow cure or thick consistency | Check the datasheet's shelf life, test with a calibration print |
| **Resin partially cured by light exposure** | Thickening, gel particles | Store in opaque, sealed bottles, discard gelled resin |
| **Mixed resins** | Unpredictable properties | Do not mix different resins unless the manufacturer says so |
| **Insufficient resin in the vat** | Layers fail because the film runs dry | Keep the resin above the minimum fill line |
| **Water or IPA contamination** | Hazy layers, weak cure | Keep vats clean and away from wash solvent |

### Light Source and Hardware Problems

| Problem | Symptom | Remedy |
| --- | --- | --- |
| **LCD pixel damage or dead pixels** | Missing patches or repeating defects at a fixed position | Test with an LCD test pattern, replace the screen if needed |
| **Aging LED array** | Longer exposure needed over time | Measure irradiance, adjust exposure, replace LEDs if needed |
| **Uneven light distribution** | Different results across the plate | Use a uniformity correction or print in the best region |
| **Fogged or dirty LCD or glass** | Soft spots, scattering | Clean with the manufacturer's method |
| **Z-axis wobble or backlash** | Layer shifts, visible banding | Check lead screw, nut, mount and plate lock |
| **Loose plate or vat** | Shifting, uneven layer thickness | Retighten as per the manual |
| **Overheating electronics** | Intermittent exposure drops | Check cooling fans and ventilation |
| **Firmware or slicer mismatch** | Unexpected movement or exposure | Check versions and exported profile |

### Failure Pattern Catalog

| Observed pattern | Most likely area | First actions |
| --- | --- | --- |
| **Nothing on the plate, cured sheet on the film** | Plate adhesion | Re-level, raise bottom exposure, clean plate, warm resin |
| **Part stuck to film, plate empty** | Plate adhesion or film release | Check plate level, bottom layers, film condition |
| **Part present but cut off mid-height** | Peel, suction or support failure | Check supports, orientation, suction regions |
| **Layers visibly split at a constant height** | Geometry change or hardware event | Inspect the layer preview at that height, check Z mechanism |
| **Entire upper section missing, lower part fine** | Adhesion failure partway | Check exposure, supports and film |
| **Missing or fused thin features** | Island, over- or under-exposure | Check supports, exposure and light bleed |
| **Rough, grainy surface** | Underexposure, dirty film | Increase exposure, clean film |
| **Soft or gummy part** | Underexposure, cold resin, expired resin | Increase exposure, warm resin, test fresh resin |
| **Print oversize with closed holes** | Overcure | Reduce exposure, apply outline offset |
| **Brittle prints that crack easily** | Overcure or over-post-cure | Reduce exposure and post-cure |
| **Prints with repeating pattern or stripes** | Mechanical or optical defect | Test LCD and check Z mechanics |
| **Banding at regular intervals** | Z wobble or lift disturbance | Check lead screw, plate lock and lift settings |
| **Layer lines unusually pronounced** | Large layer height, low exposure | Reduce layer height, tune exposure |
| **White chalky residue on part** | Dried residue from saturated wash solvent | Re-wash in fresh solvent |
| **Print is hollow where it should be solid** | Light blocked or LCD fault | Test LCD pattern and clean glass |
| **Bubbles or voids in layers** | Trapped air in resin | Let resin rest, pour gently, avoid bubbles near the film |
| **Warping or curling after cure** | Residual stress, large flat areas | Tilt, add ribs, soften post-cure |
| **Cracks after post-cure** | Trapped solvent, overcure | Dry fully, open cavity holes, reduce cure |

### Exposure Calibration Procedure

Exposure calibration is the most reliable way to resolve both overcure and delamination.

1. **Prepare the printer.** Clean the film and plate, level the plate, filter and stir the resin, and warm it to a consistent temperature.
2. **Choose a calibration model.** Use an exposure test pattern with features such as pins, holes, gaps, text and overhangs, or a stepped exposure test that prints sections with different exposures in one print.
3. **Print at a bracket of exposures.** Include values below and above the manufacturer's recommended value.
4. **Wash and post-cure** the test the same way as production parts.
5. **Evaluate:**
   - Which sections have clean, accurate small holes?
   - Which sections show closed gaps or fused detail?
   - Which sections have weak bonding or surface roughness?
6. **Pick the setting** that gives the best detail while retaining reliable bonding, then leave a modest safety margin.
7. **Repeat the calibration** when the resin, printer, film, LCD or temperature changes.

[Unverified] Test models and the specific evaluation features differ across communities and slicers, but the principle of bracketing exposure and choosing the lowest reliable value is widely used.

### Recovery After a Failed Print

A careful reset reduces repeat failures.

1. **Stop the print and lift the plate safely.** Wear gloves and eye protection.
2. **Inspect what remains** on the plate and film, and find where it failed.
3. **Remove cured debris from the film** with a plastic scraper, using only tools designed for the film. Do not use metal.
4. **Filter the resin** through a fine filter into a clean container, because cured fragments left in the vat cause repeat failures.
5. **Inspect the film** for scratches, cloudiness, holes or tearing.
6. **Clean the plate** and, if the failure involved plate adhesion, re-level it.
7. **Check the LCD or light path** for debris or dead pixels.
8. **Review the layer preview** for the failure height.
9. **Change one variable,** and run a small test print before committing to a long print.
10. **Dispose of cured debris and wipes** following the cure-then-dispose rules, and never pour uncured resin down a drain.

### Preventive Practices

- Keep a **print log** with resin, lot, temperature, exposure, layer height, orientation and outcome.
- **Warm and stir resin** before every session.
- **Filter resin** regularly, and always after a failure.
- **Inspect the film** before long prints, and replace it on a schedule or when it shows wear.
- **Clean the plate and the LCD** carefully.
- **Review layer previews** for islands, suction cups and large area jumps.
- **Use drain and vent holes** on hollow parts.
- **Tilt flat or large parts** to reduce peel force.
- **Use a calibrated resin profile** instead of generic defaults.
- **Do small test prints** when changing resin, film or settings.
- **Keep the printer level and stable,** on a vibration-free surface.
- **Check consumables** such as film, resin and filters before a long print.

### Worked Diagnostic Examples

#### Example 1: Layers Splitting at a Constant Height

**Observation:** A 60 mm tall figurine splits between two layers at about 22 mm, and the lower part is intact.

1. The failure is at a repeatable height, so check the layer preview at 22 mm.
2. The preview shows a sudden flare of the shoulders, which increases the cross-section sharply.
3. Peel force rose sharply at that layer, which suggests the bond to the layer above was not strong enough to carry it.
4. **Changes made one at a time:** first tilt the figurine to spread the area jump, and slow the initial lift. If the problem persists, increase normal exposure slightly and warm the resin.
5. **Result check:** reprint and inspect the layers at 22 mm.

#### Example 2: Part Prints, But Holes Are Closed and Parts Are Brittle

**Observation:** A set of 3 mm holes prints at about 2.4 mm, edges look swollen and parts snap easily.

1. The oversize features and closed holes indicate overcure.
2. Print an exposure calibration at three lower exposures.
3. Select the lowest exposure that still gives layer bonding, and apply a small outline offset to correct remaining growth.
4. Reduce the post-cure time and confirm brittleness improves.
5. Re-measure the holes and verify the fit.

#### Example 3: Empty Build Plate

**Observation:** The plate is clean and a thin cured sheet lies on the film.

1. Nothing bonded to the plate, so the bottom layers failed.
2. Check the level, Z-zero and plate screws.
3. Clean the plate with solvent and dry it.
4. Warm the resin, and increase bottom exposure in small steps.
5. Remove the cured sheet from the film, filter the resin, and inspect the film before restarting.

**Key Points**

- Print success depends on adhesion exceeding peel force, suction and weight at every layer. Failures come from low adhesion, high pull forces or uncontrolled cure.
- Delamination usually points to under-exposure, high peel force, cold resin, film or light problems, or a sharp geometry change.
- Overcure enlarges features, closes small holes, increases brittleness and raises peel force, so the best exposure is the lowest value that bonds reliably.
- Plate adhesion failures come from levelling, plate condition, low bottom exposure, cold resin or large flat first layers.
- Film condition and cured debris in the vat are among the most common causes of repeated failure, so always clear and filter after a failed print.
- Suction cups, unsupported islands and weak supports cause mid-print failures that orientation, drain holes and better supports resolve.
- Diagnose systematically: classify the symptom, change one variable at a time and confirm with a small test print.
- Exposure calibration with a bracketed test is the most reliable way to resolve cure-related problems.
- Settings suggested here are starting points that vary by printer, resin and geometry, and the resin and printer documentation are the authoritative references.

**Conclusion**

Troubleshooting vat prints is a matter of finding which side of the adhesion-versus-pull balance failed. Observe where and how the print failed, match the pattern to its likely cause, and change one variable at a time while confirming with small tests. Reliable results come from calibrated exposure, a healthy film and clean vat, warm and well-mixed resin, sensible orientation and supports, and a record of what has worked. When a failure occurs, clearing debris and filtering the resin before restarting prevents the same failure from repeating.

**Related Topics**

- Orientation, supports and drain holes
- Exposure calibration and working curve measurement
- Hollowing, escape holes and trapped volumes
- Shrinkage, warpage and accuracy compensation
- FEP/nFEP film maintenance and replacement
- LCD and light source maintenance and uniformity testing
- Resin handling, skin sensitization and waste disposal
- Resin storage, shelf life and temperature management