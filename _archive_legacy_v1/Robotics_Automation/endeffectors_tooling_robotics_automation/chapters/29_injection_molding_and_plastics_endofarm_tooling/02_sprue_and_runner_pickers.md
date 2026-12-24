## Sprue and Runner Pickers


### Overview

A **sprue picker** is a compact, usually low-cost robot (or a gripper tool on a larger robot) whose job is to remove the **sprue** and often the attached **runner system** from an open injection mold, while the molded parts drop, are ejected onto a conveyor, or are collected separately. The **sprue** is the tapered feed channel that carries molten plastic from the machine nozzle through the stationary mold half to the runner. The **runner** is the network of channels that distributes melt from the sprue to the cavity gates. In a **cold runner** mold, both solidify with every shot and must be removed. In a **hot runner** mold, the runner stays molten inside a heated manifold, so there is usually no sprue to remove (aside from small gate vestiges or sprue stubs on some designs).

Sprue and runner pickers matter for three reasons:

- **Process automation:** Removing the runner and sprue allows fully unattended molding.
- **Mold protection:** A sprue left in the mold, or a runner dropped between the halves, can cause a crushed mold or a damaged parting line on closing.
- **Material economy and part quality:** Separating runners from parts lets the runner be reground and reused, and prevents runner fragments from contaminating good parts.

**Key Points**

- A sprue picker removes the feed system, not the parts. It is an easier tooling problem than part removal, but it carries a high consequence if it fails.
- The gripping features (sprue puller, undercut, taper, runner geometry) are designed into the **mold**, not just the tool. Picker and mold design must be developed together.
- The two main tool families are **mechanical sprue grippers** (jaws) and **combined tools** where the sprue gripper works alongside a part-removal tool.
- Sensing and machine interlocks are essential: the machine should not close the mold until removal is confirmed.
- Values and behaviors given here are typical. Confirm details against the mold drawing, the robot/gripper datasheets, and the machine interface manual.

---

### Feed System Basics Relevant to Picking

Understanding the feed geometry tells you what the gripper can grab.

| Mold Type | Feed System Behavior | Picker Implication |
| --- | --- | --- |
| Two-plate cold runner | Sprue and runner come out between the mold halves together with the parts, attached or detached | Picker grips the sprue; parts fall or are removed separately |
| Three-plate cold runner | Runner and sprue separate from the parts on a separate plate and fall or are stripped between plates | Picker enters between plates; larger opening and more precise timing |
| Hot runner | No sprue to remove; the manifold stays molten | Picker is typically not needed (parts only) |
| Hot runner with cold sprue stub or valve-gate with sprue | A small cold stub may remain | A small gripper, or none |
| Sub-runner / tunnel gate (submarine gate) | Parts self-degate from the runner on ejection | Picker gets the runner, while parts drop separately |

**Sprue geometry relevant to gripping:**

- **Taper:** The sprue narrows toward the nozzle end, typically with a draft angle of about 1° to 3° [Inference: exact values vary by resin and mold maker]. A well-tapered sprue releases from the sprue bushing easily and is accessible to a gripper.
- **Sprue puller:** A feature at the base of the sprue on the moving half, most commonly a **Z-puller**, **reverse taper (mushroom) puller**, or **undercut ring**. It anchors the sprue to the moving half so that it separates from the stationary half when the mold opens. The sprue is then ejected by a **sprue ejector pin** (the pin that pushes the puller feature clear).
- **Sprue height above the mold face:** The gripper needs enough sprue material above the mold face (or runner plane) to clamp. If the sprue is flush or recessed, mechanical gripping becomes difficult.
- **Runner cross-section:** Full-round, trapezoidal, and half-round runners differ in stiffness and cooling. A warm, flexible runner can droop out of a gripper, while a cold, brittle runner can snap.

---

### Pickers: Types of Machines and Tools

**1. Pneumatic sprue pickers (standalone)**

These are the classic low-cost machines. A pneumatic vertical stroke carries a gripper into the open mold, the gripper closes on the sprue, the arm withdraws, and a traverse or swing moves the sprue over a bin or granulator before opening. They usually have one to three pneumatic axes, simple PLC or relay logic, and a mold-area-free output to the machine.

- **Strengths:** low cost, minimal programming, fast for small sprues, rugged.
- **Limitations:** fixed end positions (hard stops), limited flexibility in orientation, usually very low payload (suited to the sprue only), and little ability to adjust speed profiles.

**2. Servo take-out robots with a sprue gripper tool**

A servo Cartesian robot carries both a **part tool** and a **sprue gripper** on the same frame, or uses a dedicated sprue gripper in a two-arm configuration. Servo control allows tuned speed, soft landing at the mold, and flexible drop or stacking positions.

**3. Dual-arm and two-tool configurations**

