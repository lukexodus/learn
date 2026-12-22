## Fastener Selection, Preload, and Thread Locking


Fasteners are the most common load-carrying and position-holding elements in end-effectors and tooling. They attach the tool changer to the robot flange, the gripper body to the adapter plate, the jaws to the slides, and the sensors, nozzles, and cups to the frame. A bolted joint works by clamping members together with a tensile force called preload. The preload, not the bolt's shear strength, carries most of the external load, and it is what keeps the joint from slipping, separating, loosening, or fatiguing. Thread locking is the set of methods (chemical, mechanical, and geometric) used to keep that preload from decaying under vibration, shock, and cyclic motion. In robotic tooling, every pick and place cycle imposes acceleration, inertial, and impact loads, so fastener choices need to be made deliberately.

**Key Points**

- Preload is the primary design variable of a bolted joint. A bolt tightened to a suitable fraction of its proof load keeps the joint clamped, limits the fatigue load on the bolt, and resists loosening.
- Only a fraction of an external load reaches the bolt. The rest relieves clamp force, according to the joint stiffness ratio.
- Torque is an indirect, scattered way to set preload. The scatter from friction is commonly $\pm 25\%$ or more with typical lubrication and surface conditions [Approximate].
- Self-loosening is mostly caused by transverse slip of the joint under cyclic loading, and the best defense is sufficient preload plus a joint that does not slip.
- Locking devices supplement preload. They do not replace it.
- Material grades, torque values, and coefficients in this reference are representative. Confirm against the fastener supplier's data, the applicable standard, and a test on the real joint.

---

### 1. Why Fastener Design Matters for End-Effectors

| Tooling Joint | Typical Loads | Principal Concern |
| --- | --- | --- |
| Robot flange to tool-changer master plate | Moment, shear, inertia from the whole tool | Moment capacity, dowel-carried position, fatigue |
| Adapter plate to gripper body | Gripper reaction, process loads | Joint separation, shear slip |
| Jaw or finger to slide carriage | Grip force, acceleration, impacts | Loosening, fretting, pad position |
| Vacuum cup or fitting to manifold | Light tension, vibration | Stripped threads in soft material, thread sealing |
| Sensor, camera, or force-torque sensor mount | Small loads, stringent stability | Position drift, preload relaxation |
| Wear pad or replaceable insert | Impact, thermal cycling | Embedment, loosening, tool access |
| Frame or boom structure | Bending, torsion | Stiffness, thermal mismatch, fatigue |

Key tooling-specific factors:

- **Weight:** Mass at the end of the arm reduces payload, so aluminum and titanium fasteners and low-profile heads are attractive but have trade-offs in strength and galling.
- **Soft parent materials:** Aluminum, magnesium, and polymers are common in tooling. Tapped holes in them strip easily and relax under load.
- **Cyclic duty:** Millions of accelerations produce fatigue and loosening that a static calculation misses.
- **Serviceability:** Pads, jaws, and nozzles are replaced often, so reusability and repeated assembly of threads matters.
- **Cleanliness and environment:** Food, medical, and cleanroom tooling restricts coatings, lubricants, and thread-locking chemicals. Washdown environments drive corrosion resistance.
- **Position versus clamping:** Dowels or fitted features should set location. Screws should clamp.

---

### 2. Thread Geometry and Standards

#### 2.1 Thread Forms and Key Dimensions

The ISO metric thread has a 60° flank angle. For an external thread of nominal diameter $d$ and pitch $P$:

| Quantity | Approximate Relation |
| --- | --- |
| Basic pitch diameter | $d_2 = d - 0.6495P$ |
| Minor diameter (external) | $d_3 = d - 1.2269P$ |
| Tensile stress area | $A_s = \dfrac{\pi}{4}\left(\dfrac{d_2 + d_3}{2}\right)^2$ |

Representative coarse-thread values (ISO 898-1 and ISO 724 give the governing numbers; the table values are rounded):

| Size | Pitch (mm) | Tensile Stress Area $A_s$ (mm²) | Tapping Drill (mm) | Typical Clearance Hole, Medium Fit (mm) |
| --- | --- | --- | --- | --- |
| M3 | 0.5 | 5.03 | 2.5 | 3.4 |
| M4 | 0.7 | 8.78 | 3.3 | 4.5 |
| M5 | 0.8 | 14.2 | 4.2 | 5.5 |
| M6 | 1.0 | 20.1 | 5.0 | 6.6 |
| M8 | 1.25 | 36.6 | 6.8 | 9.0 |
| M10 | 1.5 | 58.0 | 8.5 | 11.0 |
| M12 | 1.75 | 84.3 | 10.2 | 13.5 |
| M16 | 2.0 | 157 | 14.0 | 17.5 |

Clearance hole sizes follow ISO 273 (fine, medium, and coarse series).

#### 2.2 Coarse versus Fine Pitch

| Property | Coarse Thread | Fine Thread |
| --- | --- | --- |
| Stress area | Smaller | Larger (slightly higher tensile capacity) |
| Thread stripping in soft material | More resistant (deeper thread) | Less resistant |
| Self-loosening tendency | Higher (larger helix angle) | Lower |
| Adjustment resolution | Coarser | Finer |
| Damage tolerance, cross-threading | Better | Worse |
| Availability | Excellent | Limited |

Coarse threads are the default in tooling, especially in aluminum. Fine threads are used for fine adjustments or thin walls.

#### 2.3 Head and Drive Styles

| Style | Strengths | Limitations in Tooling |
| --- | --- | --- |
| Socket head cap screw (ISO 4762 / DIN 912) | High preload, compact head, standard in tooling | Needs counterbore, can strip hex in repeated use |
| Low-head cap screw (DIN 7984) | Low profile | Lower head-bearing and drive capacity |
| Button head (ISO 7380) | Smooth profile, fewer snag points | Lower preload capability, small drive |
| Countersunk (ISO 10642) | Flush surface | Reduced clamping efficiency, centering on the cone |
| Hex head (ISO 4014 / 4017) | High torque capacity, wrench access | Larger head footprint |
| Flange screw | Larger bearing area, no washer | Marks surface, limited stack control |
| Shoulder screw (ISO 7379) | Precision pivot or guide | Not a clamping screw |
| Set (grub) screw | Positioning, retention on shafts | Low clamp, marks the part |
| Thumb screw, knob, quick-release pin | Tool-free changeover | Not suitable for high preload |

Stripped or rounded drives are a common maintenance failure. Use the correct driver and replace worn drivers.

---

### 3. Material, Strength Class, and Coatings

#### 3.1 Property Classes (ISO 898-1)

Steel bolts are labeled by a class "X.Y": the nominal ultimate tensile strength is $X \times 100$ MPa, and the yield (or 0.2% proof) strength is $X \times Y \times 10$ MPa.

