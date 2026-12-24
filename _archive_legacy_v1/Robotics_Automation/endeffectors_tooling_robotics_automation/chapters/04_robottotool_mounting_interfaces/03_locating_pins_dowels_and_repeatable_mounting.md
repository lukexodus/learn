## Locating Pins, Dowels, and Repeatable Mounting


### Overview

A **locating pin** (or **dowel**) is a precision-ground cylindrical or shaped pin that fixes the relative position of two mating components. In robot-to-tool interfaces, pins take over the job that bolts cannot do: **location**. Bolts clamp; pins position. A bolt in a clearance hole can slip laterally by the full hole clearance the moment a transverse load exceeds friction, whereas a pin in a reamed hole holds position within a few micrometers.

**Repeatable mounting** is the ability to remove a tool and reinstall it so the tool center point (TCP) returns to the same position and orientation each time, within a defined tolerance. Repeatability is distinct from **accuracy**:

- **Accuracy**: how close the TCP is to its *nominal* (designed or calibrated) position.
- **Repeatability**: how closely the TCP returns to *the same* position over repeated installations.

A well-designed pin scheme delivers high repeatability, which lets a tool be swapped without re-teaching the TCP. Numeric values in this material (fits, tolerances, hardness, torque) are typical starting points, not universal requirements. [Unverified] Confirm every value against the applicable standard, the pin manufacturer's data, and the robot or tool changer documentation.

**Key Points**

- Pins locate; bolts clamp. Never rely on bolts in clearance holes for position.
- A centering pilot plus one dowel fully constrains an ISO 9409-1 style flange joint.
- Two tight round pins in a single pair of parts over-constrain the joint unless one is relieved (diamond) or spacing is exact.
- Repeatability is limited by pin-to-hole play, hole position error, wear, contamination, and clamping-induced distortion.

### Locating Principles

#### Degrees of Freedom

A rigid body has six degrees of freedom (three translations, three rotations). A **kinematic** or **exact-constraint** locating scheme constrains each degree exactly once. The classic **3-2-1** principle applies to a planar mounting:

| Feature | Degrees of Freedom Constrained | Count |
| --- | --- | --- |
| Mounting face (planar contact) | Translation along the face normal, two tilts | 3 |
| First locating feature (pilot or round pin) | Two in-plane translations | 2 |
| Second locating feature (diamond pin or slot) | Rotation about the face normal | 1 |

```mermaid
flowchart TD
    A[Six degrees of freedom] --> B[Mounting face<br/>constrains Z, Rx, Ry]
    A --> C[Round pin or pilot<br/>constrains X, Y]
    A --> D[Diamond pin or single dowel with pilot<br/>constrains Rz]
    B --> E[Exactly constrained joint]
    C --> E
    D --> E
    E --> F[Bolts clamp the located parts<br/>without adding location]
```

An **over-constrained** joint has redundant constraints. Small manufacturing errors then force the parts to distort or bind, which causes inconsistent preload, unpredictable seating, and wear. Exact constraint avoids this, while a controlled degree of over-constraint (for example, with tight-tolerance production and a compliant plate) is sometimes accepted in high-stiffness designs. [Speculation] The trade-off between exact constraint and stiffness depends on the size, material, and manufacturing capability of each application.

#### Location Versus Clamping

| Function | Provided By | Governed By |
| --- | --- | --- |
| Location (position and orientation) | Pins, pilots, keys, tapered locators | Fit tolerance, hole position tolerance, wear |
| Clamping (holding parts together) | Bolts, clamps, latches | Preload, friction, fastener grade |
| Load carrying (shear) | Friction plus pins (as a backup) | Preload, pin diameter, material |

Pins can carry shear as a **backup**, but they are not normally sized as the primary torque path in a preloaded flange joint. If the joint slips, pins can be overloaded quickly, so design the bolted joint to prevent slip and treat the pin as a locator. [Inference] The share of load carried by pins versus friction depends on the fit and preload and cannot be assumed without analysis or test.

### Pin Types

#### Cylindrical Dowel Pins

The standard locating pin. Ground, hardened steel cylinders with chamfered ends.

