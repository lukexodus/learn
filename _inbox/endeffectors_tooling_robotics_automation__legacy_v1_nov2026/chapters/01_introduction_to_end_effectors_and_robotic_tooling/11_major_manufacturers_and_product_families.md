## Major Manufacturers and Product Families


### Purpose and Scope

An end-effector is the device at the end of a robot arm that interacts with the workpiece: a gripper, vacuum tool, magnetic tool, process tool, or a sensor-equipped hybrid. The commercial market for them is fragmented. Pneumatic automation conglomerates, gripper specialists, cobot-focused plug-and-produce vendors, vacuum specialists, and process-tool makers each cover different parts of it.

This reference maps the major manufacturers to their product families and explains how to read their catalogs. It also covers how to select between them using engineering criteria. Product lineups, model names, and ownership change over time, so verify specifications against the current manufacturer datasheet before specifying a part.

**Key Points**

- Vendors cluster into segments, and one vendor often spans several.
- Product-family names usually encode actuation type, kinematics, and sometimes stroke or payload, but the convention differs per manufacturer.
- Selection is driven by payload, stroke, force, cycle time, environment, robot interface, and ecosystem support, not by brand.
- The end-of-arm "stack" (flange, sensor, changer, compliance, tool, fingers) is often sourced from more than one vendor.

### Terminology Refresher

- **ISO 9409-1**: the standard defining the mechanical interface (bolt pattern and centering) of the robot's tool flange. Most vendors offer adapter plates for it.
- **Tool changer**: a master/tool coupling pair that lets the robot swap end-effectors automatically, passing air, power, and signals.
- **Force/torque (F/T) sensor**: a six-axis load cell mounted at the wrist, used for force-controlled tasks and collision detection.
- **Cobot**: a collaborative robot designed for operation near people. Its grippers are generally lower-force and lower-speed, with simplified programming.
- **IO-Link**: a point-to-point industrial communication standard used by many modern grippers and vacuum generators for parameterization and diagnostics.

### Vendor Landscape Taxonomy

```mermaid
flowchart TD
    A["EOAT Vendor Landscape"] --> B["Industrial Automation Majors"]
    A --> C["Cobot Plug-and-Produce Vendors"]
    A --> D["Vacuum Specialists"]
    A --> E["Tool Changer and Sensor Specialists"]
    A --> F["Process Tooling Vendors"]
    A --> G["Dexterous and Soft Gripping"]
    A --> H["Robot OEM Ecosystems"]

    B --> B1["Schunk"]
    B --> B2["Zimmer Group"]
    B --> B3["Festo"]
    B --> B4["SMC"]

    C --> C1["Robotiq"]
    C --> C2["OnRobot"]
    C --> C3["DH-Robotics"]

    D --> D1["Schmalz"]
    D --> D2["Piab"]

    E --> E1["ATI Industrial Automation"]
    E --> E2["Staubli"]
    E --> E3["Bota Systems"]

    F --> F1["Welding: Fronius, ABICOR BINZEL, Tregaskiss"]
    F --> F2["Dispensing: Nordson, Graco"]
    F --> F3["Fastening: Atlas Copco, Desoutter"]
    F --> F4["Finishing: FerRobotics, PushCorp"]

    G --> G1["Shadow Robot, Wonik Allegro, Inspire Robots"]
    G --> G2["Soft finger grippers: Schmalz mGrip, Piab piSOFTGRIP"]

    H --> H1["UR+ ecosystem"]
    H --> H2["FANUC, ABB, KUKA, Yaskawa integrations"]
```