| Class | Ultimate $R_m$ (MPa) | Yield / Proof $R_{p0.2}$ (MPa) | Typical Use |
| --- | --- | --- | --- |
| 4.6 | 400 | 240 | Non-critical, low load |
| 8.8 | 800 | 640 | Standard structural fasteners |
| 10.9 | 1000 | 900 | High strength, standard for tooling |
| 12.9 | 1200 | 1080 | Socket head cap screws, highest common class |

Alloy-steel socket head cap screws commonly supplied to class 12.9 have limited ductility and can be sensitive to hydrogen embrittlement if plated improperly (see Section 3.3). In North American practice, SAE J429 grades 5 and 8 and ASTM A574 (socket head cap screws) are widely used.

#### 3.2 Material Comparison

| Material | Strength | Corrosion Behavior | Notes for Tooling |
| --- | --- | --- | --- |
| Alloy steel (12.9) | Very high | Poor without a coating | Default for cap screws, black oxide or zinc-flake coated |
| Zinc-plated steel | High | Moderate | Hydrogen embrittlement risk at high strength unless baked [see 3.3] |
| Stainless A2 (304 type) | Class 70: 700 MPa ultimate, 450 MPa yield | Good | Lower preload capacity, galling |
| Stainless A4 (316 type) | Class 70 | Better in chlorides | Food and washdown environments |
| Stainless 80 | 800 MPa ultimate, 600 MPa yield | Good | Higher strength option |
| Titanium (Ti-6Al-4V) | ~900–1000 MPa | Excellent | Weight savings, low CTE, galling and cost |
| Aluminum screws | Low | Moderate | Lightweight non-critical use only |
| Brass, bronze | Low | Good, non-magnetic | Electrical and non-magnetic needs |
| Nylon and polymer | Very low | Excellent | Insulation, light fastening only |

#### 3.3 Coatings and Embrittlement

| Coating | Function | Considerations |
| --- | --- | --- |
| Black oxide | Mild corrosion resistance, no thickness change | Needs oil, low protection |
| Zinc plating | Corrosion resistance | Friction varies, embrittlement risk on high-strength steel |
| Zinc-flake (non-electrolytic) | High corrosion resistance, no hydrogen introduced during coating | Friction is set by the coating system |
| Phosphate and oil | Retains lubricant | Typical for industrial fasteners |
| Passivation (stainless) | Restores the oxide layer | Cleaning process, no lubricity |
| Dry-film lubricant | Controlled friction | Limited reuse |

**Hydrogen embrittlement:** High-strength steels (generally hardness above roughly 320 HV, or class 10.9 and above) can crack under sustained tensile stress when hydrogen is absorbed during electroplating or pickling. Baking after plating, or choosing non-electrolytic coatings, mitigates this. Specific limits are set by the governing standards and the coating supplier.

#### 3.4 Galvanic and Galling Considerations

- **Galvanic corrosion:** Steel fasteners in aluminum can corrode in moist or chloride-laden environments. Coatings, isolating washers, or sealants reduce the risk. Stainless steel in aluminum is generally acceptable because stainless is closer to aluminum in the galvanic series than carbon steel is, but this depends on the environment.
- **Galling (cold welding of threads):** Stainless steel and titanium threads can seize during tightening. Use anti-seize compound, different grades for nut and bolt, lower tightening speed, and clean threads. Anti-seize changes the friction coefficient and therefore the torque-preload relation (Section 5).

---

### 4. Joint Mechanics

#### 4.1 The Joint as Two Springs

When a bolt is tightened, the bolt stretches and the clamped members compress. The bolt acts as a tension spring and the members as a compression spring, loaded by the same force:

$$k_b = \frac{A_b E_b}{L_{eff,b}}, \qquad k_m = \frac{A_m E_m}{L_{eff,m}}$$

For a stack of segments in series, $1/k = \sum_i 1/k_i$. The bolt stiffness combines the shank, the threaded portion, and the head and nut. The clamped-member stiffness is estimated with a pressure-cone (frustum) model: the compressed region around the bolt is treated as a truncated cone with a half-angle $\approx 30^{\circ}$ in the classical model (Shigley, VDI 2230). The effective area $A_m$ is larger than the head bearing area, so $k_m$ is typically greater than $k_b$ (by a factor of two to several times in steel joints).

#### 4.2 Joint Constant and the Load Factor

The joint constant, or stiffness ratio, is:

$$C = \frac{k_b}{k_b + k_m}$$

When an external axial tensile load $P_e$ is applied, the bolt force and the clamp force become:

$$F_b = F_i + C\,P_e, \qquad F_m = F_i - (1 - C)\,P_e$$

where $F_i$ is the initial preload. Only the fraction $C$ of the external load increases the bolt tension, and the fraction $(1-C)$ unloads the clamped members. Separation begins when $F_m = 0$:

$$P_{sep} = \frac{F_i}{1 - C}$$

**Example**

A steel M8 class 12.9 screw clamps two aluminum plates (assumed stiffnesses for illustration: $k_b = 4.0\times10^5$ N/mm, $k_m = 8.0\times10^5$ N/mm). The preload is $F_i = 18$ kN and the external tensile load is $P_e = 6$ kN.

$$C = \frac{4.0}{4.0 + 8.0} = 0.333$$



$$F_b = 18 + 0.333\times6 = 20.0\ \text{kN}, \qquad F_m = 18 - 0.667\times6 = 14.0\ \text{kN}$$



$$P_{sep} = \frac{18}{0.667} = 27\ \text{kN}$$

The bolt sees only 2 kN of the 6 kN external load. The joint does not separate until the external load reaches about 27 kN, which is 4.5 times the working load.

**Key Points**

- A higher preload raises the separation load and reduces the fraction of the load cycle the bolt sees when the clamped members stay compressed.
- A soft joint (low $k_m$ relative to $k_b$, as with gaskets or polymer members) makes $C$ larger, so more of the external load goes into the bolt and fatigue becomes worse.
- A stiffer clamped stack (thicker, harder members, washers under the head) lowers $C$.

#### 4.3 Load Introduction and Fatigue

Load applied at the bolt axis is the simple case. Load introduced away from the bolt axis (prying) or at an interface plane that is not at the member boundaries produces a lower effective load factor. Detailed treatments are given in VDI 2230.

For fatigue, the bolt sees an alternating stress amplitude due only to the cyclic part of the external load:

$$\sigma_a = \frac{C\,\left(P_{e,max} - P_{e,min}\right)}{2A_s}$$

A high preload does not reduce this amplitude directly (the amplitude is set by $C$ and the load range), but it keeps the joint closed so the load goes through the joint stiffness model. A threaded bolt's fatigue endurance is typically a small fraction of its static strength because of stress concentrations at the thread root and the head-to-shank fillet [Approximate]. Rolled threads, adequate fillet radii, and appropriate preload extend life.

