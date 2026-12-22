## Bearings, Bushings, Guides, and Linear Motion Elements


Bearings, bushings, guides, and linear motion elements are the components that let one part of an end-effector move relative to another with controlled freedom and minimal friction. A bearing supports a load while permitting relative motion in a defined degree of freedom (rotation or translation). A bushing is a simple sleeve-type plain bearing. A guide is any element or assembly that constrains motion to a path, such as a rail, rod, or slot. Linear motion elements combine guides with carriages, drives, and sensors to produce straight-line travel. In end-effectors these elements appear in gripper jaw slides, tool-changer pistons, compliance units, vacuum-cup plungers, rotary wrist units, and stroke-adjustable tools. Their selection decides jaw parallelism, repeatability, life, stiffness, contamination tolerance, and maintenance interval.

**Key Points**

- Every bearing selection trades off load capacity, stiffness, friction, accuracy, speed, life, contamination tolerance, size, weight, and cost.
- Rolling-element bearings have low friction and high stiffness but are sensitive to contamination, shock (brinelling), and misalignment. Plain bearings tolerate shock, dirt, and washdown and are compact, but they have higher and speed-dependent friction and wear.
- Gripper jaws are typically loaded by a moment (grip force applied at a finger offset from the guide), not only by a force. The moment load is usually the limiting rating.
- A guide that is over-constrained (two rails with rigid carriages) binds when mounting surfaces are not parallel. A fixed-plus-floating arrangement avoids this.
- Published ratings (dynamic load, static load, moment) are tied to specific test conditions and life definitions. Always confirm against the supplier's data for the exact series and size.
- Numeric values in this reference (friction coefficients, limits, tolerances) are representative and grade-dependent. Verify with supplier datasheets and by test.

---

### 1. Role of Bearings and Guides in End-Effectors

| End-Effector Function | Typical Element | Principal Requirement |
| --- | --- | --- |
| Parallel gripper jaw slide | Crossed-roller guide, recirculating ball rail, T-slot plain guide | Jaw parallelism, moment capacity, stiffness, dust tolerance |
| Angular or radial gripper pivot | Needle bearing, plain pivot bushing, deep-groove ball bearing | Small envelope, load at the pivot pin |
| Tool changer locking piston | Plain bushing, hard-coated bore, O-ring-sealed sliding fit | Wear resistance, contamination tolerance |
| Compliance unit or floating plate | Linear bushing on shafts, spring-centered slide, ball-transfer units | Low breakaway friction, centering |
| Vacuum cup plunger or spring-loaded pad | Flanged bushing, guide rod and bushing | Smooth stroke, low side load sensitivity |
| Rotary wrist or tool spindle | Angular-contact bearing pair, deep-groove ball bearing | Axial and radial stiffness, speed, runout |
| Gantry-style gripper stroke axis | Profile rail with carriage, linear shafts and bushings | Stroke length, load, speed |
| Telescoping or adjustable tooling | Rod guide, dovetail slide, rack and pinion | Adjustability, locking |
| Cable and hose carriers | Roller or sleeve guides | Low-friction guidance of flexible elements |

The most common failure in gripper guides is not a bearing wearing out under nominal load. It is a long finger, an off-center grip, or a collision that overloads the guide in moment, producing play, jaw tilt, and eventual fretting or spalling.

---

### 2. Fundamentals

#### 2.1 Degrees of Freedom and Constraint

A rigid body has six degrees of freedom (three translations, three rotations). A linear guide must constrain five and leave one (translation along the travel axis) free. A rotary bearing arrangement constrains five and leaves rotation about one axis free.

| Element | Constrains | Leaves Free |
| --- | --- | --- |
| Single round shaft with linear bushing | 2 translations (radial) | Axial translation and rotation about the shaft |
| Two parallel round shafts with bushings | 4 constraints (2 per shaft, with rotation about the shaft axes limited by the pair) | Axial translation |
| Profile rail with one carriage | Up to 5, with limited moment capacity | Axial translation |
| Crossed-roller slide | 5, with high moment stiffness | Axial translation |
| Deep-groove ball bearing | Radial (2 translations), axial in both directions (limited), some tilt tolerance | Rotation |
| Plain pivot pin and bushing | 5 (with shoulders or retaining rings to set axial position) | Rotation |

**Over-constraint:** Two rails with two rigid carriages each constrain the same degrees of freedom redundantly. Any misalignment (non-parallel rails, uneven mounting surfaces, thermal growth) pre-loads the system, raises friction, and shortens life. Remedies include:

- Fixed rail plus floating rail (the floating side uses a carriage or a round-rail bushing with allowance for lateral and tilt error).
- Self-aligning or compliant carriages.
- High-accuracy mounting surfaces with specified flatness and parallelism.
- Flexure or spherical-bearing couplings in the drive.

#### 2.2 Friction and Efficiency

| Bearing Type | Typical Friction Coefficient $\mu$ (Order of Magnitude) |
| --- | --- |
| Recirculating ball linear guide | 0.002 – 0.005 |
| Crossed-roller guide | 0.001 – 0.003 |
| Roller (needle) linear guide | 0.003 – 0.006 |
| Ball bearing (rotary), light load | 0.001 – 0.002 |
| Linear ball bushing on a shaft | 0.002 – 0.004 |
| Plain bushing, PTFE-based liner | 0.05 – 0.20 |
| Plain bushing, sintered bronze, oil-impregnated | 0.05 – 0.15 |
| Polymer bushing (for example, filled acetal or iglide-type) | 0.1 – 0.25 |
| Dovetail or box slide, lubricated metal | 0.1 – 0.2 |
| Dry sliding steel on steel | 0.3 – 0.6 (not recommended) |

