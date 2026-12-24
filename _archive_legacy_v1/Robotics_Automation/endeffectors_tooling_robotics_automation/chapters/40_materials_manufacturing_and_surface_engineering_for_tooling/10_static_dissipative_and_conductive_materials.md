## Static Dissipative and Conductive Materials


### Overview

Electrostatic charge is a routine hazard in robotic handling. Whenever two materials touch and separate, charge transfers between them (the triboelectric effect), and a robot end-effector repeats that contact and separation thousands of times per shift: suction cups lifting wafers or films, grippers pulling plastic parts from molds, fingers sliding along trays, and vacuum pads peeling away from glass. The accumulated charge can cause three classes of problems:

- **Electrostatic discharge (ESD) damage** to semiconductor devices, hard-drive heads, sensors, and printed circuit assemblies. Damage may be immediate (catastrophic failure) or latent (a weakened device that fails later in the field).
- **Process disturbance**: parts that cling to fingers and refuse to release, films and powders that stick or jump, dust attracted to optical and cleanroom surfaces, and sensor or vision glitches from electromagnetic interference (EMI) at a discharge.
- **Ignition hazard** in atmospheres containing flammable vapors, combustible dust, or explosive gases, where a spark can supply the ignition energy.

Tooling materials control these risks by providing a controlled path for charge to leave the surface and flow to ground, and by limiting how much charge is generated in the first place. Materials are grouped by electrical resistance into **conductive**, **static dissipative**, and **insulative** classes. Conductive and dissipative materials are the backbone of ESD-safe end-effectors.

Resistance values, charge-decay times, and class boundaries below follow common standards (ANSI/ESD S20.20, ANSI/ESD STM11.11, ANSI/ESD STM11.12, IEC 61340-5-1, and ANSI/ESD S541). Standards are revised, and customer or site specifications may differ, so confirm the current revision and the limits that govern your process. Typical property ranges for commercial materials vary with grade, loading, humidity, and processing, so confirm them against supplier datasheets and by measurement on the finished tool.

**Key Points**

- ESD control relies on a *path to ground* plus *controlled resistance*: too much resistance traps charge, and too little resistance (a bare metal path to a charged device) allows a fast, damaging discharge.
- Static dissipative materials generally fall in the range of about $10^{6}$ to $10^{9}$ Ω (surface resistance per many standards), which bleeds charge at a controlled rate. Conductive materials sit below about $10^{4}$ to $10^{5}$ Ω, and insulators are above about $10^{11}$ Ω.
- Electrical behavior of polymers is often not intrinsic. It comes from fillers (carbon black, carbon fiber, carbon nanotubes, metal fibers), from inherently dissipative polymers, or from surface treatments that can wear off or depend on humidity.
- Insulating materials (including ordinary plastics, anodized aluminum, powder coats, and most elastomers) cannot be grounded by connecting a wire to them, and need either replacement, coating with a dissipative layer, or ionization.
- Verify the finished tool at the point of contact. Measure resistance to ground from the part-contact surface through the finger, body, tool changer, and robot to the facility ground, because a single insulating joint, coating, or bearing breaks the chain.
- Mask or avoid insulating finishes (anodizing, powder coat) on the ground path, and choose electroless nickel or conductive conversion coatings where continuity is required.

### Electrostatic Fundamentals for Tooling

**Charge generation.** Contact and separation of two materials transfers charge. The amount depends on the materials' positions in the *triboelectric series*, contact area and pressure, speed of separation, and humidity. Rubbing or peeling (such as a suction cup releasing a polymer film or a gripper pad peeling from a glass sheet) usually generates far more charge than static contact.

**Charge storage and decay.** A charged isolated conductor behaves like a capacitor holding energy:

$$E = \frac{1}{2} C V^{2}$$

where $C$ is the capacitance of the object to its surroundings and $V$ is its voltage. A small object has a low capacitance, but a charge that raises it to thousands of volts can still carry enough energy to damage a sensitive device or to ignite a flammable mixture.

Where a charged object discharges to ground through a resistance $R$, the voltage decays exponentially with time constant:

$$\tau = R\,C, \qquad V(t) = V_0\,e^{-t/\tau}$$

**Example**

A gripper finger assembly has an effective capacitance of 20 pF to its surroundings and has been charged to 1,000 V by contact with a film.

- Energy stored: $E = \tfrac{1}{2}(20\times10^{-12})(1000)^{2} = 1.0\times10^{-5}\ \text{J} = 10\ \mu\text{J}$.
- If the finger drains to ground through $R = 10^{9}\ \Omega$ (the upper edge of the dissipative range): $\tau = 10^{9}\times20\times10^{-12} = 0.02\ \text{s}$.
- Time for the voltage to fall to 10% of its starting value (to 100 V): $t = \tau\ln(10) \approx 0.046\ \text{s}$.
- If instead the finger is an insulator with an effective leakage path of $R = 10^{13}\ \Omega$: $\tau = 200\ \text{s}$, and the charge persists through many robot cycles.

**Conclusion**

Dissipative materials let charge leave quickly enough to keep voltage low between cycles, while insulators hold it for minutes or longer. Capacitance and resistance together set the decay rate, so a larger tool (higher $C$) needs a lower resistance path than a small one to achieve the same decay time.