#### 4.4 Shear Loads: Friction Grip versus Bearing

Transverse loads are carried in one of two ways:

- **Friction grip (slip-critical):** The clamp force times the friction coefficient between members resists the load. The slip resistance is:

$$F_{slip} = \mu_s\,n_s\,F_m$$

where $\mu_s$ is the interface static friction coefficient and $n_s$ is the number of friction interfaces. Typical $\mu_s$ values for clean machined steel and aluminum interfaces range from about 0.1 to 0.3 [Approximate; strongly dependent on surface finish, lubrication, and contamination].

- **Bearing (shear and bearing on a fitted feature):** A fitted dowel or shoulder bolt carries the load in shear. The bolt shear capacity is approximately $A_s \tau_{allow}$ with $\tau_{allow} \approx 0.6\,R_{p0.2}$ in a conservative design rule, and the hole bearing capacity is set by the member's bearing strength.

**Design rule:** Use dowels or fitted features for location and shear, and bolts for clamping. Never rely on the threaded portion of a bolt in shear when a dowel is practical.

---

### 5. Preload and Tightening

#### 5.1 Selecting the Preload Target

Preload is usually specified as a fraction of the bolt's proof or yield load:

$$F_{proof} = A_s\,R_{p0.2}$$

| Joint Type | Typical Preload Target as a Fraction of $F_{proof}$ |
| --- | --- |
| Permanent joint | 0.75 – 0.90 |
| Reusable or serviced joint | 0.60 – 0.75 |
| Gasketed or soft-member joint | Limited by member crushing and gasket specification |

These are typical industry ranges [Approximate]. The upper limit is also constrained by the combined tensile and torsional stress during tightening (Section 5.4) and by the clamped member's bearing strength under the head.

**Example**

M6 class 12.9 socket head cap screw, $A_s = 20.1$ mm², $R_{p0.2} = 1080$ MPa:

$$F_{proof} = 20.1\times1080 = 21.7\ \text{kN}$$

A reusable joint at 70% gives $F_i \approx 15.2$ kN.

#### 5.2 Member Bearing Stress

The pressure under the bolt head or nut must be less than the bearing strength of the clamped member, otherwise the member embeds or creeps and the preload decays.

$$p = \frac{F_i}{A_{bearing}}, \qquad A_{bearing} = \frac{\pi}{4}\left(d_{w}^2 - d_h^2\right)$$

where $d_w$ is the outer bearing diameter of the head (or washer) and $d_h$ is the clearance hole diameter.

**Example**

An M6 cap screw (head bearing diameter ≈ 10 mm) in a 6.6 mm hole clamping aluminum 6061-T6 (yield about 240 MPa [Approximate]) at $F_i = 15.2$ kN:

$$A_{bearing} = \frac{\pi}{4}\left(10^2 - 6.6^2\right) = 44.0\ \text{mm}^2, \qquad p = \frac{15200}{44.0} = 345\ \text{MPa}$$

The pressure exceeds the yield strength of the aluminum, so the head would embed in the plate. Options include a hardened steel washer (a larger bearing diameter, such as 12–14 mm), a flange screw, a lower preload, or a steel insert.

#### 5.3 Torque–Tension Relationship

The commonly used simplified (short-form) relation is:

$$T = K\,F_i\,d$$

where $T$ is the tightening torque, $d$ is the nominal diameter, and $K$ is the "nut factor." Typical $K$ values [Approximate; they vary strongly with surface, coating, lubricant, and thread condition]:

| Condition | Typical $K$ |
| --- | --- |
| Dry, plain steel | 0.20 – 0.30 |
| Black oxide with light oil | 0.15 – 0.20 |
| Zinc plated | 0.18 – 0.25 |
| Lubricated (oil or grease) | 0.12 – 0.18 |
| Anti-seize compound (copper or nickel based) | 0.10 – 0.15 |
| Dry-film or wax-coated | 0.08 – 0.12 |
| Stainless on stainless, dry | 0.25 – 0.35 or galling |

A more detailed form divides the torque into three parts:

$$T = F_i\left[\frac{P}{2\pi} + \frac{\mu_t\,d_2}{2\cos\beta} + \frac{\mu_b\,D_b}{2}\right]$$

where $P$ is the pitch, $\mu_t$ is the thread friction coefficient, $\beta$ is the flank half-angle ($30^{\circ}$), $d_2$ is the pitch diameter, $\mu_b$ is the under-head friction coefficient, and $D_b$ is the effective under-head bearing diameter. A typical distribution of input torque for friction coefficients near 0.12–0.15 [Approximate]:

| Torque Component | Share of Input Torque |
| --- | --- |
| Producing bolt tension | ~10% |
| Thread friction | ~30–40% |
| Under-head or nut-face friction | ~50–60% |

This is why small changes in friction (lubricant, surface finish, reuse, burrs, or contamination) change the preload substantially for the same torque.

**Example**

M6 cap screw, target $F_i = 15$ kN, lubricated with $K = 0.15$:

$$T = 0.15 \times 15{,}000\ \text{N}\times0.006\ \text{m} = 13.5\ \text{N·m}$$

With $K$ ranging from 0.12 to 0.20 (a plausible spread within a "lubricated" category), the same torque gives:

$$F_i = \frac{T}{K d} = \frac{13.5}{K\times0.006} \;\Rightarrow\; 18.8\ \text{kN at } K = 0.12, \qquad 11.3\ \text{kN at } K = 0.20$$

The preload range is roughly $\pm 25\%$ around the target. The upper value approaches $F_{proof}$ (21.7 kN), so the torque chosen must keep the worst-case preload inside the allowable range.

**Torque tightening accuracy guide** (VDI 2230 tightening-factor concept, $\alpha_A = F_{i,max}/F_{i,min}$) [Approximate]:

| Method | Typical Scatter in Preload |
| --- | --- |
| Impact wrench or uncontrolled tightening | $\pm 40$–$60\%$ (or more) |
| Manual torque wrench | $\pm 25\%$ |
| Precision electronic torque wrench or torque-controlled tool | $\pm 10$–$15\%$ |
| Angle-controlled (torque plus angle) | $\pm 8$–$12\%$ (higher if tightening into yield) |
| Bolt elongation measured (ultrasonic or micrometer) | $\pm 3$–$5\%$ |
| Direct tension indicator, or hydraulic tensioner | Application-dependent |

#### 5.4 Combined Stress During Tightening

While tightening, the bolt is under tension and torsion together. The equivalent (von Mises) stress is:

