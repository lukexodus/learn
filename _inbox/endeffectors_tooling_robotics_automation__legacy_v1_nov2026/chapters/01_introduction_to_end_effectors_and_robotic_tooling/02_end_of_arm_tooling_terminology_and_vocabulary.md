## End of Arm Tooling Terminology and Vocabulary


### Purpose and Scope

End of arm tooling (EOAT) draws on mechanical engineering, fluid power, electrical and communication engineering, kinematics, and safety standards. Each field has its own vocabulary, and vendors, standards bodies, and academics use different words for the same thing. This reference organizes the terms into families: naming, structure, frames and mass properties, grasp mechanics, vacuum, actuation, process tools, sensing, interfaces, specifications, configurations, applications, failures, and safety.

**Key Points**

- Precise vocabulary prevents specification errors, such as confusing *grip force* with *holding force* or *accuracy* with *repeatability*.
- Industry usage (EOAT, quick-change, dress pack) and academic or standards usage (end effector, mechanical interface, TCP) overlap but are not identical.
- Vendor datasheets often define terms differently, for example whether *grip force* is per jaw or total. Always read the definitions and test conditions in the datasheet.

### Core Naming Terms

| Term | Definition and Usage Notes |
| --- | --- |
| **End effector** | The device attached to the robot's mechanical interface that interacts with the workpiece or environment. This is the term used in the robotics vocabulary standard ISO 8373 and in academic literature. |
| **End-of-arm tooling (EOAT), end-of-arm tool, EOAS** | The industry term for the end effector, often meaning the *entire assembly*: adapter, sensors, gripper, custom fingers, cabling, and brackets. EOAT is a trade term rather than a formal ISO term [Inference]. |
| **Tooling** | A general term for EOAT, or sometimes for the fixtures and custom parts of a cell. |
| **Gripper** | An end effector whose primary function is to grasp and hold an object. |
| **Hand** | A multi-fingered or anthropomorphic gripper, usually with several degrees of freedom. |
| **Terminal device** | A synonym for end effector used mainly in prosthetics and some teleoperation literature. |
| **Tool (process tool)** | A device that performs work on the workpiece, such as a welding torch, spray gun, or spindle. |
| **Manipulator** | The robot arm itself, a chain of links and joints that positions the end effector. |
| **Robot hand-eye system** | A camera, mounted on the arm or fixed in the cell, used to guide the end effector. |
| **Pick-and-place gripper** | A gripper used for transferring parts between locations. |
| **Soft gripper** | A gripper made from compliant materials that deform to the object. |
| **Smart gripper / intelligent gripper** | A gripper with integrated electronics, parameterization, diagnostics, and a digital communication interface. |

### Mechanical Interface and Structural Components

| Term | Definition |
| --- | --- |
| **Mechanical interface / robot flange / wrist flange** | The standardized mounting surface at the end of the robot wrist. ISO 9409-1 defines common flange patterns for plate-type interfaces. |
| **Locating pin / dowel** | A pin that fixes the angular position and repeatability of the tool relative to the flange. |
| **Adapter plate** | A plate that converts one bolt pattern to another, for example robot flange to gripper mounting. |
| **Tool changer (quick-change, QC)** | A device that lets the robot connect and disconnect end effectors automatically or manually. |
| **Master plate / master unit** | The robot-side half of a tool changer. |
| **Tool plate / tool unit** | The tool-side half of a tool changer. |
| **Locking mechanism** | The mechanism that secures master to tool plate, for example balls and piston, cam, or bayonet. |
| **Pass-through module** | A tool-changer module that carries air, vacuum, electrical, or signal connections across the changer interface. |
| **Compliance device / compliance unit** | A device that lets the tool deflect or float, absorbing misalignment. Types include the remote center compliance (RCC) device, X-Y float, and angular compliance. |
| **Collision sensor / crash protection / breakaway unit** | A device that detaches or deflects on overload to protect the tool and robot, usually with a signal output. |
| **Overload clutch** | A torque-limiting coupling used for overload protection. |
| **Force/torque (F/T) sensor** | A six-axis transducer that measures forces and moments at the wrist or tool. |
| **Gripper body / base / housing** | The main structure containing the actuator and guides. |
| **Jaw** | A moving part of the gripper that carries the fingers. |
| **Finger** | The part that contacts the workpiece. It is often custom-designed, and may be the jaw itself on small grippers. |
| **Finger blank** | A pre-made, uncut finger stock piece that is machined to fit a specific part. |
| **Soft jaw** | A jaw or finger made from machinable aluminum or plastic, shaped to the part contour. |
| **Fingertip / contact pad / gripping insert** | A replaceable pad, often rubber, polyurethane, or serrated metal, that sets friction and protects the part. |
| **Vacuum cup / suction cup** | An elastomer cup that seals to the workpiece surface. |
| **Vacuum manifold** | A block that distributes vacuum to multiple cups or zones. |
| **Standoff / extension / boom** | A rigid piece that offsets the gripper from the flange. |
| **Tooling plate / mounting plate / crossbar** | A structural plate or beam on which grippers or cups are mounted. A *crossbar* is commonly used for large sheet-metal handling. |
| **Dress pack / cable management** | The hoses, cables, and clamps routed along the robot arm and wrist to the tool. |
| **Rotary union / slip ring** | A connector that passes air or electrical signals across continuous rotation. |
| **Swivel / rotary actuator** | A device that adds a rotation axis to the tool, for example flipping a part. |
| **Docking station / tool stand / tool rack** | A fixed place where tools are parked for automatic changing. |

