## Stepper Motor Types: PM, VR, and Hybrid


### Overview

A stepper motor converts discrete electrical pulses into discrete mechanical angular increments ("steps"), providing open-loop position control without requiring continuous feedback for many applications — a fundamentally different operating philosophy from the continuously rotating field-tracking machines discussed in prior chapters (induction, synchronous, PMSM). Three principal stepper motor construction types exist — Permanent Magnet (PM), Variable Reluctance (VR), and Hybrid — each producing stepped rotation through a distinct combination of magnetic mechanisms. This document covers the construction, operating principle, and comparative performance of each type.

### Common Operating Principle: Discrete Pole Alignment

**Key Points**

- Unlike the continuously rotating field of induction and synchronous machines (introduced under Rotating Magnetic Field Fundamentals), a stepper motor's stator phases are energized in a sequential pattern, with each energization state producing a distinct stable rotor equilibrium position.
- Switching from one energization state to the next causes the rotor to move to the new equilibrium position, and the mechanical angle traveled per switching event is the motor's fundamental **step angle**.
- Because rotor position after each step is determined by a stable magnetic equilibrium (not a continuously tracked reference frame requiring closed-loop feedback), open-loop step counting can, under proper design margins, reliably track absolute position without a position sensor — a key practical advantage of stepper-based actuation.

### Permanent Magnet (PM) Stepper Motors

**Key Points**

- The rotor consists of a permanent magnet, typically magnetized with alternating north/south poles around its circumference; the stator carries wound poles that are sequentially energized to attract/repel the rotor's fixed magnetic poles into alignment.
- Torque production relies on direct magnetic attraction/repulsion between energized stator poles and permanent rotor poles — conceptually the discrete-step analog of the magnet-alignment torque mechanism described for PMSMs under Permanent Magnet Synchronous Motors.
- Typical step angles are relatively coarse (commonly 7.5° or 15° per step, i.e., 48 or 24 steps per revolution) due to practical limits on how many discrete magnet poles can be manufactured into a compact rotor.
- Provides inherent **detent torque**: even unpowered, the permanent magnet rotor exhibits a residual holding torque against the stator's ferromagnetic structure (a stepper-specific analog of the cogging torque phenomenon discussed under Cogging Torque and Torque Ripple), which can be useful for maintaining position during power loss in some applications, though it also adds resistance to unpowered manual positioning.
- Simple, low-cost construction; commonly used in lower-precision, cost-sensitive applications such as basic positioning mechanisms and printers.

### Variable Reluctance (VR) Stepper Motors

**Key Points**

- The rotor is constructed from soft (non-magnetized) ferromagnetic material, shaped with salient teeth but carrying no permanent magnet and no winding — torque is produced purely by the rotor's tendency to move toward the position of minimum magnetic reluctance when a stator phase is energized, identical in underlying principle to the reluctance torque mechanism described for IPM machines under Permanent Magnet Synchronous Motors, but here the sole torque-producing mechanism rather than a supplementary one.
- Because there is no permanent magnet, VR motors exhibit essentially **no detent torque** when unpowered — the rotor spins freely with only mechanical friction, a distinguishing characteristic relative to PM and hybrid types.
- Achieves finer native step angles than typical PM designs due to the ability to manufacture more, smaller rotor and stator teeth from soft steel than from discrete magnetized poles.
- Generally produces lower torque per unit size than PM or hybrid designs, since torque relies solely on reluctance variation rather than the stronger magnet-alignment force mechanism, limiting VR motors to lighter-duty or lower-torque-requirement applications relative to hybrid steppers of comparable frame size.

### Hybrid Stepper Motors

**Key Points**

- Combines both principal torque mechanisms: an axially magnetized permanent magnet within the rotor assembly provides a bias flux, while soft-steel toothed rotor sections (offset from each other, typically by a half tooth pitch, at each end of the axial magnet) create the fine-pitched reluctance structure characteristic of VR designs.
- The result is a motor combining the strong magnet-alignment torque of PM designs with the fine step resolution achievable through toothed reluctance structures — hybrid steppers achieve substantially finer native step angles (commonly 1.8° per step, i.e., 200 steps per revolution) than either PM or VR designs alone, while also retaining a meaningful holding/detent torque from the permanent magnet bias.
- The dominant stepper motor type in industrial and precision motion control applications today, due to this combination of fine resolution, strong torque, and useful holding torque characteristics.
- More complex and costly to manufacture than pure PM or VR designs, owing to the combined magnet-plus-toothed-rotor construction and typically tighter manufacturing tolerances required to achieve accurate, uniform tooth alignment between the offset rotor sections.

### Diagram: Stepper Motor Type Comparison

```mermaid
flowchart TD
    A[Stepper Motor Type] --> B[Permanent Magnet PM]
    A --> C[Variable Reluctance VR]
    A --> D[Hybrid]
    B --> E["Rotor: Magnetized Poles<br/>Torque: Magnet Alignment<br/>Step Angle: Coarse 7.5-15 deg<br/>Detent Torque: Present"]
    C --> F["Rotor: Soft Steel Teeth<br/>Torque: Reluctance Only<br/>Step Angle: Fine, No Magnet Limit<br/>Detent Torque: None"]
    D --> G["Rotor: Magnet + Offset Toothed Sections<br/>Torque: Magnet + Reluctance Combined<br/>Step Angle: Very Fine 1.8 deg Typical<br/>Detent Torque: Present"]
```

