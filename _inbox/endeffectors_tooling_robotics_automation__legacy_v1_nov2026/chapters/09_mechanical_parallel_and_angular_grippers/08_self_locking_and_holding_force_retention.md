## Self Locking and Holding Force Retention

### Overview

**Self-locking** is the property of a gripper mechanism that keeps the jaws in their gripping position, and therefore keeps the clamping force, when the drive stops pushing. The drive can stop because of pneumatic pressure loss, an electrical power failure, an emergency stop, or a controller fault. The load on the jaws (workpiece weight, inertia, process forces) cannot back-drive the mechanism.

**Holding force retention** is the broader goal. It is the ability of a gripper to keep a defined minimum clamping force on a workpiece for a required time under specified conditions. A gripper can retain force by several means:

- Geometry that cannot be back-driven (friction-based self-locking).
- Stored energy (springs).
- Trapped fluid (lock valves).
- Brakes.
- Over-center kinematics.

Retention is not a binary property. It depends on friction coefficients, wear, temperature, vibration, leakage, spring relaxation, and material creep, so a design must quantify it rather than assume it.

### Why It Matters

- **Energy-loss safety:** A dropped workpiece can injure people, damage equipment, or contaminate a process. Many grippers must keep the part held when air or power is lost.
- **Energy efficiency:** A self-locking gripper holds a part with no continuous power draw. This lowers heat and air consumption in long-hold applications such as machine tending, fixturing, and parking a part during a tool change.
- **Process stability:** Retained force prevents slip, drift, and marking during transport, machining, or assembly.

**Key Points**

- Self-locking and holding force are related but distinct. A self-locking mechanism holds position, and the holding force depends on how much clamping force was preloaded into the mechanism.
- Friction-based self-locking always costs efficiency. A purely friction-locked power screw or worm drive has a forward efficiency below 50%.
- Self-locking by friction is a static property. Vibration, shock, and lubrication changes can reduce its reliability.
- A gripper should state its retention behavior for each loss scenario (air loss, power loss, signal loss), not only a single "holding force" number.

### Fundamentals: Friction Angle and Self-Locking Condition

For dry or lubricated contact with a coefficient of friction $\mu$, the **friction angle** is:

$$\varphi = \arctan(\mu)$$

The resultant contact force on a sliding interface can lie anywhere inside a cone of half-angle $\varphi$ (the **friction cone**) without causing slip. A mechanism is self-locking when every load direction it can experience from the workpiece falls inside this cone. This leads to the same condition in every wedge-like mechanism: the **geometry angle must not exceed the friction angle**.

(svg_diagram) of this relationship, showing a thread unrolled into an inclined plane:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Unrolled thread as an inclined plane showing lead angle, axial load, normal force and friction">

<title>Unrolled thread as inclined plane (svg_diagram)</title>

<rect width="640" height="320" fill="`#ffffff`" />

<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="`#111111`">Unrolled Thread as Inclined Plane (svg_diagram)</text>

<rect x="60" y="40" width="520" height="52" rx="6" fill="`#fff7e0`" stroke="`#c9a227`" />

<text x="75" y="62" font-family="Arial, sans-serif" font-size="14" fill="`#111111`">Self-locking when: tan(λ) ≤ μ, i.e. lead angle λ ≤ friction angle φ</text>

<text x="75" y="82" font-family="Arial, sans-serif" font-size="14" fill="`#111111`">Consequence: forward efficiency η = tan(λ) / tan(λ + φ) &lt; 50%</text>

<polygon points="60,260 460,260 460,160" fill="`#eef3f8`" stroke="`#333333`" stroke-width="1.5" />

<path d="M 110 260 A 50 50 0 0 0 108.5 247.9" fill="none" stroke="`#333333`" />

<text x="118" y="254" font-family="Arial, sans-serif" font-size="14" fill="`#111111`">λ</text>

<text x="260" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">π · d_m (one thread revolution)</text>

