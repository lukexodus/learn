## Hybrid Additive-Subtractive Tooling


### Prerequisites

Each concept is defined briefly because the later sections depend on all of them.

| Prerequisite | Short refresher |
| --- | --- |
| **End-effector** | The tool mounted at the end of a robot arm or machine axis that acts on the workpiece. Examples are grippers, welding torches, and spindles. |
| **Additive manufacturing (AM)** | Building a part by adding material, usually layer by layer. ISO/ASTM 52900 defines the process categories. |
| **Directed energy deposition (DED)** | An AM category where a focused energy source (laser, electric arc, or electron beam) melts feedstock (powder or wire) as it is deposited onto a surface. |
| **Wire arc additive manufacturing (WAAM)** | A DED variant that uses an arc welding power source and wire feedstock, typically as a robot-mounted torch. |
| **Subtractive manufacturing** | Removing material by cutting, usually milling, turning, or grinding, to reach final shape and surface quality. |
| **Near-net-shape** | A part made slightly oversized relative to the final geometry so that a finishing step brings it to tolerance. |
| **Datum / work coordinate system** | A reference frame fixed to the part or fixture. All toolpaths are expressed relative to it, so errors in it appear directly in the part. |
| **Tool center point (TCP)** | The point on a tool, such as a spindle cutter tip or a torch wire tip, that the controller treats as the position of the tool. Every tool needs its own calibrated TCP. |
| **Material removal rate (MRR)** | Volume of material removed per unit time. For milling, $MRR=a_pa_ev_f$. |

**Key Points**

- Hybrid tooling puts at least one additive end-effector and at least one subtractive end-effector in the same workflow or machine, so a part can be built and finished without leaving the work-holding setup.
- Most of the difficulty lies in the transitions between processes: re-registration, thermal state, contamination, tool protection, and tool changing.

---

### 1. Concept and Rationale

#### 1.1 Why combine the two processes

| Additive strength | Additive weakness | Subtractive strength | Subtractive weakness |
| --- | --- | --- | --- |
| Builds complex or large near-net shapes, adds features onto existing parts, and wastes little expensive material | Rough as-built surface, waviness, limited accuracy | Excellent dimensional accuracy and surface finish | Wastes material, struggles with internal or undercut features |

The two processes cover each other's weaknesses. Additive deposition provides geometry and subtractive finishing provides accuracy. The reasons for combining them are:

- **Finishing of functional surfaces:** bearing seats, sealing faces, threads, and datum faces are machined after deposition.
- **Access to internal features:** channels or pockets can be machined into a part before later layers cover them, which is difficult once the part is closed.
- **Repair and remanufacturing:** worn or damaged areas are machined out and refilled by deposition, then re-machined.
- **Feature addition:** material is added to a standard forging, casting, or bar stock instead of machining the whole feature from a larger block.
- **Reduced re-fixturing:** keeping the part in one setup avoids repeated datum transfer errors. This benefit depends on the architecture chosen (Section 3).

#### 1.2 Typical application areas

Aerospace and energy components (large structural parts, turbine repair), mould and die manufacture and repair, large tooling, oil and gas valve cladding, and medical or dental parts in powder-bed hybrid machines.

**Key Points**

- Hybrid is not always better. If a part can be machined from stock economically, or printed to final tolerance, the hybrid complexity may not pay off.
- The value is greatest when the part has high material cost, large stock removal, or features that conventional machining cannot reach.

---

### 2. Process Sequences

| Sequence | Description | Typical use |
| --- | --- | --- |
| **Additive then subtractive (AM→SM)** | Deposit to near-net shape, then finish machine | Net-shape finishing of structural parts |
| **Interleaved (AM↔SM)** | Deposit a group of layers, machine, deposit more, machine again | Internal features, deep walls where the tool cannot reach the full height, interpass surface cleaning |
| **Subtractive then additive (SM→AM)** | Machine a prepared surface or groove, then deposit | Repair, cladding, adding features to existing parts |
| **Subtractive-additive-subtractive (SM→AM→SM)** | Prepare, deposit, finish | Full repair cycle on worn components |

#### 2.1 Interleaving rule of thumb

If the finishing tool has a cutting length $L_c$ and each layer has height $h_l$, then a full-height side-finishing pass is possible only while the freshly deposited height is within the cutting length:

$$n_{max}=\left\lfloor \frac{L_c}{h_l}\right\rfloor$$

Practical schedules often reduce this by an overlap of one or more layers so the tool re-engages already-finished wall and blends the steps.

---

### 3. Hybrid Architectures

| Architecture | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| **Integrated multitasking machine** | A DED (or other AM) head is built into a CNC milling or mill-turn machine, either on its own axis or swapped into the spindle | High stiffness, good machining accuracy, one machine coordinate system | Costly, process head and chip/coolant environment must coexist |
| **Retrofit toolhead on an existing CNC** | A modular deposition head mounts in the machine's tool holder or on a bracket | Lower entry cost, uses existing machine | Limited by machine's guarding, controller integration, and spindle taper capacity |
| **Robot cell with swappable end-effectors** | One robot picks up a deposition head, spindle, and probe from a tool rack | Large work envelope, flexible | Low robot stiffness for milling, accuracy limits |
| **Dual-robot or multi-robot cell** | One robot dedicated to deposition, another to machining or measurement, often sharing a positioner | Each robot is optimised for its task, no frequent head swapping | Calibration between robots, higher cost and floor space |
| **Separate stations with shared fixtures** | AM station and CNC station, with the part and fixture transferred between them | Each machine is used optimally, easy to scale | Datum transfer error at each move, handling effort |

Many commercial offerings exist in several of these categories from machine-tool builders and retrofit vendors. Details change between models and software versions, so confirm specifications in current vendor documentation. [Unverified]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" role="img" aria-labelledby="hc-t hc-d">
<title id="hc-t">Hybrid Robotic Cell Layout (svg_diagram)</title>
<desc id="hc-d">A robot with a tool changer serves a tool rack holding a deposition head, a milling spindle, and a probe, and works on a part on a positioner inside a guarded enclosure.</desc>
<text x="300" y="24" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#2c3e50">Hybrid Robotic Cell Layout (svg_diagram)</text>
<rect x="10" y="40" width="580" height="280" rx="6" fill="none" stroke="#7a8794" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="20" y="56" font-family="sans-serif" font-size="10" fill="#7a8794">Guarded enclosure: laser/arc, chips, powder, fume extraction</text>
<rect x="40" y="260" width="70" height="40" fill="#8aa1b5" stroke="#2c3e50" stroke-width="2" />
<text x="75" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1c2833">Robot base</text>
<line x1="75" y1="260" x2="105" y2="170" stroke="#4a5a6a" stroke-width="10" stroke-linecap="round" />
<line x1="105" y1="170" x2="195" y2="135" stroke="#4a5a6a" stroke-width="10" stroke-linecap="round" />
<rect x="198" y="120" width="26" height="30" fill="#d5dde5" stroke="#2c3e50" stroke-width="2" />
<text x="211" y="112" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#1c2833">Tool changer + EE</text>
<rect x="270" y="280" width="150" height="16" fill="#8aa1b5" stroke="#2c3e50" stroke-width="2" />
<rect x="290" y="264" width="110" height="16" fill="#b7c4d1" stroke="#2c3e50" stroke-width="2" />
<text x="345" y="312" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1c2833">2-axis positioner</text>
<rect x="315" y="220" width="60" height="44" fill="#d5dde5" stroke="#2c3e50" stroke-width="2" />
<rect x="325" y="204" width="40" height="16" fill="#f5cba7" stroke="#a04000" stroke-width="2" />
<text x="400" y="232" font-family="sans-serif" font-size="10" fill="#1c2833">Machined body</text>
<text x="400" y="212" font-family="sans-serif" font-size="10" fill="#a04000">Deposited layers</text>
<rect x="440" y="70" width="140" height="150" rx="4" fill="#eef2f6" stroke="#4a5a6a" stroke-width="2" />
<text x="510" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#2c3e50">Tool rack</text>
<rect x="452" y="96" width="116" height="30" fill="#f5cba7" stroke="#a04000" stroke-width="1.5" />
<text x="510" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1c2833">1 Deposition head</text>
<rect x="452" y="134" width="116" height="30" fill="#aed6f1" stroke="#1f618d" stroke-width="1.5" />
<text x="510" y="153" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1c2833">2 Milling spindle</text>
<rect x="452" y="172" width="116" height="30" fill="#abebc6" stroke="#1e8449" stroke-width="1.5" />
<text x="510" y="191" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1c2833">3 Probe / scanner</text>
<line x1="228" y1="135" x2="436" y2="135" stroke="#c0392b" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#hc-arr)" />
<text x="330" y="126" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#c0392b">tool change</text>
<line x1="215" y1="152" x2="335" y2="200" stroke="#c0392b" stroke-width="2" marker-end="url(#hc-arr)" />
<text x="250" y="190" font-family="sans-serif" font-size="10" fill="#c0392b">work on part</text>
</svg>