### Coordinate Frames and Kinematic Terms

| Term | Definition |
| --- | --- |
| **Base frame** | The coordinate frame fixed to the robot base. |
| **Flange frame** | The coordinate frame fixed to the mechanical interface. |
| **Tool frame** | A frame attached to the end effector. |
| **Tool Center Point (TCP)** | The origin of the tool frame at the functional working point, such as a fingertip midpoint or a welding wire tip. |
| **Tool offset / TCP offset** | The constant homogeneous transform from the flange frame to the tool frame. |
| **Tool orientation** | The rotation of the tool frame relative to the flange frame. Process tools often depend on it, for example weld torch angle. |
| **Object frame / user frame / workpiece frame** | A frame attached to the part or fixture, used for taught points. |
| **TCP calibration** | Measuring the tool offset, for example by four-point or six-point touch-up, probes, or vision. |
| **Degrees of freedom (DOF)** | The number of independent motions available. In grippers, it often refers to finger articulation. |
| **Hand-eye calibration** | Determining the transform between a camera frame and a robot frame. |

The TCP pose in the base frame is the flange pose, from forward kinematics at joint vector $\mathbf{q}$, composed with the constant tool offset:

$${}^{B}T_{TCP} = {}^{B}T_{F}(\mathbf{q})\; {}^{F}T_{TCP}$$

Here ${}^{B}T_{F}(\mathbf{q})$ is the flange pose in the base frame and ${}^{F}T_{TCP}$ is the fixed TCP offset.

### Payload and Mass Property Terms

| Term | Definition |
| --- | --- |
| **Payload / rated load** | The maximum mass the robot can carry at its wrist under specified conditions. It must cover the EOAT, workpiece, and utilities. ISO 8373 uses terms such as rated load, so confirm the exact wording in the current edition. |
| **Center of gravity (CoG) / center of mass** | The point where the combined mass acts. Robot payload ratings assume a CoG within a specified distance of the flange. |
| **Moment of inertia (MOI)** | A measure of resistance to angular acceleration about an axis. |
| **Load data / tool load data** | Mass, CoG, and inertia entered in the robot controller so dynamic compensation can work properly. |
| **Payload de-rating / load diagram** | A chart or table showing how allowed payload falls as CoG offset increases. |
| **Moment load capacity (Mx, My, Mz)** | The static or dynamic moments a gripper guide system can carry, listed in datasheets. |

The combined CoG of components with masses $m_i$ at positions $\mathbf{r}_i$ is:

$$\mathbf{r}_{CoG} = \frac{\sum_i m_i\,\mathbf{r}_i}{\sum_i m_i}$$

The total inertia about a chosen axis comes from the parallel axis theorem, which adds each component's own inertia $I_i$ to the term $m_i d_i^{2}$ for its offset distance $d_i$:

$$I_{total} = \sum_i \left(I_i + m_i d_i^{2}\right)$$

### Gripper Type and Principle Terms

| Term | Definition |
| --- | --- |
| **Parallel gripper** | Jaws move in parallel linear motion. |
| **Angular gripper / pivot gripper** | Jaws rotate about hinge points, giving large opening angles. |
| **Radial gripper** | A gripper whose jaws swing about a common pivot in an arc. |
| **Centric / concentric gripper (3-jaw)** | Jaws close symmetrically about a center, which centers round parts. |
| **Long-stroke gripper** | A parallel gripper with an extended stroke. |
| **External grip (OD grip)** | Jaws close on the outside of the part. |
| **Internal grip (ID grip)** | Jaws expand into a bore or hollow part. |
| **Vacuum gripper** | A gripper that holds parts by pressure differential across a seal. |
| **Bernoulli gripper** | A non-contact or low-contact gripper that uses airflow to create low pressure between gripper and part. |
| **Magnetic gripper** | A gripper using permanent, electro-permanent, or electromagnets to hold ferromagnetic parts. |
| **Electroadhesive gripper** | A gripper that holds parts by electrostatic attraction. |
| **Needle gripper** | A gripper whose needles penetrate porous or fibrous materials such as textiles. |
| **Adaptive / underactuated gripper** | A gripper with more joints than actuators, so fingers conform passively to the object shape. |
| **Soft pneumatic gripper** | A gripper with elastomer chambers that bend when pressurized. |
| **Fin-ray style finger** | A compliant finger structure that wraps around the object when pushed. |
| **Jamming gripper** | A gripper whose granular material stiffens under vacuum to hold the object. |
| **Hybrid gripper** | A gripper combining two principles, such as suction and fingers. |
| **Dexterous hand / anthropomorphic hand** | A multi-fingered hand imitating human anatomy. |