- **Hardened and ground**: commonly through-hardened alloy steel or stainless steel, with a fine ground surface finish.
- **Unhardened (soft) variants** exist for light-duty or non-critical location.
- **Standards**: common references include ISO 2338 (unhardened) and ISO 8734 (hardened), plus DIN and ASME equivalents. [Unverified] Confirm the current standard designation, tolerance class (for example m6 or h6), and hardness values before specifying.

#### Diamond (Relieved) Pins

A cylindrical pin with two opposed flats, so it contacts the hole only along one direction. Used as the **second pin** in a two-pin scheme:

- The round pin fixes X and Y.
- The diamond pin fixes rotation about the round pin, and its flats leave clearance perpendicular to the line joining the two pins so pin-spacing errors do not bind.

#### Spring (Roll) Pins

Slotted, tubular pins that compress on installation. They tolerate loose hole tolerances and are inexpensive but are **not suitable for precision location** because they deform and shift under load.

#### Taper Pins

Pins with a small taper (commonly 1:50 for standard taper pins, [Unverified] confirm against the applicable standard). Seating them in a matching reamed hole creates a wedge that removes clearance, offering high location accuracy and easy removal for blind or through holes. Requires taper reaming, which adds machining cost.

#### Shoulder and Stepped Pins

Pins with a larger head or shoulder that seats against a face, providing a defined insertion depth and a large bearing surface.

#### Expanding and Bushing-Retained Pins

Locating pins installed in **hardened bushings** (press-fit or slip-fit). The pin wears against the bushing rather than the parent plate, so worn parts can be replaced without re-machining the plate. Commonly used in production tooling and tool changers.

#### Ball-Lock and Quick-Release Pins

Pins with spring-loaded balls or latches for tool-free removal. Useful for manual tool swaps; they provide location less precisely than solid ground dowels unless the ball mechanism is designed to remove clearance.

#### Comparison

| Pin Type | Precision | Reusability | Typical Use |
| --- | --- | --- | --- |
| Cylindrical ground dowel | High | High | Primary locating pin |
| Diamond (relieved) pin | High | High | Second pin in a two-pin pair |
| Taper pin | Very high | Moderate | Backlash-free location |
| Spring (roll) pin | Low | Low | Non-critical alignment |
| Shoulder pin | High | High | Defined depth and bearing |
| Bushed pin | Very high | Very high (replaceable bushing) | Production and changer interfaces |
| Ball-lock pin | Medium | High | Manual quick tool swaps |

### Fits and Tolerances

The pin and its hole together form a **fit**. Common designations follow ISO 286 (hole-basis system).

| Configuration | Typical Fit | Behavior |
| --- | --- | --- |
| Pin pressed into the "fixed" part | H7 hole with p6 or n6 pin (interference/transition) | Permanent, no play |
| Pin sliding into the "mating" part | H7 hole with g6 or h6 pin (close clearance) | Hand assembly, small play |
| Precision repeatable location | H6/g5 or tighter | Very small play, higher cost |

[Unverified] The fits listed are commonly used examples. Select fits based on the required repeatability, part materials, temperature, and the pin manufacturer's recommendations.

**Play and its effect.** The maximum lateral play between pin and hole is the diametral clearance $c$:

$$c = D_{\text{hole,max}} - d_{\text{pin,min}}$$

For a single pin, the positional uncertainty is up to $\pm c/2$ in any radial direction. With a pilot already fixing X and Y, a single dowel at radius $r$ from the axis contributes angular uncertainty:

$$\delta\theta \approx \frac{c}{r}$$

**Example**

Compute the tolerance-limited clearance for a 6 mm dowel in an H7/g6 slip-fit hole. Assumed limit dimensions (illustrative, verify with ISO 286 tables):

- Hole H7: $D_{\text{hole,max}} = 6.012$ mm, $D_{\text{hole,min}} = 6.000$ mm
- Pin g6: $d_{\text{pin,max}} = 5.996$ mm, $d_{\text{pin,min}} = 5.988$ mm

$$c_{\text{max}} = 6.012 - 5.988 = 0.024 \text{ mm}$$



$$c_{\text{min}} = 6.000 - 5.996 = 0.004 \text{ mm}$$

**Output**

$$c \in [0.004,\ 0.024] \text{ mm}$$

With the dowel at $r = 25$ mm, the worst-case angular uncertainty from pin play is:

$$\delta\theta_{\text{max}} \approx \frac{0.024}{25} = 0.00096 \text{ rad} \approx 0.055^\circ$$