---

### 4. Additive End-Effector Modules

#### 4.1 Module comparison

Figures are order-of-magnitude values from commonly reported ranges. Actual values depend heavily on the system, material, and parameters, so treat them as [Unverified] for any specific machine.

| Module | Feedstock | Typical track width | Typical deposition rate | Finishing need |
| --- | --- | --- | --- | --- |
| Powder DED (laser) | Metal powder through a coaxial or side nozzle | ~0.5 to 3 mm | ~0.1 to 1 kg/h | Moderate. Fits and sealing faces are machined |
| Wire-laser DED | Metal wire | ~1 to 4 mm | ~0.3 to 2 kg/h | Moderate |
| WAAM (GMAW, CMT, plasma, GTAW) | Metal wire | ~4 to 12 mm | ~1 to 5 kg/h or more | Heavy. Large waviness and distortion |
| Cold spray | Powder in a high-velocity gas jet (solid state) | Several mm spot | Varies widely with efficiency | Edges and rough surface machined |
| Large-format pellet extrusion | Polymer or composite pellets | Several mm to tens of mm | Up to multiple kg/h | Trimming and surface milling for tooling and moulds |
| Powder bed fusion (in a hybrid machine) | Powder bed, fused layer by layer, with a milling spindle in the same machine | Laser spot scale | Low | Periodic milling of contours or the final surface |

#### 4.2 Anatomy of a laser DED head

- **Optics:** collimating and focusing lenses, protective window or cover glass.
- **Nozzle:** coaxial multi-stream design that delivers powder, carrier gas, and shielding gas to the melt pool. A wire-fed variant uses a lateral or coaxial wire feeder.
- **Cooling circuit:** water cooling for optics and nozzle.
- **Sensors:** pyrometer or thermal camera, coaxial melt pool camera, protective-window contamination sensor.
- **Collision protection:** a breakaway or compliant mount that stops the machine when the head is hit.

#### 4.3 Anatomy of a WAAM torch module

- Welding torch and contact tip, gas shielding, wire feeder (push, pull, or push-pull), power source, and cable and hose bundle with sufficient length for the robot's motion range.
- Optional active cooling, interpass cooling aids, and laser or camera sensors to measure bead height.

#### 4.4 Supply interfaces required by additive heads

| Utility | Used by |
| --- | --- |
| Laser fibre or arc power | Energy source |
| Powder or wire feed line | Feedstock |
| Shield gas, carrier gas | Melt pool protection, powder transport |
| Cooling water | Optics, nozzle, torch |
| Compressed air | Cross-jets, window protection |
| Signal lines | Sensors, process control |

A high-power laser fibre or a full set of powder, gas, and cooling lines is awkward to reconnect on each swap, so many systems use a dedicated docking arrangement for the additive head, or dedicate one robot or axis to it, instead of swapping it as often as a spindle. This reflects common design practice and varies by system. [Inference]

**Key Points**

- Choose the additive module from the required track size and deposition rate. Large structures with loose tolerances suit WAAM, while smaller or finer features suit laser DED.
- The roughness and waviness of the as-built surface set how much machining stock is needed (Section 7.4).

---

### 5. Subtractive End-Effectors

#### 5.1 Common subtractive modules

| Module | Role | Notes |
| --- | --- | --- |
| Machine-tool spindle (CNC) | High-accuracy milling and drilling | Most rigid option, with an automatic tool changer |
| Robot-mounted motorised spindle | Milling in robotic cells | Lower stiffness. Suited to finishing cuts, light roughing, and softer materials |
| Turning insert on a mill-turn machine | Turned surfaces on rotationally symmetric parts | Needs the part clamped on the main or sub spindle |
| Grinding or polishing head | Final surface finish | Often with force control |
| Deburring tool with compliance | Edge breaking and cleaning | Compliance absorbs misalignment |
| Touch probe or scanner | Measurement, not cutting, but part of the subtractive tool set | Used to re-register the part |