### Grasp Mechanics Terms

| Term | Definition |
| --- | --- |
| **Form closure (shape closure)** | The object is held by geometry alone, so the fingers constrain it without relying on friction. |
| **Force closure (friction closure)** | The object is held by contact forces and friction. |
| **Grip force / gripping force** | The clamping force the gripper applies. Datasheets may give it per jaw or total, at a stated pressure or current and finger offset. |
| **Holding force** | The force that resists the part's motion in a given direction, set by contact geometry and friction. This is not the same as the clamping force. |
| **Clamping force** | The normal force applied by the fingers to the part. |
| **Stroke** | The jaw travel. It may be stated per jaw or total. |
| **Opening width** | The maximum gap between fingers. |
| **Coefficient of friction ($\mu$)** | The ratio of friction force to normal force at the finger-part interface. |
| **Safety factor ($S$)** | A multiplier applied to required force to cover uncertainty, shock, and wear. |
| **Self-locking / self-retaining** | A mechanism that keeps the grip even when actuation pressure or power is lost. |
| **Slip** | Relative motion between part and fingers. |
| **Part compliance** | How much the part deforms under grip. |
| **Contact point / contact patch** | The location and area where finger and part touch. |

For two or more fingers holding a part by friction, the required clamping force per finger is:

$$F_{f} = \frac{S\,m\,(g+a)}{\mu\, n}$$

where $m$ is the part mass, $g = 9.81\ \text{m/s}^2$, $a$ is the peak acceleration adding to gravity, $\mu$ is the friction coefficient, and $n$ is the number of fingers. The formula assumes friction is the only holding mechanism, so a shaped finger with form closure needs less clamping force.

### Vacuum and Suction Terms

| Term | Definition |
| --- | --- |
| **Vacuum level** | The pressure below atmospheric, expressed in kPa, mbar, inHg, mmHg, or percent. |
| **Gauge pressure** | Pressure relative to atmosphere. Vacuum is negative gauge pressure. |
| **Absolute pressure** | Pressure relative to a perfect vacuum, where $P_{abs} = P_{atm} + P_{gauge}$. |
| **Vacuum generator / ejector / venturi** | A device that creates vacuum from compressed air. |
| **Vacuum pump / blower** | A mechanical vacuum source, typically for high flow or continuous use. |
| **Flow rate (evacuation rate)** | The volumetric rate of air removed, in Nl/min or SCFM. |
| **Evacuation time** | The time to reach a given vacuum level in the system volume. |
| **Leakage** | Air entering the vacuum circuit through the seal, porous material, or fittings. |
| **Seal / sealing lip** | The cup edge that contacts the workpiece. |
| **Bellows cup** | A cup with pleats that accommodates height variation and uneven surfaces. |
| **Flat cup** | A cup for flat, smooth surfaces. |
| **Durometer / Shore hardness** | A measure of elastomer hardness, which influences seal and wear. |
| **Blow-off** | A short pressure pulse that releases the part and clears the cup. |
| **Vacuum switch / vacuum sensor** | A device that signals whether the target vacuum has been reached. |
| **Check valve / flow-limiting valve** | A valve in each cup circuit that prevents total vacuum loss if one cup fails to seal. |
| **Coanda effect** | The tendency of a fluid jet to follow a curved surface, used in some non-contact grippers. |

The theoretical normal holding force of $N$ cups with effective area $A$ and pressure differential $\Delta P$ is:

$$F_{v} = \Delta P \cdot A \cdot N$$

Sideways (shear) capacity is lower than pull-off capacity, and leakage and surface condition reduce both, so a safety factor of 2 or more is common practice.

### Actuation and Fluid Power Terms

