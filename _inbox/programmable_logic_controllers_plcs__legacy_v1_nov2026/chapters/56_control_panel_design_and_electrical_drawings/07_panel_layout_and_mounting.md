## Panel Layout and Mounting


### Overview

A **control panel** (also called a control cabinet or industrial control panel) is an enclosure that houses the electrical and electronic equipment of a machine or process: the Programmable Logic Controller (PLC), power supplies, circuit protection, motor starters or drives, relays, terminals, and the operator interface. **Panel layout** is the planned physical arrangement of that equipment inside and on the enclosure. **Mounting** is how the enclosure, backplate, rails, ducts, and devices are fastened and bonded.

Layout is not cosmetic. It determines thermal behavior, electromagnetic noise coupling, serviceability, safety clearances, and how quickly a technician can find and replace a failed part. A schematic can be correct while a poor layout still causes overheating, noisy analog signals, nuisance PLC faults, or an unserviceable cabinet.

**Key Points**

- Layout starts from three inputs: the electrical schematic and bill of materials, the installation environment (temperature, dust, water, corrosion, vibration), and the applicable standards.
- Group equipment into **zones** by function, voltage level, heat output, and noise sensitivity, then place zones so that heat, noise, and wiring paths work in your favor.
- Thermal design is part of layout. Calculate the heat load before fixing the enclosure size.
- Follow each manufacturer's mounting clearances and orientation. These are binding for warranty and rating.
- Plan **spare space** (commonly 20% to 25%) for future devices, and keep serviceable parts accessible.
- Mount everything so protective bonding is continuous and ingress protection (IP or NEMA rating) is not compromised by cutouts and entries.
- Document the layout on a dimensioned drawing that matches the schematic's device tags.
- Numeric clearances and limits vary by product, standard edition, and jurisdiction. Confirm against the datasheet and the code in force.

---

### Standards and Regulatory Framework

| Standard or Regulation | Scope Relevant to Layout and Mounting |
| --- | --- |
| IEC 60204-1 | Electrical equipment of machines. Covers location, mounting, enclosures, accessibility, and wiring practices. |
| NFPA 79 | US counterpart for industrial machinery. Chapter 11 covers control equipment location, mounting, and enclosures. |
| UL 508A | Industrial control panels in North America. Covers construction, spacings, component selection, and short-circuit current rating (SCCR). |
| NEC (NFPA 70), including Article 409 and Section 110.26 | Panel requirements and working space in front of electrical equipment. |
| IEC 61439 series | Low-voltage switchgear and controlgear assemblies, including temperature-rise verification. |
| IEC 60529 | IP code (ingress protection). |
| NEMA 250 | Enclosure type ratings used in North America. |
| IEC 62262 | IK code (impact protection). |
| IEC 60890 | Method for estimating temperature rise in assemblies, including effective cooling surface area. |
| IEC 60715 | Dimensions of DIN rails (for example the 35 mm rail) used for device mounting. |
| EU Low Voltage Directive, EMC Directive, and Machinery legislation | CE marking in the European market. The Machinery Regulation (EU) 2023/1230 is due to replace Directive 2006/42/EC from 20 January 2027. Verify current applicability. |

Clause numbers and numeric limits differ between editions. Treat the figures below as typical engineering practice and verify them against the edition and jurisdiction that apply to your project.

---

### Enclosure Selection

#### Ingress and Impact Ratings

The **IP code** has two digits. The first digit rates protection against solid objects and dust (5 is dust-protected, 6 is dust-tight). The second rates protection against water (4 is splashing, 5 is water jets, 6 is powerful jets, 7 is temporary immersion). **NEMA 250 type ratings** also include tests for corrosion, icing, oil, and gasket aging, so they are not purely equivalent to IP ratings.

| NEMA Type | Typical Use | Approximate IP Equivalent |
| --- | --- | --- |
| 1 | Indoor, clean, dry | IP10 |
| 3R | Outdoor, rain and sleet, ice formation not harmful | IP14 |
| 12 | Indoor, dust, dripping non-corrosive liquids | IP52 |
| 13 | Indoor, dust, oil and coolant spray | IP54 |
| 4 | Indoor or outdoor, hose-directed water, dust-tight | IP66 |
| 4X | As Type 4 plus corrosion resistance | IP66 |
| 6P | Prolonged submersion | IP67 |