These are approximate. Sealed carriages with wipers and preload raise friction relative to a bare bearing. Plain-bearing friction depends on the pressure, velocity, surface finish, and temperature.

The drive force needed to move a carriage with total load $W$ perpendicular to the travel direction, ignoring preload and seal drag:

$$F_{drive} = m\,a + \mu\,W + F_{seal} + F_{ext}$$

For a vertical axis the weight $mg$ is added.

#### 2.3 Stick–Slip

Stick–slip is a jerky motion caused by static friction exceeding kinetic friction at low speed. It is more likely with plain bearings, dry or marginal lubrication, and low-stiffness drives. It limits fine positioning and can cause force overshoot in a gripper's grip approach.

Mitigation: lower static-to-kinetic friction ratio materials (PTFE-lined, rolling-element), adequate lubrication, higher drive stiffness, and higher approach speed during the grip contact phase when the application allows.

---

### 3. Rolling-Element Bearing Basics

#### 3.1 Rotary Bearing Types

| Type | Load Direction | Speed | Stiffness | Typical End-Effector Use |
| --- | --- | --- | --- | --- |
| Deep-groove ball | Radial plus moderate axial | High | Moderate | General pivots, small rotary units |
| Angular-contact ball | Radial plus axial in one direction (pairs for both) | High | High when preloaded | Spindles, rotary wrists |
| Thin-section (constant cross-section) ball | Radial, axial, moment | Low–moderate | Moderate | Hollow rotary actuators, wrists |
| Needle roller | High radial, small envelope | Moderate | High radially | Gripper pivots, cam followers |
| Cylindrical roller | High radial | Moderate–high | High | Heavier rotary joints |
| Tapered roller | Combined radial and axial | Moderate | Very high (preloaded) | Heavy rotary axes |
| Crossed-roller (rotary) | Radial, axial, moment in one bearing | Low–moderate | Very high | Rotary tables, precision wrist |
| Spherical plain / rod end | Radial with angular misalignment | Low (oscillating) | Moderate | Linkages, self-aligning joints |
| Cam follower / track roller | Radial | Moderate | Moderate | Cam-driven grippers |
| Thrust ball / roller | Axial only | Low–moderate | High axially | Rotary stages |

#### 3.2 Rating Life

The basic rating life per ISO 281 for a rolling bearing is:

$$L_{10} = \left(\frac{C}{P}\right)^{p}$$

where $L_{10}$ is the life in millions of revolutions reached or exceeded by 90% of a group of identical bearings, $C$ is the basic dynamic load rating, $P$ is the equivalent dynamic bearing load, and the exponent is $p = 3$ for ball bearings and $p = 10/3$ for roller bearings.

Life in operating hours at speed $n$ (rev/min):

$$L_{10h} = \frac{10^{6}}{60\,n}\left(\frac{C}{P}\right)^{p}$$

The modified rating life adds adjustment factors for reliability, lubrication, and contamination:

$$L_{nm} = a_1\,a_{ISO}\,L_{10}$$

where $a_1$ adjusts the failure probability (for example, $a_1 = 1$ at 90%, and about 0.64 at 95% reliability) and $a_{ISO}$ accounts for lubrication condition, contamination, and fatigue load limit. The adjustment factor $a_{ISO}$ requires the manufacturer's calculation method.

Equivalent dynamic load for combined radial $F_r$ and axial $F_a$ loads:

$$P = X\,F_r + Y\,F_a$$

where $X$ and $Y$ are factors from the bearing catalog that depend on the bearing type and the ratio $F_a/F_r$.

**Oscillating motion** (typical of gripper pivots): When the motion is a small oscillation rather than full rotation, the nominal life calculation can be misleading. Small angles concentrate contact stress and fretting at the same raceway locations. Supplier methods for oscillating bearings (equivalent rotational speed from oscillation angle and frequency) should be used, and a conservative factor applied [Inference].

#### 3.3 Static Load Rating and Brinelling

The basic static load rating $C_0$ is the load that produces a defined permanent deformation at the most heavily loaded contact. A static safety factor $s_0 = C_0/P_0$ is used:

| Application | Typical Minimum $s_0$ [Approximate] |
| --- | --- |
| Smooth, low-shock | 1 – 1.5 |
| Normal operation | 1.5 – 2 |
| Shock loads, collisions | 2 – 4 |

Collisions, hard-stop impacts, and transport vibration with the tool unpowered can cause true brinelling (indentations in the raceway), which shows up as noise, roughness, and play. End-effectors that experience crashes often justify a higher $s_0$ or a mechanical stop and breakaway protection.

#### 3.4 Preload and Clearance

| Condition | Effect |
| --- | --- |
| Positive internal clearance | Lower friction, lower stiffness, play |
| Zero clearance | Reduced play, moderate stiffness |
| Light preload | Higher stiffness, improved running accuracy, slightly higher friction and heat |
| Heavy preload | Highest stiffness, highest friction, heat, shorter life |

Preload is applied by springs, shims, or matched bearing pairs in arrangements such as back-to-back (DB), face-to-face (DF), or tandem (DT). Back-to-back pairs resist tilting moments better, because their load lines diverge, and face-to-face pairs tolerate more misalignment.