| Term | Definition |
| --- | --- |
| **Pneumatic actuation** | Motion from compressed air, typically at 4 to 8 bar in plant supplies. |
| **Electric actuation** | Motion from a servo or stepper motor, often with an encoder. |
| **Hydraulic actuation** | Motion from pressurized oil, used for very high force density. |
| **Single-acting** | The actuator is driven in one direction and returned by a spring. |
| **Double-acting** | The actuator is driven in both directions by pressure. |
| **Spring return / spring assist** | A spring that closes or opens the gripper, or maintains force on air loss. |
| **Normally open / normally closed (gripper)** | The default jaw position with no actuation. Vendors may define this differently, so check the datasheet. |
| **Fail-safe** | A design in which a failure of power or air leaves the system in a defined safe state. |
| **Solenoid valve** | An electrically actuated valve that controls airflow. |
| **3/2, 5/2, 5/3 valve** | Valve naming as ports/positions. For example, a 5/2 valve has 5 ports and 2 positions. |
| **Monostable / bistable valve** | A valve that returns to one position on power loss, versus one that holds its last position. |
| **Pressure regulator** | A device that sets downstream pressure. |
| **FRL unit** | Filter-regulator-lubricator, the air preparation unit. Many modern components are lube-free. |
| **Flow control / throttle** | A valve that sets actuator speed. |
| **Cushioning / end-position damping** | A mechanism that decelerates the piston at stroke ends. |
| **Servo gripper** | An electric gripper with programmable position, speed, and force. |
| **Duty cycle** | The fraction of time the actuator is energized, which matters for thermal limits. |

### Process Tool Terms

| Term | Definition |
| --- | --- |
| **Welding torch (MIG/MAG, TIG)** | An arc welding end effector with wire feed or electrode, shielding gas, and cooling. |
| **Torch neck** | The angled tube connecting torch to robot, sized to reach joint geometry. |
| **Wire stick-out / TCP of torch** | The wire length beyond the contact tip, which defines the welding TCP. |
| **Spot welding gun (servo gun)** | A gun with electrodes that clamp and pass current. A *servo gun* uses a servo motor to control electrode force. |
| **Tip dresser** | A device that reshapes spot welding electrodes. |
| **Spray gun / atomizer / rotary bell** | Painting and coating tools. A rotary bell atomizes paint with a spinning cup. |
| **Dispensing nozzle / bead / meter-mix** | Adhesive or sealant application tools, with a nozzle that forms the bead. |
| **Spindle / motorized spindle** | A rotating tool holder for machining, deburring, or polishing. |
| **Collet / tool holder** | A clamping device that holds the cutting tool. |
| **Floating spindle / radial compliance** | A spindle mounted with controlled compliance to follow part edges. |
| **Constant force actuator / active contact flange** | A compliance device that maintains a set contact force during sanding or polishing. |
| **Nutrunner / screwdriver** | A torque- and angle-controlled fastening tool. |
| **Laser head / collimator / focusing lens** | The optics of a laser processing tool. |
| **Waterjet nozzle** | A cutting tool using high-pressure water, often with abrasive. |
| **Knife / ultrasonic cutter** | A cutting end effector for soft materials. |
| **Inspection probe / touch probe / profile scanner** | A measurement tool mounted at the flange. |

### Sensing and Feedback Terms

| Term | Definition |
| --- | --- |
| **Part-present sensor / part detection** | A sensor confirming whether a part is in the gripper or on the cup. |
| **Position sensor (jaw position)** | A sensor measuring jaw location. Types include magnetic reed, Hall effect, inductive, and analog. |
| **Reed switch / Hall sensor** | Magnetic position sensors, commonly mounted in slots on the gripper body. |
| **PNP / NPN** | Sensor output polarity types, sourcing (PNP) or sinking (NPN). |
| **Encoder** | A position feedback device in electric grippers. |
| **Six-axis F/T sensing** | Measurement of $F_x, F_y, F_z$ and $M_x, M_y, M_z$. |
| **Tactile sensor / tactile array** | A sensor that measures contact pressure distribution. |
| **Slip detection** | Sensing relative motion between part and fingers. |
| **Eye-in-hand (wrist camera)** | A camera mounted on the end effector. |
| **Eye-to-hand** | A camera fixed in the workspace, viewing the robot and work area. |
| **3D vision / structured light / time-of-flight** | Depth sensing methods used for bin picking and guidance. |
| **Proximity sensor** | A sensor that detects objects near the tool without contact. |
| **Torque sensing / current sensing** | Estimating contact or grip state from motor torque or current. |

### Electrical, Communication, and Interface Terms

| Term | Definition |
| --- | --- |
| **Digital I/O** | Discrete on/off signals between controller and tool. |
| **24 V DC** | The common industrial supply voltage for sensors, valves, and electric grippers. |
| **M8 / M12 connector** | Standardized round sensor connectors. |
| **IO-Link** | A point-to-point communication standard for sensors and actuators, standardized as IEC 61131-9, allowing parameterization and diagnostics. |
| **Fieldbus** | A networked communication system. Examples are EtherCAT, PROFINET, EtherNet/IP, and Modbus TCP. |
| **Tool I/O (robot flange I/O)** | The signals provided at the robot wrist, often with limited pins. Pin counts and voltages are robot-specific. |
| **Plug-in / URCap-style package** | A vendor-specific software package that integrates a gripper into the robot's programming environment. |
| **Pass-through utilities** | Air, vacuum, and electrical lines carried through the tool changer. |
| **IP rating** | The ingress protection class from IEC 60529, such as IP65. |
| **ESD-safe** | Designed to prevent electrostatic discharge damage. |
| **Cleanroom class** | The particulate cleanliness class, referenced to ISO 14644-1. |