#### 5.2 Tool and holder interfaces

Machine tools use standardised tapers such as HSK or tool holders in the CAT/BT/SK families. Robot spindles may use ER collets or machine-tool tapers on the spindle itself. Match the interface to the required stiffness, balancing grade, and tool length.

#### 5.3 Chip and coolant management

- Chips from deposited material can be harder or more variable than wrought stock and may contain weld-like inclusions or porosity. [Inference]
- Flood coolant, mist, and minimum quantity lubrication all affect later deposition. Residual coolant or oil can cause porosity or poor fusion in the next deposit, so cleaning and drying are commonly specified. Dry machining is often used where contamination must be avoided.

---

### 6. Tool Interfaces, Changers, and Protection

#### 6.1 Robot tool changers

A robot tool changer has a master plate on the robot and a tool plate on each end-effector. Features include:

- A locking mechanism (pneumatic, electric, or manual) with a safety lock that holds the tool if air pressure is lost.
- Pass-through modules for air, electrical signals, power, and sometimes fluids.
- Positioning pins or a precision interface for repeatable tool location.

Repeatability of the tool changer adds to the tool-position error budget, so calibrate each tool's TCP after mounting, or use a method that re-measures TCP on every pickup.

#### 6.2 Machine-tool ATC for integrated hybrids

Where a deposition head is carried by the machine's automatic tool changer, the head, its cables, and its docking features must fit the magazine, spindle taper, and tool-length limits. Some integrated machines instead keep the additive head on a separate axis and move it into position, avoiding the changer. The approach depends on the model.

#### 6.3 Protecting the idle tool

| Hazard | Protection |
| --- | --- |
| Chips and coolant hitting the AM head optics | Retractable shutter or cover, parking in a sealed dock, air curtain |
| Powder and fume contaminating the spindle or probe | Covers, air purge, sealed docking positions |
| Spatter hitting the probe or optics | Retractable shielding, probe stored away from the process |
| Collisions | Breakaway couplings, robot collision detection, controller limits |

#### 6.4 Suggested tool change state machine

```mermaid
flowchart TD
    A["Process step finished"] --> B["Shut off energy and feedstock"]
    B --> C["Purge or cap lines as required"]
    C --> D["Move to safe tool-change pose"]
    D --> E["Dock current tool and unlock"]
    E --> F["Pick next tool and lock"]
    F --> G{"Lock sensor and utilities OK?"}
    G -- No --> H["Stop and raise error"]
    G -- Yes --> I["Activate tool TCP and offsets"]
    I --> J["Optional: verify TCP with probe or reference"]
    J --> K["Start next process step"]
```

---

### 7. Process Physics and Sizing

#### 7.1 Mass balance for deposition

For wire-fed deposition, material fed per unit time equals material deposited:

$$A_b=\frac{\eta_d\,v_w\,A_w}{v_t}$$

where $A_b$ is the bead cross-section area, $A_w$ is the wire cross-section area, $v_w$ is the wire feed speed, $v_t$ is the travel speed, and $\eta_d$ is the deposition efficiency (close to 1 for arc-based wire processes).

For powder-fed deposition, with powder mass flow $\dot m_p$, catchment efficiency $\eta_c$, and density $\rho$:

$$\eta_c\,\dot m_p=\rho\,A_b\,v_t$$

Catchment efficiency is typically below 1, because some powder does not enter the melt pool. It depends on nozzle design and parameters.

#### 7.2 Heat input

$$HI=\frac{\eta\,P}{v_t}$$

where $P$ is the process power (arc voltage times current, or laser power), $\eta$ is the process efficiency, and $v_t$ is the travel speed. Heat input affects bead shape, microstructure, distortion, and the cooling time before machining.

#### 7.3 Machining side of the process

Material removal rate for side milling:

$$MRR=a_p\,a_e\,v_f$$

with axial depth of cut $a_p$, radial depth of cut $a_e$, and feed rate $v_f$. Cutting force is often estimated with a Kienzle-type model,

$$F_c=k_{c1.1}\,b\,h^{1-m_c}$$

where $b$ is chip width, $h$ is chip thickness, and $k_{c1.1}$ and $m_c$ are material constants. These constants for as-deposited material can differ from those for wrought material of the same nominal grade, so verify them by testing. [Inference]