<text x="472" y="215" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">l (lead)</text>

<g transform="translate(270,207.5) rotate(-14.04)">

<rect x="-35" y="-34" width="70" height="34" fill="`#f9d9a8`" stroke="`#333333`" />

<text x="0" y="-12" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">nut / jaw</text>

</g>

<line x1="266" y1="191" x2="266" y2="245" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="274" y="238" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">F (axial load)</text>

<line x1="266" y1="191" x2="254" y2="142" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<text x="238" y="136" font-family="Arial, sans-serif" font-size="13" fill="`#111111`">N</text>

<line x1="270" y1="207.5" x2="338" y2="190.5" stroke="`#b03030`" stroke-width="2" marker-end="url(#arr)" />

<text x="344" y="188" font-family="Arial, sans-serif" font-size="13" fill="`#b03030`">μN (friction)</text>

<line x1="270" y1="207.5" x2="202" y2="224.5" stroke="`#2a5db0`" stroke-width="2" marker-end="url(#arr)" />

<text x="112" y="208" font-family="Arial, sans-serif" font-size="13" fill="`#2a5db0`">F·sin(λ) (slide tendency)</text>

</svg>

### Self-Locking Mechanisms

#### Lead Screw (Power Screw) Drives

Many electric parallel grippers use a screw with opposed left- and right-hand threads, or two nuts, to move the jaws. The **lead angle** at the mean thread diameter $d_m$ with lead $l$ is:

$$\lambda = \arctan\left(\frac{l}{\pi d_m}\right)$$

The thread is self-locking if:

$$\tan\lambda \le \mu_{eff} \iff \lambda \le \varphi$$

For trapezoidal (Acme-type) threads, flank inclination increases the effective friction. With flank half-angle $\beta$, a common approximation is $\mu_{eff} = \mu / \cos\beta$.

The torque to drive the screw against the axial load $F$ (collar and bearing friction neglected) is:

$$T_{grip} = \frac{F d_m}{2}\tan(\lambda+\varphi) = \frac{F d_m}{2}\cdot\frac{l+\pi\mu d_m}{\pi d_m-\mu l}$$

The torque required to *back-drive* the screw (loosen it under load) is:

$$T_{back} = \frac{F d_m}{2}\tan(\varphi-\lambda)$$

When $T_{back} > 0$, an external torque is needed to loosen the screw, so the screw is locked. The forward efficiency is:

$$\eta = \frac{\tan\lambda}{\tan(\lambda+\varphi)}$$

At the self-locking limit $\lambda = \varphi$, this becomes $\eta = \dfrac{1-\tan^2\varphi}{2} < 0.5$. Any friction-locked screw therefore has an efficiency below 50%.

Ball screws and roller screws have very low friction (typically $\mu_{eff} \approx 0.005$–$0.01$), so they are **not** self-locking. Gripper designs using them need a brake or a separate locking element.

#### Worm Gear Drives

Worm-driven angular grippers can lock in the same way. With worm lead angle $\gamma$, normal pressure angle $\alpha_n$, and friction coefficient $\mu$, self-locking requires:

$$\tan\gamma \le \frac{\mu}{\cos\alpha_n}$$

The forward efficiency is approximately:

$$\eta = \frac{\cos\alpha_n - \mu\tan\gamma}{\cos\alpha_n + \mu\cot\gamma}$$

A common rule of thumb is to keep the lead angle well below the theoretical limit, often in the range of a few degrees, because dynamic friction under vibration can drop below static friction [Inference: the exact margin depends on materials, lubricant, and vibration level and should be verified by test].

#### Wedge and Cam Mechanisms

In wedge-driven parallel grippers, a piston or slide moves a wedge, and the wedge face pushes a jaw. A common design uses a **wedge-hook** (inclined T-slot) kinematic. With wedge inclination angle $\beta$ measured from the drive axis, and friction on one inclined face only:

- Force to advance the wedge against load $F_{load}$: $P = F_{load}\tan(\beta+\varphi)$.
- Force to retract the wedge against load: $P = F_{load}\tan(\varphi-\beta)$, which is positive (locked) when $\beta \le \varphi$.

For a wedge with friction on both contacting faces (equal $\varphi$), the commonly used limit is $\beta \le 2\varphi$.

A wedge also acts as a force multiplier. The jaw clamping force relative to the piston force is $F_{jaw} = F_{piston}/\tan(\beta+\varphi)$ when advancing.

#### Toggle and Over-Center Linkages

Angular and parallel grippers with a toggle linkage reach very high force multiplication near the **dead-center position**. For two equal links each inclined at angle $\alpha$ to the line perpendicular to the actuator axis, with actuator force $P$:

$$F_{jaw} = \frac{P}{2\tan\alpha}$$

As $\alpha \to 0$, $F_{jaw}$ rises sharply, and in an ideal rigid linkage tends to infinity. Real limits come from link stiffness, bearing clearance, and strength.

Locking can happen in two ways:

- **At dead center:** The load line passes close to the pivot axis, so very little back-driving force reaches the actuator.
- **Past dead center (over-center):** A mechanical stop holds the linkage beyond the dead-center line, so the load force pushes the linkage *against* the stop and cannot open it.

Toggle grippers are sensitive to workpiece size. A small change in part dimension moves $\alpha$ and so changes the clamping force dramatically [Inference: practical designs add a compliance element, such as a spring or an elastic finger, to limit the force variation].

#### Spring-Loaded Retention (Normally Closed)

A **single-acting spring-closed** gripper uses a preloaded spring to close the jaws, and the actuator (air or electric) only opens them. When energy is lost, the spring continues to clamp the part. The spring force is:

$$F_s = k\,(x_0 + x)$$

where $k$ is the spring rate, $x_0$ the preload deflection, and $x$ the added deflection from jaw travel. Spring retention is not self-locking in the geometric sense. It stores clamping energy instead of blocking back-driving.

Trade-offs:

- Spring force reduces the net force available in the opposite direction and affects stroke-dependent force.
- Springs can relax (lose preload) over time, especially at high temperature or high stress [Unverified: relaxation rate depends on spring material, treatment, and operating conditions].
- The gripper needs active opening, so it must be released after power loss for manual recovery.

#### Comparison of Retention Methods

| Method | Retains on power/air loss | Principle | Main limitation |
| --- | --- | --- | --- |
| Lead screw (Acme/trapezoidal) | Yes, if $\lambda \le \varphi$ | Friction self-locking | Efficiency below 50%, vibration sensitivity |
| Worm gear | Yes, if $\tan\gamma \le \mu/\cos\alpha_n$ | Friction self-locking | Low efficiency, heat, wear |
| Wedge / wedge-hook | Yes, if angle within friction limit | Friction in wedge | Needs hard, well-finished surfaces, friction varies |
| Toggle (over-center) | Yes, if past dead center on a stop | Geometry plus stop | Size-sensitive force, stiffness limits |
| Spring-closed | Yes | Stored elastic energy | Spring relaxation, needs active opening |
| Pneumatic lock valves / check valves | Partially (pressure trapped) | Trapped air | Leakage, temperature change |
| Power-off brake on drive | Yes | Spring-applied friction brake | Added cost, wear, needs release signal |

### Required Holding Force

#### Friction (Force-Fit) Grip

For a friction grip, the clamping force per jaw $F_G$ must prevent slip under combined weight and acceleration. For $n$ contact surfaces (for example $n=2$ for two jaws in a parallel gripper) with friction coefficient $\mu$, mass $m$, acceleration $a$, and a safety factor $S$:

$$F_G = \frac{S\, m\,(g + a)}{n\,\mu}$$