### Performance and Specification Terms

| Term | Definition |
| --- | --- |
| **Repeatability** | How closely a device returns to the same position over repeated trials. Gripper repeatability is the jaw position scatter. |
| **Accuracy** | How closely a device reaches a commanded position. Repeatability and accuracy are different properties. |
| **Resolution** | The smallest commanded or measured increment. |
| **Closing / opening time** | The time for the jaws to move through their stroke under stated conditions. |
| **Grip force range / adjustable force** | The minimum and maximum force settings. |
| **Maximum finger length** | The longest finger allowed before moment limits or force losses apply. |
| **Weight (mass)** | The mass of the gripper, which counts against robot payload. |
| **Service life / cycle life** | The number of cycles before maintenance or replacement, under stated conditions. |
| **Maintenance interval** | The cycle count or time between required service actions. |
| **Operating temperature range** | The allowed ambient temperature range. |
| **Backlash** | Free play in a mechanism, which affects position repeatability. |
| **Stiffness** | The tool's resistance to deflection under load. |
| **Cycle time** | The total time for a handling operation including motion, grip, and release. |

### Tooling Configuration Terms

| Term | Definition |
| --- | --- |
| **Single gripper** | One gripping device on the arm. |
| **Dual gripper / double gripper / double hand** | Two grippers on one tool, so one can unload while the other loads. |
| **Multi-gripper / gang tooling** | Several grippers or cups on one plate, handling multiple parts at once. |
| **Turret / revolver tool** | A tool head carrying several tools that rotate into position. |
| **Dedicated tooling** | EOAT designed for one part or family. |
| **Universal / flexible tooling** | EOAT designed for many part types. |
| **Modular tooling** | EOAT built from standard components such as profiles, clamps, and cups. |
| **Reconfigurable tooling** | Tooling that can be adjusted, for example by movable cups, without redesign. |
| **Zone control** | Independent vacuum or actuation control for groups of cups. |
| **Tool-changing sequence** | The program steps to dock a tool, unlock, move away, approach a new tool, and lock. |

### Application and Workflow Terms

| Term | Definition |
| --- | --- |
| **Pick-and-place** | Moving a part from one location to another. |
| **Palletizing / depalletizing** | Stacking items onto pallets, or unstacking them. |
| **Machine tending** | Loading and unloading parts to and from machine tools or presses. |
| **Bin picking** | Picking randomly arranged parts from a container, usually vision-guided. |
| **Kitting** | Collecting different parts into a set or tray. |
| **Singulation** | Separating items so they are handled one at a time. |
| **Insertion / peg-in-hole** | Assembly where a part is inserted into a mating feature, often needing compliance. |
| **Take-out robot (injection molding)** | A robot that removes molded parts from a molding machine. |
| **Sprue picker** | A tool that removes the runner or sprue from a molded part. |
| **Dunnage** | Packaging or dividers that hold parts in a container. |
| **Nest / fixture** | A location that holds the part in a defined position. |
| **Part presentation** | How parts are delivered to the robot, with specified position, orientation, and tolerance. |

### Failure Mode Terms

| Term | Definition |
| --- | --- |
| **Drop / part loss** | The part falls from the tool during motion. |
| **Slip** | The part shifts within the grip. |
| **Double pick** | More than one part is picked at once. |
| **Miss pick / no pick** | The tool fails to pick a part. |
| **Collision / crash** | Unintended contact between tool and environment. |
| **Overload** | A load exceeding the tool or robot rating. |
| **Loss of vacuum / loss of air** | Supply failure or leakage causing the tool to lose holding force. |
| **Finger wear / cup wear** | Gradual degradation of contact surfaces. |
| **Contamination** | Dust, oil, or debris degrading grip or sealing. |
| **Tool changer unlock fault** | A tool plate unintentionally releasing, or failing to release. |

### Safety Terms

| Term | Definition |
| --- | --- |
| **Collaborative operation** | Operation where a robot and a person share a workspace under defined protective measures. |
| **Power and force limiting (PFL)** | A collaborative mode that limits contact force and pressure. The end effector's geometry and force strongly influence compliance. |
| **Speed and separation monitoring (SSM)** | A collaborative mode that adjusts speed based on distance to a person. |
| **Hand guiding** | A collaborative mode where an operator physically moves the robot. |
| **Quasi-static contact / transient contact** | Contact types in which a body part is clamped, versus briefly struck. |
| **Pinch point / crush hazard** | A location where a body part can be trapped, such as between jaws. |
| **Risk assessment** | Systematic hazard identification and risk evaluation for the entire application. |
| **Safe state on power or air loss** | The defined condition, such as holding or releasing, the tool takes when supply fails. |
| **Performance Level (PL) / SIL** | Safety function reliability measures defined in ISO 13849-1 and IEC 62061. |
| **Protective stop / emergency stop** | Safety-related stops of robot motion. |

