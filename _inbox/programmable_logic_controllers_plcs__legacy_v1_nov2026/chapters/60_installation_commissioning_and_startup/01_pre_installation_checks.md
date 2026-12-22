## Pre Installation Checks


### Overview

**Pre-installation checks** are the verification activities performed after the control system has been built and tested, and before any physical installation or energization at the final site. They confirm that the equipment, documentation, site, utilities, environment, people, tools, permits, and software configuration are all ready, so that installation can proceed safely, in the planned sequence, and without avoidable rework.

For a Programmable Logic Controller (PLC) project, these checks cover items such as:

- Receiving and inspecting control panels, modules, instruments, and cables
- Verifying that the site can physically and electrically accept the equipment (space, power, earthing, environment)
- Checking that drawings, I/O lists, network plans, and software baselines are the latest approved revisions
- Confirming safety, hazardous-area, and permit requirements
- Making sure test equipment, skilled personnel, and logistics are in place

**Key Points**

- Pre-installation checks sit between delivery (after the Factory Acceptance Test, FAT) and the start of installation and pre-commissioning work. Problems found at this stage are far cheaper to correct than problems found during energization or start-up [Inference: the relative cost varies by project].
- Checks should be systematic and recorded. Verbal assurances and memory are not a substitute for a signed checklist.
- Calculations made during design (voltage drop, power supply loading, enclosure heat, fault current) should be re-verified against **as-built and as-found site conditions**, because assumptions made earlier can be wrong.
- Safety, permits, and competence are gate items. Installation must not start while any of them is unresolved.
- A formal **Installation Readiness Review** with clear pass criteria and hold points gives management an objective decision point.
- All electrical work must be carried out by suitably qualified persons in accordance with local codes, the site's rules, and the project specification. Regulations and codes vary by region, so verify the requirements that apply.

### Position in the Project Lifecycle

**Factory Acceptance Test (FAT)** is verification of the control system at the vendor or integrator facility before shipment. **Site Acceptance Test (SAT)** is verification at the final installation site. **Pre-commissioning** covers non-process checks such as continuity, insulation, and loop checks before the system is operated with the process.

```mermaid
flowchart TD
    A["FAT complete and punch list issued"] --> B["Shipping and delivery to site"]
    B --> C["Receiving inspection and storage"]
    C --> D["Site survey and walkdown"]
    D --> E["Documentation, software, and configuration checks"]
    E --> F["Utilities, environment, and safety checks"]
    F --> G["Resources, tools, and permits check"]
    G --> H{"Installation Readiness Review: all gate items met?"}
    H -->|"No"| I["Correct findings and re-verify"]
    I --> H
    H -->|"Yes"| J["Release for installation"]
    J --> K["Installation, pre-commissioning, and SAT"]
```

### Standards and Reference Documents

| Standard or Reference | Relevance to Pre-Installation Checks |
| --- | --- |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines and industrial machinery; supply, earthing, wiring, and environmental conditions |
| IEC 61439 series | Low-voltage switchgear and controlgear assemblies (panels); ratings and verification |
| IEC 60364 series / NFPA 70 (NEC) / local wiring codes | Electrical installation requirements, earthing, protection, verification |
| IEC 61131-2 | PLC equipment requirements, including environmental and electrical conditions |
| IEC 60529 / NEMA 250 | Enclosure protection ratings (IP and NEMA types) |
| IEC 61000 series | Electromagnetic compatibility (EMC) |
| IEC 60079 series | Explosive atmospheres; selection, installation, and inspection of equipment |
| ISA 71.04 | Classification of airborne contaminants (corrosive environments) |
| IEC 61508 / IEC 61511 / ISO 13849-1 / IEC 62061 | Functional safety installation constraints and manuals |
| IEC 62443 | Industrial control system security |
| Contract, project specification, and site rules | Define the actual acceptance criteria |

Standards are revised periodically, and the Authority Having Jurisdiction (AHJ) or the customer may impose additional requirements. Verify the current edition and the applicable local codes.

### Categories of Pre-Installation Checks

#### 1. Documentation and Design Readiness

| Check | Acceptance Criterion |
| --- | --- |
| Approved-for-construction (issued for construction) drawings | Latest revisions issued and distributed; superseded copies removed from site |
| I/O list, cable schedule, loop and wiring diagrams | Match the as-built panel and the field design |
| Panel layout and general arrangement drawings | Dimensions, weights, and cable entries verified against the site |
| Network architecture and IP address plan | Complete, conflict-free, and agreed with the owner's IT/OT group |
| Hazardous-area drawings and equipment certificates | Present where applicable |
| FAT report and punch list | All critical items closed; outstanding items have owners and dates |
| Installation procedures, method statements, and risk assessments | Written, reviewed, and approved |
| Inspection and Test Plan (ITP) | Defines hold, witness, and review points for installation and pre-commissioning |
| Manufacturer manuals and datasheets | On site, current, and in a language the installers can use |
| Change orders | Approved changes reflected in drawings and the bill of materials |
| Interface agreements | Responsibilities with other contractors documented |