Here $a$ is the worst-case acceleration acting in the direction that increases the load (for example, vertical upward acceleration). Typical safety factors are application dependent. Values near 2 are widely used for smooth handling, with higher values for shock, uncertain friction, or hazardous parts [Unverified: confirm against the guideline or manufacturer data you must comply with, such as VDI 2740 or the gripper datasheet].

#### Form-Fit Grip

A form-fit (shape-locking) grip holds the part with finger geometry so that friction is not the only retention mechanism. This greatly reduces the required clamping force but needs part-specific fingers. Form-fit combined with a self-locking drive gives the most robust retention against power loss.

#### Effective Force vs Datasheet Force

The nominal gripping force on a datasheet is usually specified at the **finger attachment point** or at a stated finger length. Real force at the contact differs:

- **Parallel gripper:** Datasheet force often applies at a stated offset from the jaw. Force at a longer lever arm (longer finger) drops because the guide is loaded by a moment.
- **Angular gripper:** The finger-tip force depends on the pivot torque $M$ and effective finger length $L_f$:

$$F_{tip} = \frac{M}{L_f}$$

### Pneumatic Holding Force Retention

A pneumatic gripper's clamping force is proportional to pressure:

$$F \approx \eta_m\, p\, A_{eff}$$

where $p$ is gauge pressure, $A_{eff}$ the effective piston area (times the number of pistons), and $\eta_m$ the mechanical efficiency of the linkage. When pressure falls from $p_0$ to $p_1$ and $\eta_m$ stays constant, force scales with it:

$$\frac{F_1}{F_0} = \frac{p_1}{p_0}$$

Retention strategies:

- **Mechanical lock:** A wedge, spring, or toggle that continues to clamp without pressure.
- **Lock valves / non-return valves in the grip line:** These trap air in the closing chamber. Retention is limited by leakage through seals and fittings, and by temperature changes (air pressure follows temperature at constant volume).
- **Pressure monitoring:** A pressure switch or sensor on the grip chamber detects decay and triggers a safe stop. Behavior varies by valve and cylinder design, so test the specific assembly.

Trapped air alone is not generally regarded as a dependable safety hold, because leakage is gradual and unpredictable [Inference: for hazardous loads, use a mechanical retention method in addition to trapped air].

### Electric Holding Force Retention

Electric grippers have several retention options:

- **Self-locking screw or worm stage:** No energy is needed to hold. This is the most common approach for no-power retention.
- **Motor holding current:** The servo or stepper actively holds position and force. Retention fails with power loss, and continuous current produces heat (motor losses scale with $I^2R$).
- **Power-off (spring-applied) brake:** An electromagnetic brake is engaged when de-energized, so it holds on power loss. The brake's static holding torque must exceed the back-driving torque at the motor shaft.
- **Stepper detent torque:** Residual torque without current is small, and it is generally not adequate for load retention alone.

If a non-self-locking drive (such as a ball screw) is used, the brake torque requirement at the drive shaft is:

$$T_{brake} \ge S_b\,\frac{F\, l}{2\pi\, \eta_{back}}$$

where $F$ is the axial load, $l$ the lead, $\eta_{back}$ the reverse efficiency of the drive, and $S_b$ a safety factor. For a ball screw $\eta_{back}$ is high (close to its forward efficiency), so back-driving requires comparatively little force and the brake must be sized accordingly.

### Factors That Degrade Retention

- **Friction variation:** Lubricant aging, contamination, moisture, and surface wear change $\mu$. If $\mu$ drops below $\tan\lambda$, a screw or wedge can back-drive.
- **Vibration and shock:** Dynamic loading can break friction contact momentarily, so self-locking relying on small margins can creep [Inference: the severity depends on amplitude and frequency, so verify under the actual vibration profile].
- **Elastomer or pad creep:** Soft finger pads relax under sustained load, and clamping force can fall over time.
- **Thermal effects:** Temperature changes affect friction, spring rate, clearances, and trapped-air pressure.
- **Wear and backlash growth:** Wear in threads, wedge faces, and pivots reduces preload and changes angles.
- **Spring relaxation and fatigue:** Preload decreases with cycles and temperature.
- **Seal leakage:** Pneumatic chambers lose pressure over time.
- **Workpiece tolerance:** For toggle and wedge mechanisms, a different part size shifts the operating angle and changes force.