#### 3.5 Bearing Arrangements for Shafts

| Arrangement | Description | Use |
| --- | --- | --- |
| Fixed–floating | One bearing locates the shaft axially and the other floats to allow thermal growth | Common default for shafts |
| Back-to-back or face-to-face pair | Two angular-contact bearings locate in both directions | Spindles, stiff wrists |
| Cross-located | Each bearing locates in one direction | Short shafts with moderate loads |

---

### 4. Linear Motion Elements

#### 4.1 Linear Guide Families

| Family | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Profile (rail and carriage, recirculating balls) | Balls recirculate in the carriage between ground raceways | High load and moment capacity, long stroke, stiffness, good accuracy | Requires flat mounting surface, precision mounting, sensitive to contamination without wipers |
| Profile (recirculating rollers) | Rollers instead of balls | Higher stiffness and load, line contact | Higher friction, more sensitive to misalignment |
| Miniature rail | Small profile rail | Compact grippers, small slides | Lower load, easily damaged |
| Crossed-roller slide | Rollers set at 90° in V-grooves, no recirculation | Very high accuracy and stiffness, smooth, compact, high moment capacity | Limited stroke (cage creep), needs cage management, sensitive to shock |
| Linear ball bushing on round shaft | Recirculating balls in a sleeve around a hardened shaft | Low cost, simple mounting, tolerates minor misalignment (self-aligning types) | Lower moment capacity, point contact, shaft bending at long spans |
| Plain linear bushing on shaft | Polymer or bronze sleeve on a hardened shaft | Low cost, quiet, tolerates dirt and washdown, no rolling noise | Higher friction, wear, stick–slip, clearance growth |
| Plain (sliding) guide, dovetail, T-slot, gib | Surface-to-surface sliding | Robust, high stiffness with adjustment, shock tolerant | Friction, wear, adjustment needed |
| Air bearing | Pressurized air film | Near-zero friction, no wear, ultra-high accuracy | Needs clean air supply, limited load, cost |
| Flexure guide | Elastic deformation | Zero friction and backlash, no wear | Short travel, parasitic motion, stiffness trade-offs |
| Cam follower and track | Rolling on a track | Long travel, simple | Lower accuracy |
| Telescopic slide (ball or roller) | Nested sections | Extension relative to the retracted length | Limited stiffness and accuracy |

#### 4.2 Linear Guide Selection Parameters

| Parameter | Meaning | Typical Concern |
| --- | --- | --- |
| Dynamic load rating $C$ | Constant load for a defined life (commonly 50 km for ball guides under ISO 14728 and 100 km under some older conventions) | Life prediction; confirm the reference distance used by the supplier |
| Static load rating $C_0$ | Load causing defined permanent deformation | Crash and shock margin |
| Static moment ratings $M_P$ (pitch), $M_Y$ (yaw), $M_R$ (roll) | Moment capacity about each axis | Frequently the governing limit in gripper jaws |
| Stiffness (N/µm) | Deflection under load, depends on preload class | Positioning accuracy under grip force |
| Accuracy class | Tolerance on height, width, and running parallelism | Jaw alignment, runout |
| Preload class | Clearance or preload level | Play versus friction |
| Maximum speed, acceleration | Limits for recirculation and cage | High-throughput pick and place |
| Seals and wipers | Contamination exclusion | Dust, chips, coolant |
| Lubrication method | Grease, oil, lube plates | Maintenance interval |
| Corrosion resistance | Stainless, coatings | Washdown |

#### 4.3 Linear Guide Life

For a ball-type linear guide, the nominal life distance is:

$$L = \left(\frac{f_H f_T f_C}{f_W}\cdot\frac{C}{P}\right)^{3} \times L_{ref}$$

where $f_H$ is the hardness factor, $f_T$ the temperature factor, $f_C$ the contact factor (number of carriages in close proximity), $f_W$ the load or shock factor, $P$ the equivalent load, and $L_{ref}$ the reference distance for the rating (often 50 km). Roller guides use an exponent of 10/3. Factors and reference distance depend on the supplier, so use the manufacturer's formula and tables.

Equivalent combined load for a carriage subjected to a vertical force and moments (simplified, supplier-specific):

$$P_E = |F_{rad}| + |F_{lat}| + C\left(\frac{|M_P|}{M_{P,0}} + \frac{|M_Y|}{M_{Y,0}} + \frac{|M_R|}{M_{R,0}}\right)$$

The exact formula (including equivalent factors) varies by manufacturer. Follow the supplier's method.

Static safety factor check:

$$s_0 = \frac{C_0}{P_0} \ge 1.5\text{–}3 \quad \text{[Approximate; higher for shock]}$$

and moment checks:

$$\frac{M_P}{M_{P,0}} + \frac{M_Y}{M_{Y,0}} + \frac{M_R}{M_{R,0}} \le \frac{1}{s_0}$$

**Example**

A parallel gripper uses a single miniature profile rail with one carriage per jaw. The jaw is loaded by a grip force $F_g = 200$ N applied at a finger offset of $h = 60$ mm above the guide centerline and $e = 40$ mm along the carriage axis from the carriage center. The grip force acts in the closing direction (parallel to the travel).

Roll or pitch moment from the grip force acting at an offset:

$$M = F_g\,h = 200\times0.060 = 12\ \text{N·m}$$

Yaw moment from the force acting at an offset along the carriage:

$$M_Y = F_g\,e = 200\times0.040 = 8\ \text{N·m}$$

If the carriage's static moment ratings are $M_{P,0} = 40$ N·m, $M_{Y,0} = 40$ N·m (assumed for illustration), the utilization is:

$$\frac{12}{40} + \frac{8}{40} = 0.30 + 0.20 = 0.50$$

The utilization is 0.50, which gives a static safety factor of about 2.0 for these loads. A collision that doubles the load would reach utilization 1.0, so a design with frequent crash risk should add margin (a longer carriage, two carriages, or a shorter finger).

**Key Points**

- Jaw guide life is usually set by moment, and doubling finger length doubles the moment.
- Adding a second carriage (spacing $s$) converts moment into a pair of opposing forces $F = M/s$ on the carriages, which is far less demanding on the guide.
- Shorter fingers, a lower force application point, and a symmetric grip reduce the moments directly.

#### 4.4 Deflection and Tilt of a Jaw

A guide has a finite angular stiffness $k_\theta$ (N·m/rad), derived from the carriage stiffness and the span between ball or roller groups. The tilt under a moment is:

$$\theta = \frac{M}{k_\theta}$$

and the resulting fingertip displacement at distance $L_f$ from the guide is:

$$\delta = \theta\,L_f$$

**Example**

A jaw with a 12 N·m moment and an assumed angular stiffness of $k_\theta = 2{,}000$ N·m/rad:

$$\theta = \frac{12}{2000} = 0.006\ \text{rad} = 0.34^{\circ}$$



$$\delta = 0.006\times0.080 = 0.48\ \text{mm at an 80 mm fingertip}$$

This shows how a modest guide tilt becomes a noticeable fingertip error, which matters for centering accuracy and part release. Higher preload, crossed-roller guides, and a shorter finger decrease this error.

#### 4.5 Round Shaft Guides and Linear Bushings

Linear bushing systems use a hardened, ground shaft and a sleeve. The shaft diameter is the main load and stiffness parameter.

Shaft deflection under a point load $F$ at midspan of a simply supported shaft of length $L$ and diameter $d$:

$$\delta = \frac{F L^{3}}{48 E I}, \qquad I = \frac{\pi d^{4}}{64}$$

For a cantilevered shaft with end load: $\delta = F L^{3}/(3EI)$.

**Example**

A 12 mm diameter steel shaft ($E = 210$ GPa), simply supported over 150 mm, carrying a midspan force of 100 N:

$$I = \frac{\pi\times12^4}{64} = 1018\ \text{mm}^4, \qquad \delta = \frac{100\times150^3}{48\times210{,}000\times1018} = 0.033\ \text{mm}$$

Shaft deflection of 33 µm may be acceptable or not, depending on the application. Supported shafts (with continuous support rails) are used when stiffness is critical or the span is long.

Practical points:

- Use shaft hardness around 58–64 HRC for ball bushings [Approximate; confirm with supplier].
- A two-shaft design with one bushing per shaft (or two per shaft for moment resistance) is common in gripper guides and compliance units.
- Bushing alignment error and shaft parallelism both cause binding. Use a fixed side and a floating side, or self-aligning bushings.
- Avoid using a single bushing with a long cantilever load.

#### 4.6 Crossed-Roller Slides

A crossed-roller slide places cylindrical rollers alternately at 90° in V-grooves between two rails, so each roller carries load in one direction. The cage keeps rollers spaced. Considerations:

- The cage and rollers move at half the carriage speed, so the cage must be sized for the stroke. If the carriage is pushed past its nominal stroke, the cage creeps and the rollers lose alignment.
- Crossed-roller slides are typically preloaded, giving very high stiffness and low runout.
- They are sensitive to shock because the roller contact is a line and a few rollers carry the load.
- Cage creep can be corrected by running the slide through its full stroke periodically, or by using a rack-and-pinion cage.
- Load capacity depends on the roller length and the number of rollers in the loaded zone.

---

### 5. Plain Bearings and Bushings

#### 5.1 Plain Bearing Materials

| Material | Typical Features | Limits and Notes |
| --- | --- | --- |
| Oil-impregnated sintered bronze | Self-lubricating from pore oil, low cost | Moderate $pv$, oil depletes over time, sensitive to shock |
| Solid bronze (SAE 660 / CuSn) | Good load, wear, and embeddability, grease-lubricated | Requires lubrication |
| Steel-backed bronze with PTFE overlay | Low friction, good load, dry-running capable | Limited by lining wear, temperature limits |
| Filled polymer (PTFE, PEEK, polyamide, acetal, with fibers and solid lubricants) | Dry running, light, quiet, corrosion resistant | Lower load and temperature limits, thermal expansion and moisture swelling, creep |
| Carbon-graphite | High temperature, chemical resistance | Brittle, lower load |
| Hardened steel (ground) bushing | High load, shock resistant | Needs lubrication, risk of galling |
| Sapphire, ruby, and ceramic jewel bearings | Very low wear, tiny sizes | Brittle, instrument use |

#### 5.2 The $pv$ Rating

Plain bearings are limited by pressure $p$ and sliding velocity $v$, and their product $pv$ relates to frictional heat generation:

$$p = \frac{F}{d\,l}, \qquad v = \frac{\pi d n}{60} \;\;(\text{rotary}), \qquad pv\ \text{limit from supplier}$$