### Standards That Define EOAT Vocabulary

| Standard | Relevance |
| --- | --- |
| **ISO 8373** | Robotics vocabulary, covering terms such as end effector, mechanical interface, and tool center point. Check the current edition for exact wording. |
| **ISO 9409-1** | Mechanical interface for manipulating industrial robots, plate-type flanges. |
| **ISO 14539** | Vocabulary and presentation of characteristics for object handling with grasp-type grippers. It is useful for standardizing how gripper datasheets are described. |
| **ISO 10218-1 / -2** | Safety requirements for industrial robots and robot systems. Recent revisions may absorb content from ISO/TS 15066 [Unverified: confirm the current editions and where collaborative content now lives]. |
| **ISO/TS 15066** | Collaborative robot safety, including contact force and pressure guidance. |
| **ISO 4414 / ISO 1219** | Pneumatic safety requirements and fluid power symbols. |
| **IEC 61131-9** | IO-Link single-drop digital communication interface. |
| **IEC 60529** | IP ingress protection ratings. |

### Commonly Confused Term Pairs

| Pair | Distinction |
| --- | --- |
| **End effector vs gripper** | A gripper is one kind of end effector. Process tools, probes, and cameras are also end effectors. |
| **EOAT vs end effector** | EOAT often includes all peripheral hardware, while end effector can mean only the working device. |
| **Grip force vs holding force** | Grip force is the clamping force. Holding force is the resulting resistance to part motion, set by friction and geometry. |
| **Stroke vs opening width** | Stroke is travel. Opening width is the final gap, which also depends on finger geometry and mounting. |
| **Accuracy vs repeatability** | Accuracy is closeness to the commanded target. Repeatability is consistency across repeated attempts. |
| **Flange vs TCP** | The flange is a physical mounting surface. The TCP is a virtual point at the tool's working position. |
| **Payload vs rated load** | These are often used interchangeably, but check the exact definition and conditions in the robot manual. |
| **Gauge vs absolute pressure** | A vacuum of -60 kPa gauge is about 41.3 kPa absolute at standard atmosphere. |
| **Quick-change vs tool changer** | In industry they are often synonyms. Quick-change sometimes implies manual coupling. |
| **Compliance vs flexibility** | Compliance is controlled deflection under load. Flexibility can also mean reconfigurability of the cell. |
| **Fail-safe vs fail-secure** | Fail-safe means a defined safe state on failure, which may be open or closed depending on the hazard. |
| **Soft gripper vs soft jaw** | A soft gripper is made of compliant materials. A soft jaw is a machinable metal or plastic finger blank. |

### Acronym Quick Reference

| Acronym | Meaning |
| --- | --- |
| **EOAT** | End-of-arm tooling |
| **TCP** | Tool center point |
| **QC** | Quick change |
| **RCC** | Remote center compliance |
| **F/T** | Force/torque |
| **DOF** | Degrees of freedom |
| **CoG** | Center of gravity |
| **MOI** | Moment of inertia |
| **FRL** | Filter, regulator, lubricator |
| **SCFM** | Standard cubic feet per minute |
| **Nl/min** | Normal liters per minute |
| **PFL** | Power and force limiting |
| **SSM** | Speed and separation monitoring |
| **PL / SIL** | Performance level / safety integrity level |
| **IP** | Ingress protection |
| **ESD** | Electrostatic discharge |
| **I/O** | Input/output |
| **PNP / NPN** | Sourcing / sinking output types |
| **OD / ID** | Outside diameter / inside diameter (grip) |

### Diagrams