#### 7.4 Machining allowance

Let $w_{min}$ be the minimum as-built wall width (measured valley to valley across the waviness), $t_f$ the finished wall thickness, $\epsilon$ the position error between the deposition and machining frames, and $s_c$ the minimum clean-up cut so the cutter does not rub. Each wall side must still have material to cut after the worst-case misregistration:

$$w_{min}\ge t_f+2(\epsilon+s_c)$$

This is a simple geometric design rule and assumes symmetrical error on both sides.

#### 7.5 Worked example: WAAM wall with finish milling

**Example**

Assumptions (illustrative design values, not measured data):

- Steel wire, diameter 1.2 mm, density $\rho=7850\ \text{kg/m}^3$
- Wire feed speed 5 m/min ($83.3$ mm/s), travel speed 8 mm/s, deposition efficiency $\eta_d=1$
- Arc 20 V, 150 A, process efficiency $\eta=0.8$
- Target finished wall thickness $t_f=4$ mm
- Misregistration $\epsilon=0.3$ mm, clean-up cut $s_c=0.5$ mm

Step 1. Wire area:

$$A_w=\pi(0.6)^2\approx1.131\ \text{mm}^2$$

Step 2. Bead area from the mass balance:

$$A_b=\frac{1\times83.3\times1.131}{8}\approx11.8\ \text{mm}^2$$

Step 3. Deposition rate:

$$\dot m=\rho A_wv_w=7850\times1.131\times10^{-6}\times0.0833\approx7.4\times10^{-4}\ \text{kg/s}\approx2.7\ \text{kg/h}$$

Step 4. Heat input:

$$HI=\frac{0.8\times20\times150}{8}=300\ \text{J/mm}$$

Step 5. Required minimum wall width:

$$w_{min}\ge4+2(0.3+0.5)=5.6\ \text{mm}$$

Step 6. Finishing pass MRR with $a_p=10$ mm, $a_e=1.5$ mm per side, $v_f=600$ mm/min:

$$MRR=10\times1.5\times600=9000\ \text{mm}^3/\text{min}$$

**Output**

- Bead area is about 11.8 mm². If the track is roughly parabolic with width 7 mm, then $h\approx 3A_b/(2w)\approx2.5$ mm. This is a rough geometric assumption.
- Deposition rate is about 2.7 kg/h and heat input about 0.3 kJ/mm.
- If the measured valley-to-valley wall width is 7 mm, the 5.6 mm requirement is met with about 1.4 mm margin. If the measured minimum were 5.0 mm, the design would fail the allowance rule, and the parameters or the registration accuracy would need to change.
- Finishing MRR is about 9 cm³/min per side. Whether a given spindle can sustain this depends on its power, stiffness, and the tool, so check with a test cut.

---

### 8. Robot-Specific Considerations

#### 8.1 Accuracy, repeatability, and stiffness

- **Repeatability** is usually specified in vendor datasheets using ISO 9283 style tests. **Absolute accuracy** is generally worse, and uncalibrated robots may have noticeably larger positioning error than their repeatability suggests. Check the data for the specific model and consider kinematic calibration. [Unverified]
- **Stiffness** is the main limit for robotic milling. Deflection under a cutting force is

$$\delta=\frac{F}{k}$$

**Example**

Assume a cutting force of 300 N, a robot Cartesian stiffness of $k=0.5\ \text{N/}\mu\text{m}$, and a CNC machine stiffness of $k=20\ \text{N/}\mu\text{m}$. These stiffness values are assumed for illustration. Industrial robots are generally much less stiff than machine tools, but real values depend on pose and model. [Inference]

$$\delta_{robot}=\frac{300}{0.5}=600\ \mu\text{m},\qquad \delta_{CNC}=\frac{300}{20}=15\ \mu\text{m}$$

**Output**

At the same force, the assumed robot deflects about 40 times more than the assumed CNC. This is why robotic cells usually do light finishing passes and why compensation, lighter cuts, or rigid external machining are used where tolerance is tight.

#### 8.2 Chatter and compliance

Low robot stiffness and pose-dependent dynamics make chatter more likely. Mitigations include choosing poses with higher stiffness, lower depths of cut, tool paths that avoid long unsupported reach, and vibration monitoring.

#### 8.3 Positioner and external axes