**Why not just use the lowest resistance?** A highly conductive path allows a charged device to discharge very quickly into ground, producing a sharp, high-current pulse that can damage sensitive components (the *charged device model*, CDM, failure mechanism). The dissipative range limits peak discharge current while still removing charge promptly. Conductive materials still have a role for grounded shielding, bleeding charge from the tool body, and *non-contact-with-device* parts of the structure.

### Resistance Classes and Measurement

**Common classification** (typical values from widely used ESD standards; confirm against the governing specification):

| Class | Surface Resistance Range (Ω) | Typical Behavior |
| --- | --- | --- |
| Conductive | Below about $1\times10^{4}$ (ANSI/ESD S541 lists conductive as less than $1\times10^{4}$ Ω resistance to ground; some documents use up to $1\times10^{5}$ Ω) | Charge flows easily; fast discharge if contacted by a charged item |
| Static dissipative | About $1\times10^{4}$ or $1\times10^{6}$ to $1\times10^{9}$ (varies by standard; commonly cited as $10^{6}$ to $10^{9}$ for surface resistance and up to $10^{11}$ for resistance-to-ground limits in some programs) | Charge drains at a controlled rate |
| Insulative | Above about $1\times10^{11}$ | Charge persists and cannot be grounded by wire contact |

Different documents use different ranges and measurement geometries, so a number quoted in one standard cannot be compared directly with a number in another. For ESD-protective flooring, packaging, and worksurfaces, the specifications also differ.

**Types of resistance measurement**

| Measurement | Definition | Typical Use |
| --- | --- | --- |
| Surface resistance ($R_s$) | Resistance between two electrodes on the surface of a material | Characterizing coatings, films, and plastics |
| Surface resistivity ($\rho_s$) | Surface resistance normalized for geometry, in ohms per square (Ω/sq) | Comparing materials independent of sample size |
| Volume resistance and volume resistivity ($\rho_v$) | Resistance through the thickness of the material, in ohm-centimeters (Ω·cm) | Characterizing bulk-filled polymers and elastomers |
| Resistance point-to-point ($R_{p2p}$) | Resistance between two points on the surface of an item | Checking uniformity over a tool |
| Resistance to ground ($R_{tg}$) | Resistance from a surface point to the facility ground | Qualifying a complete end-effector on a robot |
| Charge decay time | Time for an applied voltage on a charged plate or part to fall to a set fraction (for example, from 1,000 V to 100 V) | Evaluating ionizers and dissipative materials in dynamic conditions |

For a rectangular sample of length $L$, width $W$, and thickness $t$ measured through the thickness (volume resistance $R_v$) the resistivity is:

$$\rho_v = R_v\,\frac{A}{t} = R_v\,\frac{L\,W}{t}$$

For surface measurements with concentric ring electrodes of inner radius $r_1$ and outer radius $r_2$, the surface resistivity is:

$$\rho_s = R_s\,\frac{2\pi}{\ln(r_2/r_1)}$$