NEMA 250 publishes only the NEMA-to-IP direction, as an approximate conversion. An IP-rated enclosure cannot be assumed to meet a NEMA type. Confirm with the manufacturer's certification.

#### Material Selection

| Material | Strengths | Limitations |
| --- | --- | --- |
| Painted or powder-coated mild steel | Low cost, strong, good shielding | Corrodes if the coating is breached, not for washdown or chemicals |
| Stainless steel (304) | Hygienic, washdown, good corrosion resistance | Higher cost, poorer heat dissipation than painted steel |
| Stainless steel (316) | Better resistance to chlorides and chemicals | Highest cost among the common metals |
| Aluminum | Light, corrosion resistant, good heat dissipation | Less rigid, may need additional bonding care |
| Polycarbonate or glass-reinforced polyester | Corrosion proof, non-conductive | No electromagnetic shielding, lower heat dissipation, UV rating needed outdoors |

Hazardous (classified) locations need enclosures and protection concepts certified for that area (for example pressurized or flameproof). That is outside normal panel layout and requires the applicable area-classification rules.

#### Sizing the Enclosure

Enclosure size depends on the sum of device footprints plus space for wiring duct, device clearances, wire bending, thermal needs, and spares. A workable first-pass method:

1. List all devices with width, height, and depth from the datasheets.
2. Sum the footprint areas and multiply by a layout factor (commonly 2.0 to 3.0) to allow for ducts, spacing, and wiring space [Inference: a planning rule of thumb, not a standard value].
3. Add 20% to 25% spare backplate area.
4. Check the depth stack (see the Depth Check below).
5. Confirm thermal feasibility, then adjust.

**Depth Check**

The internal depth of the enclosure must exceed the sum of: backplate standoff, rail height, device depth, and wire bending space (plus the depth of any door-mounted device that protrudes inward).

**Example (illustrative values)**

| Item | Depth |
| --- | --- |
| Backplate standoff from enclosure rear wall | 20 mm |
| DIN rail (35 mm by 7.5 mm profile) | 7.5 mm |
| PLC module depth (from datasheet) | 75 mm |
| Wire bend and connector space | 35 mm |
| **Total required** | **137.5 mm** |

A 200 mm deep enclosure leaves room. If a door-mounted HMI protrudes 40 mm inward, the clearance between its rear and the nearest device on the plate must also be verified.

---

### Layout Planning Workflow

```mermaid
flowchart TD
    A["Collect schematics, BOM, and site conditions"] --> B["Select enclosure type, material, and IP or NEMA rating"]
    B --> C["Estimate heat load of all devices"]
    C --> D["Choose preliminary enclosure size with spare space"]
    D --> E["Assign zones: power, heat sources, control, terminals"]
    E --> F["Place rails, ducts, and devices on backplate"]
    F --> G["Place door devices and cable entries"]
    G --> H{"Clearances, duct fill, thermal and EMC checks pass?"}
    H -- "No" --> I["Adjust placement or enclosure size"]
    I --> E
    H -- "Yes" --> J["Design review and release of layout drawing"]
    J --> K["Fabricate backplate and enclosure"]
    K --> L["Assemble, wire, and inspect"]
    L --> M["Update as-built documentation"]
```

---

### Zoning and Device Placement