A 2-axis positioner holding the part keeps the deposition torch near vertical (for example, flat or horizontal position in welding terms) and lets the robot reach features without extreme wrist angles. It also improves access for machining. Calibrate the positioner's axes against the robot base frame, because errors here appear directly in the part.

#### 8.4 TCP and frame management

Each tool needs its own TCP and orientation offset:

| Frame | Purpose |
| --- | --- |
| Robot base | Reference for robot motions |
| Positioner / work frame | Fixed to the part or fixture |
| Tool frames (one per end-effector) | Deposition wire tip, spindle tool tip, probe stylus tip |
| Substrate datum | Fixed reference on the baseplate, used to re-register after every step |

---

### 9. Registration, Metrology, and In-Process Sensing

#### 9.1 Datum transfer between processes

The deposit grows from the baseplate, but its actual shape differs from the CAD model. Typical practice is to probe or scan machined reference features on the baseplate and the as-built surface, then update the work frame or toolpath before machining.

$$\epsilon_{total}\approx\sqrt{\epsilon_{robot}^2+\epsilon_{TCP}^2+\epsilon_{probe}^2+\epsilon_{fixture}^2}$$

This root-sum-square form assumes the errors are independent, which may not hold in practice, so treat it as an estimate and not a guarantee.

#### 9.2 Sensors

| Sensor | Use |
| --- | --- |
| Touch-trigger probe | Accurate point measurement of datums and surfaces |
| Laser line scanner | Fast surface profile and layer-height measurement |
| Structured-light or other 3D scanner | Whole-part shape comparison with CAD |
| Pyrometer or thermal camera | Interpass temperature and cooling monitoring |
| Melt pool camera | Melt pool size and stability |
| Arc voltage and current monitoring | Detects WAAM process drift |
| Spindle load, vibration, acoustic sensors | Detects tool wear, chatter, and unexpected hard spots |

#### 9.3 Closed-loop layer height control

Measure the height of the last layer with a laser scanner, then adjust travel speed, wire feed, or the next layer's Z increment so errors do not accumulate. The strategy depends on the process and the controller's capability.

#### 9.4 Inspection after finishing

- Dimensional inspection by CMM, scanner, or on-machine probing.
- Non-destructive testing for internal defects such as porosity or lack of fusion (for example CT or ultrasonic methods). The method depends on part size, material, and the acceptance criteria.
- Documentation tied to the build record, since requirements for purchased AM parts are addressed in standards such as ISO/ASTM 52901. Check current editions.

---

### 10. Planning and Control Software

#### 10.1 Hybrid process loop

```mermaid
flowchart TD
    A["CAD model and process plan"] --> B["Fixture baseplate and register datum by probing"]
    B --> C["Deposit layer group"]
    C --> D["Interpass cooling and thermal check"]
    D --> E["Scan or probe as-built geometry"]
    E --> F["Update work frame and toolpath"]
    F --> G{"Machining needed now?"}
    G -- "No" --> C
    G -- "Yes" --> H["Machine pass with finishing tool"]
    H --> I["Clean and dry surface"]
    I --> J{"Geometry complete?"}
    J -- "No" --> C
    J -- "Yes" --> K["Stress relief if required"]
    K --> L["Final finish machining"]
    L --> M["Final inspection and record"]
```

#### 10.2 Interleaving planner sketch

**Example**

The function below is a simple sketch of the interleaving rule from Section 2.1. It computes how many layers can be deposited before each finishing pass.

```python
def plan_interleaved(total_height_mm, layer_h_mm, cutting_len_mm, overlap_layers=1):
    """Return an alternating schedule of deposition and machining steps.

    cutting_len_mm : usable cutting length of the finishing tool
    overlap_layers : layers re-engaged by each finishing pass to blend steps
    """
    total_layers = round(total_height_mm / layer_h_mm)
    per_cycle = max(1, int(cutting_len_mm // layer_h_mm) - overlap_layers)

    schedule = []
    done = 0
    while done < total_layers:
        done = min(done + per_cycle, total_layers)
        schedule.append(("deposit_to_layer", done))
        schedule.append(("machine_side_walls", done))
    return schedule


if __name__ == "__main__":
    for step in plan_interleaved(total_height_mm=60, layer_h_mm=2.5, cutting_len_mm=20):
        print(step)
```

**Output**