where $F$ is the radial load, $d$ the bore diameter, $l$ the bearing length, and $n$ the speed in rev/min (for linear motion, $v$ is the sliding velocity). The projected area is $d\,l$.

Frictional power loss per unit projected area is approximately $\mu\,p\,v$, and the temperature rise depends on the heat dissipation path. Dry-running polymer bearings are commonly rated by limits on $p$ (static and dynamic), $v$, and $pv$, with the combined limit being lower than the product of the individual maxima.

Wear is often estimated with a linear wear model:

$$h_{wear} = k_w\,p\,v\,t$$

where $k_w$ is a specific wear rate (from supplier data) and $t$ is time. Linear wear gives the clearance growth over life, which directly translates to play.

**Example**

A flanged polymer bushing of $d = 10$ mm and $l = 10$ mm supports a pivot with a radial load of $F = 150$ N, oscillating at a low speed of $v = 0.02$ m/s:

$$p = \frac{150}{10\times10} = 1.5\ \text{MPa}, \qquad pv = 1.5\times0.02 = 0.03\ \text{MPa·m/s}$$

For many dry-running polymer bushing materials, supplier $p$ limits are in the range of several MPa to tens of MPa and $pv$ limits are around 0.1–0.5 MPa·m/s [Approximate]. So this application is well inside typical limits. At high speed or heavy load, check with supplier data.

#### 5.3 Clearance, Fit, and Thermal Considerations

- **Fit:** A plain bearing needs running clearance on the shaft. Typical shaft tolerances for polymer bushings are h-class with a housing bore at H7, with the bushing press-fit into the housing. The bushing's inner diameter then closes slightly in the press fit, so the supplier's data for post-installation diameter should be used.
- **Thermal growth and swelling:** Polymers have a CTE of 10 to 15 times that of steel [Approximate], and nylon and some other polymers absorb moisture. Both reduce clearance and can cause seizing, so allow for them. Apply the differential expansion formulas (clearance change $= (\alpha_{bush} - \alpha_{shaft})\,d\,\Delta T$).
- **Shaft finish:** Polymer bushings usually need a shaft surface finish in a specified range (for example, around $R_a$ 0.2–0.8 µm, with harder surfaces preferred) [Approximate]. A mirror finish is not always best, since a small amount of roughness helps transfer a polymer film.
- **Shaft hardness:** Soft shafts (for example, aluminum without anodizing) wear rapidly against hard bushings.
- **Corrosion:** Choose stainless or coated shafts for washdown.

#### 5.4 Lubrication Regimes

| Regime | Description | Friction | Typical for |
| --- | --- | --- | --- |
| Boundary | Surfaces in contact with thin adsorbed films | High | Slow oscillation, start–stop |
| Mixed | Partial film plus contact | Moderate | Many gripper pivots |
| Hydrodynamic | Full fluid film from sliding speed | Very low | High speed continuous rotation |

For reciprocating or oscillating end-effector pivots, speeds are generally too low for hydrodynamic film formation, so the bearing operates in boundary or mixed lubrication. This is why solid-lubricated (PTFE, graphite) and grease-lubricated designs are preferred.

---

### 6. Compliance, Floating, and Self-Aligning Elements

End-effectors often need controlled flexibility to absorb positioning errors in the pick and place of parts.

| Element | Function | Notes |
| --- | --- | --- |
| Remote center compliance (RCC) device | Allows rotation about a point at the tool tip so that insertion forces self-align the part | Mostly for peg-in-hole assembly |
| Floating (X–Y) compliance plate | Allows lateral float in a plane, with spring centering | Ball-transfer units or crossed rollers under the float plate, plus locking |
| Spherical bearing, rod end | Angular misalignment | Links and floating joints |
| Ball-transfer unit | Omnidirectional support | Low-friction float surfaces |
| Spring plunger with guide | Axial compliance for pad or cup standoff | Uses a bushing and a rod |
| Breakaway or collision sensor | Compliance that triggers on overload | Resets and signals the controller |

Design considerations:

- A compliance unit trades positioning rigidity for tolerance absorption, so it adds a deflection term to the TCP error budget.
- Locking mechanisms (pneumatic or mechanical) may be needed to make the tool rigid during transfer or processing.
- Breakaway friction in the float plate should be low enough that the contact forces during insertion can move it.

---

### 7. Seals, Wipers, and Contamination Control

| Contaminant Environment | Typical Remedy |
| --- | --- |
| Dry dust and fine particles | Wipers, felt, bellows, labyrinth seals |
| Metal chips and swarf | Heavy wipers, covers, scrapers, plain or crossed-roller guides with protective covers |
| Coolant, oil mist | Double-lip seals, stainless guides, covers |
| Washdown water and chemicals | Stainless-steel or coated guides, IP-rated sealed units, food-grade grease, polymer plain bearings |
| Cleanroom | Low-outgassing grease, particle-trapping covers, vacuum-compatible designs, sealed stainless guides |
| Welding spatter | Metal shields, bellows, avoid exposed rails |
| High temperature | High-temperature grease, metal seals, ceramic or carbon bearings |

Seals and wipers add friction and wear over time, and they need replacement during service. For rolling-element bearings, contamination reduces life dramatically, which is captured in the contamination factor of the ISO 281 modified-life method.

---

### 8. Lubrication and Maintenance