Larger machines may have a **main arm** for parts and a **secondary arm or sprue picker** for the feed system, working in parallel so neither stretches the in-mold window.

**4. Articulated and SCARA robots**

Used where the cell includes further operations (inspection, degating, packing). The sprue gripper is one tool among several, so tool design includes tool changers or multi-function frames.

---

### Gripper Mechanisms for Sprues and Runners

| Mechanism | How It Holds | Best For | Limitations |
| --- | --- | --- | --- |
| Parallel jaw gripper with serrated pads | Clamps both sides of the sprue by friction and tooth bite | Most conventional sprues | Slippage on warm, soft sprues; needs enough sprue height |
| Angular (pivoting) gripper | One or two hinged fingers close in an arc | Compact tool envelopes, limited space between platens | Contact point shifts with sprue diameter |
| Hook / barb puller | Hooks into an undercut or hole in the sprue puller feature | Positive retention without clamp force | Needs a mold-designed feature; position-sensitive |
| Needle (spike) gripper | Pierces the sprue material | Soft, thick sprues in some materials | Marks are irrelevant on a sprue, but the needles can break or get contaminated |
| Vacuum cup on runner face | Suction on a flat runner face or sprue tab | Flat runner systems, fragile or flexible runners | Rarely suitable for round sprues; hot, soft surfaces leak |
| Combination (jaw + shape support) | Jaws clamp while a cradle supports the runner arms | Large or heavy runners with many branches | Heavier tool and more design effort |

**Design details for jaw tooling:**

- Use **V-grooves or serrations** on the jaw faces matched to the sprue diameter. A V-groove self-centers the sprue.
- Machine **radii or chamfers on the lead-in** so a slightly misaligned sprue still enters the jaws.
- Choose **jaw material** for wear and heat: hardened steel or stainless steel for abrasive or hot resins, anodized aluminum for light duty. [Inference] Plastic or soft inserts reduce marking but wear quickly with filled resins.
- Provide **grip stroke margin:** the open jaw should clear the sprue base and the sprue puller, and the closed jaw should still be able to grip the smallest expected sprue diameter after shrinkage.

**Gripping force estimate for a sprue**

A sprue-and-runner assembly must be held against gravity and robot acceleration. Required clamp force per jaw:

$$F_{n}=\frac{m\,(g+a)\cdot SF}{\mu\cdot n}$$

where $m$ is the mass of the sprue-and-runner assembly, $a$ is the peak acceleration, $SF$ is a safety factor, $\mu$ is the friction coefficient between jaw and sprue, and $n$ is the number of friction faces (typically 2).

**Example**

A cold-runner assembly weighs $m=0.060\ \text{kg}$ (60 g). The robot accelerates at $a=20\ \text{m/s}^2$. Use $SF=3$, $\mu=0.3$ (serrated steel on warm plastic, a conservative value), and $n=2$:

$$F_{n}=\frac{0.060\,(9.81+20)\cdot 3}{0.3\cdot 2}\approx 8.9\ \text{N per face}$$

**Output:** About 9 N per face, which almost any small pneumatic gripper provides. The real design limits are **access, alignment, and release**, not clamp force.

For **pull-out forces** (separating the sprue from the sprue bushing), the force is often much larger than the weight of the sprue. If the picker is meant to *help* pull the sprue from the stationary half, the pull force must be estimated from the sprue taper, material shrinkage, and bushing finish, and usually should be verified empirically. [Inference] In most well-designed molds the mold opening force separates the sprue, and the picker only needs to catch and hold it.

---

### Mold-Side Design for Reliable Picking

The cleanest picking solutions are designed into the mold. Recommended practices:

- **Provide a gripping stub or tab.** A short extension at the sprue top or a dedicated tab on the runner gives the gripper something to hold.
- **Use a sprue puller with a controlled release.** The puller keeps the sprue on the moving half; the sprue ejector pin then lifts it into the gripper's reach. The ejector timing should lead the gripper closure slightly so the sprue is positioned when the jaws close.
- **Keep the sprue/runner location predictable.** The sprue should leave the mold in the same orientation every cycle. A runner that falls or rotates unpredictably defeats a mechanical gripper.
- **Add runner support pins** (ejector pins under the runner) so the runner leaves the mold flat and does not wedge in channels.
- **Control runner cooling.** A thick runner can remain soft at the time of removal; match the cooling time or runner dimensions to the picker's time budget.
- **Check for flash and stringing.** Flash on the sprue or runner can jam the gripper. Maintain the sprue bushing and nozzle seat.
- **Cosmetic and degating considerations:** If parts are attached to the runner by gates and must stay attached during removal (**attached runner removal**), the tool may hold the runner while parts hang, then a cutter or deflash station separates them downstream.

---