#### Typical Backplate Zoning

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 560" width="760" height="560" role="img" aria-label="Typical backplate layout, front view">
<rect x="0" y="0" width="760" height="560" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Typical Backplate Layout, Front View (svg_diagram)</text>
<rect x="40" y="44" width="560" height="470" rx="4" fill="#f1f3f5" stroke="#495057" stroke-width="2" />
<rect x="52" y="54" width="150" height="56" rx="4" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="127" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Main disconnect</text>
<text x="127" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">door-handle interlocked</text>
<rect x="212" y="54" width="200" height="56" rx="4" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="312" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Branch protection (MCBs)</text>
<rect x="422" y="54" width="166" height="56" rx="4" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="1.5" />
<text x="505" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Surge protection (SPD)</text>
<rect x="52" y="118" width="536" height="14" fill="#ced4da" stroke="#868e96" />
<text x="320" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#343a40">Wiring duct (power)</text>
<rect x="52" y="140" width="170" height="104" rx="4" fill="#fdecec" stroke="#c92a2a" stroke-width="1.5" />
<text x="137" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">VFD (heat source)</text>
<text x="137" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">keep vendor clearances</text>
<rect x="232" y="140" width="170" height="104" rx="4" fill="#fdecec" stroke="#c92a2a" stroke-width="1.5" />
<text x="317" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Contactors, motor protection</text>
<rect x="412" y="140" width="176" height="104" rx="4" fill="#fdecec" stroke="#c92a2a" stroke-width="1.5" />
<text x="500" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">24 VDC supplies</text>
<text x="500" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">and redundancy module</text>
<rect x="52" y="252" width="536" height="14" fill="#ced4da" stroke="#868e96" />
<text x="320" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#343a40">Wiring duct (power to control boundary)</text>
<rect x="58" y="274" width="64" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="90" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">CPU</text>
<rect x="126" y="274" width="48" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="150" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">DI</text>
<rect x="178" y="274" width="48" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="202" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">DO</text>
<rect x="230" y="274" width="48" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="254" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">AI</text>
<rect x="282" y="274" width="48" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="306" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">AO</text>
<rect x="350" y="274" width="110" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="405" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Interposing relays</text>
<rect x="470" y="274" width="118" height="80" rx="4" fill="#e6f7ee" stroke="#2b8a3e" stroke-width="1.5" />
<text x="529" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Safety relay</text>
<rect x="52" y="356" width="536" height="8" fill="#868e96" />
<text x="320" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#495057">DIN rail (35 mm), bonded to the backplate</text>
<rect x="52" y="386" width="536" height="14" fill="#ced4da" stroke="#868e96" />
<text x="320" y="397" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#343a40">Wiring duct (signal and field)</text>
<rect x="52" y="408" width="140" height="56" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="1.5" />
<text x="122" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Power terminals</text>
<rect x="202" y="408" width="290" height="56" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="1.5" />
<text x="347" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Field I/O terminals</text>
<rect x="502" y="408" width="86" height="56" rx="4" fill="#fff4e0" stroke="#e8590c" stroke-width="1.5" />
<text x="545" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">PE bar</text>
<rect x="52" y="474" width="536" height="32" rx="4" fill="none" stroke="#495057" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="320" y="494" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Gland plate and cable entry (bottom)</text>
<rect x="612" y="62" width="14" height="14" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="632" y="74" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Incoming power</text>
<rect x="612" y="88" width="14" height="14" fill="#fdecec" stroke="#c92a2a" />
<text x="632" y="100" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Heat producers</text>
<rect x="612" y="114" width="14" height="14" fill="#e6f7ee" stroke="#2b8a3e" />
<text x="632" y="126" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Control, low voltage</text>
<rect x="612" y="140" width="14" height="14" fill="#fff4e0" stroke="#e8590c" />
<text x="632" y="152" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Terminals, field side</text>

<text x="612" y="200" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">Separate power and</text>

<text x="612" y="216" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">signal in different</text>

<text x="612" y="232" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">ducts and cross at</text>

<text x="612" y="248" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">90 degrees.</text>

<text x="612" y="290" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">Hot devices high so</text>

<text x="612" y="306" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">rising air does not</text>

<text x="612" y="322" font-family="Arial, sans-serif" font-size="11" fill="`#495057`">pass over the PLC.</text>

</svg>

This is an illustrative arrangement. Actual placement depends on device sizes, the cooling method, and where cables enter.

#### Placement Rules

1. **Put the main disconnect near the incoming feeder entry.** Keep the unprotected incoming conductors short and clearly separated from the rest of the wiring.
2. **Group by function and follow the schematic.** Arrange devices in the same order as the circuit sheets so a technician can trace from drawing to hardware.
3. **Place heat sources high or in their own compartment.** Variable frequency drives (VFDs), power supplies, transformers, and large contactors warm the air around them. Warm air rises, so devices above a heat source see higher temperatures than devices below it. Braking resistors usually run very hot and are normally mounted outside the enclosure or in a ventilated section.
4. **Keep the PLC and sensitive electronics away from heat and electrical noise.** Place them away from VFDs, contactor coils, relays, and transformers. Follow the manufacturer's installation guidance for distance.
5. **Balance competing rules.** Heavy hot devices (such as transformers) pull in two directions: low for weight, high for heat. Resolve this with separate compartments, side-by-side placement, or external mounting rather than ignoring either concern.
6. **Segregate voltage systems.** Keep power circuits apart from extra-low-voltage control and signal circuits, and keep Class 2 or PELV/SELV circuits apart from line-voltage wiring, using separate ducts, barriers, or distance.
7. **Place field terminals near the cable entry.** Terminals for field wiring typically sit low or at one side, so incoming cables do not cross the whole panel.
8. **Keep adjustable and replaceable parts within easy reach.** IEC 60204-1 (clause 11.2.2) is commonly cited as placing items that need replacement or adjustment roughly 0.4 m to 2.0 m above the servicing level, and terminals at least about 0.2 m above it. Verify against the edition in force.
9. **Reserve spare space.** Leave 20% to 25% spare area on the backplate, spare rail length, spare terminals, and spare I/O channels (often 10% to 20%).