#### 2. Scope and Interface Verification

- Confirm who supplies and installs field instruments, cables, cable trays, junction boxes, and terminations.
- Confirm power sources, protective devices, and feed points provided by others.
- Confirm network connection points, firewall rules, and IP addresses provided by the owner.
- Confirm tie-in points with existing equipment, including shutdown windows and isolation arrangements.
- Confirm sequence and access with other trades (mechanical, piping, civil) to avoid conflict and rework.

#### 3. Site Readiness

| Area | Questions to Verify |
| --- | --- |
| Building and civil works | Is the electrical or control room complete, weather-tight, and clean (construction dust removed)? Are floor, plinth, and cutouts ready? |
| Space and clearances | Are required working clearances in front of and around panels available? Does door swing clear obstructions? |
| Access and routes | Can the panels pass through doorways, corridors, and lifts? Are the lifting route and equipment suitable? |
| Weight and floor loading | Is the structure rated for the panel weight and any lifting equipment loads? |
| Cable routes | Are trays, ducts, trenches, glands, and penetrations installed, with segregation of power and signal routes? |
| Heating, ventilation, and air conditioning (HVAC) | Is it operational and able to maintain the design temperature and humidity in the control room? |
| Lighting, fire protection, security | Are they installed and functional? |
| Earthing and lightning protection | Is the earthing system installed and tested, with a bonding point provided for the panel? |
| Temporary services | Are construction power, lighting, and communications available and protected? |
| Storage | Is a clean, dry, lockable, climate-appropriate storage area available for materials? |

Common panel working-space requirements exist in codes such as NFPA 70 (NEC) and in IEC-based national regulations. The minimum dimensions depend on voltage and conditions, so check the applicable code and the AHJ.

#### 4. Environmental Conditions

Compare the real site environment with the ratings of the equipment and enclosures:

| Factor | What to Check |
| --- | --- |
| Ambient temperature | Maximum and minimum at the installation point, including radiant heat and direct sun, against component and enclosure design limits |
| Humidity and condensation | Risk of condensation during shutdowns; need for enclosure heaters or breathers |
| Dust, water, and washdown | Enclosure IP or NEMA rating suitable for the location |
| Corrosive atmosphere | Contaminant severity (for example, ISA 71.04 classes G1 to GX); conformal coating or purged enclosures where needed |
| Vibration and shock | Mounting method and equipment limits |
| Altitude | Components are commonly specified up to about 2,000 m; above this, derating may apply, so verify datasheets |
| Electromagnetic interference | Presence of variable frequency drives (VFDs), welders, radio transmitters, or high-current conductors near the equipment |
| Hazardous areas | Area classification (zone or division), gas or dust group, temperature class, and equipment certification |

#### 5. Electrical Supply and Power Quality

| Check | Why It Matters |
| --- | --- |
| Voltage and frequency available match panel nameplate | Prevents equipment damage |
| Supply capacity and protective device rating | Ensures the source can carry the load and that protection coordinates |
| Earthing system type (for example, TN-S, TN-C-S, TT, IT) | Affects protection design, residual-current devices, and surge protection |
| Available fault current versus panel short-circuit rating | Prevents installing a panel that cannot safely withstand a fault |
| Phase sequence and neutral arrangement | Motor and drive direction; single-phase loads |
| Power quality (harmonics, sags, transients) | Affects PLC power supplies, drives, and sensitive instruments |
| Uninterruptible power supply (UPS) and backup power | Required runtime and transfer behavior |
| Surge protection | Appropriate coordination at supply and signal entries |
| Isolation and lockout points | Safe isolation for installation and later maintenance |

#### 6. Earthing, Bonding, and EMC

- Verify that the protective earth (PE) and functional earth connection points exist and that the earth system has been tested to the project specification and local code.
- Confirm the equipotential bonding arrangement between panels, cable trays, structure, and field equipment.
- Confirm the cable segregation plan (power, control, signal, communication) and the shield-termination method. Shield grounding practice differs by application and manufacturer, so follow the equipment installation guide.
- Verify that VFD output cables use the specified cable type and routes, because switching noise can disturb sensitive signals.
- Confirm that the shielded or fiber cable specification for communications is available on site.

#### 7. Receiving Inspection of Delivered Equipment

| Check | Detail |
| --- | --- |
| Packing list versus purchase order and bill of materials | Quantities, part numbers, spares, special tools |
| Visual condition | Dents, scratches, door misalignment, water ingress, broken glands, damaged paint |
| Transit indicators | Shock, tilt, humidity, and temperature indicators, if fitted |
| Internal inspection | Loose wires, loose terminals, dislodged modules, foreign objects, rust, condensation |
| Nameplate verification | Voltage, current, short-circuit rating, serial number, certification marks |
| Labels and markings | Panel, device, and cable tags legible and matching drawings |
| Shipping restraints | Transport brackets and desiccant removed as instructed; shipping covers retained for protection until installation |
| Documentation | Delivered with equipment, including test records |
| Damage and shortage reporting | Recorded and reported promptly; carrier and contract terms may impose time limits |