### Diagram: Hybrid Stepper Rotor Construction (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 300">
<title>Hybrid Stepper Rotor Cross Section (svg_diagram)</title>
<text x="60" y="30" font-size="14" fill="#333">End A (toothed steel)</text>
<circle cx="150" cy="150" r="90" fill="#ddd" stroke="#333" stroke-width="2" />
<g stroke="#2980b9" stroke-width="3">
<line x1="150" y1="65" x2="150" y2="85" />
<line x1="217" y1="83" x2="203" y2="98" />
<line x1="235" y1="150" x2="215" y2="150" />
<line x1="217" y1="217" x2="203" y2="202" />
<line x1="150" y1="235" x2="150" y2="215" />
<line x1="83" y1="217" x2="97" y2="202" />
<line x1="65" y1="150" x2="85" y2="150" />
<line x1="83" y1="83" x2="97" y2="98" />
</g>
<text x="290" y="30" font-size="14" fill="#333">End B (toothed steel, offset half-tooth)</text>
<circle cx="330" cy="150" r="90" fill="#ddd" stroke="#333" stroke-width="2" />
<g stroke="#c0392b" stroke-width="3">
<line x1="330" y1="65" x2="330" y2="85" transform="rotate(11.25 330 150)" />
<line x1="397" y1="83" x2="383" y2="98" transform="rotate(11.25 330 150)" />
<line x1="415" y1="150" x2="395" y2="150" transform="rotate(11.25 330 150)" />
<line x1="397" y1="217" x2="383" y2="202" transform="rotate(11.25 330 150)" />
<line x1="330" y1="235" x2="330" y2="215" transform="rotate(11.25 330 150)" />
<line x1="263" y1="217" x2="277" y2="202" transform="rotate(11.25 330 150)" />
<line x1="245" y1="150" x2="265" y2="150" transform="rotate(11.25 330 150)" />
<line x1="263" y1="83" x2="277" y2="98" transform="rotate(11.25 330 150)" />
</g>
<rect x="215" y="130" width="30" height="40" fill="#f1c40f" stroke="#b7950b" stroke-width="2" />
<text x="185" y="280" font-size="12" fill="#b7950b">Axial permanent magnet (bias flux)</text>
</svg>

### Comparative Summary Table

| Characteristic | PM Stepper | VR Stepper | Hybrid Stepper |
| --- | --- | --- | --- |
| Rotor construction | Magnetized poles | Soft steel toothed | Magnet + offset toothed sections |
| Torque mechanism | Magnet alignment | Reluctance only | Magnet alignment + reluctance |
| Typical step angle | 7.5°–15° | Varies, can be fine | 1.8° (200 steps/rev) common |
| Detent (unpowered holding) torque | Present, moderate | Essentially none | Present, significant |
| Torque density | Moderate | Lower | Highest |
| Relative cost | Lowest | Low-moderate | Highest |
| Typical application | Low-cost, low-precision positioning | Light-duty, high-step-resolution niche uses | Industrial motion control, CNC, 3D printers, robotics |

### Step Angle and Resolution Relationship

For any stepper type, the fundamental full-step angle relates to the number of rotor teeth (or equivalent pole pairs) $N_r$ and stator phases in the standard relationship (specific formula varies by winding/phase configuration, but the general form for a hybrid stepper is):

$$\theta_{step} = \frac{360°}{N_r \times N_{phases} \times 2}$$

**Key Points**

- Hybrid steppers achieve their characteristic fine resolution primarily through a high rotor tooth count $N_r$ (commonly 50 teeth per rotor section in a standard 1.8°/200-step motor), a manufacturing approach not similarly available to simple PM designs limited by discrete magnet pole count.
- Microstepping (covered separately from basic construction) further subdivides the native full-step angle by proportionally energizing multiple phases simultaneously, applicable to all three stepper types but most commonly and effectively applied to hybrid steppers given their dominance in precision motion control applications.

### Selection Guidance

**Key Points**

- Choose **PM steppers** for simple, low-cost, low-precision positioning tasks where coarse step resolution is acceptable and low manufacturing cost is prioritized.
- Choose **VR steppers** in the relatively narrow set of applications valuing free-spinning (no detent torque) unpowered behavior over torque density, though hybrid designs have displaced VR motors in most mainstream applications due to superior torque and resolution.
- Choose **hybrid steppers** as the default for industrial and precision motion control applications — CNC machines, 3D printers, robotics, camera/optical positioning — wherever fine native step resolution, strong torque density, and meaningful holding torque are all valued, accepting the higher manufacturing cost relative to PM or VR alternatives.

**Related Topics**

- Permanent Magnet Synchronous Motors
- Cogging Torque and Torque Ripple
- Stepper Motor Drive Sequencing and Microstepping
- Stepper Motor Torque-Speed Characteristics and Resonance
- Open-Loop vs. Closed-Loop Stepper Positioning
- Rotating Magnetic Field Fundamentals