With a 60 mm wall, 2.5 mm layers, and a 20 mm cutting length, there are 24 layers and 7 layers per cycle (8 layers fit, minus 1 overlap). The schedule is deposition then machining at layers 7, 14, 21, and 24.

#### 10.3 Generic sequence in pseudo-G-code

The following is an illustrative sketch. M-codes and macro names for deposition on/off and tool change are controller- and vendor-specific placeholders, so consult the controller manual.

```plaintext
; --- Deposition phase ---
T1 M6                  ; select deposition head (placeholder)
G54                    ; work coordinate system
M_AM_ON                ; energy and feedstock on (placeholder)
G1 X.. Y.. F480        ; deposition path at travel speed
M_AM_OFF               ; energy and feedstock off (placeholder)

; --- Measurement phase ---
T3 M6                  ; select probe
G65 P_PROBE_DATUM      ; probing macro (placeholder)

; --- Finishing phase ---
T2 M6                  ; select finishing end mill
G1 X.. Y.. F600        ; finishing path using updated work offset
```

#### 10.4 CAM and simulation

Look for CAM and simulation capability that covers deposition toolpaths, machining toolpaths, collision checking for all tools (including the idle head and its cable bundle), and a combined machine or cell model. Support differs between CAM packages and versions, so confirm in current documentation. [Unverified]

---

### 11. Thermal Effects, Residual Stress, and Materials

#### 11.1 Thermal state at the transition

Machining a hot part causes dimensional error from thermal expansion:

$$\Delta L=\alpha\,L\,\Delta T$$

**Example**

For a steel part with $\alpha\approx12\times10^{-6}\ \text{K}^{-1}$ (approximate handbook value), length $L=200$ mm and temperature difference $\Delta T=100$ K above the reference temperature:

$$\Delta L\approx12\times10^{-6}\times200\times100=0.24\ \text{mm}$$

**Output**

An error of about 0.24 mm is large compared with typical finishing tolerances. This is why cooling to a controlled temperature, or measuring after cooling, is standard before finish cuts. Hot machining also changes tool wear.

#### 11.2 Residual stress and distortion

Rapid local melting and cooling creates residual stresses. When machining removes material, stresses rebalance and the part can distort. Common strategies:

- Leave the part clamped to a thick baseplate until stress relief is done.
- Perform stress-relief heat treatment before the final finish cut, if the material and part allow.
- Machine symmetrically and leave stock for a finishing pass after stress release.

#### 11.3 Material-specific notes

These are general tendencies, not guarantees. Results depend on alloy, process, and parameters.

| Material | Considerations |
| --- | --- |
| Carbon and low-alloy steels | Heat input and interpass temperature affect hardness and distortion |
| Stainless steels | Work hardening during machining; heat tint and oxidation control with shielding |
| Titanium alloys | Reactive at high temperature, so inert shielding is needed. Fine chips and powder are a fire hazard |
| Nickel superalloys | Difficult to machine, with tool wear and crack sensitivity |
| Aluminium alloys | Porosity and hydrogen sensitivity, and high thermal conductivity affects the heat balance |
| Copper alloys | High thermal conductivity and laser reflectivity make deposition harder |

---

### 12. Safety, Contamination, and Compliance

| Hazard | Source | Typical controls |
| --- | --- | --- |
| Laser radiation | DED laser | Enclosure and interlocks. Laser safety standards include IEC 60825-1 and ISO 11553 for laser processing machines |
| Arc flash, UV, spatter | WAAM | Screens, enclosure, PPE |
| Combustible metal powder and fines | Powder feedstock, chips from reactive metals | Housekeeping, ignition control, explosion protection. NFPA 484 addresses combustible metals. Check local requirements |
| Fume and particulate | Deposition, machining | Extraction and filtration |
| Robot motion and pinch points | Robot, tool changer | Cell guarding, safe tool-change poses, and standards such as ISO 10218 (check current editions) |
| Coolant and process-fluid mixing | Machining fluids contaminating deposition surfaces or powder | Cleaning and drying steps, separate waste streams, MQL or dry machining where appropriate |
| Spark ignition by machining | Machining near powder | Separate zones, vacuum or inert housekeeping, no dry cutting near loose reactive powder |

Safety rules depend on jurisdiction, materials, and the exact equipment. A formal risk assessment of the whole cell is required before operation.

---

### 13. Failure Modes and Troubleshooting