#### 8. Storage Before Installation

- Store equipment in a clean, dry, temperature-controlled space within the manufacturer's storage limits.
- Keep panels covered and doors closed. Energize enclosure heaters where specified to prevent condensation.
- Record storage duration. Components with limited shelf life may need attention: backup batteries (check date codes) and electrolytic capacitors in drives stored for long periods. Manufacturers publish guidance on capacitor reforming and battery replacement, so consult their documentation.
- Protect modules from electrostatic discharge by keeping them in original packaging and following electrostatic discharge (ESD) handling procedures.
- Keep spares separate and labeled.

#### 9. Hardware and Configuration Verification

- Compare delivered module model numbers and hardware revisions with the bill of materials.
- Verify firmware versions against the baseline released at FAT.
- Check switch and jumper settings, addresses, memory cards, and licenses.
- Confirm spare parts and special tools are present.
- Verify that serialized components are recorded in the asset register.

#### 10. Software and Configuration Readiness

| Check | Acceptance Criterion |
| --- | --- |
| Software baseline | The version shipped is the version released at FAT; archive and hash recorded |
| Backups | Verified backups of PLC, HMI/SCADA, drives, and network devices are stored securely |
| Engineering laptops | Correct software versions and licenses installed; antivirus and security policy compliant |
| Device configuration files | Available for every networked device |
| IP address plan | No duplicates; addresses match the owner's scheme; subnet masks and gateways verified |
| Accounts and passwords | Default credentials replaced; custody arrangement agreed |
| Time synchronization | Time source defined for controllers, HMIs, and historian |
| Download and rollback procedures | Documented, including how to restore the original state |
| Communication test plan | Defined for each fieldbus and network segment |

#### 11. Network and Communication Cable Pre-Checks

| Check | Typical Consideration |
| --- | --- |
| Copper Ethernet length | Standard twisted-pair Ethernet channels are limited to 100 m (commonly 90 m of permanent link plus patch cords) |
| Fiber type and connectors | Single-mode or multimode, connector type, and link budget match switches and transceivers |
| Fieldbus segment length | Limits depend on bit rate and cable type. For PROFIBUS DP with type A cable, typical limits are 1,200 m at low bit rates and 100 m at 12 Mbit/s; verify against the fieldbus installation guidelines |
| Termination | Terminating resistors and bus connectors available and correctly specified |
| Topology | Ring, line, or star arrangement matches design and redundancy protocol requirements |
| Cable certification equipment | Cable testers or certifiers available and calibrated |
| Patch panels and ports | Capacity and labeling available |

#### 12. Cybersecurity

- Confirm physical security of panels (locks, access control) and network equipment.
- Agree network connection points, firewall rules, and remote access method with the owner.
- Confirm removable media rules and scanning procedures for contractor laptops and USB devices.
- Prepare the asset inventory template for newly installed devices.
- Confirm that the security documentation required by the owner is available.

#### 13. Safety, Health, and Environment (HSE)

| Check | Detail |
| --- | --- |
| Risk assessment and method statement | Approved for each installation activity |
| Permit to work | Issued for electrical work, hot work, confined space, work at height, or hazardous areas as applicable |
| Lockout/tagout (LOTO) and isolation | Procedures, locks, tags, and isolation certificates ready |
| Arc flash and electrical safety | Qualified persons, correct personal protective equipment (PPE), approved procedures for work on or near energized parts |
| Lifting and manual handling | Lifting plan, certified equipment, and trained operators |
| Induction and competence | Site induction completed; competence records verified |
| Emergency arrangements | Muster points, first aid, spill and fire response, communication |
| Simultaneous operations (SIMOPS) | Coordination with other work in the area |
| Housekeeping and waste | Waste and packaging disposal arranged |
| Functional safety | Installation requirements from the safety manual and Safety Requirements Specification understood; separate routing and labeling of safety circuits |

#### 14. Hazardous Area Considerations

Where the installation is in an explosive atmosphere:

- Verify the area classification drawings and the certificates for each item of equipment (for example, ATEX, IECEx, or regional equivalents).
- Confirm that the protection concept (intrinsic safety, flameproof, increased safety) is consistent across equipment, cables, glands, and barriers, and that intrinsically safe loop parameters are compatible.
- Verify the competence of installers for hazardous areas and that the installation dossier is maintained.
- Confirm hot-work and spark-risk permits and procedures.

#### 15. Resources, Tools, and Logistics