### Cycle-Time Integration

The picker uses the mold-open window. For a sprue picker working alongside a separate part-removal device, the mold-open window must accommodate both, so many installations run them in parallel.

$$t_{entry}+t_{grip}+t_{eject}+t_{exit}\le t_{window}$$

For a single-arm combined sprue-and-part tool, the sprue gripper is just one more function in the same window.

**Overlap techniques**

- Begin the **grip close** as the gripper reaches the sprue height rather than after the arm stops.
- Trigger the **sprue ejector** slightly before gripper arrival.
- Start the **exit** as soon as the grip-confirm sensor reports a good grip.
- Release the sprue over the granulator or bin **while the mold is closing**, outside the mold area.

**Example budget (illustrative, small two-plate cold-runner mold):**

| Phase | Time (s) | Notes |
| --- | --- | --- |
| Entry to sprue height | 0.35 | Pneumatic or servo vertical stroke |
| Grip close and confirm | 0.15 | Jaws close; confirm sensor active |
| Ejector forward (overlapped) | 0.20 | Starts as jaws approach |
| Exit | 0.35 | Begins once grip confirmed |
| **Approx. in-mold total** | **~1.0** | Compare against actual mold-open dwell |

---

### Machine-Robot Interlocks and Sensing

Because a sprue left in the mold can crush it, sprue removal verification is a **critical function**.

```mermaid
flowchart TD
    A["Mold reaches open end position"] --> B{"Interlocks OK? Mold open, ejector back, auto mode"}
    B -- "No" --> Z["Hold outside mold, raise alarm"]
    B -- "Yes" --> C["Picker enters mold area"]
    C --> D["Sprue ejector forward (if used)"]
    D --> E["Gripper closes on sprue"]
    E --> F{"Grip confirmed by position or presence sensor?"}
    F -- "No" --> G["Retry once or stop and flag alarm"]
    F -- "Yes" --> H["Ejector back, picker exits mold"]
    H --> I{"Sprue still on gripper at exit?"}
    I -- "No" --> G
    I -- "Yes" --> J["Signal mold area free"]
    J --> K["Machine may close mold"]
    H --> L["Move to drop position"]
    L --> M["Gripper opens: sprue released to bin or granulator"]
    M --> N["Return to standby"]
```

**Sensing options**

- **Gripper position sensors:** A magnetic reed or Hall sensor on the gripper cylinder reports the jaw opening. A jaw closed fully (with nothing between) indicates a missed sprue; a jaw stopped at the sprue width indicates a hold.
- **Presence sensors:** A fiber-optic or proximity sensor near the jaws confirms the sprue is physically present.
- **Retry logic:** One retry may be allowed in some processes, but repeated failure should stop the machine.
- **Release verification:** Confirm the sprue left the gripper over the drop zone, or a sprue jammed in the jaws may be carried back into the mold on the next cycle.

**Interface signals (categories only; names, numbering, and polarity vary by interface standard and version):**

| Direction | Signal Category | Purpose |
| --- | --- | --- |
| Machine to picker | Mold open end position | Permits entry |
| Machine to picker | Ejector back / forward | Coordinates sprue ejection |
| Machine to picker | Automatic mode | Allows automatic operation |
| Picker to machine | Mold area free | Permits mold closing |
| Picker to machine | Reject / fault | Stops or flags the cycle |
| Either | Emergency-stop chain | Shared safety circuit |

Standard interfaces include **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, and **SPI AN-102**. [Inference] Specific signal assignments depend on the standard version and the machine builder's implementation, so confirm against the machine's interface manual.

---

### Pneumatic Circuit Considerations

- **Grip fail-safe:** Decide what happens on air loss. A spring-closed or check-valve-held gripper retains the sprue, while a spring-open gripper drops it. Dropping the sprue into the mold is generally the worse outcome, so many designs hold the grip on air loss. Evaluate this for each installation.
- **Speed control:** Flow control valves on the cylinder (meter-out is common) manage speed and cushioning. Excessive speed at the end of travel causes shock and jaw bounce.
- **Air quality:** Use filtered, regulated air. Contaminated or wet air causes sticky valves and slow jaw response.
- **Exhaust and noise:** Mount mufflers and place them where they do not blow contaminants onto the mold surface.
- **Valve location:** Place valves close to the actuators to shorten response time.

---

### Mechanical Layout and Materials

- **Reach and stroke:** The vertical stroke must be longer than the mold-open height to the sprue, plus clearance. The traverse must reach the drop position.
- **Mounting:** Mount rigidly to the stationary platen frame or machine structure to avoid vibration and drift.
- **Tool mass:** Keep the gripper and mounting as light as practical, particularly on pneumatic axes with limited payload.
- **Heat and contact:** The sprue and the area around the nozzle can be hot (often well above 100 °C). Choose cylinder seals, cables, and tubing rated for the exposure, or shield them.
- **Cable and hose routing:** Route to avoid pinch points and keep clear of the mold. Use drag chains or strain relief.
- **Materials:** Aluminum for brackets, hardened steel or stainless for jaw faces and wear surfaces, and heat-resistant polymers or insulating spacers where needed.