---

### Spacing, Clearances, and Wiring Duct

#### Clearance Guidelines

| Item | Typical Practice | Source of Truth |
| --- | --- | --- |
| Space above and below PLC modules | Often 25 mm to 75 mm | Manufacturer datasheet |
| VFD clearances above and below | Often 100 mm or more | Drive installation manual |
| Device terminals to wiring duct edge | Often 25 mm to 40 mm, enough for wire bending | Wire size and manufacturer data |
| Device to enclosure wall or door | Enough to close the door and bend wires | Mechanical check |
| Between devices on a rail | Per datasheet, since some allow side-by-side mounting | Manufacturer datasheet |
| Working space in front of the panel | NEC 110.26 gives minimum dimensions (commonly about 0.9 m depth in typical conditions) | Applicable code and condition |

The values marked "often" or "typical" are practice-based and [Unverified] for any specific product. Manufacturer clearances override generic guidance.

#### Wiring Duct

**Wiring duct** (also called cable duct or wireway) is slotted or solid channel that holds and organizes conductors between devices. Duct is typically sized by the **fill ratio** $\phi$, the fraction of its internal cross-section occupied by conductors.

$$N_{max} = \left\lfloor \frac{\phi \cdot A_{duct}}{A_{cond}} \right\rfloor$$

where $A_{duct}$ is the internal cross-sectional area and $A_{cond}$ is the cross-sectional area of one insulated conductor (including insulation). Fill limits depend on the standard, local code, and duct manufacturer. A fill of about 40% to 50% is common practice for panel wiring duct [Unverified: confirm against the duct datasheet and the applicable code].

**Example (illustrative values)**

A duct has an assumed internal area $A_{duct} = 3000\ \text{mm}^2$. The conductors have an outer diameter of 3.0 mm, so $A_{cond} = \pi \times 1.5^2 \approx 7.07\ \text{mm}^2$. At $\phi = 0.40$:

$$N_{max} = \left\lfloor \frac{0.40 \times 3000}{7.07} \right\rfloor = \left\lfloor 169.7 \right\rfloor = 169$$

**Output**

About 169 conductors of this size fit at a 40% fill. Plan duct with future spare capacity in mind. If the duct is already near the limit on day one, additions will not fit.

#### Duct Routing Practice

- Run duct horizontally between device rows and vertically at the sides, so conductors reach terminals with short, tidy paths.
- Keep power and signal in separate ducts, or use a metal divider in a shared duct.
- Use duct covers that stay accessible. Do not mount labels on covers that are removed during service.
- Provide strain relief and support for conductors that leave the duct toward a device or the door.
- Leave enough conductor slack for service without excess loops that crowd the panel.

---

### Mounting Methods

#### Backplate (Mounting Plate)

The **backplate** is a flat plate (commonly galvanized or zinc-plated steel, often 2 mm to 3 mm thick) mounted inside the enclosure on which the devices are fixed. Using a removable backplate lets the shop assemble and wire the panel on a bench and install the finished plate as a unit.

- Mount the plate on standoffs or adjustable rails so its depth can be set for the device stack.
- Use a plate that is bare conductive metal (zinc-plated, not painted) where devices rely on it for bonding, or provide dedicated bonding conductors.
- Bond the backplate to the enclosure and to the protective earth (PE) system with a conductor sized by the applicable standard.
- Keep drilled and tapped holes clean, and remove metal chips before energizing.
- Check that the plate and its fasteners support the total weight of mounted devices, with margin.

#### DIN Rail Mounting

A **DIN rail** is a standardized metal rail onto which devices clip. The common 35 mm wide rail comes in a 7.5 mm deep and a 15 mm deep profile (IEC 60715).