| Resource | Check |
| --- | --- |
| Personnel | Sufficient numbers, correct skills, and certifications (for example, authorized electricians, instrument technicians, controls engineers) |
| Test equipment | Multimeters, insulation testers, earth testers, loop calibrators, cable testers, and laptops are available, appropriate, and within calibration dates |
| Tools and consumables | Cable glands, ferrules, lugs, labels, torque tools, cable ties, sealants |
| Lifting and access equipment | Cranes, forklifts, scaffolding, ladders inspected and certified |
| Transport and delivery windows | Aligned with the site schedule and access restrictions |
| Weather and shutdown windows | Installation planned around forecasts and plant outages |
| Communications | Escalation contacts, daily reporting, and decision-makers identified |
| Spares and contingency materials | Available on site for likely issues |

#### 16. Regulatory and Contractual

- Required permits, notifications, and inspections arranged with authorities.
- Third-party certifications or approvals available (for example, product marking and conformity documents).
- Insurance, warranty conditions, and customer approvals in place.
- Contractual hold points and notices (for example, requirements to notify the customer before covering work) identified.

#### 17. Brownfield Sites and Existing Systems

For installations in existing plants:

- Perform an **as-found survey** and compare existing drawings with reality, because plant documents are often out of date.
- Identify spare cable cores, free breaker positions, existing I/O capacity, and available cable route space.
- Back up the existing control program and configuration before any work begins.
- Plan the cutover and rollback with the owner, including shutdown windows.
- Check for hazardous materials (for example, asbestos in older buildings) and follow the site procedure.
- Confirm compatibility and test provisions for the interface with existing systems.

### Pre-Installation Site Walkdown

A **walkdown** is a physical inspection of the site, conducted with drawings in hand, to confirm that design assumptions match reality. A typical walkdown:

1. Involves the installation supervisor, lead controls engineer, electrical engineer, HSE representative, and the customer representative.
2. Follows the planned panel locations, cable routes, and field device locations.
3. Measures actual distances, clearances, and cable lengths and compares them to drawings.
4. Photographs and marks up discrepancies on drawings.
5. Records ambient conditions, earthing points, available power sources, and obstacles.
6. Produces a walkdown report with findings, actions, owners, and dates.

### Engineering Re-Verification Calculations

Design calculations should be re-checked with actual site data. The following examples use illustrative numbers.

#### Cable Voltage Drop (24 V DC Field Circuit)

For a two-wire DC circuit:

$$\Delta V = \frac{2 \, I \, L \, \rho}{A}$$

where $I$ is the load current in amperes, $L$ is the one-way cable length in meters, $\rho$ is the resistivity (copper is about 0.0172 Ω·mm²/m at 20 °C), and $A$ is the conductor cross-section in mm². The percentage drop is:

$$\Delta V\% = \frac{\Delta V}{V_{nom}} \times 100$$

For three-phase AC circuits, an approximate resistive drop is:

$$\Delta V_{3\phi} = \frac{\sqrt{3} \, I \, L \, \rho \, \cos\varphi}{A}$$

Conductor resistance rises with temperature:

$$\rho_T = \rho_{20}\left[1 + \alpha \,(T - 20)\right]$$

with $\alpha \approx 0.0039$ per °C for copper. For large AC cables, reactance matters and manufacturer or code tables should be used. Also confirm that the minimum voltage at the field device (for example, a nominal 24 V supply with a lower tolerance limit) is met.

#### 24 V DC Power Supply Loading

$$I_{req} = (1 + m) \sum_{k} n_k \, i_k$$

where $m$ is the design margin, $n_k$ is the quantity of load type $k$, and $i_k$ is its current. The calculated requirement is compared with the next standard supply rating. Supply manufacturers also specify derating at higher temperatures, so check the datasheet.

#### Enclosure Thermal Check

$$P_{passive} = k \, A \, (T_{int,max} - T_{amb,max})$$



$$P_{cool} = \max(0, \; P_v - P_{passive})$$

where $P_v$ is the total heat dissipation of equipment in the enclosure, $k$ is the heat transmission coefficient of the enclosure surface (about 5.5 W/m²·K is commonly used for painted sheet steel), $A$ is the effective surface area, $T_{int,max}$ is the maximum allowed internal temperature, and $T_{amb,max}$ is the maximum site ambient temperature. Use the enclosure manufacturer's thermal calculation tool or IEC TR 60890-based methods for design work.

#### Available Fault Current

At a transformer secondary with an infinite upstream source (a conservative simplification), the available three-phase fault current is:

$$I_{sc} = \frac{S}{\sqrt{3} \, V_{LL} \, Z_{pu}}$$

where $S$ is the transformer rating in VA, $V_{LL}$ is the line-to-line voltage, and $Z_{pu}$ is the per-unit transformer impedance. The result at the panel is lower once cable impedance is included, but a qualified engineer must perform the actual short-circuit study. The panel's short-circuit rating (for example, the SCCR under UL 508A and NEC, or the rated short-time withstand and conditional short-circuit current ratings under IEC 61439) must be at least the available fault current at its location, unless current-limiting protection upstream is verified to reduce it.