A convenient quantitative metric is the **retention ratio**:

$$R(t) = \frac{F_{hold}(t)}{F_{hold}(0)}\times 100\%$$

A requirement could be stated as "$R \ge 80\%$ after 24 h under no energy at 40 °C."

### Design Procedure

1. Define the load case: mass, worst-case acceleration, process forces, orientation, and part-to-finger friction.
2. Define loss scenarios: air loss, power loss, E-stop, controller fault, and required retention time.
3. Compute the required clamping force $F_G$ with a safety factor.
4. Choose the retention concept (self-locking screw, wedge, toggle, spring, brake, or a combination).
5. Check the locking condition with margin, using conservative (low) friction values and including vibration.
6. Size the drive for the grip torque or force, accounting for the low efficiency of self-locking drives.
7. Plan release: how to open the gripper after power loss (manual release, back-drive tool, or pneumatic release).
8. Add monitoring: position, force or pressure, and part-present sensing.
9. Verify by test: hold force over time, with and without vibration and temperature extremes.

```mermaid
flowchart TD
    A["Define load case and loss scenarios"] --> B{"Must part be retained after energy loss?"}
    B -->|No| C["Standard gripper with grip monitoring"]
    B -->|Yes| D{"Actuation type"}
    D -->|Pneumatic| E["Spring-closed, wedge or toggle lock, plus lock valve and pressure monitoring"]
    D -->|Electric| F{"Is drive train back-drivable?"}
    F -->|Yes - ball screw or rack and pinion| G["Add power-off brake or non-back-drivable stage"]
    F -->|No - trapezoidal screw or worm| H["Verify lead angle below friction angle with margin"]
    H --> I{"Vibration or shock present?"}
    I -->|Yes| J["Increase margin, add brake or form-fit fingers"]
    I -->|No| K["Verify with retention test"]
    E --> K
    G --> K
    J --> K
    C --> L["Release strategy and diagnostics"]
    K --> L
```

### Worked Examples

#### Example 1: Required Clamping Force

A 2 kg workpiece is held by a two-jaw parallel gripper with $\mu = 0.3$, and the robot moves with a worst-case vertical acceleration $a = 5\ \text{m/s}^2$. The safety factor is $S = 2$ and $n = 2$ contact surfaces.

$$F_G = \frac{2 \times 2 \times (9.81 + 5)}{2 \times 0.3} = \frac{59.24}{0.6} \approx 98.7\ \text{N}$$

The gripper must provide about 99 N at the contact for each jaw.

#### Example 2: Lead Screw Self-Locking Check

A gripper uses a single-start trapezoidal screw with lead $l = 2\ \text{mm}$, mean diameter $d_m = 8\ \text{mm}$, and effective friction $\mu_{eff} = 0.15$ (flank effect included). Axial load $F = 200\ \text{N}$.

Lead angle:

$$\lambda = \arctan\left(\frac{2}{\pi \times 8}\right) = \arctan(0.0796) \approx 4.55^\circ$$

Friction angle:

$$\varphi = \arctan(0.15) \approx 8.53^\circ$$

Since $\lambda < \varphi$, the screw is self-locking.

Forward efficiency:

$$\eta = \frac{\tan 4.55^\circ}{\tan 13.08^\circ} = \frac{0.0796}{0.2324} \approx 0.34$$

The efficiency is about 34%, below 50%, as expected.

Torque to apply the 200 N clamping force (collar friction neglected):

$$T_{grip} = \frac{200 \times 8}{2}\times 0.2324 = 185.9\ \text{N·mm} \approx 0.19\ \text{N·m}$$