$$\sigma_{eq} = \sqrt{\sigma^2 + 3\tau^2}, \qquad \sigma = \frac{F_i}{A_s}, \qquad \tau = \frac{16\,T_{thread}}{\pi d_s^3}$$

where $T_{thread}$ is the portion of torque transmitted through the threads and $d_s$ is an effective stress diameter. VDI 2230 allows for the reduction of the allowable tensile stress due to the torsion, which is why an assembly tightened to 90% of yield by torque control reaches yield in the thread section while the bolt is turning, even though the preload alone is below yield. After the tool is released, the torsion relaxes in part, and the residual tension is the preload.

#### 5.5 Preload Loss Mechanisms

| Mechanism | Description | Mitigation |
| --- | --- | --- |
| Embedding (settlement) | Surface roughness and coatings flatten under load, typically losing a few micrometres per interface | Fewer interfaces, hard flat washers, re-torque after run-in [Approximate] |
| Relaxation and creep | Gasket, polymer, and soft-metal members creep under load, increasing at higher temperature | Metal members, steel inserts, spring washers, compression limiters |
| Thermal effects | Differential expansion between bolt and members changes preload | Matched materials, springs (see Section 8) |
| Self-loosening | Transverse slip and rotation (Section 6) | Higher preload, locking devices, stiffer joints |
| Yielding | Tension and torsion exceed the bolt yield | Controlled tightening, proper strength class |
| Hydrogen or stress-corrosion cracking | Delayed fracture | Coating selection, material control |
| Fretting and wear | Reciprocating micro-motion at interfaces | Increase preload, add dowels |

The typical embedding loss is estimated by:

$$\Delta F_{emb} = \frac{f_Z}{\delta_b + \delta_m}, \qquad \delta_b = \frac{1}{k_b},\ \delta_m = \frac{1}{k_m}$$

where $f_Z$ is the total embedding amount (VDI 2230 tabulates guide values by surface roughness and number of interfaces).

**Example**

With $k_b = 4.0\times10^5$ N/mm and $k_m = 8.0\times10^5$ N/mm, then $\delta_b + \delta_m = 2.5\times10^{-6} + 1.25\times10^{-6} = 3.75\times10^{-6}$ mm/N. For $f_Z = 0.008$ mm (an illustrative figure):

$$\Delta F_{emb} = \frac{0.008}{3.75\times10^{-6}} = 2.1\ \text{kN}$$

This is a significant part of a 15 kN preload, which explains why short, stiff joints relax more in absolute terms than long, flexible ones, and why preload that is held by a longer, thinner bolt is more stable.

**Key Points**

- A longer grip length (a more flexible bolt) retains preload better after embedding, because the bolt strain change is a smaller fraction of its total elongation.
- Reduce the number of interfaces (shims, washers, coatings) to reduce embedding.

#### 5.6 Tightening Procedure

```mermaid
flowchart TD
    A["Clean threads and bearing faces; check thread condition"] --> B["Apply specified lubricant or locking compound"]
    B --> C["Hand-start fastener; confirm no cross-threading"]
    C --> D["Snug all fasteners at about 20-30% of target torque"]
    D --> E["Tighten in a star or cross pattern at about 60% of target"]
    E --> F["Final pass at 100% of target torque, then repeat the sequence"]
    F --> G{"Joint critical?"}
    G -- "Yes" --> H["Mark, record torque, and re-check after run-in cycles"]
    G -- "No" --> I["Torque stripe or paint mark for visual inspection"]
    H --> J["Release for service"]
    I --> J
```

Practical points:

- Tighten in a cross pattern for circular and rectangular patterns so the plate seats evenly.
- Use a calibrated torque tool, apply torque smoothly, and note that dynamic (running) torque measurements differ from the static breakaway torque.
- Wait for adhesive to cure before loading when chemical locking is used.
- The torque values on supplier tables are valid for the stated friction conditions only. A different lubricant or coating requires a recalculation or a calibration with a bolt-load washer or load cell.

#### 5.7 Reference Tightening Torques (Illustrative)

Values for ISO metric coarse-thread socket head cap screws, class 12.9, lightly oiled ($K\approx0.14$), assuming preload near 70% of proof load [Approximate; not a substitute for supplier data or for calculation on the actual joint]:

| Size | Proof Load $F_{proof}$ (kN) | Target $F_i$ at 70% (kN) | Torque (N·m) |
| --- | --- | --- | --- |
| M4 | 9.5 | 6.6 | 3.7 |
| M5 | 15.3 | 10.7 | 7.5 |
| M6 | 21.7 | 15.2 | 12.8 |
| M8 | 39.5 | 27.7 | 31 |
| M10 | 62.6 | 43.8 | 61 |
| M12 | 91.0 | 63.7 | 107 |

Reduce torque for soft parent materials. In aluminum or polymer parts the member bearing strength or the thread-stripping strength usually limits the preload before the bolt does.

---

### 6. Self-Loosening and Thread Locking

#### 6.1 Why Fasteners Loosen

Loosening has two broad categories:

- **Non-rotational loss:** Preload decays without the nut turning (embedding, relaxation, creep, thermal effects).
- **Rotational loosening:** The nut or bolt actually rotates backward. The dominant cause, shown by Junker's transverse-vibration tests, is cyclic transverse (sideways) slip of the joint, which reduces the friction under the head and in the threads for part of each cycle so that the stored thread-elastic energy can turn the fastener backward. Other causes are shock and impact, and large cyclic bending of the bolt.

The helix angle of the thread $\lambda$ satisfies:

$$\tan\lambda = \frac{P}{\pi d_2}$$

A fastener is self-locking against pure axial loading when the thread friction angle exceeds the helix angle, that is $\mu_t' > \tan\lambda$ (with $\mu_t' = \mu_t/\cos\beta$). Standard threads meet this. The self-locking condition is only valid when friction is fully active, and transverse slip temporarily removes it.

**Key Points**

- Sufficient preload and no transverse slip are the first line of defense. A bolt does not loosen if the joint does not slip.
- Prevent slip with dowels, shear keys, higher preload, rougher interfaces, and stiffer joints.
- Longer, more elastic bolts are more resistant to loosening than short, stiff ones.
- Axially loaded joints with high preload rarely loosen on their own. Vibration plus transverse motion is the real threat.