### The End-of-Arm Stack and Where Vendors Sit

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 480" width="800" height="480" role="img" aria-label="EOAT stack and representative vendors">
<title>EOAT Stack and Representative Vendors (svg_diagram)</title>
<rect x="0" y="0" width="800" height="480" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">EOAT Stack and Representative Vendors (svg_diagram)</text>
<rect x="20" y="50" width="330" height="50" rx="6" fill="#dbe8f7" stroke="#4a6fa5" />
<text x="32" y="80" font-family="sans-serif" font-size="14" fill="#1a1a1a">Robot flange (ISO 9409-1)</text>
<rect x="370" y="50" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="80" font-family="sans-serif" font-size="13" fill="#1a1a1a">FANUC, ABB, KUKA, Yaskawa, Universal Robots</text>
<rect x="20" y="110" width="330" height="50" rx="6" fill="#dff0d8" stroke="#5a8f4a" />
<text x="32" y="140" font-family="sans-serif" font-size="14" fill="#1a1a1a">F/T sensing and collision protection</text>
<rect x="370" y="110" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="140" font-family="sans-serif" font-size="13" fill="#1a1a1a">ATI, Robotiq, OnRobot, Schunk, Bota Systems</text>
<rect x="20" y="170" width="330" height="50" rx="6" fill="#fcf3cf" stroke="#b8a038" />
<text x="32" y="200" font-family="sans-serif" font-size="14" fill="#1a1a1a">Tool changer</text>
<rect x="370" y="170" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="200" font-family="sans-serif" font-size="13" fill="#1a1a1a">ATI, Schunk, Stäubli, Applied Robotics, OnRobot</text>
<rect x="20" y="230" width="330" height="50" rx="6" fill="#f9e0d0" stroke="#c07a4a" />
<text x="32" y="260" font-family="sans-serif" font-size="14" fill="#1a1a1a">Compliance device / adapter plate</text>
<rect x="370" y="230" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="260" font-family="sans-serif" font-size="13" fill="#1a1a1a">ATI, Schunk, plus custom adapter plates</text>
<rect x="20" y="290" width="330" height="50" rx="6" fill="#e8dcf2" stroke="#8a62ad" />
<text x="32" y="320" font-family="sans-serif" font-size="14" fill="#1a1a1a">Gripper or process tool body</text>
<rect x="370" y="290" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="320" font-family="sans-serif" font-size="13" fill="#1a1a1a">Schunk, Zimmer, Festo, SMC, Robotiq, OnRobot, Schmalz, Piab</text>
<rect x="20" y="350" width="330" height="50" rx="6" fill="#d9f0f0" stroke="#4a9a9a" />
<text x="32" y="380" font-family="sans-serif" font-size="14" fill="#1a1a1a">Fingers, jaws, suction cups, nozzles</text>
<rect x="370" y="350" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="380" font-family="sans-serif" font-size="13" fill="#1a1a1a">Vendor catalog parts or custom machined/printed</text>
<rect x="20" y="410" width="330" height="50" rx="6" fill="#e6e6e6" stroke="#777777" />
<text x="32" y="440" font-family="sans-serif" font-size="14" fill="#1a1a1a">Workpiece</text>
<rect x="370" y="410" width="410" height="50" rx="6" fill="#f3f3f3" stroke="#888888" />
<text x="382" y="440" font-family="sans-serif" font-size="13" fill="#1a1a1a">Defines payload, geometry, surface, and hygiene needs</text>
</svg>

### Industrial Automation Majors

These companies sell broad, catalog-driven gripper and handling portfolios aimed at machine builders and integrators. Typical offerings are pneumatic and electric parallel, angular, and three-finger grippers, plus rotary units, linear modules, and tool changers.

| Manufacturer | Representative product families | Notes |
| --- | --- | --- |
| **Schunk** (Germany) | EGP and EGK electric grippers; PGN-plus pneumatic parallel grippers; PZN-plus three-finger; Co-act collaborative grippers (e.g., EGP-C); SWS tool changers; F/T sensors; SVH five-finger hand | One of the widest gripping and tool-changing ranges. Strong in both factory automation and cobot lines. |
| **Zimmer Group** (Germany) | GP-series pneumatic parallel and angular grippers; GEP and GEH electric grippers; HRC cobot grippers; rotary and collision-protection modules | Broad pneumatic range, increasingly electric and IO-Link capable. |
| **Festo** (Germany) | DHPS parallel, DHWS angular, DHRS radial and HGPT long-stroke pneumatic grippers; EHPS electric parallel gripper; OVEM ejectors; vacuum suction cups | Combines grippers with its pneumatic and electric drive, valve, and controller ecosystem. Also known for bionic gripper research. |
| **SMC** (Japan) | MHZ2, MHS, MHC2 and MHF2 pneumatic gripper series; LEH electric grippers; ZP and ZPT suction pads; ZK and ZQ vacuum ejectors | Very large global distribution. Strong on compact pneumatics and vacuum components. |
| **PHD, Parker, Destaco, Camozzi, Norgren/AVENTICS** | Pneumatic parallel and angular grippers, slides, and rotary actuators | Common in North American and European machine-building catalogs. Destaco's gripper line descends from the Robohand lineage. |

**Naming pattern:** the letters in these series names usually encode the motion and actuation type (for example, "P" for parallel, "E" for electric). The number may encode size class, stroke, or payload, but conventions differ and sometimes change between generations. Always confirm with the datasheet rather than inferring from the name.

### Cobot-Focused Plug-and-Produce Vendors

These vendors prioritize fast commissioning: mounting on a cobot flange, a software plugin for the robot controller, and graphical parameter setup.