| Element | Typical Lubrication | Interval Guidance |
| --- | --- | --- |
| Profile-rail carriages | Grease via grease nipple or lube plate, or oil | Per supplier, often based on travel distance (for example, every few hundred kilometres) or time [Approximate] |
| Crossed-roller slides | Light oil or grease | Per supplier |
| Ball bearings (sealed) | Factory grease for life | Replace at end of life |
| Plain bronze bushings | Grease or oil | Periodic relubrication |
| Polymer bushings | Dry, no lubrication in many designs | Inspect wear and clearance |
| Spherical plain bearings | Grease, or maintenance-free liners | Per type |

Guidelines:

- Use only compatible grease types (do not mix different base oils or thickener types without checking).
- For food, medical, or cleanroom use, select an approved lubricant (for example, NSF H1 category for incidental food contact) and confirm the temperature and compatibility ranges.
- Over-lubrication increases drag and heat in small bearings and attracts dust.
- For tooling that is rarely moved, fretting and false-brinelling can occur, so occasionally cycle the axis through its full travel.

---

### 9. Mounting and Alignment

#### 9.1 Mounting Surface Requirements

Linear guide accuracy depends on the surface that supports it. Typical practice:

- Mounting surface flatness and parallelism are specified relative to the rail length, with tighter values for higher accuracy classes [Approximate; use the supplier's recommended limits].
- A reference (datum) edge on the base and a shoulder or pins for the rail position the rail in the lateral direction.
- Fastening the rail to a datum edge with clamp screws, set screws, or wedge strips keeps the rail straight.
- When two rails are used, one is the master (datum) rail and the other is the floating rail.

For a rail of length $L$ mounted on a surface with a flatness error $\Delta z$ the rail will follow that error and impose a corresponding carriage motion error, scaled by rail stiffness. Rolling-element guides are generally tolerant of mounting error only up to the allowed values, and exceeding them raises preload, friction, and wear.

#### 9.2 Practical Mounting Sequence

```mermaid
flowchart TD
    A["Clean the mounting surfaces and remove burrs"] --> B["Check flatness and parallelism of the base"]
    B --> C["Place the master rail on the datum edge and snug the screws"]
    C --> D["Push the rail against the datum and tighten from one end to the other"]
    D --> E["Install the carriage and check smooth travel"]
    E --> F["Position the second rail using a straightedge or by parallel measurement"]
    F --> G["Tighten the second rail with the carriage loosely fixed to the table"]
    G --> H["Check running smoothness, friction, and parallelism across the full stroke"]
    H --> I["Lubricate, fit wipers or covers, and record the setup"]
```

#### 9.3 Rotary Bearing Fits

Rotating bearings need an interference fit on the rotating ring (the ring that turns relative to the load direction) and a looser fit on the stationary ring. Typical metric fit pairings (verify with ISO 286 and the bearing supplier):

| Condition | Shaft Tolerance (Inner Ring) | Housing Tolerance (Outer Ring) |
| --- | --- | --- |
| Light load, rotating shaft | j5, k5 | H7, J7 |
| Normal load | k5, m5 | H7, K7 |
| Heavy load or shock | m6, n6 | M7, N7 |
| Floating bearing (axial float) | g6, h6 | H7 (outer ring slides) |

The press fit reduces the internal clearance of the bearing, so the clearance class (for example, C3) may need to be larger for high-interference fits or where the inner ring runs warmer than the outer ring. Shoulders and abutments need to be square to the axis and of a height adequate for the ring face.

---

### 10. Selection Workflow

```mermaid
flowchart TD
    A["Define motion: linear or rotary, stroke or angle, speed, acceleration, duty cycle"] --> B["Define loads: forces, moments, shock, cycle count"]
    B --> C["Define environment: contamination, washdown, temperature, cleanliness"]
    C --> D["Define accuracy and stiffness requirements"]
    D --> E["Pick a candidate family: rolling, plain, crossed-roller, flexure"]
    E --> F["Size by load, moment, life, and static safety factor"]
    F --> G{"Passes load, life, stiffness, and friction checks?"}
    G -- "No" --> H["Change size, preload, spacing, family, or reduce moment arm"]
    H --> F
    G -- "Yes" --> I["Select lubrication, seals, mounting, and fits"]
    I --> J["Validate: prototype test for friction, play, accuracy, and contamination"]
```

#### 10.1 Selection Matrix

| Requirement | Recommended Family | Reason |
| --- | --- | --- |
| High moment load, compact envelope, clean environment | Crossed-roller slide | Very high stiffness and moment capacity |
| Long stroke, high load, high speed | Recirculating profile rail | Long travel, high capacity |
| Low cost, light load, moderate accuracy | Round shaft and linear ball bushing, or plain bushing | Simple, economical |
| Dirty, washdown, or shock environment | Plain polymer bushing or stainless sealed guide | Tolerates contamination, no rolling elements to damage |
| Very small gripper | Miniature rail or crossed-roller micro slide | Small envelope |
| Pivoting jaw | Needle bearing, plain pivot with bushing, or deep-groove ball | Compact radial support |
| Rotary wrist with combined loads | Thin-section or crossed-roller rotary bearing | Moment and axial capacity in one unit |
| Misalignment tolerance | Spherical bearing, self-aligning bushing, fixed and floating rails | Prevents binding |
| Ultra-low friction and wear | Air bearing or flexure | No contact |
| Vacuum or cleanroom | Dry-lubricated, low-outgassing, or sealed stainless | Particle and outgassing control |

#### 10.2 Worked Example: Gripper Jaw Guide Sizing

**Example**

A parallel gripper has two jaws, each on its own crossed-roller slide. Each finger is 80 mm long, and the grip force per jaw is $F_g = 150$ N, applied at the fingertip with its line of action 60 mm from the guide centerline (the jaw is offset by this distance). The jaw mass including the finger is $m = 0.25$ kg, and the jaw opens and closes with a peak acceleration of $a = 15\ \text{m/s}^2$ at a cycle rate of 60 cycles per minute. The slide has a rated static moment capacity of 25 N·m and a dynamic moment rating (for a nominal life) of 12 N·m.

Moment from the grip force: $M_g = 150 \times 0.060 = 9.0$ N·m.

Static utilization: $9.0/25 = 0.36$, a static safety factor of about 2.8.

Dynamic utilization against the dynamic moment rating: $9.0/12 = 0.75$. For a ball or roller guide, the life is proportional to the cube of the load ratio (ball) or approximately the 10/3 power (roller), so life relative to the nominal rating is:

$$\frac{L}{L_{ref}} = \left(\frac{12}{9.0}\right)^{10/3} = (1.333)^{3.33} \approx 2.6\ \text{(roller)}, \qquad \left(\frac{12}{9.0}\right)^{3} = 2.37\ \text{(ball)}$$

If the nominal rating distance is 50 km and one cycle moves the jaw 20 mm out and back (40 mm), the travel distance per year at 60 cycles per minute for 16 hours per day and 300 days per year is:

$$60\times60\times16\times300\times0.040\ \text{m} = 691{,}200\ \text{m} \approx 691\ \text{km per year}$$

The estimated life in distance is about $2.6\times50 = 130$ km, which at 691 km per year corresponds to roughly 2.3 months [illustrative]. The example demonstrates that high-duty-cycle grippers wear through the rating life of a guide far faster than a typical machine tool. Options include a larger slide, a second carriage (spacing the moment into a force couple), reducing the moment arm, and a reduced duty cycle. Note that this example mixes a moment-dominated duty with a distance-based rating. In practice, apply the supplier's method for oscillating short-stroke motion, because the actual contact stress cycles depend on stroke length and the distribution of load over the rolling elements [Inference].

**Key Points**

- Short-stroke, high-cycle applications can show faster wear in the rolling elements in the stroke zone than in a distance-based calculation implies [Inference].
- Periodically traversing the full stroke redistributes lubricant and helps avoid localized fretting.

---

### 11. Failure Modes and Troubleshooting

| Symptom | Typical Cause | Remedy |
| --- | --- | --- |
| Jaw play or tilt grows | Wear, spalling, brinelling, loose preload, excessive moment | Replace the guide, increase size, shorten finger, add a second carriage |
| Binding, jerky motion | Over-constrained rails, misalignment, dirt, dry guide, lack of lubrication | Use a fixed and floating arrangement, clean, lubricate |
| High friction | Over-preload, seal drag, contamination, thick grease | Reduce preload class, check seals, use correct grease |
| Noise, roughness | Contamination, raceway damage, inadequate lubrication | Clean, inspect, replace |
| Cage creep (crossed-roller) | Out-of-stroke travel, vibration, shock | Cycle through full stroke, use rack and pinion cage |
| Rust or corrosion | Moisture, chemical exposure | Stainless or coated parts, covers, protective lubricant |
| Fretting (red or black dust at contact points) | Small oscillation with insufficient lubricant | Increase stroke, lubricate, use a suitable grease |
| Plain bearing seizure | Thermal expansion, swelling, no clearance, insufficient lubrication | Increase clearance, check material, lubricate |
| Plain bearing wear (increasing clearance) | $pv$ exceeded, abrasive contamination, soft shaft | Larger bearing, harder shaft, seals |
| Electrical pitting (fluting) of rotary bearings | Stray current through bearings (motor-driven wrists) | Insulated or hybrid ceramic bearings, grounding brushes |
| Preload loss or slip | Loose mounting screws, wear | Torque screws, use thread locking where appropriate |

#### 11.1 Failure Analysis Notes

- Subsurface-initiated rolling-contact fatigue produces spalling (flaking) of raceways and is the classical end of nominal life.
- Indentations at rolling-element pitch spacing suggest brinelling from shock loads.
- Wear at a localized portion of the raceway indicates short-stroke operation.
- Smeared surfaces and discoloration indicate lubrication failure or overheating.
- Polished spots on plain bearings with a narrow band of wear indicate misalignment or edge loading.

---

### 12. Calculation Script

```python
import math

def l10_rev(C, P, p=3.0):
    """Basic rating life in millions of revolutions."""
    return (C / P) ** p

def l10_hours(C, P, n_rpm, p=3.0):
    return 1e6 / (60.0 * n_rpm) * (C / P) ** p

def moment_from_force(F, arm_m):
    return F * arm_m

def moment_utilization(moments, ratings):
    return sum(m / r for m, r in zip(moments, ratings))

def tilt_and_tip(moment, k_theta, finger_len_m):
    theta = moment / k_theta
    return theta, theta * finger_len_m

def shaft_deflection_midspan(F, L_mm, d_mm, E=210e3):
    I = math.pi * d_mm ** 4 / 64.0
    return F * L_mm ** 3 / (48.0 * E * I)

def pv_values(F, d_mm, l_mm, v_ms):
    p = F / (d_mm * l_mm)      # MPa (N/mm^2)
    return p, p * v_ms         # MPa, MPa*m/s

def guide_life_km(C, P, ref_km=50.0, exponent=3.0, f_total=1.0):
    return ref_km * (f_total * C / P) ** exponent

# Rotary ball bearing
C, P, n = 6800.0, 900.0, 300.0
print(f"Ball bearing: L10 = {l10_rev(C, P):.0f} Mrev, L10h = {l10_hours(C, P, n):.0f} h")

# Gripper jaw moment check
Mg = moment_from_force(200.0, 0.060)
My = moment_from_force(200.0, 0.040)
u = moment_utilization([Mg, My], [40.0, 40.0])
print(f"Moments: M_pitch = {Mg:.1f} N*m, M_yaw = {My:.1f} N*m, utilization = {u:.2f}")

# Tilt and fingertip displacement
theta, tip = tilt_and_tip(12.0, 2000.0, 0.080)
print(f"Tilt = {math.degrees(theta):.2f} deg, tip displacement = {tip*1000:.2f} mm")

# Round shaft deflection
print(f"Shaft deflection = {shaft_deflection_midspan(100.0, 150.0, 12.0)*1000:.1f} um")

# Plain bushing pv
p, pv = pv_values(150.0, 10.0, 10.0, 0.02)
print(f"Plain bushing: p = {p:.2f} MPa, pv = {pv:.3f} MPa*m/s")

# Guide life (crossed-roller example, roller exponent)
life = guide_life_km(12.0, 9.0, 50.0, 10.0 / 3.0)
print(f"Guide life = {life:.0f} km")
```

**Output**

```plaintext
Ball bearing: L10 = 432 Mrev, L10h = 24000 h
Moments: M_pitch = 12.0 N*m, M_yaw = 8.0 N*m, utilization = 0.50
Tilt = 0.34 deg, tip displacement = 0.48 mm
Shaft deflection = 33.0 um
Plain bushing: p = 1.50 MPa, pv = 0.030 MPa*m/s
Guide life = 130 km
```

These are first-order calculations that use illustrative ratings. For real selections, use the supplier's catalog method, which includes load factors, preload class, and the distance or revolution basis of the rating.

---

### 13. Design Guidelines and Common Mistakes

**Design guidelines**

- Size the guide by moment, not just force, and keep fingers short with the force application point close to the guide.
- Use two carriages, or a wider carriage, to reduce moment load per carriage.
- Avoid over-constraint with a fixed and floating arrangement, and keep the mounting surfaces within the supplier's flatness and parallelism limits.
- Choose plain polymer or stainless guides in dirty, wet, or shock-loaded environments, and rolling guides where stiffness and low friction matter in clean conditions.
- Add mechanical stops sized for collision, and design for the static safety factor under crash loads.
- Specify lubrication, seals, and an inspection interval, and design access for relubrication.
- Account for play and deflection of the guide in the TCP and centering error budget.
- Use dowel pins or datum edges to position rails and housings, and clamp with screws.
- Include thermal expansion and moisture swelling (polymers) in clearance calculations.
- Test a prototype for friction, play, and life under representative duty cycles.

**Common mistakes**

- Selecting by force rating alone and ignoring the moment rating.
- Using two rigid rails on non-parallel surfaces.
- Using a rolling guide in a chip- or dust-laden environment without covers.
- Applying nominal life formulas to short-stroke oscillation without adjustment.
- Mounting a rail on a thin, flexible, or warped plate without stiffening.
- Using a mirror-polished or too-soft shaft against polymer bushings.
- Ignoring the thermal growth or swelling of polymer bushings.
- Mixing incompatible greases or over-lubricating small bearings.
- Pressing a bearing in with a force through the rolling elements instead of through the ring being fitted.
- Neglecting stray current paths in motor-driven rotary wrists.
- Using the guide as a mechanical stop for impact.

---

**Conclusion**

Bearings, bushings, guides, and linear motion elements determine how precisely and how long an end-effector moves. The central ideas are to constrain exactly the degrees of freedom required, to size for moment as well as force (because gripper loads act at an offset), to select a family that suits the contamination, shock, accuracy, and stiffness requirements, and to avoid over-constraint with fixed-and-floating arrangements and proper mounting surfaces. Life calculations based on $L_{10} = (C/P)^p$ and the supplier's linear-guide methods give a starting estimate, while real service life depends on stroke length, lubrication, contamination, and shock. For plain bearings, the $pv$ limit, wear rate, and thermal and moisture clearance changes dominate. Because friction, play, and wear behavior in real mechanisms depend on installation quality, lubrication, and duty cycle, the numerical values in this reference should be replaced with manufacturer data and confirmed by prototype testing.

**Related Topics**

- Tolerance stack-up and GD&T for guide mounting surfaces and bearing fits
- Thermal expansion effects on bearing clearance and preload
- Fastener preload and thread locking for rail and housing mounting
- Gripper kinematics and jaw force transmission (wedge, toggle, rack and pinion, cam)
- Cam followers and cam-driven gripper mechanisms
- Rolling-contact fatigue and the ISO 281 modified life method
- Lubricant selection for food, cleanroom, and vacuum tooling
- Compliance devices and remote center compliance design
- Breakaway and collision protection devices
- Rotary wrist and hollow-shaft actuator bearing design
- Seals and wipers selection for washdown and chip-laden environments
- Flexure-based and air-bearing guides for high-precision tooling