---

### Granulator and Scrap Handling

Removed sprues and runners generally go to one of these destinations:

- **Scrap bin:** Simple, requires periodic emptying.
- **Inline granulator (beside-the-press):** The sprue is dropped directly into a granulator hopper; the regrind returns to the process via blending. Feed the sprue so it does not bridge or jam.
- **Conveyor to central granulator:** Used in larger cells.
- **Segregation:** Keep regrind separated by material and color. Some materials (e.g., those sensitive to moisture or thermal degradation) limit how much regrind can go back into the process. Follow the resin supplier's guidance for regrind ratios.

Safety note: A granulator is a hazard. Guarding and interlocks around it must be maintained, and the drop point must not allow access to the cutting chamber.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Sprue not gripped | Sprue not ejected at the right time, gripper misaligned, jaws too narrow or too wide | Adjust ejector timing, realign gripper, refit jaw faces |
| Sprue slips during travel | Warm soft sprue, low clamp force, smooth jaws | Add serrations, extend cooling, raise grip pressure |
| Sprue sticks in the stationary half | Insufficient taper, damaged sprue bushing, sprue puller too weak | Polish or replace the bushing, improve the puller, adjust decompression |
| Sprue sticks to the jaws at release | Soft or sticky material, static, residue buildup | Add a blow-off or stripper, clean jaws, revise jaw surface |
| Runner falls off the gripper | Runner arms too long or flexible, grip too far from the center | Grip near the runner center of mass, add support, adjust timing |
| Runner breaks during removal | Brittle material or cold runner, excessive acceleration | Reduce acceleration, change grip location, modify runner geometry |
| Intermittent mold-area-free fault | Sensor misalignment, vibration, dirt | Re-aim or replace the sensor, clean, secure mounting |
| Repeated crushed sprue stubs on the mold face | Missed removal not detected | Verify grip and presence sensing, tighten interlocks |
| Gripper jams with flash | Flashed or stringy sprue, worn nozzle seat | Fix the nozzle and bushing seal, adjust process |

---

### Design Workflow

1. **Collect inputs:** mold drawings (sprue location, puller type, runner layout), mold open stroke, machine and platen data, resin, cycle time target.
2. **Decide the removal concept:** sprue only, sprue plus attached runner, or runner separate from parts.
3. **Select gripper type and jaw geometry** to match the sprue diameter, puller, and access.
4. **Estimate grip force** with the formula above and confirm against the gripper's force-versus-pressure data.
5. **Check the envelope:** stroke, platen clearance, tie bars, and ejector hardware.
6. **Plan sensing and interlocks:** grip confirm, presence, and mold-area-free logic.
7. **Define the fail-safe state** for loss of air or power.
8. **Select scrap handling** (bin, granulator, conveyor) and its guarding.
9. **Prototype and tune:** adjust timing, speed, and jaw fit during trials.
10. **Validate:** run extended cycles, including a deliberate missed-pick test to confirm the machine does not close.

---

### Maintenance and Best Practices

- **Inspect jaw faces** for wear, polishing from friction, and buildup. Replace on a schedule.
- **Check cylinder and gripper seals** for leakage and slow response.
- **Clean sensors** and verify aim after any mold change.
- **Verify timing** after mold or process changes, since shrinkage and cooling shift the sprue position and stiffness.
- **Document setups** per mold: gripper position, jaw type, ejector timing, and drop position.
- **Test the safety chain** periodically, including the missed-sprue detection path.
- **Keep spares** of jaws, sensors, and key valves for the picker.

**Conclusion**

Sprue and runner pickers solve a narrow but critical problem: reliably removing the feed system so the mold can close safely. Clamp force is rarely the limiting factor. Success depends on mold-side features (puller, taper, stub), predictable sprue position, sound timing between the ejector and gripper, positive grip and presence sensing, and conservative interlock logic. The most robust setups are designed together with the mold, not added afterward.

**Related Topics**

- Take-out robot tooling for molded parts (vacuum, mechanical, and shape-fit EOAT)
- Sprue puller and sprue bushing design
- Hot runner vs. cold runner systems and their automation implications
- Three-plate mold automation and runner stripping
- In-line degating and gate-cutting tooling
- Regrind handling and inline granulation
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Gripper fail-safe pneumatic circuit design
- Part-present sensing and quality gating in molding cells
- Safety design for molding automation under ISO 10218 and ISO 13849