#### Spare Capacity

$$S_{spare} = \frac{N_{installed} - N_{used}}{N_{installed}} \times 100\%$$

Project specifications often require a minimum spare I/O percentage (for example, 20%), and the check verifies that the as-built I/O meets it.

**Example**

**Python engineering re-verification script**

```python
import math

RHO_CU = 0.0172  # ohm*mm^2/m, copper at 20 C

def vdrop_dc(i, length_m, area_mm2, rho=RHO_CU):
    return 2 * i * length_m * rho / area_mm2

# 1. 24 V DC field cable voltage drop
SUPPLY, I_LOAD, LENGTH, LIMIT_PCT, V_MIN = 24.0, 0.5, 150, 5.0, 20.4
print("1. 24 V DC cable voltage drop (0.5 A, 150 m one way)")
for area in (1.5, 2.5):
    dv = vdrop_dc(I_LOAD, LENGTH, area)
    pct = dv / SUPPLY * 100
    v_load = SUPPLY - dv
    ok = pct <= LIMIT_PCT and v_load >= V_MIN
    print(f"   {area} mm2: drop = {dv:.3f} V ({pct:.1f}%), load voltage = {v_load:.2f} V -> {'PASS' if ok else 'FAIL'}")

# 2. 24 V DC power supply sizing
loads = [
    ("CPU", 1, 0.80), ("Ethernet/fieldbus modules", 2, 0.30), ("DI modules (internal)", 4, 0.10),
    ("DO modules (internal)", 2, 0.12), ("AI modules (internal)", 2, 0.15), ("HMI panel", 1, 0.60),
    ("Managed switch", 1, 0.35), ("Field sensors on DI", 64, 0.020),
    ("Solenoid valves on DO", 20, 0.08), ("2-wire transmitters", 10, 0.025),
]
MARGIN = 0.25
total = sum(n * i for _, n, i in loads)
required = total * (1 + MARGIN)
sizes = [5, 10, 20, 40]
chosen = next(s for s in sizes if s >= required)
print("\n2. 24 V DC supply sizing")
for name, n, i in loads:
    print(f"   {name:<28}{n:>3} x {i:>5.3f} A = {n*i:>5.2f} A")
print(f"   Total load = {total:.2f} A; with {MARGIN:.0%} margin = {required:.2f} A")
print(f"   Selected supply = {chosen} A; utilization = {total/chosen:.0%}")

# 3. Enclosure thermal check
K, A, T_INT, PV = 5.5, 5.0, 55.0, 520.0
print("\n3. Enclosure thermal check (Pv = 520 W, A = 5.0 m2, k = 5.5 W/m2K, max internal 55 C)")
for t_amb in (40.0, 45.0):
    passive = K * A * (T_INT - t_amb)
    short = max(0.0, PV - passive)
    print(f"   Ambient {t_amb:.0f} C: passive dissipation = {passive:.1f} W; extra cooling needed = {short:.1f} W")

# 4. Available fault current vs panel SCCR
S_KVA, V_LL, Z_PU, SCCR_KA = 400.0, 400.0, 0.04, 10.0
isc = S_KVA * 1000 / (math.sqrt(3) * V_LL * Z_PU)
print("\n4. Available fault current at transformer secondary (infinite-bus assumption)")
print(f"   Isc = {isc:,.0f} A = {isc/1000:.1f} kA vs panel SCCR {SCCR_KA:.0f} kA -> {'PASS' if isc/1000 <= SCCR_KA else 'FAIL'}")
```

**Output**

```text
1. 24 V DC cable voltage drop (0.5 A, 150 m one way)
   1.5 mm2: drop = 1.720 V (7.2%), load voltage = 22.28 V -> FAIL
   2.5 mm2: drop = 1.032 V (4.3%), load voltage = 22.97 V -> PASS

2. 24 V DC supply sizing
   CPU                           1 x 0.800 A =  0.80 A
   Ethernet/fieldbus modules     2 x 0.300 A =  0.60 A
   DI modules (internal)         4 x 0.100 A =  0.40 A
   DO modules (internal)         2 x 0.120 A =  0.24 A
   AI modules (internal)         2 x 0.150 A =  0.30 A
   HMI panel                     1 x 0.600 A =  0.60 A
   Managed switch                1 x 0.350 A =  0.35 A
   Field sensors on DI          64 x 0.020 A =  1.28 A
   Solenoid valves on DO        20 x 0.080 A =  1.60 A
   2-wire transmitters          10 x 0.025 A =  0.25 A
   Total load = 6.42 A; with 25% margin = 8.03 A
   Selected supply = 10 A; utilization = 64%

3. Enclosure thermal check (Pv = 520 W, A = 5.0 m2, k = 5.5 W/m2K, max internal 55 C)
   Ambient 40 C: passive dissipation = 412.5 W; extra cooling needed = 107.5 W
   Ambient 45 C: passive dissipation = 275.0 W; extra cooling needed = 245.0 W

4. Available fault current at transformer secondary (infinite-bus assumption)
   Isc = 14,434 A = 14.4 kA vs panel SCCR 10 kA -> FAIL
```