For a concentric ring probe of the common geometry (approximate), the geometric factor is about 10 for a 2.5 in. / 3.0 in. electrode arrangement, giving $\rho_s \approx 10\,R_s$ [Inference; verify with the probe manufacturer's stated geometric factor].

Surface resistivity is quoted in "ohms per square" because the resistance of a square patch of film is independent of the square's size.

**Key test standards and methods**

| Standard | Scope |
| --- | --- |
| ANSI/ESD S20.20 and IEC 61340-5-1 | ESD control program requirements for protecting electronic parts, assemblies, and equipment |
| ANSI/ESD STM11.11 | Surface resistance measurement of static dissipative planar materials |
| ANSI/ESD STM11.12 | Volume resistance measurement of static dissipative planar materials |
| ANSI/ESD STM11.13 | Two-point resistance measurement |
| ANSI/ESD STM4.1 | Worksurface resistance measurements |
| ANSI/ESD STM97.1 and STM97.2 | Personnel and footwear resistance and body voltage (for operator interaction with tooling) |
| ANSI/ESD S541 | Packaging materials for ESD-sensitive items |
| ANSI/ESD STM3.1 | Ionizer performance |
| ANSI/ESD SP10.1 | Automated handling equipment (AHE) guidance, including techniques for assessing electrostatic hazards in robots and handlers |
| ASTM D257 | DC resistance or conductance of insulating materials |
| IEC 61340-2-3 | Methods for determining resistance and resistivity of solid planar materials used to avoid electrostatic charge accumulation |
| IEC TS 60079-32-1 | Electrostatic hazards in potentially explosive atmospheres |
| ANSI/ESD SP10.1, ESD TR53 | Compliance verification of ESD protective equipment and materials |

**Measurement practice**

1. Condition the sample or tool at the specified temperature and relative humidity (many standards specify about 12% RH for low-humidity ESD tests and about 50% RH for baseline tests). Resistance of many dissipative polymers changes substantially with humidity.
2. Use a calibrated resistance meter and electrodes of the specified geometry, and apply the specified test voltage (for example, 10 V for materials below $10^{6}$ Ω and 100 V for higher resistances, per commonly used methods).
3. Measure on the surfaces that actually touch the part or the hand, not only on a sample coupon.
4. Record the environment, instrument, electrode type, applied voltage, and reading, and repeat after cleaning, wear, and aging.

### Conductive and Dissipative Polymers

**Strategies for making a polymer conductive or dissipative**

| Strategy | How It Works | Strengths | Limitations |
| --- | --- | --- | --- |
| Carbon black filled | Conductive carbon particles form a network once concentration passes the *percolation threshold* | Low cost, tunable resistance, widely available | Black color; shedding of carbon particles (sloughing) in some grades; resistance can be sensitive to loading and processing; may reduce toughness |
| Carbon fiber filled | Chopped carbon fiber forms a conductive network and also adds stiffness | High stiffness and strength; lower expansion; good conductivity at moderate loadings | Anisotropy in molded and 3D-printed parts; black; abrasive; fiber ends can shed |
| Carbon nanotube (CNT) filled | Very high aspect-ratio filler percolates at low loading | Low loadings preserve mechanical properties and surface finish; consistent resistance; low particulate shedding in good grades | Higher cost; dispersion is critical |
| Metal fiber and metal powder filled | Stainless steel fibers or metal-coated fibers form conductive paths | High conductivity and EMI shielding | Heavy; can mark or scratch parts; wear can expose fibers |
| Inherently dissipative polymers (IDP) | Polymer blends incorporating ionic or conductive polymer segments that conduct by ionic or polymeric pathways | No carbon shedding; can be clear or colored; stable surface resistance for many grades | Higher cost; humidity sensitivity for some ionic types; limited property range |
| Intrinsically conductive polymers (polyaniline, PEDOT:PSS, polypyrrole) | Conjugated polymer backbone conducts | Thin coatings, transparent options | Environmental stability limits; usually applied as a coating |
| Topical antistats | Hygroscopic surface treatment that attracts moisture, creating a conductive film | Cheap and quick | Temporary; wears off; humidity dependent; can contaminate cleanroom products; not suited to long-term tooling |
| Metallized or conductive coatings on polymers | Sputtered, plated, painted, or vapor-deposited conductive layer | Can achieve high conductivity | Adhesion and wear; coating may chip or flake |

**Percolation.** Resistivity drops sharply by many orders of magnitude over a narrow range of filler loading near the threshold, because isolated particles link into a continuous network. A common empirical model is:

$$\sigma \approx \sigma_0\,(\phi - \phi_c)^{t} \quad \text{for } \phi > \phi_c$$

where $\sigma$ is the composite conductivity, $\phi$ is the filler volume fraction, $\phi_c$ is the percolation threshold, and $t$ is a critical exponent (often around 2 for three-dimensional networks). Because the resistance changes steeply near $\phi_c$, small variations in dispersion, molding temperature, and part thickness can cause large variation in resistance. This is why batch-to-batch and part-to-part testing is important for carbon-filled dissipative plastics.

**Representative ESD-safe polymers for tooling** (properties are typical and grade-dependent):

| Material | Typical Electrical Behavior | Tooling Notes |
| --- | --- | --- |
| ESD-safe acetal (POM) | Dissipative, commonly around $10^{6}$–$10^{9}$ Ω surface resistance | Machinable stock; good wear and low friction; widely used for fingers, nests, guides |
| ESD-safe PEEK | Dissipative, commonly via carbon or CNT filler | High temperature, chemical resistance, and strength; used for wafer-handling end-effector pads and edge grippers |
| ESD-safe PEI (ULTEM-type) | Dissipative | Stiff, dimensionally stable; good for test fixtures and trays |
| ESD-safe polycarbonate (PC) and PC/ABS | Dissipative | Housings, covers, and fixtures where toughness matters |
| ESD-safe PPS | Dissipative | Chemical resistance and stiffness |
| ESD-safe PTFE and PFA (carbon-filled) | Conductive to dissipative | Chemical resistance; carbon-filled grades for fluid handling and semiconductor wet processing |
| ESD-safe PET, PETG, ABS, and nylon | Dissipative | Low-cost fixtures, covers, and trays; nylon and ABS also available as 3D-print filaments |
| ESD-safe polyurethane (cast and TPU) | Dissipative | Gripper pads and soft fingertips; carbon-loaded or inherently dissipative grades |
| ESD-safe silicone | Dissipative to conductive (carbon or metal filled) | Suction cups and pads for electronics; check hardness and cleanliness |
| ESD-safe resins (SLA) and powders (SLS) | Dissipative | 3D-printed fixtures and fingers; confirm resistance after printing and post-processing |
| ESD-safe FDM filaments (carbon-filled PLA, PETG, ABS, PA, PEEK) | Dissipative to conductive | Rapid tooling; resistance depends strongly on print orientation and layer bonding |

**3D printing caution.** Printed parts are layered and often anisotropic, so resistance may differ between the in-plane and through-thickness directions, and a conductive filament can show high resistance across layer interfaces. Measure along the actual charge path, orient layers to favor conductive paths, and verify after any smoothing, sealing, or coating step because these can insulate the surface.

**Mechanical trade-offs of fillers**

- Carbon black and carbon fiber loadings of about 5 to 25% by weight are typical, and higher loadings reduce impact strength and elongation.
- ESD grades usually have darker color, rougher surface, and a different shrinkage and warp behavior than the base resin, so check dimensions on the finished tool.
- Fillers can raise abrasiveness, so they can scratch soft parts or wear against mating surfaces.
- Particle shedding and ionic contamination matter in cleanrooms. Choose CNT-filled or inherently dissipative grades for low-shedding applications, and verify with particle counts and ionic residue tests per the process requirement.

### Conductive and Dissipative Elastomers and Pads

Suction cups, gripper pads, and seals often touch the sensitive part directly, so their resistance matters more than the body's.

| Material | Typical Approach | Notes |
| --- | --- | --- |
| Conductive silicone | Carbon- or silver-filled | Good for suction cups on electronics and wafers; check outgassing and silicone transfer limits for cleanroom and painting processes |
| Dissipative polyurethane | Carbon-loaded or IDP grades | Durable, abrasion-resistant grip pads |
| Conductive or dissipative nitrile (NBR) | Carbon-loaded | Oil-resistant vacuum cups |
| Conductive EPDM and FKM | Carbon-loaded | Harsh chemical or temperature environments; carbon-loaded FKM is common for seals |
| Conductive fluoropolymer pads | Carbon-filled PTFE or PFA | Chemical and temperature resistance |
| ESD foam (carbon-loaded polyurethane or polyethylene) | Open- or closed-cell conductive foam | Compliant gripping pads and vacuum seals on rough or porous parts |
| Conductive fabrics and brushes | Carbon fiber or stainless steel fibers | Dissipative skirts, sweeps, and grounding brushes for films and webs |

**Practical notes**

- Carbon-loaded elastomers are black and can leave carbon marks on light-colored or cosmetic parts. Test for transfer, or use a clear inherently dissipative or light-colored conductive grade.
- Dissipative resistance in elastomers often varies with compression, because contact between filler particles changes under load. Measure in the compressed state.
- Flexing, aging, and wear change resistance. Include resistance in the periodic maintenance check, and replace pads when readings drift out of range.
- Vacuum cups for glass, wafers, and displays often benefit from a dissipative cup combined with ionization, since peel separation is a strong charging mechanism.

### Metals and Conductive Coatings

Metals are inherently conductive, so a bare metal tool body provides a ground path. The concerns for end-effectors are insulating surface layers and floating (isolated) metal parts.

**Floating conductors.** An isolated metal part (for example, a screw or plate separated from the rest of the tool by insulating plastic or an anodized layer) can charge and then discharge in a single rapid, high-energy spark to a sensitive device. Bond every metal part of the tool to the ground path, or enclose it entirely in dissipative material.

**Insulating finishes.** Anodizing, powder coating, paint, and many plastic coatings are electrical insulators. A tool-changer plate that is hard anodized all over will not provide a ground path through its mating surfaces.

| Treatment | Electrical Behavior | Notes for ESD Tooling |
| --- | --- | --- |
| Hard or sulfuric anodizing | Insulating | Mask bonding surfaces or remove the coating at ground contact points |
| Chromate or trivalent chromium conversion coating on aluminum | Conductive (thin film) | Common for maintaining electrical continuity on aluminum; specified per MIL-DTL-5541 |
| Electroless nickel | Conductive | Good general finish when continuity and wear resistance are both needed |
| Zinc, zinc-nickel, tin, and gold plating | Conductive | Gold and nickel-gold for low-resistance electrical contact points |
| Black oxide on steel | Conductive in thin film | Minimal effect on continuity |
| Powder coat, paint | Insulating | Mask grounding points; or use a conductive or dissipative formulation |
| Dissipative paint and coatings | Controlled resistance | Carbon- or conductive-polymer-filled coatings for covers and non-metal parts; verify thickness and wear |
| PVD and DLC coatings | Varies; DLC is often insulating to semiconducting depending on type | Verify by measurement |

**Bonding and grounding hardware**

- Use star-tooth or serrated washers, or locally masked bolted joints, so that fastened interfaces cut through oxide or coatings and form a low-resistance connection.
- Provide dedicated bonding straps (braided copper, with a series resistor where required by the application) across moving joints such as swivels, bearings, and compliance units.
- Ensure continuity across the tool changer using a dedicated ground pin or through a conductive coating on the mating faces, and verify resistance after cycling because fretting and contamination raise the contact resistance.
- Check bearings. Grease-lubricated ball bearings and some seals are poor conductors in operation, so rotating joints may need a ground brush or conductive grease.
- Include the robot and its mounting in the ground path, and connect to the facility equipotential bonding point per the site's ESD program.

**Series (current-limiting) resistors.** In some programs, a resistor of about 1 MΩ (commonly specified for personnel grounding) or another value is placed in the ground path to limit discharge current. For automated handling, the specified approach varies by device sensitivity and standard, so follow the device manufacturer's requirements and ANSI/ESD SP10.1 guidance.

### Ground Path Design for a Robot End-Effector

A complete charge path runs from the point of part contact to ground. Every element contributes resistance.

```text
Part contact (pad or finger)
  -> finger body
    -> gripper body or actuator housing
      -> mounting plate
        -> tool changer (tool side to master side)
          -> robot flange and arm
            -> robot base
              -> facility ground (equipotential bond)
```

The total resistance to ground is the sum of the series elements:

$$R_{tg} = R_{pad} + R_{finger} + R_{body} + R_{plate} + R_{changer} + R_{robot} + R_{bond}$$

**Example**

Planned budget for a dissipative gripper (typical per-element values are assumed for illustration):

| Element | Planned Resistance (Ω) |
| --- | --- |
| Dissipative silicone pad | $5\times10^{6}$ |
| ESD-safe PEEK finger | $1\times10^{7}$ |
| Gripper body (bare aluminum) | Below 1 |
| Mounting plate and bolts | Below 1 |
| Tool changer (with ground contact) | About 1 to 10 |
| Robot arm to base (bonded) | Below 1 to 10 |
| Bond to facility ground | Below 1 |

$$R_{tg} \approx 5\times10^{6} + 1\times10^{7} + \text{(about 10)} \approx 1.5\times10^{7}\ \Omega$$

This lies within a typical dissipative target range (for example, between $10^{6}$ and $10^{9}$ Ω). The resistance is dominated by the pad and finger, which is what the design intends, so the controlled resistance sits at the contact point and the rest of the chain is a low-resistance bond.

**Design rules**

1. **Place the controlled resistance at the contact point.** Use dissipative pads and fingers at the part, and low-resistance bonding behind them.
2. **Avoid isolated conductors.** Bond every metal component. Where a metal part is unavoidably isolated, cover it fully with a dissipative material or provide a bond.
3. **Prefer one continuous path.** Parallel paths are acceptable, but avoid ground loops where robot cabling and sensors share the ground.
4. **Control insulating joints.** Tool-changer faces, rotary unions, plastic couplings, and bearings are common breaks. Add a bond path or verify continuity.
5. **Keep resistance within the specified window under all conditions.** Check at low humidity, after wear, after cleaning, and after tool-changer cycling.
6. **Account for the electronics on the tool.** Sensors, valves, and controllers carry their own ESD limits and grounding needs. Use shielded cables with shield grounded at the proper point, ferrites where needed, and housings that tie to the tool ground.
7. **Plan inspection access.** Provide a clearly marked test point on the tool for resistance-to-ground checks.

### Ionization and Non-Contact Control

Grounding can only remove charge from conductors and dissipative materials. It cannot remove charge from insulators, such as plastic films, glass, ceramic packages, and many parts being handled. Insulators need neutralization by ionized air.

| Method | Description | Typical End-Effector Use |
| --- | --- | --- |
| AC corona ionizers | High-voltage emitter pins create positive and negative ions in alternation | Bench and overhead neutralization in a work cell |
| DC and pulsed-DC ionizers | Positive and negative emitters driven separately or pulsed | Higher efficiency; can create balance drift if not managed |
| Nuclear (alpha-emitting) ionizers | Radioactive source ionizes the air | Rare; regulated; used in explosive atmospheres |
| Soft X-ray ionizers | X-rays ionize air molecules with no particle generation | Cleanroom and vacuum-chamber use; clean, no ozone |
| Compressed-air ionizing nozzles and bars | Ions delivered with a controlled air flow | Targeting a gripper pad, suction cup, or film as it peels off |

**Practical notes**

- Mount ionizers so that the ion stream reaches the contact zone and the separation point, since charge is created at separation.
- Keep ionizer balance (the offset voltage) within the specification (a commonly cited limit is about ±35 V or tighter, depending on the application), and verify with a charged plate monitor per ANSI/ESD STM3.1.
- Keep emitter points clean, because contamination reduces ion output and shifts balance.
- Ionizers do not replace grounding. Both are needed in most programs, and the ESD standards treat ionization as the countermeasure for insulators that cannot be grounded.
- Humidity control reduces static generation (many programs target about 40 to 60% RH), but humidity is not an acceptable substitute for grounding and ionization where the process is intolerant of ESD.

### Hazardous Atmospheres and Ignition Control

In areas with flammable gases, vapors, or combustible dust (paint booths, solvent cleaning, battery electrolyte filling, powder handling), the ESD concern shifts from device damage to *ignition*. Discharges from insulators and floating conductors can ignite a mixture whose minimum ignition energy (MIE) is lower than the discharge energy.

**Discharge types and relevance**

| Discharge | Typical Source | Ignition Relevance |
| --- | --- | --- |
| Spark | Isolated conductor discharging to a grounded object | Can have enough energy to ignite many vapors and dusts |
| Brush discharge | Charged insulating surface to a grounded object with a small radius | Energy is lower but can ignite many flammable gases and vapors; typically not ignition-capable for most dusts |
| Propagating brush discharge | Thin insulating layer on a grounded conductor, highly charged | High energy; can ignite gases and dusts |
| Cone discharge | Bulk powder in a silo or container | Relevant to powder handling |

**Design measures** (guidance such as IEC TS 60079-32-1 and NFPA 77 gives limits; follow the applicable regional hazardous-area regulations, such as ATEX in the EU and NEC/CEC Class and Division or Zone rules in North America):

1. Use conductive or dissipative materials throughout, and avoid large exposed insulating surfaces. The standards give maximum permissible areas and thicknesses for insulating parts that depend on the gas group and zone.
2. Bond all metal components to ground, with resistance to ground generally below $10^{6}$ Ω as a common criterion for avoiding ignition from isolated conductors.
3. Avoid ungrounded isolated metal tool parts and insulated fasteners.
4. Select cables, hoses, and brushes rated for the zone.
5. Use only certified equipment in classified areas. A robot and its tooling may need explosion-protected construction or purging, and the standards for these are specialized and regionally specific [Unverified for any specific installation; consult a hazardous-area specialist and the authority having jurisdiction].

### Dissipative Materials in Cleanroom and Semiconductor Tooling

Wafer, glass, and display handling combine ESD control with extreme cleanliness, temperature, and chemical demands.

- **Edge-grip and vacuum end-effector pads** for wafers are made of ceramic (including conductive and dissipative silicon carbide and alumina grades), carbon-filled or CNT-filled PEEK and PEI, and conductive PTFE or PFA.
- **Conductive and dissipative ceramics.** Silicon carbide (SiC) is naturally semiconducting and is available in grades suited to ESD control. Alumina is an insulator unless doped or coated. Dissipative zirconia and alumina-based composites exist for pads and standoffs.
- **Low particle shedding.** Prefer CNT-filled or IDP grades over loosely bonded carbon black grades, and polish or finish contact surfaces. Verify cleanliness through particle counts and cleaning procedures.
- **Low outgassing and ionic cleanliness.** Choose materials qualified for the cleanroom class or vacuum condition (see ASTM E595 for outgassing screening), and avoid topical antistats in vacuum and cleanroom service because they migrate and contaminate.
- **Charge during vacuum release.** Peel separation of a wafer or glass from a vacuum chuck generates significant charge, so dissipative pads, lift pins, controlled release speeds, and ionization all matter.
- **Electrostatic chucks (ESC)** intentionally use charge to clamp substrates and are a separate technology, but end-effectors that interact with them must handle residual charge when releasing the substrate.

### Selection Guidance

| Requirement | Recommended Direction |
| --- | --- |
| Electronics assembly, low cost | ESD-safe acetal, ABS, or PC/ABS fingers and nests; dissipative silicone or polyurethane pads; bonded aluminum bodies with conductive finish |
| Wafer and substrate handling | CNT-filled PEEK or PEI pads, SiC or dissipative ceramic edge grippers; low-shedding and low-outgassing materials; ionization |
| Hot parts and ESD | ESD-safe PEEK or PI-based materials; conductive ceramics; carbon-based pads; thermal breaks that preserve a ground path |
| Chemical or wet process | Carbon-filled PTFE or PFA, ESD-safe PPS or PEEK, conductive FKM or FFKM seals |
| Packaging film, web, or sheet handling | Dissipative or conductive brushes, conductive foam pads, ionization bars at the peel zone |
| Flammable atmospheres | Conductive and dissipative materials throughout, verified bonding, certified equipment |
| 3D-printed rapid tooling | ESD-safe filament, resin, or powder, tested in the printed orientation, with a dissipative paint or coating when needed |
| Cosmetic or light-colored products | Clear or light-colored IDP grades, or test carbon-filled materials for marking |
| Strict budget and low sensitivity | Standard plastics with ionization and procedural controls, where the device sensitivity allows it |

**Device sensitivity.** The level of control depends on the sensitivity of the parts being handled, quantified by ESD withstand voltage classes (for example, Human Body Model (HBM) and Charged Device Model (CDM) classes in ANSI/ESDA/JEDEC JS-001 and JS-002). Parts rated to a few hundred volts or below need stricter control, and some programs set a tool-contact target voltage limit (often on the order of 100 V or lower for the most sensitive devices) [Inference; confirm with your device specifications and the customer's ESD control plan].

### Practical Code: Decay Time and Ground Path Checker

```python
import math
from dataclasses import dataclass

PF = 1e-12


@dataclass
class Element:
    name: str
    resistance_ohm: float


def decay_time_s(r_ohm: float, c_farad: float, v0: float, v_end: float) -> float:
    """Time for an RC discharge to fall from v0 to v_end."""
    tau = r_ohm * c_farad
    return tau * math.log(v0 / v_end)


def stored_energy_j(c_farad: float, volts: float) -> float:
    return 0.5 * c_farad * volts**2


def classify(r_ohm: float) -> str:
    """Rough classification of a resistance-to-ground reading."""
    if r_ohm < 1e4:
        return "conductive"
    if r_ohm <= 1e9:
        return "static dissipative"
    return "insulative or out of range"


def check_path(elements, target_lo=1e6, target_hi=1e9):
    total = sum(e.resistance_ohm for e in elements)
    ok = target_lo <= total <= target_hi
    return total, ok


if __name__ == "__main__":
    c = 20 * PF
    v0 = 1000.0

    print(f"Stored energy at {v0:.0f} V on {c / PF:.0f} pF: {stored_energy_j(c, v0) * 1e6:.1f} uJ")
    for r in (1e7, 1e9, 1e13):
        t = decay_time_s(r, c, v0, 100.0)
        print(f"  R = {r:8.1e} ohm ({classify(r):26s}) tau = {r * c:10.4f} s, 1000 V -> 100 V in {t:10.4f} s")

    path = [
        Element("Dissipative silicone pad", 5e6),
        Element("ESD-safe PEEK finger", 1e7),
        Element("Aluminum gripper body", 0.5),
        Element("Mounting plate and bolts", 0.5),
        Element("Tool changer ground contact", 5.0),
        Element("Robot arm to base bond", 5.0),
        Element("Bond to facility ground", 0.5),
    ]
    total, ok = check_path(path)
    print(f"\nTotal resistance to ground: {total:.3e} ohm -> {classify(total)}, within 1e6..1e9 target: {ok}")
```

**Output**

```text
Stored energy at 1000 V on 20 pF: 10.0 uJ
  R =  1.0e+07 ohm (static dissipative        ) tau =     0.0002 s, 1000 V -> 100 V in     0.0005 s
  R =  1.0e+09 ohm (static dissipative        ) tau =     0.0200 s, 1000 V -> 100 V in     0.0461 s
  R =  1.0e+13 ohm (insulative or out of range) tau =   200.0000 s, 1000 V -> 100 V in   460.5170 s

Total resistance to ground: 1.500e+07 ohm -> static dissipative, within 1e6..1e9 target: True
```

The model treats the tool as a single lumped capacitor discharging through a single resistance. Real systems have distributed capacitance, nonlinear contact resistance, humidity dependence, and discharge through air gaps, so use it for screening and confirm with measurements. The classification thresholds are simplified placeholders and must be replaced with the limits in your governing standard.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" role="img">
<title>ESD Ground Path of a Robot End-Effector (svg_diagram)</title>
<rect width="680" height="330" fill="#f8f9fa" stroke="#999999" />
<text x="340" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">ESD Ground Path of a Robot End-Effector (svg_diagram)</text>
<rect x="20" y="110" width="80" height="50" fill="#f3d9a4" stroke="#7a5a1a" />
<text x="60" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Dissipative</text>
<text x="60" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">pad</text>
<rect x="120" y="110" width="80" height="50" fill="#d5e8d4" stroke="#2f6b2f" />
<text x="160" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">ESD-safe</text>
<text x="160" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">finger</text>
<rect x="220" y="110" width="80" height="50" fill="#dfe6ee" stroke="#1f3a5f" />
<text x="260" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Gripper</text>
<text x="260" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">body</text>
<rect x="320" y="110" width="80" height="50" fill="#dfe6ee" stroke="#1f3a5f" />
<text x="360" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Tool</text>
<text x="360" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">changer</text>
<rect x="420" y="110" width="80" height="50" fill="#dfe6ee" stroke="#1f3a5f" />
<text x="460" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Robot arm</text>
<text x="460" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">and base</text>
<rect x="520" y="110" width="80" height="50" fill="#e6e6e6" stroke="#555555" />
<text x="560" y="133" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Facility</text>
<text x="560" y="147" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">ground</text>
<line x1="100" y1="135" x2="118" y2="135" stroke="#b03a2e" stroke-width="2" marker-end="url(#flow)" />
<line x1="200" y1="135" x2="218" y2="135" stroke="#b03a2e" stroke-width="2" marker-end="url(#flow)" />
<line x1="300" y1="135" x2="318" y2="135" stroke="#b03a2e" stroke-width="2" marker-end="url(#flow)" />
<line x1="400" y1="135" x2="418" y2="135" stroke="#b03a2e" stroke-width="2" marker-end="url(#flow)" />
<line x1="500" y1="135" x2="518" y2="135" stroke="#b03a2e" stroke-width="2" marker-end="url(#flow)" />
<rect x="20" y="190" width="180" height="40" fill="#fdecea" stroke="#b03a2e" />
<text x="110" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Controlled resistance</text>
<text x="110" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">(about 10^6 to 10^9 ohm)</text>
<rect x="220" y="190" width="380" height="40" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="410" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Low-resistance bonded path</text>
<text x="410" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">(mask anodize; bond joints and bearings)</text>

<text x="340" y="70" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Charge flows from the part contact to ground; red arrows show the discharge path</text>

<text x="340" y="275" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Insulators in the part cannot be grounded; neutralize them with ionized air</text>

<text x="340" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Verify resistance to ground at the contact surface after assembly</text>

</svg>

### Material and Control Selection Workflow

```mermaid
flowchart TD
    A["Identify device or process sensitivity: ESD withstand level, ignition risk, cleanliness"] --> B{"Flammable atmosphere present?"}
    B -->|Yes| C["Conductive and dissipative materials, verified bonding, certified equipment per zone rules"]
    B -->|No| D{"Does the tool touch the sensitive part?"}
    D -->|Yes| E["Dissipative pads and fingers at the contact point, 1e6 to 1e9 ohm to ground"]
    D -->|No| F["Conductive or bonded structure; avoid isolated metal"]
    E --> G{"Is the part or film an insulator?"}
    F --> G
    C --> G
    G -->|Yes| H["Add ionization at the contact and peel zone; control humidity"]
    G -->|No| I["Grounding path is the primary control"]
    H --> J["Design ground path: bonding, tool changer continuity, mask insulating finishes"]
    I --> J
    J --> K{"Cleanroom or vacuum?"}
    K -->|Yes| L["Use CNT-filled or inherently dissipative low-shedding, low-outgassing grades"]
    K -->|No| M["Select by cost, wear, and mechanical needs"]
    L --> N["Measure resistance to ground and charge decay; verify at low humidity; schedule periodic checks"]
    M --> N
```

### Qualification, Verification, and Maintenance

**Acceptance checks**

1. **Incoming material.** Obtain certificates stating surface or volume resistance and the test method, and measure samples on receipt because the resistance of filled plastics varies by lot.
2. **Finished tool.** Measure resistance from each part-contact surface to the tool's ground point and to the facility ground, with the tool mounted on the robot and the tool changer engaged.
3. **Humidity sensitivity.** Condition and test at low relative humidity (for example, near 12% RH where the program requires it) as well as at ambient humidity.
4. **Charge generation test.** Cycle a representative part (or film) against the end-effector at production speed and measure peak voltage on the part with a calibrated electrostatic field meter or a charged-plate monitor. Compare to the sensitivity limit.
5. **Charge decay test.** Measure the decay time on the tool or sample with a charged plate monitor per the applicable method.
6. **Ionizer verification.** Measure decay time and offset voltage at the working distance, per ANSI/ESD STM3.1.
7. **Documentation.** Record readings, instrument calibration, environmental conditions, and the tool's serial number in the traceability file.

**Periodic maintenance**

- Re-measure resistance to ground at a defined interval (for example, at start of shift for critical processes, or weekly or monthly for stable ones), and after any maintenance, pad replacement, or cleaning.
- Replace worn pads and fingers whose resistance drifts out of range.
- Clean ionizer emitters and check balance on schedule.
- Inspect bonding straps, ground pins, and tool-changer contacts for wear, corrosion, and loosening.
- Avoid topical cleaners or sprays that leave insulating residues on dissipative surfaces. Use cleaners approved for the material and the process.

### Safety Considerations

- **Electric shock.** Dissipative and conductive materials do not make a tool safe around mains-voltage equipment. Keep the ESD ground path separate from the safety (protective earth) system, and do not use the ESD ground to replace required electrical protection. Resistors and dissipative materials in the ground path limit current but do not substitute for electrical safety design.
- **Ionizer hazards.** Soft X-ray ionizers produce ionizing radiation, so use only certified, interlocked units and follow local radiation regulations. Corona ionizers can produce small amounts of ozone, and high-voltage emitters need guarding.
- **Hazardous areas.** Static control in explosive atmospheres is governed by dedicated standards and local regulations. Do not rely on a general-purpose ESD design for classified areas.
- **Conductive dust and fibers.** Carbon and metal particles shed from conductive materials can short electronics and contaminate processes. Control shedding and clean accordingly.
- **Machining dust.** Carbon-filled and carbon-fiber plastics produce conductive dust when machined. Use extraction and keep it away from electrical equipment.
- **Robot risk assessment.** Include ESD hardware in the tool's risk assessment, and confirm that grounding, ionizers, and added cables do not interfere with emergency stop, tool-changer interlocks, or collision protection.

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Parts cling to fingers and will not release | Charge accumulating on insulating surfaces or parts | Use dissipative pads, add ionization at the release point, reduce separation speed |
| Resistance to ground reads very high or open | Insulating finish (anodize, paint, powder coat), isolated joint, or worn contact | Mask or remove coating at bonding points, add bond straps, clean and replace contacts |
| Resistance drifts upward over weeks | Pad wear, contamination, loss of surface treatment, filler damage | Clean with approved cleaners, replace pads, avoid topical antistats for long-term use |
| Resistance drops at low humidity tests but passes at ambient | Humidity-dependent dissipative material (ionic or hygroscopic types) | Choose carbon-, CNT-, or fiber-filled or inherently dissipative grades stable at low humidity |
| Device failures despite grounded tooling | Isolated metal parts discharging, insulators charging, or too-fast discharge from a highly conductive contact | Bond all metal, ionize insulators, move to dissipative contact materials |
| Carbon marks on parts | Carbon black shedding or transfer | Switch to CNT-filled, inherently dissipative, or light-colored grades; seal or coat surfaces |
| Cleanroom particle count rises | Shedding from filled plastics or worn pads | Use low-shedding grades, polish and clean contact surfaces, replace worn pads |
| Printed fixture is inconsistent | Anisotropic resistance across layers | Orient layers along the charge path, measure along the use direction, or coat with a dissipative layer |
| Intermittent sensor or vision glitches | Discharge EMI or ground loops | Shield and ground cables correctly, add ferrites, separate ESD and signal grounds as required |
| Ionizer ineffective | Wrong distance, flow, or contaminated emitters; imbalanced output | Reposition near the peel zone, clean emitters, verify balance and decay time |
| Ground path fails after tool-changer cycling | Fretting or contamination at the changer contacts | Add a dedicated ground pin or conductive coating, inspect and clean, include in periodic checks |
| Part sparks to the tool | Isolated conductor charged and discharging | Bond or enclose the conductor; verify bonding of fasteners and inserts |

### Design Checklist

- Device sensitivity, process atmosphere, and cleanliness class identified, with the governing standard and limits documented.
- Controlled-resistance material selected at every part-contact surface, with resistance checked at low humidity and under compression.
- Complete ground path defined from contact point to facility ground, including the tool changer, bearings, swivels, and robot.
- Insulating finishes (anodize, powder coat, paint) masked or replaced at bonding points, and isolated metal parts bonded or enclosed.
- Insulating parts and films addressed with ionization, and ionizer balance and decay time verified.
- Filler type, shedding, outgassing, and color-transfer risks reviewed for the process.
- 3D-printed and coated parts tested in the printed orientation and after post-processing.
- Hazardous-area requirements, if any, reviewed with a specialist and the authority having jurisdiction.
- Acceptance tests, periodic checks, and replacement criteria defined and recorded with the tool's traceability file.
- ESD hardware included in the robot risk assessment and kept separate from the electrical safety earth.

**Conclusion**

Static dissipative and conductive materials make end-effectors safe for electrostatically sensitive parts and processes by controlling both how much charge is generated and how quickly it leaves. The reliable designs place a controlled-resistance material at the contact point, back it with a continuous low-resistance bonded path to ground, neutralize insulating parts with ionization, mask or avoid insulating finishes along the path, and prove the result by measuring resistance, charge decay, and part voltage on the finished tool.

**Related Topics**

- Ionization and charge neutralization systems for robotic cells
- ESD control programs and standards (ANSI/ESD S20.20, IEC 61340-5-1)
- Cleanroom and wafer-handling end-effector design
- Vacuum cups and pads for electronics, glass, and film handling
- EMI shielding and cable grounding on robot tooling
- Conductive and dissipative additive manufacturing materials
- Hazardous-area (ATEX and Class/Division) robot and tooling design
- Triboelectric charging and material selection for web and film handling
- Conductive coatings and surface treatments for tooling
- Measurement methods for resistance, resistivity, and charge decay