| Manufacturer | Representative product families |
| --- | --- |
| **Robotiq** (Canada) | 2F-85 and 2F-140 adaptive two-finger grippers (the number is the maximum stroke in mm); Hand-E precision parallel gripper; 3-Finger Adaptive Gripper; EPick and AirPick vacuum grippers; FT 300-S force/torque sensor; wrist camera |
| **OnRobot** (Denmark) | RG2 and RG6 parallel grippers; 2FG7 and 2FGP20 two-finger grippers; 3FG15 and 3FG25 three-finger grippers; VG10, VGC10, VGP20 and VGP30 electric vacuum grippers; MG10 magnetic gripper; Gecko gripper; Soft Gripper; HEX force/torque sensors; Quick Changer; screwdriver and sander tools |
| **DH-Robotics** (China) | AG, PGC and RGI series electric grippers |
| **Schunk Co-act, Zimmer HRC, Piab piCOBOT** | Cobot-oriented variants from larger vendors |

**Observations from the market:**

- OnRobot was formed in 2018 by merging OnRobot, Perception Robotics, and OptoForce, which brought electric grippers, force-moment sensors, and gecko-based grippers into one product range. [textileworld](https://www.textileworld.com/?p=43271)
- OnRobot then acquired Purple Robotics, adding a dual vacuum gripper designed specifically for cobots. [mhwmag](https://www.mhwmag.com/?p=21606)
- OnRobot launched the 2FG7 in response to customer demand for a parallel gripper handling more than 6 kg while keeping simple programming. [industrialmachinerydigest](https://industrialmachinerydigest.com/material-handling/onrobot-launches-low-cost-easy-to-use-2fg7-gripper-for-demanding-applications/)
- In a 2026 case report, a CNC machine-tending user replaced six pneumatic grippers with OnRobot's 3FG25, rated for up to 25 kg with programmable force and stroke. This reflects a broader shift from pneumatic to electric grippers where adjustability and reduced compressed-air infrastructure matter. [pulse](https://www.pulse.bot/robotics/news/awr-standardizes-cnc-machine-tending-with-onrobot-electric-grippers-to-speed-changeovers-00a90783-f878-44dd-80e5-9793ec180ac6/)

### Vacuum Specialists

Vacuum end-effectors are built from three kinds of component: suction cups, vacuum generators (ejectors or pumps), and the gripper body or manifold that integrates them.

| Manufacturer | Representative families and technologies |
| --- | --- |
| **Schmalz** (Germany) | Vacuum generators (SCPSi and ECBPi electric cobot pump), modular foam grippers (FMP), SCG cobot gripper, suction cups (including the SPU polyurethane cup), and the mGrip soft finger gripper family |
| **Piab** (Sweden) | COAX cartridge ejectors, piFLOW ejectors, piGRIP and Kenos modular gripping systems, piSOFTGRIP soft gripper, piCOBOT cobot vacuum solution |
| **Festo, SMC** | Vacuum ejectors and suction cups integrated with their pneumatic ecosystems |
| **Vaccon, Anver** | Vacuum generators and gripping components for material handling |

**Ownership change worth knowing:** Schmalz acquired the mGrip product family from Soft Robotics Inc. in August 2024, including all soft finger gripper configurations, patents, and know-how. Soft Robotics said it would continue its AI division under the OxipitalAI brand. Schmalz positioned the acquisition as a way to offer finger grippers for automated food handling alongside its vacuum portfolio. [Schmalz Acquires the Flexible Gripping Product Assets from Soft Robotics Inc +2](https://www.businesswire.com/news/home/20240807157208/en/Schmalz-Acquires-the-Flexible-Gripping-Product-Assets-from-Soft-Robotics-Inc.)

**Cobot-specific vacuum trend:** Piab's piCOBOT line includes a fully electric vacuum generator that removes the need for air tubing and cabling, leaving a single connection on the cobot arm. Electric vacuum units from OnRobot (the VG and VGC series) pursue the same goal of eliminating compressed-air infrastructure. [roboticstomorrow](https://www.roboticstomorrow.com/content.php?post=22950)

### Tool Changer, Compliance, and Sensor Specialists

| Manufacturer | Representative products |
| --- | --- |
| **ATI Industrial Automation** (part of Novanta) | QC-series robotic tool changers; Nano, Mini, Gamma, Delta, Theta, Omega and Axia80 force/torque sensors; compliance and deburring tools; collision sensors |
| **Schunk** | SWS tool changers; F/T sensors; compensation units |
| **Stäubli** | Robotic tool changers and multi-coupling systems |
| **Applied Robotics** | Tool changers and smart grippers |
| **Bota Systems** | Compact F/T sensors |
| **Robotiq, OnRobot** | Wrist F/T sensors and quick changers sized for cobots |

### Process Tooling Vendors

Process end-effectors do work on the part (joining, coating, fastening, finishing) rather than handling it.

| Process | Representative manufacturers |
| --- | --- |
| Arc welding torches | Fronius, ABICOR BINZEL, Tregaskiss |
| Dispensing and sealing | Nordson, Graco |
| Painting applicators | Dürr and robot OEM applicators |
| Fastening and screwdriving | Atlas Copco, Desoutter |
| Force-controlled finishing and deburring | FerRobotics, PushCorp, ATI |

### Dexterous, Soft, and Magnetic Gripping

- **Dexterous multi-finger hands:** Shadow Robot (Shadow Dexterous Hand), Wonik Robotics (Allegro Hand), Barrett Technology (BarrettHand), Schunk (SVH), PSYONIC (Ability Hand), and Inspire Robots. These suit research, prosthetics-derived designs, and humanoid platforms.
- **Soft and compliant fingers:** Schmalz mGrip, Piab piSOFTGRIP, the OnRobot Soft Gripper, and Festo's Fin Ray-style adaptive gripper family.
- **Magnetic grippers:** Magswitch, Eclipse Magnetics, and Goudsmit supply switchable permanent-magnet technology. OnRobot's MG10 covers the cobot segment.

### Robot OEM Ecosystems

Robot manufacturers rarely make a full gripper range. They run certification or partner programs instead.

- **Universal Robots UR+**: a certified-accessory program in which grippers ship with URCap software plugins.
- **FANUC, ABB, KUKA, Yaskawa**: each supports third-party grippers through electrical interface options, tool-flange IO, and fieldbus integration. Vendors such as Schunk, Zimmer, Robotiq, and OnRobot publish integration packages for several brands.

OnRobot describes its 2FG7 as compatible with all major collaborative robots and light industrial arms. Compatibility claims like this should still be checked per robot model and controller version, since behavior may vary. [industrialmachinerydigest](https://industrialmachinerydigest.com/material-handling/onrobot-launches-low-cost-easy-to-use-2fg7-gripper-for-demanding-applications/)

### Selection Workflow

```mermaid
flowchart TD
    S["Define task: part mass, geometry, surface, cycle time"] --> T{"Grip principle"}
    T -->|"Rigid, defined geometry"| P["Parallel / angular / three-finger gripper"]
    T -->|"Flat, sealed surface"| V["Vacuum gripper"]
    T -->|"Ferrous sheet or parts"| M["Magnetic gripper"]
    T -->|"Delicate or variable shape"| F["Soft or adaptive finger gripper"]
    T -->|"Process work"| W["Process tool"]
    P --> A{"Robot type"}
    V --> A
    M --> A
    F --> A
    A -->|"Cobot"| C["Plug-and-produce vendors or cobot variants"]
    A -->|"Industrial robot"| I["Industrial majors with IO-Link / fieldbus"]
    C --> D["Check payload, force, stroke, protection class"]
    I --> D
    D --> E["Verify interface: flange, changer, signals, software"]
    E --> G["Validate by trial and risk assessment"]
```

### Worked Sizing Example

Friction-gripping force is often estimated with a safety factor so the part does not slip under acceleration. For a two-finger grip, with $n$ contacting fingers:

$$F_G = \frac{m \cdot (g + a) \cdot S}{\mu \cdot n}$$

Here $m$ is the part mass in kg, $g = 9.81\ \text{m/s}^2$, $a$ is the peak acceleration of the robot motion in $\text{m/s}^2$, $S$ is the safety factor, $\mu$ is the friction coefficient between finger and part, and $n$ is the number of fingers. The result is the required force per finger.

For vacuum gripping, the holding force is approximately:

$$F_H = \Delta p \cdot A \cdot \eta$$

where $\Delta p$ is the pressure difference across the cup, $A$ is the effective cup area, and $\eta$ is an efficiency factor (leakage, surface condition, cup flex). Manufacturers publish per-cup holding forces measured under specific test conditions, which should be derated for real surfaces.

**Example**

A 1.2 kg part is moved at a peak acceleration of 5 m/s², with $\mu = 0.3$, $S = 2$, and $n = 2$:

$$F_G = \frac{1.2 \cdot (9.81 + 5) \cdot 2}{0.3 \cdot 2} \approx 59.2\ \text{N per finger}$$

The following script screens candidate grippers against force and stroke. The catalog values are illustrative placeholders. Replace them with datasheet values, using the force quoted at your actual finger length and offset.

```python
G = 9.81

def required_grip_force(mass_kg, accel_ms2, mu, n_fingers=2, safety=2.0):
    """Required force per finger for a friction grip."""
    return mass_kg * (G + accel_ms2) * safety / (mu * n_fingers)

# Illustrative placeholders: replace with datasheet values
catalog = [
    {"name": "Candidate A", "force_per_finger_N": 70,  "max_opening_mm": 85},
    {"name": "Candidate B", "force_per_finger_N": 45,  "max_opening_mm": 50},
    {"name": "Candidate C", "force_per_finger_N": 120, "max_opening_mm": 140},
]

need = required_grip_force(mass_kg=1.2, accel_ms2=5.0, mu=0.3)
part_width_mm = 60

print(f"Required force per finger: {need:.1f} N (total {need*2:.1f} N)")
for c in catalog:
    force_ok = c["force_per_finger_N"] >= need
    stroke_ok = c["max_opening_mm"] >= part_width_mm
    margin = (c["force_per_finger_N"] - need) / need * 100
    status = "PASS" if force_ok and stroke_ok else "FAIL"
    print(f'{c["name"]}: {status} (force margin {margin:.0f}%, stroke ok: {stroke_ok})')
```

**Output**



```
Required force per finger: 59.2 N (total 118.5 N)
Candidate A: PASS (force margin 18%, stroke ok: True)
Candidate B: FAIL (force margin -24%, stroke ok: False)
Candidate C: PASS (force margin 103%, stroke ok: True)
```

### Comparison Criteria Across Vendors

| Criterion | What to check |
| --- | --- |
| Payload and force | Rated gripping force at the real finger length and offset, not only the catalog headline value |
| Stroke and finger travel | Whether one gripper covers all part variants, or finger change or a tool changer is required |
| Actuation | Pneumatic (high force density, needs air), electric (programmable force and stroke, no air), hybrid |
| Speed and cycle time | Close/open times, plus any soft-start or force-ramp settings |
| Environment | IP rating, cleanroom class, food-grade materials, washdown, temperature, magnetic fields |
| Interface | Flange pattern, adapter plates, connector type, IO-Link, Modbus, EtherCAT, PROFINET, URCap or equivalent plugin |
| Diagnostics | Position feedback, grip detection, part-presence sensing, predictive-maintenance data |
| Safety and compliance | CE marking, collaborative suitability, and application-level risk assessment |
| Ecosystem | Local support, spare parts, CAD models, lead times, service life data |
| Total cost | Purchase cost plus air supply, valves, controllers, and integration effort |

**Safety note:** a gripper datasheet may state that it can be used in collaborative applications, but collaborative safety is a property of the complete application (robot, tool, payload, speed, and workpiece). It is established through a risk assessment against the applicable robot-safety standards (ISO 10218 and ISO/TS 15066, with newer editions of ISO 10218 consolidating collaborative-operation requirements [Unverified: confirm the current edition and its scope]). Do not rely on a component claim alone.

### Common Mistakes When Choosing Among Manufacturers

- Selecting on stated payload while ignoring moment loads from long fingers or off-center parts.
- Comparing pneumatic and electric force specifications without accounting for air pressure variation or electric duty-cycle derating.
- Ignoring the tool-changer pass-through: signal and air counts must match the gripper and any sensors.
- Assuming that two grippers with the same stroke have compatible mounting patterns or software.
- Treating vendor-specific plugins as universal: version mismatches between the robot controller and the plugin can cause failures.
- Overlooking that product families get renamed, superseded, or transferred between companies, which affects spare-part availability.

**Conclusion**

The end-effector market splits into industrial automation majors (Schunk, Zimmer, Festo, SMC), cobot-focused plug-and-produce vendors (Robotiq, OnRobot), vacuum specialists (Schmalz, Piab), changer and sensor specialists (ATI, Stäubli), and process-tool makers. Choosing between them is an engineering exercise: define the task, compute the required force and stroke, check the interface and ecosystem, then validate in the actual application. Brand familiarity matters less than datasheet performance at the real operating point.

**Related Topics**

- Parallel, angular, and three-finger gripper kinematics
- Vacuum gripper design: suction cups, ejectors, and flow sizing
- Electric versus pneumatic actuation trade-offs
- Tool changers and quick-change interface standards (ISO 9409-1)
- Force/torque sensing and compliance devices
- Collaborative-robot gripper safety and risk assessment
- Soft robotics and adaptive grippers for food and delicate items
- Dexterous hands and humanoid end-effectors
- Process tooling: welding, dispensing, deburring, and screwdriving
- IO-Link, fieldbus integration, and URCap-style plugin ecosystems
- Total cost of ownership and vendor selection methods