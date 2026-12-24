## Fixed Versus Adjustable Flow Controls

### Overview

Flow control valves regulate the rate of fluid flow in a hydraulic or pneumatic circuit, thereby controlling actuator speed. They are broadly divided into **fixed** flow controls, which provide a permanently set, non-adjustable restriction, and **adjustable** flow controls, which allow the operator or technician to vary the restriction (and thus the resulting flow rate and actuator speed) as needed. This distinction affects cost, flexibility, tamper resistance, and suitability for different application types.

---

### Fixed Flow Controls

#### Construction

A fixed flow control valve uses a permanently sized orifice or restrictor — commonly a drilled orifice plate, a fixed-diameter capillary passage, or a factory-set non-adjustable needle — that provides a constant, non-variable flow restriction for a given pressure differential and fluid viscosity.

**Key Points**

- No moving adjustment mechanism (no needle screw, no adjustment knob); the flow restriction is determined entirely by the fixed geometry of the orifice or passage.
- Lower cost than adjustable equivalents, due to simpler construction with fewer parts.
- Cannot be field-adjusted or tuned after installation; if the required flow rate changes, the component itself must be physically replaced with a different fixed orifice size.
- Provides tamper-resistant, consistent performance once installed — useful in applications where an operator should not be able to alter machine speed settings, whether for safety, process-consistency, or quality-control reasons.
- Common applications: applications with a permanently fixed, well-characterized flow requirement determined at the design stage (e.g., a lubrication metering orifice, a fixed pilot bleed orifice, or a cylinder speed control in a machine where the cycle speed is standardized and should not be operator-adjustable).

```mermaid
flowchart LR
    Inlet[Inlet Flow] --> FixedOrifice[Fixed, Non-Adjustable Orifice]
    FixedOrifice --> Outlet[Outlet Flow - Constant Restriction]
```

---

### Adjustable Flow Controls

#### Construction

An adjustable flow control valve uses a variable-position needle, tapered plug, or similar movable restrictor element, typically actuated by a threaded adjustment screw or knob, allowing the effective flow area (and thus the restriction and resulting flow rate) to be varied by the user.

**Common types:**

- **Needle valve**: A tapered needle moves axially relative to a matching seat, progressively opening or closing the flow path as the needle is threaded in or out; provides fine, precise flow adjustment, particularly at low flow settings.
- **Throttle valve**: A more general term sometimes used interchangeably with needle valve, sometimes referring to a broader category of adjustable restriction devices.

**Key Points**

- Allows the flow rate (and resulting actuator speed) to be tuned in the field to match actual application requirements, process changes, or operator preference, without requiring component replacement.
- Higher cost than fixed flow controls due to the adjustment mechanism (threaded stem, seals, locking provisions).
- Susceptible to unauthorized or accidental tampering unless a locking mechanism (lock nut, tamper-resistant cover, or key-operated adjustment) is included, an important consideration in applications where consistent, unaltered speed settings are safety- or quality-critical.
- Adjustment repeatability and fine control quality vary by design; needle valves generally provide good fine control especially at lower flow settings, though very low settings can become difficult to adjust precisely due to the small physical movement involved near full closure.
- Common applications: general-purpose actuator speed control, commissioning and setup adjustment, applications requiring different speed settings for different products or operating modes, and any application where the optimal flow setting is not precisely known until final installation and testing.

```mermaid
flowchart LR
    Inlet[Inlet Flow] --> Needle[Adjustable Needle/Restrictor - User-Set Position]
    Needle --> Outlet[Outlet Flow - Variable Restriction]
    Adjustment[Adjustment Screw/Knob] -.Sets Needle Position.-> Needle
```

---

### Flow-Pressure Relationship (Both Types)

**Key Points**

- Both fixed and adjustable flow controls are fundamentally **orifice-type restrictors**, meaning the flow rate through them for a given fixed opening size is not constant but varies with the pressure differential across the restriction, following an approximately square-root relationship for turbulent orifice flow:

$$Q \propto \sqrt{\Delta P}$$

- This means a simple fixed or adjustable flow control (without additional pressure compensation) will pass more flow as the pressure differential across it increases — a limitation relevant when load (and thus pressure differential) varies during actuator motion, since actuator speed would then vary with load rather than remaining constant.
- This limitation is the reason **pressure-compensated flow controls** exist as a distinct, more advanced category (typically adjustable, though the compensation mechanism is separate from the manual adjustment feature) — refresher: those valves use an internal compensating spool to maintain a constant pressure differential across the metering orifice despite load variation, providing more consistent, load-independent flow regardless of downstream pressure changes, a capability beyond what simple fixed or non-compensated adjustable flow controls provide.

---

### Fixed vs. Adjustable: Direct Comparison

| Characteristic | Fixed Flow Control | Adjustable Flow Control |
| --- | --- | --- |
| Cost | Lower | Higher |
| Field adjustability | None — requires physical replacement to change | Yes, via adjustment mechanism |
| Tamper resistance | Inherent (nothing to adjust) | Requires locking provision if tamper resistance needed |
| Setup/commissioning flexibility | Low — flow rate must be correctly specified in advance | High — flow rate can be tuned during commissioning or later |
| Typical application | Well-characterized, permanent flow requirements | Variable, tunable, or not-yet-finalized flow requirements |
| Precision at low flow settings | Fixed by design (consistent once specified correctly) | Generally good, though fine adjustment near full closure can be sensitive |

---

### Selection Considerations

**Key Points**

- Applications where the required flow rate is well understood, fixed, and unlikely to change over the machine's service life, and where tamper resistance is valued, favor fixed flow controls for their simplicity, lower cost, and inherent tamper resistance.
- Applications requiring commissioning-stage tuning, product-to-product speed changes, or ongoing optimization favor adjustable flow controls for their field flexibility.
- Where an adjustable flow control is used but unauthorized tampering must be prevented, a locking mechanism (lock nut, tamper-proof cover, or restricted-access adjustment) should be specified alongside the adjustable valve.
- Where actuator speed must remain constant despite varying load or pressure conditions (rather than just a fixed nominal setting), a pressure-compensated flow control should be considered rather than a simple fixed or non-compensated adjustable type, since neither basic fixed nor basic adjustable flow controls inherently correct for pressure-differential-driven flow variation.
- Cost-sensitive, high-volume production applications with well-defined speed requirements may favor fixed flow controls to reduce per-unit cost, while lower-volume, application-engineered, or field-serviceable equipment often favors adjustable types for flexibility.

---

**Related Topics**

- Pressure-compensated flow control valves
- Meter-in versus meter-out flow control circuit design
- Needle valve construction and fine flow adjustment
- Orifice flow equations and pressure-flow relationships
- Flow divider/combiner valves for multi-actuator synchronization
- Tamper-resistant valve design for safety-critical or quality-critical applications