- Use the rail type specified for the device. Heavy devices may need the deeper rail or additional fixing screws.
- Fasten the rail to the plate with screws at regular intervals. Typical spacing guidance is on the order of 100 mm to 200 mm, and closer in vibration environments [Unverified: follow rail and device manufacturer recommendations].
- Deburr cut rail ends and keep them free of paint, so devices that ground through the rail make good contact.
- Install **end stops** (end clamps) at both ends of each device group so devices do not slide.
- Mount PLC and I/O modules in the orientation specified by the manufacturer. Many are specified for horizontal rail mounting on a vertical plate for convection cooling, and other orientations may need derating [Unverified: depends on product].

#### Direct (Screw) Mounting

Large devices (VFDs, transformers, some power supplies, larger breakers) are often screwed directly to the backplate.

- Use the fastener size and thread type from the manual, and apply the specified torque.
- Use threaded holes or captive nuts rather than relying on thin sheet metal alone.
- Use star or serrated washers or bonding hardware where an electrical bond is intended, and avoid damaging the plate's corrosion protection.
- Maintain the required air space around heat-producing devices.

#### Enclosure Mounting

| Method | Notes |
| --- | --- |
| Wall mounting | Use all provided mounting lugs. Select anchors for the wall material and the total loaded weight, with a safety factor from the anchor manufacturer. Check that the wall is flat so the enclosure does not twist and break gasket sealing. |
| Floor-standing | Needs a level base and possibly plinth, anchoring, and cable entry beneath. Allow front and, where required, rear access. |
| Pedestal or post | Common for outdoor or field panels. Check wind and structural loads. |
| Machine-mounted | Check vibration, and use anti-vibration mounts where appropriate. |
| Seismic regions | May require seismic-rated mounting and anchoring per the applicable code. |

For wall-mounted enclosures, avoid creating new holes through the top or the rear wall of rated enclosures. Drilled penetrations compromise the rating unless sealed by a rated fitting.

---

### Door-Mounted Devices and Operator Interface

Devices on the door (HMI, pilot lights, selector switches, pushbuttons, emergency stops, disconnect handle) are the panel's interface with people.

- **Height:** hand-operated controls should be reachable from the operator's position. IEC 60204-1 requires operator controls to be at least about 0.6 m above the servicing level. Ergonomic practice often keeps them below roughly 1.7 m [Inference: practice, not a fixed limit].
- **Cutouts:** use the datasheet cutout dimension and gasket. Cutouts should be punched or cut cleanly. Seal rated enclosures with the gasket supplied for the device.
- **Door strength:** heavy HMIs may need door reinforcement. Hinges should carry the extra weight.
- **Wiring to the door:** use flexible conductors, with a service loop on the hinge side, supported so repeated door movement does not fatigue the conductor. Use spiral wrap or a flexible harness.
- **Door bonding:** bond the door to the enclosure frame with a flexible bonding strap or conductor. Do not rely on hinges.
- **Emergency stop:** use a clearly identified, unobstructed, red mushroom button on a yellow background where required, and keep the emergency stop circuit independent of PLC logic unless the safety design allows otherwise.
- **Main disconnect handle:** an interlocked handle prevents door opening when the disconnect is ON, with a defeat mechanism for authorized personnel.
- **Depth and clearance:** confirm that devices protruding into the enclosure do not hit devices on the backplate when the door closes.

---

### Thermal Management

Every device dissipates part of its power as heat. If enclosure temperature rises beyond the lowest component rating, reliability falls, and components may derate or shut down. Thermal design is done at layout time because the enclosure size, cooling method, and device placement all depend on it.

#### Heat Balance

Let $P_v$ be the total heat dissipated by all devices (in watts), $k$ the heat transfer coefficient of the enclosure wall, $A$ the effective surface area that exchanges heat with free air, $T_i$ the allowed maximum internal temperature, and $T_a$ the maximum ambient temperature, with $\Delta T = T_i - T_a$.

$$P_d = k \cdot A \cdot \Delta T$$



$$P_{net} = P_v - P_d$$

If $P_{net} \le 0$, the enclosure dissipates the heat passively. Otherwise cooling must remove $P_{net}$.

Typical $k$ values are about 5.5 W/(m²·K) for painted sheet steel, about 3.7 W/(m²·K) for stainless steel, about 12 W/(m²·K) for aluminum, and about 3.5 W/(m²·K) for plastic. These are approximate and depend on the manufacturer and test method [Unverified for a specific product]. IEC 60890 gives a standard way to compute the effective area $A$, with factors for each surface depending on how the enclosure is mounted. The simplified calculation below sums the free surfaces and is only a first estimate.