**Interpretation**

- A 1.5 mm² cable gives a 7.2% drop on this 150 m circuit, which fails a 5% limit, while 2.5 mm² passes at 4.3%. Such issues are best caught before cable is pulled.
- A 10 A supply gives 64% utilization for a 6.42 A load, which leaves room for spare capacity and derating.
- The thermal result shows why the real site ambient temperature matters. A 5 °C increase in ambient raises the extra cooling needed from 107.5 W to 245 W.
- The fault-current check shows a panel rated for 10 kA would be installed on a source capable of about 14.4 kA. The result must be resolved (for example, with upstream current-limiting protection or a higher-rated panel) by a qualified engineer before installation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 390" width="560" height="390" role="img" font-family="sans-serif">
<title>Enclosure Heat Load vs Passive Dissipation (svg_diagram)</title>
<text x="280" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Enclosure Heat Load vs Passive Dissipation (svg_diagram)</text>
<line x1="90" y1="60" x2="90" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="300" x2="480" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="84" y1="220" x2="90" y2="220" stroke="currentColor" />
<line x1="84" y1="140" x2="90" y2="140" stroke="currentColor" />
<line x1="84" y1="60" x2="90" y2="60" stroke="currentColor" />
<text x="80" y="304" text-anchor="end" font-size="11" fill="currentColor">0</text>
<text x="80" y="224" text-anchor="end" font-size="11" fill="currentColor">200 W</text>
<text x="80" y="144" text-anchor="end" font-size="11" fill="currentColor">400 W</text>
<text x="80" y="64" text-anchor="end" font-size="11" fill="currentColor">600 W</text>
<line x1="90" y1="92" x2="480" y2="92" stroke="#888" stroke-width="1" stroke-dasharray="5,4" />
<rect x="130" y="92" width="80" height="208" fill="#e57373" stroke="#555" />
<rect x="250" y="92" width="80" height="43" fill="#e57373" opacity="0.25" stroke="#888" stroke-dasharray="3,3" />
<rect x="250" y="135" width="80" height="165" fill="#70ad47" stroke="#555" />
<rect x="370" y="92" width="80" height="98" fill="#e57373" opacity="0.25" stroke="#888" stroke-dasharray="3,3" />
<rect x="370" y="190" width="80" height="110" fill="#ffb74d" stroke="#555" />
<text x="170" y="112" text-anchor="middle" font-size="12" fill="#111">520 W</text>
<text x="290" y="155" text-anchor="middle" font-size="12" fill="#111">412.5 W</text>
<text x="410" y="210" text-anchor="middle" font-size="12" fill="#111">275 W</text>
<text x="290" y="117" text-anchor="middle" font-size="10" fill="currentColor">Shortfall</text>
<text x="290" y="129" text-anchor="middle" font-size="10" fill="currentColor">107.5 W</text>
<text x="410" y="140" text-anchor="middle" font-size="10" fill="currentColor">Shortfall</text>
<text x="410" y="152" text-anchor="middle" font-size="10" fill="currentColor">245 W</text>
<text x="170" y="322" text-anchor="middle" font-size="12" fill="currentColor">Heat load</text>
<text x="170" y="336" text-anchor="middle" font-size="12" fill="currentColor">(Pv)</text>
<text x="290" y="322" text-anchor="middle" font-size="12" fill="currentColor">Passive capacity</text>
<text x="290" y="336" text-anchor="middle" font-size="12" fill="currentColor">at 40 °C ambient</text>
<text x="410" y="322" text-anchor="middle" font-size="12" fill="currentColor">Passive capacity</text>
<text x="410" y="336" text-anchor="middle" font-size="12" fill="currentColor">at 45 °C ambient</text>
<text x="280" y="372" text-anchor="middle" font-size="11" fill="currentColor">Illustrative: A = 5.0 m2, k = 5.5 W/m2K, maximum internal temperature 55 °C</text>
</svg>

### Plan Validation Before Site Work

Software and configuration data can also be checked automatically before they reach site. The following script checks an IP address plan for duplicates, out-of-subnet addresses, and reserved addresses, and compares installed I/O capacity with a required spare percentage.

**Python plan validation script**