Moving the dowel outward to $r = 50$ mm halves this to about $0.028^\circ$. Larger pin-to-axis distance improves angular repeatability.

### Two-Pin Locating Scheme

The classic scheme uses a **round pin** and a **diamond pin** on a line through both pin centers.

- The **round pin** fixes the plate position (X and Y) at that point.
- The **diamond pin** prevents rotation about the round pin while allowing positional error in the direction perpendicular to its flats.
- The diamond pin's flats are oriented so that its **narrow axis lies along the line joining the pins**. Wait, correct orientation: the pin **contacts the hole across the line of centers' perpendicular direction**, meaning it constrains motion perpendicular to the line joining the pins (which is the rotation direction) and is relieved along the line joining the pins (which is the direction of spacing error).

Stated plainly: the diamond pin constrains movement **perpendicular** to the pin-to-pin line and is **relieved along** the pin-to-pin line.

**Diamond pin relief.** The flat width (the relieved dimension) must absorb the worst-case center-distance variation. A common design relation for the required relief clearance along the line of centers is:

$$c_{\text{relief}} \ge T_{\text{pin,spacing}} + T_{\text{hole,spacing}}$$

where $T_{\text{pin,spacing}}$ and $T_{\text{hole,spacing}}$ are the total tolerance bands on the center-to-center distance of the pins and of the holes respectively. [Inference] Designers also add margin for thermal effects and clearance; the exact rule varies between references.

**Angular error with two pins.** For pins separated by distance $S$ with lateral clearance $c$ at the diamond pin, the rotational play about the round pin is approximately:

$$\delta\theta \approx \frac{c}{S}$$

A wider pin spacing $S$ reduces angular play for the same clearance, which is why the pins are placed as far apart as practical.

**Example**

Two pins spaced $S = 100$ mm apart, diamond pin clearance $c = 0.02$ mm:

$$\delta\theta \approx \frac{0.02}{100} = 0.0002 \text{ rad} \approx 0.0115^\circ$$

**Output**

$$\delta\theta \approx 2\times10^{-4} \text{ rad} \;(\approx 0.0115^\circ)$$

### Pilot-Plus-Dowel Scheme (Flange Style)

Robot flanges such as ISO 9409-1 typically use a **centering pilot** (spigot or recess) plus **one dowel** instead of two pins:

- The **pilot** fixes X and Y in one feature and is inherently symmetric.
- A **single dowel** fixes rotation about the axis.
- The pilot must not also be tight-fit on its axial depth in a way that competes with the face contact. The mounting face, not the pilot shoulder, must seat.

This scheme is compact and tolerant of minor pattern errors because the pilot and dowel are far less likely to conflict than two independent pins. It is common where the interface is a circular flange.

**Key Points**

- Use a pilot plus one dowel for round flanges, or a round plus a diamond pin for rectangular or non-circular plates.
- Locate the dowel at the largest practical radius (or the pins at the largest practical spacing).
- Never add a second tight round dowel to a pilot-plus-dowel scheme.

### Hole Preparation and Machining

The quality of the hole is as important as the pin.

- **Reaming**: pins are installed into **reamed holes**, drilled undersize then finish-reamed to the fit tolerance. Use a reamer sized for the target tolerance class.
- **Co-machining**: for the tightest location, drill and ream the holes in both mating parts **in a single setup** or **assembled together** (also called "drilling in place" or "match reaming"), so hole positions align exactly.
- **CNC positional accuracy**: when holes are machined separately, the machine's positioning accuracy and datum consistency set the resulting alignment. Reference all features to the same datums.
- **Surface finish**: a smooth bore reduces wear and improves fit consistency.
- **Through versus blind holes**: through holes let the pin be driven out from behind. Blind holes need a **vent** (a small cross-drilled hole or a flat on the pin) so trapped air does not resist insertion. For blind holes, also consider a **tapped extraction hole** in the pin end.
- **Chamfers and lead-ins**: add a small chamfer at the hole mouth to prevent shaving and ease assembly.
- **Coatings**: protect pin holes from coating buildup. Mask them during anodizing or plating, or ream after coating. Coating in a bore can destroy the fit.

### Materials and Wear