| Symptom | Likely causes | Mitigations |
| --- | --- | --- |
| Finished wall too thin or cut-through | Misregistration, excess waviness, insufficient stock | Re-probe, increase stock, reduce waviness (Section 7.4) |
| Wall steps after interleaved machining | Insufficient layer overlap or tool too short | Raise overlap layers, use a longer cutting length |
| Porosity or lack of fusion after machining | Coolant or oil residues, oxidised or contaminated surface | Clean, degrease, dry, and, if needed, light skim pass before deposition |
| Chatter marks | Low robot stiffness, long tool reach, wrong parameters | Lighter cuts, shorter stickout, better poses, vibration monitoring |
| Part distorts after release | Residual stress | Stress relief, symmetric machining, keep clamped until relief |
| Deposition head optics damaged | Chip or coolant ingress, spatter | Shutters, dock parking, protective window monitoring |
| Positioning drift between tools | TCP calibration error, tool-changer repeatability, thermal drift | Re-measure TCP per pickup, probe datums, warm-up cycles |
| Cable or hose snag | Poor routing of utilities | Dress packs, collision simulation, rotary joints where needed |
| Dimensional error from heat | Machining before cooling | Interpass temperature and cooldown control |

---

### 14. Selection Checklist

1. **Part and material:** size, alloy, feature types, tolerance and surface requirements.
2. **Sequence:** AM→SM, interleaved, or repair-type, and what must be reachable.
3. **Architecture:** integrated machine, retrofit, robot cell, or separate stations (Section 3).
4. **Additive module:** deposition rate, track size, and feedstock (Section 4).
5. **Subtractive module:** stiffness, power, tool interface, and chip handling (Section 5).
6. **Tool changing and protection:** swap versus dedicated heads, docking, shutters.
7. **Registration and metrology:** probe, scanner, and datum transfer plan.
8. **Thermal plan:** interpass limits, cooling, stress relief.
9. **Contamination plan:** coolant, powder, and cleaning steps.
10. **Safety and compliance:** laser, arc, powder, robot, and local regulations.
11. **Software:** hybrid CAM, collision checking, and controller integration.
12. **Economics:** compare against pure machining, pure AM, or forging plus machining for the actual part.

**Conclusion**

Hybrid additive-subtractive tooling combines the geometric freedom of deposition with the precision of machining. The tooling work lies in the interfaces: deposition and cutting heads that coexist without contaminating each other, tool changing and protection, accurate re-registration after every process change, and thermal and stress management between steps. A sound design starts from the finishing requirement, sizes machining stock from measured as-built variation, and treats metrology and tool protection as part of the tool set.

---

### Checkpoint Questions

1. Why does a hybrid process often use a probe or scanner between deposition and machining?
2. A wall must finish at 3 mm. The registration error is 0.4 mm, the clean-up cut is 0.5 mm, and the as-built valley-to-valley width is 4.5 mm. Does the allowance rule pass?
3. Give two reasons a robot spindle is usually limited to lighter cuts than a CNC machine.
4. Why can residual coolant on a machined surface harm the next deposition step?

**Answers**

1. The as-built geometry differs from CAD and the datum may have shifted, so measurement lets the controller update the work frame and toolpath before cutting.
2. The required width is $3+2(0.4+0.5)=4.8$ mm. The 4.5 mm width is below this, so it fails.
3. Lower stiffness leads to larger deflection and chatter risk, and robot positioning accuracy and dynamics vary with pose.
4. The residue can introduce contaminants into the melt pool, causing porosity or poor fusion, so cleaning and drying are typically required.

---

**Next Steps**

- Build a sizing sheet for your part family using the mass-balance, heat-input, and allowance equations.
- Run a calibration test: deposit a test wall, probe it, finish it, and measure the margin against the allowance rule.
- Prototype the tool-change sequence with a protective dock and check collision clearances in simulation.

**Related Topics**

- Directed energy deposition (DED) nozzle and head design
- WAAM torch and wire feeder integration
- Robotic milling stiffness modelling and compensation
- Robot tool changers and quick-change interfaces
- Touch probing and on-machine measurement
- In-process melt pool and thermal monitoring
- Residual stress management and heat treatment for additive parts
- Cold spray end-effectors for repair
- Powder handling and combustible metal safety
- Hybrid CAM and multi-axis toolpath generation
- Laser safety for robotic processing cells
- Repair and remanufacturing process planning