Torque needed to back-drive the screw under the same load:

$$T_{back} = 800 \times \tan(8.53^\circ - 4.55^\circ) = 800 \times 0.0696 \approx 55.7\ \text{N·mm}$$

The positive value means an external torque of about 0.056 N·m is needed to loosen the screw. If actual friction fell to $\mu_{eff} = 0.07$ (for example, because of lubrication or vibration), then $\varphi \approx 4.0^\circ < \lambda$ and the screw would back-drive, so the margin is only as good as the worst-case friction.

#### Example 3: Angular Gripper Tip Force

An angular gripper provides a rated pivot torque $M = 5\ \text{N·m}$ per jaw.

- With a finger length $L_f = 80\ \text{mm}$: $F_{tip} = 5/0.08 = 62.5\ \text{N}$.
- With a finger length $L_f = 120\ \text{mm}$: $F_{tip} = 5/0.12 \approx 41.7\ \text{N}$.

Longer fingers reduce available tip force, so the finger length must be accounted for when checking retention.

### Verification and Testing

- **Static hold test:** Clamp a test mass or load cell, remove energy, and record force or slip over a defined time.
- **Back-drive test:** Apply an external force to the jaws with the drive de-energized and measure the force at which the jaws begin to move.
- **Vibration test:** Repeat the hold test under a representative vibration profile.
- **Temperature test:** Repeat at the minimum and maximum ambient and operating temperatures.
- **Cycle and wear test:** Measure retention ratio $R$ at intervals across the service life.
- **Leak-down test (pneumatic):** Record chamber pressure decay over the required hold time.

### Safety and Standards Considerations

- Perform a risk assessment to decide whether retention on energy loss is required. Relevant safety references for industrial robot systems include ISO 10218 (robots and robotic devices) and ISO 13849-1 (safety-related parts of control systems) [Unverified: confirm the current editions and applicable clauses for your jurisdiction and application].
- ISO 14539 and VDI 2740 cover characteristics and sizing practice for grasp-type grippers, including grip force calculation [Unverified: check the current edition].
- Do not rely on friction self-locking alone as the only safeguard for hazardous loads. Combine it with a brake, form-fit, or other independent method, and monitor the gripping state.
- Provide a safe release procedure so personnel can free a clamped part after a fault without defeating the locking function unexpectedly.

### Common Pitfalls

- Assuming a ball-screw drive is self-locking.
- Using nominal friction values instead of worst-case (lowest) friction for the locking check.
- Ignoring the 50% efficiency limit when sizing the motor for a self-locking drive.
- Forgetting that datasheet force is specified at a particular finger length or offset.
- Treating trapped air as a permanent hold.
- Neglecting release: a self-locking gripper that cannot be opened after a fault creates its own hazard.
- Designing a toggle or wedge with a tiny margin so that part tolerance or wear moves it out of the locking region.

**Conclusion**

Self-locking and holding force retention come from a small set of principles: keep the load line within the friction cone, store clamping energy, or add an independent brake or lock. Friction-based self-locking (screws, worms, wedges) is simple and energy-free but costs efficiency and depends on friction staying above a threshold. Toggle and spring mechanisms retain force through geometry and stored energy but have size sensitivity and relaxation. A robust design states its loss scenarios, calculates the required force with a safety factor, verifies the locking condition with worst-case friction, and confirms retention by test.

**Related Topics**

- Gripper force calculation and safety factors (VDI 2740 method)
- Lead screw, ball screw, and worm gear efficiency and back-driving behavior
- Wedge-hook and toggle-lever kinematics for gripper force multiplication
- Spring-applied electromagnetic brakes and holding torque sizing
- Pneumatic gripper circuits: lock valves, pressure monitoring, and fail-safe design
- Finger pad materials, friction coefficients, and elastomer creep
- Grip monitoring and part-presence sensing
- Safety-rated gripper design under ISO 10218 and ISO 13849