| Item | Common Choice | Notes |
| --- | --- | --- |
| Dowel pin | Hardened alloy steel (for example, through-hardened), stainless steel | [Unverified] Hardness values (for example, around 60 HRC for some hardened pins) vary by standard and product |
| Bushing (for wear replacement) | Hardened steel (case or through-hardened) | Pressed into softer plate to give a hard, replaceable wear surface |
| Plate (softer part) | Aluminum, steel, stainless steel | Aluminum holes wear faster than steel, so bushings are recommended for repeated use |

**Wear mechanisms:**

- **Abrasive wear** from contamination (chips, dust, weld spatter) between pin and hole.
- **Fretting** under micro-motion and vibration.
- **Galling** in stainless-on-stainless pairings without lubrication.
- **Deformation** (brinelling) of soft plate holes under repeated loading or impact.

Wear increases play over time, which degrades repeatability. Inspect pins and holes periodically, and design the scheme so wearing parts (pins or bushings) are replaceable.

### Preload, Distortion, and Seating Order

Repeatable mounting depends on how the parts are brought together:

1. **Locate first, clamp second.** The pin and pilot engage, then the face seats, then bolts are tightened.
2. **Avoid forcing alignment with bolts.** If a bolt draws the parts into alignment, the joint is being over-constrained and will distort.
3. **Tighten in a star pattern and in stages** to keep the face seating evenly.
4. **Keep the mating faces clean and flat.** A chip or burr under the face tilts the tool and shifts the TCP even when pins are perfect.
5. **Use consistent torque.** Variations in preload can change how much the joint seats and can shift position slightly in flexible plates.

```mermaid
flowchart TD
    A[Clean faces, pilot, and holes] --> B[Engage pilot and dowel]
    B --> C[Seat the mounting face flat]
    C --> D[Hand-start all bolts]
    D --> E[Tighten in star pattern<br/>30%, 60%, 100% of torque]
    E --> F[Apply witness marks]
    F --> G[Verify TCP repeatability]
```

### Sources of Repeatability Error

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| Pin-to-hole clearance | Lateral or angular play | Tighter fit, larger pin spacing, taper pins |
| Hole position error | Misalignment and binding | Co-machine holes, control datum |
| Face flatness or burrs | Tilt and seating variation | Flatness control, cleaning, deburring |
| Pilot fit clearance | Concentricity error | Tight pilot fit, lead-in chamfer |
| Wear | Growing play over cycles | Hardened bushings, inspection, replacement |
| Contamination | Seating variation, accelerated wear | Covers, seals, cleaning, air blow-off |
| Thermal expansion | Position shift between materials | Match materials or design for known temperature range |
| Bolt preload variation | Elastic seating change | Torque control, torque wrenches |
| Elastic deflection under load | TCP offset when loaded | Stiffer plate, thicker sections |

For independent random error contributions, the combined repeatability can be estimated by root-sum-square:

$$\delta_{\text{total}} = \sqrt{\sum_{i=1}^{n} \delta_i^2}$$

Worst-case stacking adds absolute values and is more conservative. RSS assumes independence and can underestimate the risk if errors are correlated.

**Example**

Repeatability contributors at the TCP (mm): pin play 0.012, pilot play 0.010, face seating 0.008, wear allowance 0.006.

$$\delta_{\text{total}} = \sqrt{0.012^2 + 0.010^2 + 0.008^2 + 0.006^2} = \sqrt{0.000344} \approx 0.0185 \text{ mm}$$

**Output**

$$\delta_{\text{total (RSS)}} \approx 0.019 \text{ mm}$$

### Repeatable Mounting in Tool Changers

Automatic tool changers apply the same principles at a larger scale:

- A **master plate** on the robot and a **tool plate** on each tool mate through hardened locating features (pins and bushings, or tapered locators).
- **Locking mechanisms** (balls, pistons, or wedges) provide the clamping force that a bolted joint provides in a fixed mount.
- **Tapered or conical locators** engage first, pulling the parts into alignment as the lock engages, which gives high repeatability and tolerates approach misalignment.
- **Lock preload** creates the seating force, and the changer's rated repeatability is specified by the manufacturer. [Unverified] Typical published repeatability values vary by product and should be taken from the specific datasheet.
- **Contamination control**: seals and air purge keep locating features clean in dusty or welding environments.

### Alignment Verification and Calibration

To prove repeatability, measure the TCP over multiple remove-and-reinstall cycles.

**Method:**