#### Fan-and-Filter Airflow

Required airflow follows from the heat capacity of air:

$$\dot{V} = \frac{f \cdot P_{net}}{\Delta T}$$

Here $\dot{V}$ is airflow in m³/h and $f$ is a constant. Physically, $\dot{V} = \frac{3600\,P_{net}}{\rho\, c_p\, \Delta T}$ with air density $\rho \approx 1.2\ \text{kg/m}^3$ and specific heat $c_p \approx 1005\ \text{J/(kg·K)}$, giving about 2.98. Vendor sizing practice commonly uses $f \approx 3.1$ at sea level (slightly conservative), and a larger $f$ at altitude, because thinner air carries less heat per volume. Choose a fan whose free-blowing airflow is well above the computed value, since filters and louvers reduce actual flow. A margin of 1.5 to 2 times is common practice [Inference].

Unit conversion for US datasheets: 1 W is approximately 3.412 BTU/h.

**Example**

Wall-mounted painted steel enclosure, 800 mm wide, 1200 mm high, 300 mm deep. The rear faces the wall, so the free surface area is:

$$A = 0.8 \times 1.2 + 2(1.2 \times 0.3) + 2(0.8 \times 0.3) = 2.16\ \text{m}^2$$

| Heat Source | Assumed Loss |
| --- | --- |
| 5.5 kW VFD at about 3% loss | 165 W |
| 24 VDC supply, 480 W output at 90% efficiency | about 53 W |
| PLC CPU and I/O | 40 W |
| Breakers, contactors, relays | 60 W |
| Terminals and miscellaneous | 20 W |
| **Total $P_v$** | **338 W** |

Design limits: $T_a = 35\ °\text{C}$ and $T_i = 45\ °\text{C}$ (chosen from the lowest derated component rating), so $\Delta T = 10\ \text{K}$.

```python
def thermal_check(loads_w, area_m2, k, t_int_max, t_amb_max, f=3.1):
    pv = sum(loads_w.values())
    dt = t_int_max - t_amb_max
    p_diss = k * area_m2 * dt          # passive dissipation through walls
    p_net = pv - p_diss                # heat that cooling must remove
    result = {
        "Pv_W": pv,
        "dT_K": dt,
        "P_dissipated_W": round(p_diss, 1),
        "P_net_W": round(p_net, 1),
    }
    result["airflow_m3h"] = 0.0 if p_net <= 0 else round(f * p_net / dt, 1)
    return result

loads = {"VFD": 165, "PSU": 53, "PLC": 40, "Switchgear": 60, "Misc": 20}
area = 0.8 * 1.2 + 2 * (1.2 * 0.3) + 2 * (0.8 * 0.3)   # 2.16 m2
print(thermal_check(loads, area, k=5.5, t_int_max=45, t_amb_max=35))
```

**Output**

```text
{'Pv_W': 338, 'dT_K': 10, 'P_dissipated_W': 118.8, 'P_net_W': 219.2, 'airflow_m3h': 68.0}
```

The walls dissipate about 119 W, so cooling must remove about 219 W. A fan-and-filter unit needs roughly 68 m³/h of actual delivered airflow, so select a fan rated well above that. If the ambient air is dusty or wet, a fan-and-filter unit is not suitable, because it reduces the enclosure rating (commonly to about IP54 or lower). Use a closed-loop method instead.

#### Cooling Method Selection

| Method | How It Works | Strengths | Limits |
| --- | --- | --- | --- |
| Passive (walls only) | Heat conducts through the wall to ambient | No moving parts | Only for low heat loads |
| Fan and filter | Draws in filtered ambient air | Low cost, simple | Requires $T_i > T_a$ and clean air, lowers IP rating |
| Air-to-air heat exchanger | Closed internal loop, separate external loop | Keeps rating, works in dusty areas | Requires $T_i > T_a$, limited capacity |
| Air conditioner | Refrigeration cycle | Can cool below ambient, keeps rating | Higher cost and power, needs condensate management and maintenance |
| Thermoelectric (Peltier) | Solid-state heat pump | Small loads, no refrigerant | Low efficiency |
| Vortex cooler | Compressed air | Simple, no electrical parts | Uses compressed air continuously |

#### Thermal Layout Practices