#### 6.2 Locking Method Comparison

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Anaerobic thread-locking adhesive (e.g., low, medium, high strength grades) | Cures between metal threads without air, fills gaps and bonds threads | Vibration resistant, seals, widely used | Needs clean metal (activator on inactive surfaces), temperature limits, slow cure at low temperature, not for plastics [Approximate] |
| Pre-applied dry-patch coating | Microencapsulated adhesive or patch applied to threads | Fast, no mess, consistent | Limited reuse |
| Nylon patch or nylon insert (nyloc) nut | Polymer deforms against mating threads, providing prevailing torque | Reusable several times, simple | Temperature limit about 120 °C [Approximate], less effective at high temperature |
| All-metal prevailing-torque nut or distorted-thread | Deformed nut or thread provides friction | High-temperature | Wear on repeated use |
| Wedge-locking washer (e.g., pairs with cam faces) | Cam angle exceeds the thread helix angle, so loosening must lift the joint | Strong vibration resistance when specified correctly | Only works with correct hardness, flat surfaces, and specified fastener class |
| Serrated or ribbed flange | Teeth bite into the mating surface | No extra part | Damages the finish and coating, needs adequate surface hardness |
| Split lock washer | Spring action and edge bite | Cheap and common | Little or no proven resistance to vibration loosening on standard hardened joints; commonly considered ineffective [Approximate summary of literature] |
| Flat washer | Distributes load | Protects soft members, raises bearing area | No locking function by itself |
| Safety wire (lockwire) | Mechanical tie prevents rotation | Positive, visible, high reliability | Labor, access, requires drilled heads or holes |
| Castle nut and cotter pin | Mechanical block against rotation | Positive retention | Limited preload adjustment, coarse increments |
| Tab washer, lock plate | Bent tab against flat | Positive | One-time use |
| Jam (double) nut | Two nuts lock each other | Simple | Method and nut order need care (thin nut position and tightening sequence), less reliable than modern alternatives |
| Spring washer sets (Belleville) | Add elasticity | Maintain preload through relaxation and thermal change | Not rotation locks by themselves, need correct stack design |
| Thread-deformation (staking, peening) | Mechanical deformation | Permanent | Not serviceable |
| Safety-cable or retainer clips | Secondary retention | Prevents loss of the part | Does not maintain preload |

#### 6.3 Anaerobic Thread-Locking Adhesives

An anaerobic adhesive cures in the absence of oxygen and in the presence of metal ions. It is widely used in tooling because it fills the thread clearances, seals against fluids, and resists vibration.