```python
import ipaddress
from collections import Counter

subnet = ipaddress.ip_network("192.168.10.0/24")
devices = [
    ("PLC-01", "192.168.10.10"), ("HMI-01", "192.168.10.20"),
    ("RIO-01", "192.168.10.31"), ("RIO-02", "192.168.10.32"),
    ("VFD-01", "192.168.10.41"), ("VFD-02", "192.168.10.41"),
    ("SW-01", "192.168.10.250"), ("ENG-LAPTOP", "192.168.20.15"),
    ("PRN-01", "192.168.10.255"),
]
print("IP plan check")
counts = Counter(ip for _, ip in devices)
issues = 0
for name, ip in devices:
    a = ipaddress.ip_address(ip)
    msgs = []
    if counts[ip] > 1:
        msgs.append("duplicate address")
    if a not in subnet:
        msgs.append(f"outside {subnet}")
    elif a == subnet.network_address:
        msgs.append("network address")
    elif a == subnet.broadcast_address:
        msgs.append("broadcast address")
    if msgs:
        issues += 1
        print(f"  {name:<11}{ip:<16}{'; '.join(msgs)}")
print(f"  Devices with issues: {issues} of {len(devices)}")

print("\nI/O spare capacity check (required spare >= 20%)")
io = [("DI", 64, 54), ("DO", 32, 26), ("AI", 16, 13), ("AO", 4, 3)]
REQ = 0.20
for t, installed, used in io:
    spare = (installed - used) / installed
    status = "OK" if spare >= REQ else "BELOW REQUIREMENT"
    print(f"  {t}: installed={installed:>3}, used={used:>3}, spare={spare:6.1%} -> {status}")
```

**Output**

```text
IP plan check
  VFD-01     192.168.10.41   duplicate address
  VFD-02     192.168.10.41   duplicate address
  ENG-LAPTOP 192.168.20.15   outside 192.168.10.0/24
  PRN-01     192.168.10.255  broadcast address
  Devices with issues: 4 of 9

I/O spare capacity check (required spare >= 20%)
  DI: installed= 64, used= 54, spare= 15.6% -> BELOW REQUIREMENT
  DO: installed= 32, used= 26, spare= 18.8% -> BELOW REQUIREMENT
  AI: installed= 16, used= 13, spare= 18.8% -> BELOW REQUIREMENT
  AO: installed=  4, used=  3, spare= 25.0% -> OK
```

The device list and thresholds are illustrative. Findings such as the duplicate address and the low digital I/O spare capacity should be resolved with the design and owner teams before the system is delivered to the installation crew.

### Inspection and Test Plan Concepts

An ITP defines the checks, who performs them, and what evidence is recorded. Common inspection levels:

| Type | Meaning |
| --- | --- |
| Hold point (H) | Work must stop until the check is performed and released by the specified party |
| Witness point (W) | The inspector is notified and may attend; whether work may continue if the inspector does not attend depends on the contract |
| Review point (R) | Documents or records are reviewed without a physical inspection |
| Surveillance (S) | Random or periodic observation |

#### Example Condensed Pre-Installation Checklist

| ID | Check | Acceptance Criterion | Type | Result |
| --- | --- | --- | --- | --- |
| PI-01 | Drawings issued for construction at latest revision | Revision register matches site set | R | ☐ |
| PI-02 | FAT report reviewed and critical punch items closed | No open critical items | H | ☐ |
| PI-03 | Packing list reconciled with order | 100% items present | W | ☐ |
| PI-04 | Panel external and internal inspection | No damage, loose parts, or moisture | W | ☐ |
| PI-05 | Nameplate data versus design | Voltage, rating, and fault current match | R | ☐ |
| PI-06 | Firmware and hardware revision check | Match the FAT baseline | R | ☐ |
| PI-07 | Software archives and hashes verified | Hash matches release record | R | ☐ |
| PI-08 | Site walkdown report issued | Discrepancies listed with owners | W | ☐ |
| PI-09 | Control room environment verified | Temperature, humidity, cleanliness within limits | H | ☐ |
| PI-10 | Earthing system tested | Result meets specification | H | ☐ |
| PI-11 | Supply voltage and frequency verified | Within equipment tolerance | H | ☐ |
| PI-12 | Available fault current versus panel rating | Panel rating not less than available fault current | H | ☐ |
| PI-13 | Cable routes and containment ready | Trays, glands, penetrations in place | W | ☐ |
| PI-14 | Cable voltage drop verification | Meets limit and minimum device voltage | R | ☐ |
| PI-15 | IP plan reviewed with owner IT/OT | No conflicts, addresses approved | R | ☐ |
| PI-16 | Hazardous-area certificates verified | Present and consistent with classification | H | ☐ |
| PI-17 | Permits and LOTO procedures in place | Issued and understood | H | ☐ |
| PI-18 | Risk assessment and method statements approved | Signed by all required parties | H | ☐ |
| PI-19 | Test equipment calibrated | Calibration certificates in date | W | ☐ |
| PI-20 | Competence records checked | Qualifications valid | R | ☐ |
| PI-21 | Lifting plan and equipment certified | Certificates in date | H | ☐ |
| PI-22 | Cybersecurity arrangements agreed | Network access, remote access, and media rules documented | R | ☐ |
| PI-23 | Spare parts and special tools verified | Present and listed | W | ☐ |
| PI-24 | Installation Readiness Review signed | All gate items closed | H | ☐ |

### Handling Findings