The stack of components between robot and workpiece:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">EOAT Assembly Vocabulary Map (svg_diagram)</text>
<rect x="12" y="50" width="100" height="70" fill="#d9d9d9" stroke="#444444" stroke-width="2" />
<text x="62" y="80" text-anchor="middle" fill="#222222">Robot</text>
<text x="62" y="96" text-anchor="middle" fill="#222222">Flange</text>
<text x="62" y="112" text-anchor="middle" fill="#555555">ISO 9409-1</text>
<rect x="118" y="50" width="100" height="70" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="168" y="80" text-anchor="middle" fill="#222222">Adapter</text>
<text x="168" y="96" text-anchor="middle" fill="#222222">Plate</text>
<rect x="224" y="50" width="100" height="70" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="274" y="80" text-anchor="middle" fill="#222222">Compliance /</text>
<text x="274" y="96" text-anchor="middle" fill="#222222">Crash Unit</text>
<rect x="330" y="50" width="100" height="70" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" fill="#222222">F/T Sensor</text>
<text x="380" y="96" text-anchor="middle" fill="#555555">(optional)</text>
<rect x="436" y="50" width="100" height="70" fill="#f0e0c8" stroke="#664422" stroke-width="2" />
<text x="486" y="74" text-anchor="middle" fill="#222222">Tool Changer</text>
<text x="486" y="92" text-anchor="middle" fill="#222222">master / tool</text>
<text x="486" y="108" text-anchor="middle" fill="#222222">plate</text>
<rect x="542" y="50" width="100" height="70" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<text x="592" y="80" text-anchor="middle" fill="#222222">Gripper Body</text>
<text x="592" y="96" text-anchor="middle" fill="#555555">(actuator)</text>
<rect x="648" y="50" width="100" height="70" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<text x="698" y="74" text-anchor="middle" fill="#222222">Jaws /</text>
<text x="698" y="90" text-anchor="middle" fill="#222222">Fingers +</text>
<text x="698" y="106" text-anchor="middle" fill="#222222">Fingertips</text>
<line x1="12" y1="140" x2="740" y2="140" stroke="#444444" stroke-width="2" />
<polygon points="748,140 736,134 736,146" fill="#444444" />
<text x="380" y="160" text-anchor="middle" fill="#222222">Mechanical load path: robot side to tool side to workpiece</text>
<rect x="12" y="180" width="736" height="40" fill="#dceeff" stroke="#336699" stroke-width="2" />
<text x="380" y="198" text-anchor="middle" fill="#222222">Dress pack and pass-through utilities</text>
<text x="380" y="214" text-anchor="middle" fill="#222222">compressed air | vacuum | 24 V DC power | signals (digital I/O, IO-Link, fieldbus)</text>
<rect x="610" y="250" width="100" height="24" fill="#66aa66" stroke="#225522" stroke-width="2" />
<text x="660" y="292" text-anchor="middle" fill="#225522">Workpiece</text>
<circle cx="660" cy="250" r="5" fill="#d02020" />
<text x="676" y="246" fill="#d02020">TCP</text>
<rect x="12" y="240" width="500" height="76" fill="#f4f4f4" stroke="#999999" />
<text x="22" y="260" fill="#222222">Flange frame: the mounting surface of the robot wrist</text>
<text x="22" y="280" fill="#222222">Tool offset: constant transform from flange frame to tool frame</text>
<text x="22" y="300" fill="#222222">TCP: functional working point defined in the tool frame</text>
</svg>

The vocabulary families and how they relate:

```mermaid
flowchart TD
    ROOT["EOAT Vocabulary"]
    ROOT --> NAME["Naming: end effector, EOAT, gripper, tool, hand"]
    ROOT --> STRUCT["Structure: flange, adapter, tool changer, compliance unit, fingers"]
    ROOT --> FRAME["Frames and mass: base, flange, tool, TCP, payload, CoG"]
    ROOT --> GRASP["Grasp mechanics: form closure, force closure, grip force, stroke"]
    ROOT --> VAC["Vacuum: vacuum level, ejector, cup, blow-off"]
    ROOT --> ACT["Actuation: pneumatic, electric, hydraulic, valves"]
    ROOT --> PROC["Process tools: torch, spindle, dispenser, nutrunner"]
    ROOT --> SENSE["Sensing: presence, position, force, vision, tactile"]
    ROOT --> COMM["Interfaces: digital I/O, IO-Link, fieldbus, dress pack"]
    ROOT --> SPEC["Specifications: repeatability, stroke, service life, IP rating"]
    ROOT --> APP["Applications: pick and place, palletizing, machine tending"]
    ROOT --> FAIL["Failure and safety: slip, double pick, PFL, fail-safe"]
    GRASP --> FORCE["Required force depends on mass, acceleration, friction, safety factor"]
    VAC --> VFORCE["Holding force depends on pressure differential, area, cup count"]
    FRAME --> LOAD["Load data feeds controller dynamics"]
```

### Worked Example: Applying the Vocabulary to a Datasheet

**Example**

A datasheet lists: *supply pressure 6 bar, grip force 120 N total at 6 bar, stroke 10 mm per jaw, vacuum level -60 kPa gauge, ejector consumption 10 SCFM*. The part mass is 2.0 kg of smooth plastic, peak acceleration is 5 m/s², the safety factor is 2, the friction coefficient between finger pad and part is 0.2, and a 50 mm diameter flat cup is used for the vacuum option. The code converts units, interprets grip force as a friction holding capacity, and compares it with the vacuum alternative.