| Grade Category | Typical Application | Removal |
| --- | --- | --- |
| Low strength (often purple) | Small screws (up to about M6), adjustment screws | Hand tools |
| Medium strength (often blue) | General serviceable fasteners | Hand tools |
| High strength (often red) | Permanent assemblies, studs | Heat (often about 250 °C locally, per the manufacturer's data) and tools |
| Wicking grade | Applied to assembled fasteners, seals porosity | Per the manufacturer's data |

Color codes are conventions and are not universal. Always follow the product's technical data sheet.

Application guidelines:

1. Clean and degrease the threads. Oil contamination reduces strength unless the product is rated for oily surfaces.
2. Use an activator or primer on inactive surfaces (zinc, cadmium, stainless, anodized aluminum, titanium) if the data sheet requires it.
3. Apply the product to the engagement thread length, to the bolt for through holes or to the hole for blind holes (avoiding hydraulic lock).
4. Assemble within the working time and torque to the specified value.
5. Allow the full cure time before loading. Cure is slower at low temperature and on inactive metals.
6. Check the gap-fill and temperature range for the grade and thread size.

Cautions:

- The compound changes the thread friction, hence the torque–preload relation. Data sheets and standards list torque corrections, and a calibration with a load cell gives the best result.
- Chemical incompatibility with some polymers (stress cracking in thermoplastics such as polycarbonate or ABS) can crack plastic parts.
- Do not apply to cleanroom or food-contact joints unless the product is rated for that use.
- Dispose of expired or contaminated compound.

#### 6.4 Pre-Applied and Patch Systems

Pre-applied microencapsulated compounds and nylon patches give consistent, mess-free results and are common on purchased fasteners. They are reusable only to a limited extent, since the adhesive or patch is consumed by the first assembly and removal.

#### 6.5 Wedge-Locking Washers

A wedge-locking washer pair has matching cam faces on the facing sides and serrations on the outer sides. The cam rise per rotation is larger than the thread pitch, so a loosening rotation must stretch the bolt. These washers resist transverse-vibration loosening in published testing (the Junker test), but they require correct installation: the cam faces mating, hardness compatible with the joint, and the washers not flattened by an overly stiff joint [Approximate].

#### 6.6 Prevailing-Torque Nuts and Inserts

A prevailing-torque device (nylon-insert nut, all-metal elliptical-offset nut, thread-forming locking nut) creates running friction independent of clamp force. ISO 2320 and related standards define prevailing torque values for all-metal and nylon-insert nuts. Note that:

- Prevailing torque must be added to the assembly torque to reach the required preload if the installation torque is specified as a total.
- Prevailing torque decreases with repeated use, and every standard limits the number of re-uses.
- The nylon portion cannot be used above its temperature rating.

#### 6.7 Mechanical Locking and Positive Retention

When failure of the fastener would be unsafe (for example the gripper payload falling onto a person or a machine), a positive mechanism is added:

- Safety wire or cable between adjacent screw heads.
- Tab washers or lock plates.
- Cotter pins and castle nuts for pivot pins and clevis pins.
- Retaining rings (circlips) and shoulder bolts for pivots.
- Redundant fasteners in safety-critical joints (for instance, a secondary retention strap on a heavy tool).
- Visual indicators (torque stripe) so a loosening can be detected on inspection.

**Selection guide:**

| Situation | Suggested Approach |
| --- | --- |
| General, serviceable tooling | Adequate preload plus medium-strength anaerobic adhesive |
| Small adjustment screws | Low-strength adhesive or nylon-patch screws |
| High-vibration or shock joints | Preload with dowels, plus wedge-locking washers or adhesive |
| High-temperature (above approximately 120 °C) | All-metal locking devices, high-temperature rated compounds |
| Food and pharma | Approved fasteners and adhesives, safety wire where permitted, no loose parts |
| Safety-critical | Positive mechanical retention, redundancy, inspection plan |
| Frequent disassembly | Pre-applied patch (limited), lock-nut inserts, spring-loaded detents, quick-release pins where preload is not needed |

---

### 7. Fastener Selection Workflow

```mermaid
flowchart TD
    A["Define loads: static, cyclic, shear, tension, moment; temperature and environment"] --> B["Choose joint layout: bolt count, pattern, dowels for location"]
    B --> C["Choose fastener type, size, strength class, material, coating"]
    C --> D["Compute stiffness ratio and load factor"]
    D --> E["Select target preload and tightening method"]
    E --> F{"Separation, slip, fatigue, and bearing checks pass?"}
    F -- "No" --> G["Change size, count, grade, washers, inserts, or add dowels"]
    G --> C
    F -- "Yes" --> H["Select locking method and thread engagement"]
    H --> I["Specify torque, lubricant, sequence, and inspection"]
    I --> J["Validate by test: preload measurement, vibration and fatigue testing"]
```

#### 7.1 Selection Checklist

1. **Loads:** Static and dynamic forces, direction, cycle count, shock, moment about the joint.
2. **Function:** Clamping only, or locating or pivoting. Use dowels for position.
3. **Size and count:** Sized from the strength, separation, and slip checks, and limited by available space and geometry (edge distance at least about 1.5–2 times the hole diameter [Approximate]).
4. **Strength class and material:** From load, weight, corrosion, magnetic, and temperature requirements.
5. **Head style and drive:** From access, clearance, and tooling.
6. **Washers:** Hardened flat washers under the head against soft members.
7. **Thread engagement and parent material:** Section 9.
8. **Preload target and tightening method:** From the accuracy needed and the loads.
9. **Locking method:** From vibration, temperature, serviceability, and cleanliness requirements.
10. **Environment:** Temperature, chemicals, moisture, galvanic pairs.
11. **Maintenance:** Re-torque schedule, inspection method, replacement rules, and spare part management.

#### 7.2 Worked Example: Adapter Plate to Gripper Body

**Example**

A 3.0 kg gripper body is attached to a steel adapter plate by four M6 class 12.9 cap screws on a square pattern (60 mm × 60 mm). The tool accelerates at up to $a = 20\ \text{m/s}^2$ (about 2 g) in any direction, and the center of mass is 50 mm below the mounting interface. Dowel pins carry location, but conservatively the screws must be checked for separation under the moment load.

Inertial force: $F = m a = 3.0\times20 = 60$ N. A lateral acceleration produces a moment about the interface:

$$M = F\,h = 60\times0.050 = 3.0\ \text{N·m}$$

The most heavily loaded bolt (rotation about an edge of the pattern in a conservative case) takes a tensile load of approximately:

$$P_{e} \approx \frac{M}{2 \times 0.060}\times\frac{1}{1}\ \text{(two bolts per side, lever arm = bolt spacing)} = \frac{3.0}{0.120} = 25\ \text{N per bolt}$$

(The exact distribution depends on the joint stiffness and the dowel layout.) Adding the dead weight of the tool in a vertical-axis orientation (about 30 N, shared by four bolts, 7.5 N per bolt) gives about 33 N of external tension per bolt in the most adverse case.

With preload of about 15 kN, this load is below 1% of the preload, so separation is not a concern: $P_{sep} = F_i/(1-C) \gg 33$ N. In such lightly loaded joints, the governing requirements are usually:

- Preventing transverse slip: the transverse load of 60 N is much smaller than $\mu_s\,n_s\,F_m \approx 0.15\times1\times4\times15{,}000 = 9{,}000$ N.
- Preventing loosening under vibration and shock from collisions (a higher design load if a crash is credible).
- Embedding and relaxation of the preload over time.
- Thread-engagement strength in the parent material.

For a crash (collision) case with an assumed 20 g stop, the load rises to about 600 N inertial. This is still far below the separation threshold, so the joint is acceptable by a wide margin. If the design were reduced to M4 screws with a lower preload, the same checks would be repeated with the new values. The example shows that a tool-mounting joint is rarely strength-limited, and that fastener decisions are dominated by loosening, positioning, and serviceability.

---

### 8. Thermal and Environmental Effects on Preload

When the bolt and the members have different CTEs, or different temperatures, preload changes with temperature. For a uniform temperature change $\Delta T$:

$$\Delta F = \frac{\left(\alpha_m - \alpha_b\right)L_g\,\Delta T}{\dfrac{1}{k_b} + \dfrac{1}{k_m}}$$

A positive value is a preload increase (members expand more than the bolt). This changes the stress in the bolt, the contact pressure under the head, and the risk of yielding or loosening.

**Example**

An aluminum plate (grip length $L_g = 20$ mm, $\alpha_m = 23.6\times10^{-6}$/K) held by a steel screw ($\alpha_b = 11.7\times10^{-6}$/K), with the same stiffnesses as in Section 4.2, is warmed by 50 K:

$$\Delta F = \frac{(23.6-11.7)\times10^{-6}\times20\times50}{1/(4.0\times10^5) + 1/(8.0\times10^5)} = \frac{0.0119}{3.75\times10^{-6}} \approx 3.2\ \text{kN}$$

With a preload of 15 kN, this raises the bolt force to about 18.2 kN, which is within the proof load of an M6 class 12.9 screw (21.7 kN) but uses most of the margin. Cooling by 50 K lowers the preload by the same amount, which is the case where loosening risk rises.

Mitigations:

- Use Belleville spring washers to reduce the effective stiffness of the bolt joint and flatten the thermal preload swing.
- Increase the grip length or use a long, reduced-shank (waisted) bolt.
- Use matching materials, or a titanium or low-expansion fastener where compatible.
- Choose the preload at the hot and cold extremes, not just room temperature.

Other environmental factors:

- **Corrosion and fretting:** Washdown and chemical environments call for A4 stainless or coated fasteners and sealed joints.
- **Lubricant and adhesive limits:** Verify against the operating temperature.
- **Creep of polymer members:** Use metal sleeves, compression limiters, or inserts.
- **Magnetic fields:** Use non-magnetic fasteners (A2 and A4 stainless are generally low-permeability but can become slightly magnetic after cold work; titanium and brass are non-magnetic) near magnetic grippers and sensitive sensors.

---

### 9. Threaded Holes in Soft and Thin Materials

Tooling bodies are often made of aluminum, magnesium, or polymers, which cannot develop the strength of a hardened steel bolt in a tapped hole.

#### 9.1 Thread Engagement

A conventional guideline for engagement length $L_e$ (a function of the bolt size $d$ and the strength ratio of the parent material to the bolt) [Approximate; verify with the governing standard or an analysis]:

| Parent Material | Engagement Length (Steel Bolt, Class 8.8 to 12.9) |
| --- | --- |
| Steel (hardened or high strength) | $\ge 1.0\,d$ |
| Mild steel, cast iron | $\ge 1.25$–$1.5\,d$ |
| Aluminum alloys | $\ge 1.5$–$2.0\,d$ |
| Magnesium, zinc alloys | $\ge 2.0\,d$ |
| Polymers (without inserts) | Not recommended for preloaded joints, use inserts |

A more rigorous treatment compares the stripping strength of the internal thread and the tensile strength of the bolt, and sets $L_e$ such that thread stripping occurs only after the bolt yields. The ratio of the shear strengths of the two materials drives the result.

#### 9.2 Thread Inserts

| Insert Type | Description | Best Use |
| --- | --- | --- |
| Wire thread insert (helical coil) | Diamond-section wire coil forms an internal thread in a larger tapped hole | Repairs and strengthening in aluminum, magnesium, plastic; spreads load over more threads |
| Self-tapping or key-locking solid insert | Solid bushing with internal and external threads, keys or pins lock against rotation | Heavy duty in soft material, high-load joints |
| Press-in or ultrasonic-installed brass insert | Knurled insert pressed or melted into polymer | Molded or printed polymer parts |
| Heat-set insert | Installed into thermoplastics by heating | 3D-printed and molded parts |
| Blind rivet nut | Threaded insert installed from one side of thin sheet | Sheet metal and thin walls |
| Captive nut, T-nut, or sliding T-nut | Nut held in a slot or profile | Aluminum extrusion frames |

Notes:

- Inserts increase pull-out strength and reusability, but they add a diameter step (the hole is larger than the screw thread), so check wall thickness and edge distance.
- For printed polymer parts, the pull-out strength of heat-set inserts depends on print orientation, infill, and wall count. Test the actual joint [Unverified without testing].
- For aluminum extrusion (T-slot) frames, the manufacturer's data for the T-nut and the slot give the allowed load.

#### 9.3 Fasteners in Polymers and Composites

- Avoid high preload directly on polymers. Creep relaxes the clamp force, and over-tightening crushes the material. Use metal inserts, sleeves, or compression limiters, and large washers.
- Thread-forming screws designed for plastics (with a thread geometry for the specific resin) can be used for light-duty fastening.
- For carbon-fiber composites, a through-bolt with a large washer or a metal insert is typical, since composite laminates have low bearing strength through thickness. Isolate carbon from aluminum with a barrier layer (glass-fiber ply, coating, or isolating washer) to prevent galvanic corrosion of the aluminum.

#### 9.4 Bolt Pattern Layout Rules

- Keep edge distance at least about 1.5–2 times the hole diameter in metals.
- Space bolts evenly and symmetrically about the load centroid.
- Place bolts near the load path (close to the source of the load) to reduce prying.
- Avoid bolts through thin flanges without stiffening.
- Do not place a bolt in a position that creates a thin, weak section between the hole and a nearby pocket.
- Specify spot faces or counterbores with a flat, perpendicular bearing surface, as an inclined bearing surface bends the bolt.

---

### 10. Dowels, Pins, and Positioning

Fasteners clamp, dowels locate. Separating the functions gives repeatable positioning after disassembly.

| Pin Type | Fit | Use |
| --- | --- | --- |
| Solid cylindrical dowel (ISO 8734 / ISO 2338) | Press fit in one part, slip or light-press in the mating part | Precision location |
| Hardened and ground dowel (ISO 8734) | Tight tolerance, hard surface | High-accuracy tooling |
| Spring (roll) pin (ISO 8752) | Elastic fit in a drilled hole | Non-precision location, retention |
| Tapered dowel (ISO 2339) | Self-seating, no clearance | Repeatable relocation, can be extracted via a threaded end |
| Pulled or threaded dowel | Internal thread for extraction | Blind holes |
| Diamond (relieved) pin | Clearance in one axis | Second location pin to avoid over-constraint |

Layout practice:

- Use two dowels at the maximum possible spacing to fix position and rotation, with one round and one diamond (or slotted) pin to avoid over-constraint.
- Place dowels away from the bolts' clamp axis by a modest distance so the dowels do not carry the clamp load.
- Press-fit the dowel into the part that stays on the tool body, and make the fit with the removable part a sliding fit.
- Use blind-hole relief or vent holes to allow trapped air to escape during insertion.
- The dowel hole location tolerances must be consistent with the stack-up requirements (see tolerance stack-up for the dowel position budget).

---

### 11. Inspection, Maintenance, and Failure Analysis

#### 11.1 Preload Verification Methods

| Method | What It Measures | Notes |
| --- | --- | --- |
| Torque wrench (clicker or dial) | Applied torque | Indirect, depends on friction |
| Torque-angle method | Torque plus rotation | Better preload control, calibration for the joint |
| Bolt-load washer or load cell | Clamp force directly | Good for development and calibration |
| Ultrasonic elongation measurement | Bolt length change | Accurate, needs flat bolt ends |
| Strain-gauged bolt | Bolt strain in service | Research and critical applications |
| Residual (breakaway) torque check | Torque to start loosening | A quick audit, not a preload measurement |
| Torque stripe or witness mark | Visual rotation indicator | Detects relative motion |

#### 11.2 Maintenance Rules

- Re-torque critical joints after the initial run-in period (for example, after the first hours of operation or the first thousand cycles [Approximate; set per application]).
- Inspect for fretting dust, marks around the head, and cracked adhesive or paint, which indicate motion.
- Replace screws that were tightened to yield or that show stretched threads, damaged drives, or head corrosion.
- Replace one-time devices (nyloc nuts beyond their rated re-uses, tab washers, patch-coated screws), and reapply adhesive each time.
- Keep a torque and lubricant specification on the drawing or work instruction.

#### 11.3 Failure Modes

| Failure | Typical Cause | Prevention |
| --- | --- | --- |
| Fatigue fracture at the first engaged thread, or under the head | Low preload, high load factor $C$, bending, stress concentrations | Increase preload, stiffen the joint, reduce bending, rolled threads, appropriate fillet radius |
| Loosening and loss of the screw | Transverse slip, insufficient preload, no locking | Dowels, higher preload, locking method |
| Stripped threads | Short engagement, soft parent material | Longer engagement, inserts |
| Overload (tensile) fracture | Over-tightening, torsion, shock | Proper torque, torque-angle control |
| Hydrogen embrittlement | Plating process on high-strength steel | Coating selection, baking |
| Galling and seizing | Stainless or titanium threads, dry assembly | Anti-seize, different grades, slower speed |
| Head embedment, member crushing | Bearing stress above the member's yield | Larger washers, flange head, inserts |
| Fretting wear | Micro-motion at interfaces | Higher preload, dowels, coatings |
| Corrosion | Galvanic or environmental | Coating, isolation, material choice |

Fatigue failures typically show beach marks originating at the thread root or head fillet. Over-tightening failures show necking and ductile features. A fracture with no necking and a smooth, shiny crack surface suggests a brittle mechanism such as embrittlement.

---

### 12. Calculation Script

```python
import math

def stress_area(d, P):
    """ISO metric tensile stress area (mm^2)."""
    d2 = d - 0.6495 * P
    d3 = d - 1.2269 * P
    return math.pi / 4 * ((d2 + d3) / 2) ** 2

def proof_load(d, P, Rp02):
    """Proof load in N."""
    return stress_area(d, P) * Rp02

def torque_from_preload(Fi, d_mm, K):
    """T = K * Fi * d, returns N*m."""
    return K * Fi * (d_mm / 1000.0)

def preload_from_torque(T_Nm, d_mm, K):
    return T_Nm / (K * d_mm / 1000.0)

def joint_constant(kb, km):
    return kb / (kb + km)

def external_load_split(Fi, Pe, kb, km):
    C = joint_constant(kb, km)
    return Fi + C * Pe, Fi - (1 - C) * Pe, Fi / (1 - C)

def bearing_pressure(Fi, d_w, d_h):
    area = math.pi / 4 * (d_w ** 2 - d_h ** 2)
    return Fi / area

def thermal_preload_change(a_m, a_b, Lg_mm, dT, kb, km):
    return (a_m - a_b) * Lg_mm * dT / (1 / kb + 1 / km)

def embedding_loss(fz_mm, kb, km):
    return fz_mm / (1 / kb + 1 / km)

# M6 class 12.9 cap screw
d, P, Rp = 6.0, 1.0, 1080.0
As = stress_area(d, P)
Fp = proof_load(d, P, Rp)
Fi = 0.70 * Fp
print(f"As = {As:.1f} mm^2, proof load = {Fp/1000:.1f} kN, target preload = {Fi/1000:.1f} kN")

K = 0.14
print(f"Torque at K = {K}: {torque_from_preload(Fi, d, K):.1f} N*m")

T_set = torque_from_preload(Fi, d, K)
for k in (0.10, 0.14, 0.20):
    print(f"  K = {k:.2f} -> preload = {preload_from_torque(T_set, d, k)/1000:.1f} kN")

kb, km = 4.0e5, 8.0e5
Fb, Fm, Psep = external_load_split(15000.0, 6000.0, kb, km)
print(f"C = {joint_constant(kb, km):.3f}, bolt force = {Fb/1000:.1f} kN, "
      f"clamp force = {Fm/1000:.1f} kN, separation load = {Psep/1000:.1f} kN")

p = bearing_pressure(Fi, 10.0, 6.6)
print(f"Bearing pressure under head: {p:.0f} MPa")

dF = thermal_preload_change(23.6e-6, 11.7e-6, 20.0, 50.0, kb, km)
print(f"Thermal preload change (+50 K): {dF/1000:.2f} kN")

print(f"Embedding loss (fz = 0.008 mm): {embedding_loss(0.008, kb, km)/1000:.2f} kN")
```

**Output**

```plaintext
As = 20.1 mm^2, proof load = 21.7 kN, target preload = 15.2 kN
Torque at K = 0.14: 12.8 N*m
  K = 0.10 -> preload = 21.3 kN
  K = 0.14 -> preload = 15.2 kN
  K = 0.20 -> preload = 10.7 kN
C = 0.333, bolt force = 17.0 kN, clamp force = 11.0 kN, separation load = 22.5 kN
Bearing pressure under head: 346 MPa
Thermal preload change (+50 K): 3.17 kN
Embedding loss (fz = 0.008 mm): 2.13 kN
```

The computed values are illustrative. The external-load case uses a 15 kN preload for simplicity, so its numbers differ from the 15.2 kN target preload printed in the first line. The script gives the first-order values, and the joint should be verified against VDI 2230 or an equivalent method for critical applications.

---

### 13. Design Guidelines and Common Mistakes

**Design guidelines**

- Locate with dowels, clamp with screws.
- Use socket head cap screws, class 10.9 or 12.9, for most tooling joints. Use class A2-70 or A4-70 (or 80) stainless only where corrosion requires it, and reduce the preload for the lower yield strength.
- Specify the tightening torque, the lubrication condition, and the tightening sequence on the drawing or work instruction.
- Choose a torque that gives the target preload at the lowest expected friction without exceeding the proof load or the member bearing strength at the highest preload in the scatter band.
- Use hardened washers or flange heads against soft aluminum, and provide enough thread engagement or an insert.
- Prefer longer, more flexible bolts where space permits, as they retain preload better.
- Keep interfaces flat, clean, and few in number to reduce embedding.
- Design for access: tool clearance for the driver and torque wrench, and visibility for inspection.
- Limit variety of fastener sizes and drive types across a tool family to simplify maintenance.
- Provide positive retention for any joint whose failure can cause injury or a dropped load.

**Common mistakes**

- Relying on split lock washers to prevent loosening.
- Assuming torque equals preload and ignoring friction scatter.
- Applying anti-seize or lubricant but using the "dry" torque value, which leads to over-tightening and bolt yielding.
- Tightening to the "table" torque for steel in a soft aluminum or polymer part.
- Using the threads in shear instead of a fitted dowel or shoulder screw.
- Applying thread-locking compound to polymers that suffer stress cracking.
- Mixing dissimilar materials without checking for galvanic corrosion, thermal mismatch, or galling.
- Ignoring the impact of the grip length on preload retention.
- Reusing screws and prevailing-torque nuts beyond the limit, or reusing yielded screws.
- Not cleaning threads before applying anaerobic adhesive.
- Over-tightening in a star-less sequence, producing uneven plate seating.
- Using cap screws as shoulder screws, hinge pins, or shear pins.

---

**Conclusion**

A reliable bolted joint in tooling comes from an accurate understanding of how preload, joint stiffness, and loading interact. The preload clamps the joint, sets the separation margin and the fatigue load share ($C = k_b/(k_b + k_m)$), and prevents the transverse slip that drives self-loosening. Torque is only an approximate route to preload because friction dominates the torque–tension relation ($T = KF_id$), so the tightening method and lubrication condition have to be chosen to match the required accuracy. The practical design process separates location from clamping with dowels, selects the strength class, material, and coating for the environment, checks bearing pressure and thread engagement in soft parent materials, accounts for embedding, relaxation, and thermal changes, and chooses a locking method that suits the vibration, temperature, serviceability, and cleanliness requirements. Because behavior in real joints depends on surfaces, lubricants, tooling, and assembly practice, critical joints should be validated by measurement, and the numerical values in this reference should be replaced with supplier data and with the applicable standards (for example, ISO 898-1 and VDI 2230) for the actual hardware.

**Related Topics**

- VDI 2230 systematic calculation of high-duty bolted joints
- Joint design for moment loads and bolt group analysis
- Tolerance stack-up and GD&T for bolt patterns and dowel location
- Thermal expansion effects on bolted joints and fits
- Fatigue analysis and S–N data for threaded fasteners
- Thread inserts, press-in hardware, and fastening into additive-manufactured parts
- Tool changer and quick-change interface locking mechanisms (ball-lock, cam-lock)
- Vibration testing of bolted tooling (Junker test and field validation)
- Hardware for cleanroom, food-grade, and washdown tooling
- Galvanic compatibility and coating selection for mixed-material assemblies
- Adhesive bonding and hybrid bonded–bolted joints for lightweight tooling
- Preload measurement and torque tool calibration practice