```mermaid
flowchart TD
    A["Check performed"] --> B{"Meets acceptance criterion?"}
    B -->|"Yes"| C["Record result and evidence"]
    B -->|"No"| D["Raise finding with owner and due date"]
    D --> E{"Severity"}
    E -->|"Category A: safety, legal, or installation-blocking"| F["Stop affected work until corrected and re-verified"]
    E -->|"Category B: must be fixed before energization"| G["Correct before power-up; re-verify"]
    E -->|"Category C: minor"| H["Log and close within agreed time"]
    F --> I["Update checklist and readiness status"]
    G --> I
    H --> I
    C --> I
```

Category naming and definitions vary by organization. A clear rule that severity A items block installation is more important than the exact labels.

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Project manager | Owns the readiness review, schedule, and escalation |
| Installation supervisor / site manager | Site readiness, resources, sequencing, daily control of work |
| Lead controls engineer | Technical verification of hardware, software, network, and I/O |
| Electrical site engineer | Supply, earthing, cabling, and panel installation requirements |
| HSE officer | Risk assessments, permits, induction, and emergency arrangements |
| QA/QC inspector | ITP, inspection records, and non-conformance control |
| Customer representative | Site access, permits, shutdown windows, approvals |
| Document controller | Revision control and distribution of drawings |
| Logistics or warehouse lead | Receiving, storage, and material control |
| Subcontractor foremen | Preparing crews, tools, and method adherence |

### Example Timeline for Pre-Installation Activities

The following timeline is illustrative. Actual lead times depend on the project and site.

| Time Before Installation Start | Activity |
| --- | --- |
| About 8 weeks | Confirm permits, shutdown windows, resource plan, and long-lead items |
| About 4 weeks | Site walkdown; confirm civil, HVAC, earthing, and cable containment readiness |
| About 2 weeks | Documentation and software baseline freeze check; test equipment and competence verification |
| About 1 week | Delivery and receiving inspection; final risk assessment and method statement approval |
| 1 to 3 days | Installation Readiness Review; confirm permits and isolation; final briefing |

### Common Pitfalls

- Starting installation before the room, HVAC, earthing, or cable routes are ready
- Assuming that the site ambient temperature or supply conditions match the design basis
- Using outdated drawing revisions in the field
- Finding I/O, address, or cable length errors only after cables are pulled and terminated
- Skipping receiving inspection and discovering transit damage after installation
- Poor storage that allows condensation, dust, or ESD damage
- Installing a panel whose short-circuit rating is below the available fault current
- Ignoring hazardous-area certification and compatibility
- Starting work without valid permits, isolation, or competent personnel
- Test equipment that is out of calibration or not available
- Not agreeing network and cybersecurity arrangements with the owner before delivery
- Overlooking brownfield surprises, such as undocumented wiring or live equipment
- No formal readiness decision, so installation begins with unresolved issues

### Best Practice Checklist

1. Define the pre-installation checks in the project plan and ITP, with hold points for critical items.
2. Use a controlled drawing register and remove superseded drawings from site.
3. Perform a physical walkdown with design drawings and record all differences.
4. Re-verify design calculations (voltage drop, power supply loading, thermal, fault current) with actual site data.
5. Inspect and record the condition of all delivered equipment before accepting it.
6. Store equipment in controlled conditions and track storage duration for time-sensitive items.
7. Verify software baselines by hash, and check the IP plan and configuration data before delivery to site.
8. Confirm environmental, electrical, earthing, and EMC conditions at the installation location.
9. Confirm safety, hazardous-area, permit, and competence requirements before work starts.
10. Check test equipment calibration and tool availability.
11. Agree cybersecurity, network, and interface arrangements with the owner.
12. Hold a formal Installation Readiness Review and record the decision and open items.

**Conclusion**

Pre-installation checks convert a delivered control system into an installable system. By inspecting equipment on receipt, verifying documents and software baselines, walking the site, re-checking engineering calculations against real conditions, and confirming safety, permits, tools, and people, the project team removes most avoidable problems before they become expensive site failures. The examples show how simple checks can expose a failing cable voltage drop, an undersized cooling provision, a panel short-circuit rating that is too low, and configuration errors in the IP plan and I/O spare capacity. A recorded readiness review with clear hold points gives everyone an objective basis to release installation, and it creates the quality record that supports later commissioning and acceptance.

**Related Topics**

- Panel installation, mounting, and cable termination practices
- Earthing, bonding, shielding, and EMC installation techniques
- Cable testing: continuity, insulation resistance, and network certification
- Loop checks and I/O point-to-point verification
- Hazardous-area installation and inspection requirements
- Permit to work, lockout/tagout, and electrical safety on site
- Site Acceptance Test (SAT) planning and execution
- Commissioning sequence and startup readiness
- Brownfield tie-ins, cutover, and rollback planning
- Inspection and Test Plans and quality records
- Short-circuit and arc-flash studies for control panels