```python
import math

G = 9.81
BAR_TO_PSI = 14.5038
KPA_TO_INHG = 0.2953
SCFM_TO_NLMIN = 28.3168
P_ATM_KPA = 101.325

def bar_to_kpa(bar):
    return bar * 100.0

def bar_to_psi(bar):
    return bar * BAR_TO_PSI

def kpa_to_inhg(kpa):
    return kpa * KPA_TO_INHG

def scfm_to_nlmin(scfm):
    return scfm * SCFM_TO_NLMIN

def cup_force(diameter_mm, vacuum_kpa_gauge):
    """Theoretical normal holding force of one cup (N)."""
    area = math.pi * (diameter_mm / 1000.0 / 2.0) ** 2
    return vacuum_kpa_gauge * 1000.0 * area

def max_mass(force_n, accel, safety):
    """Largest mass a given holding force can support with safety factor."""
    return force_n / (safety * (G + accel))

# Unit conversions used in datasheets
print(f"Supply pressure: 6.0 bar = {bar_to_kpa(6.0):.0f} kPa = {bar_to_psi(6.0):.1f} psi")
print(f"Vacuum level: -60 kPa(g) = -{kpa_to_inhg(60):.1f} inHg(g)")
print(f"Absolute pressure at -60 kPa(g): {P_ATM_KPA - 60:.1f} kPa(abs)")
print(f"Ejector air consumption: 10 SCFM = {scfm_to_nlmin(10):.1f} Nl/min")

# Stroke: datasheet value is per jaw, so total travel doubles it
jaw_stroke = 10.0
print(f"Total jaw stroke: {2 * jaw_stroke:.0f} mm")

# Friction (force-closure) holding from a 120 N total grip force
total_grip = 120.0
n_fingers = 2
mu = 0.2
per_finger = total_grip / n_fingers
friction_hold = mu * n_fingers * per_finger
print(f"Friction hold force: {friction_hold:.1f} N")
print(f"Max mass held by friction (a=5.0 m/s^2, S=2.0): {max_mass(friction_hold, 5.0, 2.0):.2f} kg")

# Vacuum alternative
f_cup = cup_force(50.0, 60.0)
print(f"Vacuum cup holding force: {f_cup:.1f} N")
print(f"Max mass per cup (a=5.0 m/s^2, S=2.0): {max_mass(f_cup, 5.0, 2.0):.2f} kg")
```

**Output**



```
Supply pressure: 6.0 bar = 600 kPa = 87.0 psi
Vacuum level: -60 kPa(g) = -17.7 inHg(g)
Absolute pressure at -60 kPa(g): 41.3 kPa(abs)
Ejector air consumption: 10 SCFM = 283.2 Nl/min
Total jaw stroke: 20 mm
Friction hold force: 24.0 N
Max mass held by friction (a=5.0 m/s^2, S=2.0): 0.81 kg
Vacuum cup holding force: 117.8 N
Max mass per cup (a=5.0 m/s^2, S=2.0): 3.98 kg
```

Interpretation:

- The *grip force* of 120 N is a clamping force. With $\mu = 0.2$, the *holding force* by friction is only 24 N, so this gripper with smooth fingers cannot safely hold the 2.0 kg part under these conditions. Higher-friction fingertips, form-closing finger shapes, or a larger gripper would be needed.
- The datasheet's grip force is usually specified at a given pressure and finger offset. Longer fingers reduce the effective force, so the real figure may be lower [Inference: the magnitude depends on the specific gripper design].
- A single 50 mm cup at -60 kPa supports about 3.98 kg with the stated safety factor, so one cup is theoretically enough for the 2.0 kg part. Two cups would add margin, and shear loads from sideways acceleration need separate checking.
- Vacuum is expressed as gauge pressure, so absolute pressure inside the cup is about 41.3 kPa.

**Key Points**

- Always check how a datasheet defines grip force (total or per jaw), stroke (per jaw or total), and the conditions (pressure, finger offset, temperature) under which each figure was measured.
- Convert units before comparing components from different vendors or regions.
- Distinguish clamping force from holding force. A large clamping force with low friction can still allow slip.
- Terminology varies across vendors, standards editions, and regions, so confirm definitions in the current documentation.

**Conclusion**

End of arm tooling vocabulary spans naming conventions, mechanical structure, kinematic frames, grasp mechanics, vacuum and fluid power, process tooling, sensing, electrical interfaces, specifications, configurations, applications, failure modes, and safety. Using these terms precisely lets engineers read datasheets correctly, specify tooling unambiguously, and communicate between mechanical, controls, and safety disciplines. Where industry and standards usage differ, such as EOAT versus end effector or grip force versus holding force, the safest practice is to state the definition and test conditions explicitly.

**Related Topics**

- Definition and role of end effectors in robotic systems
- Classification of end effectors: grippers, process tools, and sensor tools
- Tool center point definition and calibration methods
- Payload identification and load data configuration
- Mechanical gripper design: finger geometry and force transmission
- Vacuum gripper sizing: cups, ejectors, and flow calculations
- Pneumatic and electric actuation for grippers
- Tool changers and ISO 9409-1 interfaces
- Gripper datasheet interpretation and vendor comparison
- IO-Link and fieldbus integration for smart grippers
- Collaborative gripper safety and ISO/TS 15066 considerations
- Failure modes, diagnostics, and fail-safe design of EOAT