- Place temperature-sensitive devices low or away from the heat plume, and heat sources high.
- Add an internal circulation fan to reduce vertical temperature stratification where needed.
- Do not block ventilation openings on devices. Keep duct and wiring from covering slots.
- Do not mount cooling unit air inlets and outlets so that they short-circuit.
- Check device derating curves: many PLCs, power supplies, and drives reduce output above specified temperatures and above specified altitudes (commonly 1000 m or 2000 m).
- For condensation risk (outdoor panels, temperature swings), add an anti-condensation heater with a thermostat or hygrostat, mounted low and guarded against contact.

---

### Electromagnetic Compatibility (EMC) Considerations

Electromagnetic noise from VFDs, contactor coils, relays, and switching power supplies can corrupt analog signals and communication links in a PLC.

- Separate power and low-level signal wiring. A separation of about 100 mm to 200 mm between parallel runs is commonly cited, and wiring should cross at 90 degrees where it must cross [Unverified: follow the manufacturer's EMC installation guide].
- Keep VFD output (motor) cables short, shielded, and apart from signal cables. Terminate shields at the entry point with 360-degree EMC glands, and bond shields to the grounded backplate or a shield bar.
- Install suppression (RC snubbers, flyback diodes, varistors) across inductive loads.
- Use a bare, bonded metal backplate as a common reference. Short, wide bonding connections beat long, thin ones at high frequency.
- Keep the PLC and its I/O wiring away from VFD heatsinks and line reactors.
- Where a VFD needs an EMC filter, mount the filter close to the drive on the grounded plate, with short connections.

---

### Grounding and Bonding of Mounted Components

- Provide a **PE bar** (protective earth busbar) connected to the incoming PE conductor, with a conductor to every metal part that must be bonded: backplate, door, rails, device frames, and gland plate.
- Keep PE terminals separate from neutral terminals, and bond neutral to earth only at the point the system design requires.
- Remove paint under bonding hardware, use star or serrated washers, and re-protect the bare area against corrosion.
- Use identification by color (green-yellow for PE) per the applicable standard.
- Verify continuity of the protective bonding circuit during inspection.

---

### Cable Entry and Ingress Protection

- Place the **gland plate** (a removable plate with holes for glands or conduit hubs) at the bottom of the enclosure where possible. This avoids water entering through top penetrations and lets cables hang away from the equipment.
- Use glands, hubs, and seals that match or exceed the enclosure rating (for example NEMA 4X-rated hubs for a NEMA 4X enclosure).
- Drill or punch gland holes **before** installing devices. If this is done afterward, vacuum all metal chips before energizing.
- Use EMC glands for shielded cables.
- Size entries for current and future cables, and plug unused holes with rated blanking plugs.
- Provide strain relief so a pulled cable does not stress terminals.
- Keep entries clear of live parts, with room for cable bending radius.

---

### Access, Serviceability, and Safety

- **Working space:** leave front clearance as required by the applicable code (for example NEC 110.26 in North America) and site rules, including enough room to open doors at least 90 degrees.
- **Door swing:** check that doors can open without hitting walls, machinery, or other panels.
- **Touch protection:** use finger-safe (IP2X) terminals and covers, or barriers over live parts that remain exposed when the door is open.
- **Labels and warnings:** apply the markings required by the standard, such as available fault current or SCCR (UL 508A), arc flash warning labels where required, and voltage warnings.
- **Documentation holder:** provide a pocket for the schematic and layout drawing, or a QR code to controlled documentation.
- **Lighting and outlets:** consider a service light and a service socket for large panels.
- **Lifting:** provide lifting eyes or specify a forklift pocket for large floor-standing panels, and record the total weight.
- **Ergonomics:** place frequently serviced devices where a technician does not need to kneel or reach overhead.

---

### Layout Documentation

A **panel layout drawing** is a dimensioned, scaled drawing of the enclosure interior and door. It is the manufacturing instruction for the panel shop and the reference for maintenance.

A complete layout package includes:

| Element | Content |
| --- | --- |
| Enclosure outline | External and internal dimensions, type, material, rating |
| Backplate | Outline, thickness, drilling and tapping pattern |
| Rails and ducts | Position, length, duct size, and part numbers |
| Devices | Position, device tag matching the schematic, and part number |
| Door | Cutout dimensions, device tags, and nameplate text |
| Gland plate | Hole positions and sizes with fitting types |
| Bonding points | PE bar, door strap, and plate bonding locations |
| Clearances | Dimensions that show compliance with device manuals |
| Bill of materials | Quantities, manufacturers, and ratings |
| Notes | Torque values, labeling standards, finish, weight |

Draw to scale (a 1:1 or 1:2 layout lets the shop check device spacing). Electrical CAD tools such as EPLAN Pro Panel, AutoCAD Electrical, and SolidWorks Electrical can link schematic tags to layout and generate drilling data, which reduces mismatches between drawings and the build.

Use consistent **device tags** on the schematic, the layout, and the physical label. Place permanent labels on the device or the rail, not on removable covers.

---

### Fabrication and Assembly Sequence

1. **Receive and check** the enclosure, backplate, and components against the bill of materials.
2. **Mark and machine** the backplate and enclosure: cutouts, drilling, tapping. Deburr and clean.
3. **Mount rails and ducts** on the backplate.
4. **Mount devices** in the order of the layout. Heavy devices first.
5. **Install door devices** and the door bonding strap.
6. **Wire** the panel in a planned order (power first, then control, then signals), segregating by duct.
7. **Label** devices, wires, terminals, and the enclosure.
8. **Install** the backplate in the enclosure and make bonding connections.
9. **Inspect and test** (see below).
10. **Update** the drawings to reflect as-built changes.

---

### Mechanical Verification Checklist

| Check | Pass Criterion |
| --- | --- |
| Device positions match layout drawing | Tags and positions agree |
| Clearances and orientation | Meet manufacturer datasheet requirements |
| Fasteners and torque | Tightened to specification, with torque marks if used |
| Rails and end stops | Rails secure, end stops installed |
| Duct fill and covers | Below limit, covers fitted |
| Power and signal segregation | Separate ducts or barriers, 90-degree crossings |
| Protective bonding | Continuous, with continuity tested per the standard |
| Gland plate and entries | Correct fittings, unused holes sealed |
| Door devices and flex loops | Secure, with no strain at the hinge |
| Spare capacity | Meets project spare requirement |
| Cleanliness | No metal chips, wire clippings, or debris |
| Labels | Present, legible, and consistent with drawings |
| Weight and lifting points | Recorded, rated for the load |

---

### Common Pitfalls

- **Sizing the enclosure only by device footprint:** this ignores duct, bending space, and thermal limits.
- **No spare space:** the first modification forces a new enclosure.
- **Heat sources under sensitive devices:** the heat plume raises PLC and power supply temperatures.
- **Power and signal in the same duct:** noise couples into analog and communication circuits.
- **Ignoring manufacturer clearances:** devices overheat, or the warranty is voided.
- **Fan-and-filter in dirty or wet areas:** clogged filters and ingress, with the rating lost.
- **Holes drilled after assembly:** metal chips cause short circuits.
- **Painted mounting surfaces under bonding hardware:** this breaks the protective bond.
- **Heavy door devices without reinforcement:** door sag and broken seals.
- **Door wiring without service loops:** conductor fatigue and intermittent faults at the hinge.
- **Unreachable devices:** fuses and overloads mounted too low or too high.
- **Layout and schematic out of sync:** tags differ, so maintenance is slow and error-prone.
- **Top-entry penetrations on outdoor panels:** water enters despite a high rating.
- **Skipping the depth check:** devices collide with the door or with each other.

---

**Conclusion**

Good panel layout and mounting combine mechanical, thermal, electrical, and human factors. The enclosure rating and material follow from the environment. Zoning places heat sources, power circuits, sensitive control electronics, and field terminals so that heat, noise, and wiring paths work together. Clearances, duct fill, and bonding follow the standards and the manufacturer's datasheets. A thermal calculation sets the cooling method before the enclosure size is final. A scaled, tagged layout drawing carries the design into fabrication and later maintenance. Checked against a mechanical verification list, these steps produce a panel that runs cooler, picks up less noise, passes inspection more easily, and is faster to service.

**Related Topics**

- Electrical schematic conventions and device tagging (IEC 81346, IEC 61346, ANSI/ISA)
- Wire sizing, wire color coding, and termination practices
- Short-circuit current rating (SCCR) and overcurrent protection coordination
- Grounding, bonding, and shielding in control panels
- Panel thermal calculation using IEC 60890 and vendor tools
- Enclosure ratings, hazardous-area protection concepts, and purging
- Power supply and distribution design for control panels
- EMC practices for VFD and PLC installations
- Panel labeling, nameplates, and documentation standards
- Factory acceptance testing and mechanical inspection of control panels