1. Mount the tool and measure the TCP (touch probe, laser tracker, or calibrated fixture).
2. Remove and reinstall the tool.
3. Re-measure. Repeat for a statistically meaningful number of cycles.
4. Compute the mean and spread of the measured positions.

**Example: Repeatability statistics (Python)**

```python
import numpy as np

# TCP positions (mm) after 8 remove/reinstall cycles
cycles = np.array([
    [400.010, 150.006, 250.003],
    [400.014, 150.009, 250.001],
    [400.008, 150.004, 250.005],
    [400.016, 150.010, 250.002],
    [400.012, 150.007, 250.004],
    [400.009, 150.005, 250.003],
    [400.015, 150.008, 250.001],
    [400.011, 150.006, 250.004],
])

mean_pos = cycles.mean(axis=0)
radial_dev = np.linalg.norm(cycles - mean_pos, axis=1)

# Sample standard deviation (Bessel's correction)
sigma = radial_dev.std(ddof=1)

# ISO 9283-style repeatability radius: mean distance + 3 * sigma
repeatability = radial_dev.mean() + 3 * sigma

print("Mean TCP (mm):", np.round(mean_pos, 4))
print("Max radial deviation (mm):", np.round(radial_dev.max(), 4))
print("Radial sigma (mm):", np.round(sigma, 4))
print("Repeatability radius (mm):", np.round(repeatability, 4))
```

**Output**

Running the script on the data above prints the exact values. Approximate results, given as hand-rounded estimates: mean TCP near `[400.0119, 150.0069, 250.0029]` and a maximum radial deviation of a few micrometers.

[Unverified] The repeatability formula shown (mean plus three standard deviations) follows the style used for robot pose repeatability in ISO 9283, but the exact definition, sample size, and measurement procedure should be confirmed against the current edition of the standard before reporting results.

### Design Guidelines Summary

| Guideline | Rationale |
| --- | --- |
| Use exact constraint (3-2-1) | Avoids binding and preload distortion |
| Place pins as far apart as practical | Reduces angular error from a given clearance |
| Use a pilot plus one dowel on round flanges | Compact, tolerant, standard practice |
| Use round plus diamond pin on non-circular plates | Prevents over-constraint |
| Co-machine mating holes when precision matters | Eliminates hole-position stack-up |
| Add hardened bushings on softer plates | Replaceable wear surfaces |
| Provide vents for blind holes | Avoids trapped air and hard insertion |
| Mask or re-ream after coating | Preserves the fit |
| Locate first, clamp second | Preserves the intended constraint sequence |
| Verify with measured TCP repeatability | Confirms the design in practice |

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Using two tight round pins | Binding, distorted seating | Make one a diamond pin |
| Relying on clearance-hole bolts to align | Position shift under load | Add pilot and dowel |
| Pins seated against a shoulder instead of letting the face seat | Tilt, poor repeatability | Ensure the mounting face is the seating surface |
| Press-fitting pins into soft aluminum without bushings | Hole wear, loosened fit | Use hardened bushings |
| Blind hole without a vent | Pin cannot seat, air pressure | Add vent or flat |
| Drilling holes only, without reaming | Loose, inconsistent fit | Ream to tolerance |
| Ignoring contamination | Accelerated wear, shifting TCP | Add covers, purge, cleaning routine |
| Not updating TCP after pin or bushing replacement | Position error | Re-verify TCP after any locating component change |

**Conclusion**

Locating pins and dowels provide the positional accuracy that bolted joints alone cannot. A well-designed repeatable mount constrains each degree of freedom exactly once, using the mounting face for three, a pilot or round pin for two, and a single dowel or diamond pin for the last. Repeatability is then governed by fit tolerance, hole position quality, pin spacing, cleanliness, seating procedure, and wear management. Verifying the result through measured TCP repeatability across repeated installations closes the loop between design intent and real performance.

**Related Topics**

- ISO 9409-1 mounting flange standards
- Adapter plate design and alignment features
- Kinematic couplings and exact-constraint design
- Robot tool changers: master and tool plate locating mechanisms
- ISO 286 limits and fits for pins and holes
- GD&T for locating features (position, runout, flatness)
- Hardened bushings and wear-compensating designs
- TCP calibration and repeatability measurement (ISO 9283)
- Contamination control and sealing of tool interfaces
- Thermal effects on repeatable location