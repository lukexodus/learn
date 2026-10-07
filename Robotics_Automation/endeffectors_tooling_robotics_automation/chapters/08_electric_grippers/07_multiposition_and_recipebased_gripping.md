## Multi-Position and Recipe-Based Gripping


Electric grippers with programmable stroke, force, and speed can handle many part types with a single unit. **Multi-position gripping** means the gripper can move to and hold more than two jaw positions (for example, open, approach, grip A, grip B, release). **Recipe-based gripping** (also called profile-based, formula-based, or job-based gripping) stores complete grip parameter sets, called **recipes**, in the gripper or the controller, so a changeover between part types is a selection instead of a reprogramming task. This reference covers the motivation, the recipe data model, position and force strategies, storage architecture, selection mechanisms, sequencing, validation, changeover management, and common failure modes.

### Why Multi-Position and Recipe-Based Gripping Matters

- **Flexible manufacturing:** one gripper serves multiple part sizes, materials, and orientations without tooling changes.
- **Fast changeover:** switching part type is a data change rather than a mechanical or program change.
- **Consistency:** validated recipes replace ad hoc operator settings, which reduces variation.
- **Part protection:** each recipe applies the force and speed suited to that part.
- **Traceability:** the recipe identifier can be logged with each cycle for quality records.
- **Reduced cycle time:** optimized approach positions shorten the travel per cycle.

**Key Points**

- A recipe is a **complete, versioned parameter set**, not a single number.
- Position, force, and speed are coupled: a recipe that changes one usually needs review of the others.
- Recipe selection is a **safety-relevant and quality-relevant action**, because a wrong recipe can crush or drop a part.

### Terminology

| Term | Meaning |
| --- | --- |
| Recipe / profile / formula | A named, stored set of grip parameters for a part type |
| Multi-position | Ability to target several defined jaw positions in one cycle or across recipes |
| Teach | Capture a jaw position or force from the actual part or by manual jog |
| Stroke | Total jaw travel range |
| Grip width | Jaw separation when the part is held |
| Approach position | Jaw separation before contact, set slightly wider than the part |
| Release position | Jaw separation after letting go |
| Outside grip | Jaws close onto the outside of the part |
| Inside (internal) grip | Jaws expand against an internal feature such as a bore |
| Changeover | Switching from one part type or recipe to another |

### Grip Geometry: Position Sets

A typical single grip cycle uses several defined positions along the stroke.

```mermaid
flowchart LR
    A[Home / Open limit] --> B[Approach position]
    B --> C[Contact detection zone]
    C --> D[Grip position and force hold]
    D --> E[Release position]
    E --> B
```

#### Position Definitions for an Outside Grip

Let $w_{part}$ be the nominal part width and $\Delta w_{tol}$ the tolerance band. The approach width should exceed the largest expected part:

$$w_{approach} = w_{part} + \Delta w_{tol} + c_{clear}$$

where $c_{clear}$ is a clearance margin covering positioning error and part placement error. The release width is usually set similarly, so that the jaws clear the part without dragging.

For an **inside grip**, the approach width must be smaller than the smallest expected bore:

$$w_{approach,int} = w_{bore,min} - c_{clear}$$

**Example**

An outside grip on a $40\ \text{mm}$ part with a tolerance of $\pm0.5\ \text{mm}$ and a clearance margin of $2.0\ \text{mm}$ per side:

$$w_{approach} = 40 + 1.0 + (2 \times 2.0) = 45.0\ \text{mm}$$

The jaws therefore start at $45.0\ \text{mm}$ and close by about $5\ \text{mm}$ total (about $2.5\ \text{mm}$ per jaw for a symmetric gripper) before contact. Reducing the clearance shortens the cycle but increases the chance of jaw-part collision on a misplaced part.

#### Cycle Time Contribution of Travel

For a move of distance $s$ with trapezoidal velocity limits $v_{max}$ and $a_{max}$, the travel time is:

$$t_{move} = \begin{cases} \dfrac{s}{v_{max}} + \dfrac{v_{max}}{a_{max}} & s \ge \dfrac{v_{max}^2}{a_{max}} \\[2ex] 2\sqrt{\dfrac{s}{a_{max}}} & s < \dfrac{v_{max}^2}{a_{max}} \end{cases}$$

Shortening $s$ through a tight approach position reduces $t_{move}$, but only until the acceleration-limited regime dominates.

### Recipe Data Model

A recipe typically bundles the following fields. Exact fields and names are **manufacturer-specific**.

| Field Group | Typical Parameters |
| --- | --- |
| Identity | Recipe ID, name, version, revision date, author |
| Geometry | Approach width, grip width (nominal), release width, width tolerance, jaw offset, stroke reference |
| Force | Grip force setpoint, force ramp rate, hold force, maximum force limit |
| Motion | Approach speed, contact speed, closing speed, acceleration, jerk limit |
| Grip mode | Outside or inside, position-controlled or force-controlled, hold behavior |
| Detection | Part-present window (minimum and maximum acceptable width), contact detection threshold |
| Timing | Dwell time after grip, timeout for closing |
| Post-grip behavior | Retention mode (lock or brake), force reduction after hold |
| Error handling | Action on no-part, wrong-size, or slip |

A minimal structured representation:

```json
{
  "recipe_id": 12,
  "name": "Bracket_A_Outside",
  "version": "1.3",
  "grip_mode": "outside",
  "control_mode": "force",
  "approach_width_mm": 45.0,
  "grip_width_nominal_mm": 40.0,
  "part_window_mm": { "min": 39.0, "max": 41.0 },
  "release_width_mm": 44.0,
  "grip_force_n": 30.0,
  "force_ramp_n_per_s": 200.0,
  "approach_speed_mm_s": 120.0,
  "contact_speed_mm_s": 20.0,
  "timeout_s": 2.5,
  "on_no_part": "abort_and_alarm",
  "on_wrong_size": "release_and_alarm"
}
```

### Part-Presence Windows and Width Verification

A recipe should define the acceptable width range in which the gripper considers the grip valid. After closing, the measured jaw separation $w_{meas}$ is checked against the window:

$$w_{min} \le w_{meas} \le w_{max}$$

The gripper then classifies the outcome:

| Outcome | Condition | Typical Response |
| --- | --- | --- |
| Valid grip | $w_{min} \le w_{meas} \le w_{max}$ with force reached | Proceed |
| No part | $w_{meas} < w_{min}$ (jaws closed beyond the smallest part) | Alarm, abort or retry |
| Oversize / wrong part | Force reached with $w_{meas} > w_{max}$ | Release, alarm |
| Blocked / obstruction | Motion stops early with no force ramp consistent with contact | Fault |
| Slip / loss during transport | Position or force drifts beyond limit after grip | Stop, alarm |

This verification turns the gripper into a **width sensor** that can detect part mix-ups without extra sensors, which is valuable for mixed-product lines. [Inference] The achievable width resolution depends on encoder resolution, backlash, and compliance of the jaws and part, so the window should not be tighter than the demonstrated repeatability.

**Key Points**

- Width windows should include the stack-up of encoder resolution, backlash, jaw deflection, and part tolerance.
- Windows that are too tight cause false rejects, and windows that are too wide permit mix-ups.

### Force Strategies Within a Recipe

#### Position-Terminated Grip

The gripper closes to a fixed width. This suits rigid parts with tight tolerances, but the force varies with part size variation and compliance, and can become high for a stiff part slightly larger than nominal.

#### Force-Terminated Grip

The gripper closes until a specified force is reached, then holds. This suits parts with varying size or compliant parts, and it protects fragile parts. Force accuracy depends on the force estimation method (see the current-based estimation and direct sensing approaches).

#### Two-Stage (Position then Force) Grip

The most common recipe pattern:

1. Close quickly to a **pre-contact position** just before expected contact.
2. Slow to a **contact speed**.
3. Detect contact and ramp force to the setpoint.
4. Hold, optionally reducing force after a dwell.

The pre-contact position is set from the approach width and the part window:

$$w_{pre} = w_{max} + c_{safety}$$

Moving fast until $w_{pre}$ and then slowly limits impact force. The impact force scales approximately with contact speed and system stiffness:

$$F_{impact} \approx v_{contact}\sqrt{k_{sys}\,m_{eff}}$$

where $k_{sys}$ is the effective contact stiffness and $m_{eff}$ is the effective moving mass at the jaw. [Inference] This is a simplified energy-based estimate, and real impact forces also depend on damping, control response, and compliance.

**Example**

For $k_{sys} = 2\times10^{5}\ \text{N/m}$, $m_{eff} = 0.15\ \text{kg}$, and $v_{contact} = 0.02\ \text{m/s}$:

$$F_{impact} \approx 0.02\sqrt{(2\times10^{5})(0.15)} = 0.02\sqrt{3\times10^{4}} \approx 0.02 \times 173.2 \approx 3.5\ \text{N}$$

Doubling contact speed doubles this estimate, which shows why a slow contact stage is worthwhile for fragile parts.

#### Force Reduction After Grip

Some recipes reduce force after the part is secured (for example, from a high initial clamp force to a lower hold force), which reduces heat, wear, and part stress. The hold force must still satisfy the holding requirement:

$$F_{hold} \ge \frac{m\,(g + a)}{n\,\mu_p}\,SF$$

where $m$ is part mass, $a$ is peak acceleration, $n$ is the number of contact surfaces, $\mu_p$ is pad-to-part friction, and $SF$ is a safety factor.

### Multi-Position Modes

#### Discrete Multi-Position (Indexed)

The gripper moves among a small number of stored positions, such as open, half-open, and closed. This is common with digital I/O or IO-Link selection. The number of positions selectable with $n$ input bits is:

$$N = 2^{n}$$

#### Continuous Positioning

The controller commands any width in the stroke through a fieldbus. This suits variable-size parts and adaptive grasping, and typically needs a numeric interface (register, process data, or CiA 402 target position).

#### Sequential Multi-Step Gripping

A single part handling operation uses multiple gripper positions in sequence, for example:

1. Open to approach width.
2. Close to grip the part.
3. Partially release to reposition the part in the jaws (regrip or handover).
4. Close again to a second force level.
5. Open fully at the place station.

Such sequences are used in **in-hand re-orientation**, **staged insertion** (grip firmly for transport, relax to allow compliant insertion), and **handover** between grippers.

#### Multi-Size Part Handling by Width Detection

For mixed lots, one recipe can use a wide part window and read the measured width at grip to identify the part variant, then pass the result to the controller:

$$\text{variant} = \arg\min_{v}\ \bigl|w_{meas} - w_{v}\bigr|$$

where $w_v$ is the nominal width of variant $v$. This works only if the variant widths differ by more than the measurement uncertainty, so the following separation condition applies:

$$|w_{v_i} - w_{v_j}| > 2\,\delta_w \quad \forall\, i \ne j$$

where $\delta_w$ is the width measurement uncertainty.

### Recipe Storage Architectures

| Architecture | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Gripper-resident | Recipes stored in gripper non-volatile memory | Fast selection, works after controller swap, consistent with the hardware | Limited slots, harder central management |
| Controller-resident | Recipes stored in the PLC or robot and sent as parameters each cycle | Central control, unlimited count, easy version control | More bus traffic, risk of mismatched or partial writes |
| Hybrid | A small set in the gripper, a master library in the controller with download on demand | Balance of speed and management | Synchronization logic required |
| MES / cloud-managed | Recipes managed centrally and pushed down by a manufacturing system | Traceable, governed changes | Depends on network and integration effort |

#### Slot Limits and Selection

Gripper-resident recipes are addressed by an index, often a small integer such as 0 to 7 or 0 to 15 (numbers vary by product). Selection may be by:

- **Digital input bits:** binary-encoded recipe number.
- **Process data field:** a recipe number written cyclically over IO-Link or a fieldbus.
- **Parameter write:** an acyclic write of the active recipe register.
- **Robot program call:** a function or URCap command that sends the recipe number and parameters.

### Recipe Selection and Verification Flow

A safe selection procedure avoids acting on a stale or wrong recipe.

```mermaid
sequenceDiagram
    participant C as Controller / PLC
    participant G as Gripper
    C->>G: Request recipe N (write selector)
    G-->>C: Echo active recipe = N, recipe checksum
    C->>C: Compare echo and checksum with expected
    alt Match
        C->>G: Enable grip command
        G-->>C: Busy, then Done with outcome code
    else Mismatch
        C->>C: Inhibit motion, raise alarm
    end
```

#### Recipe Integrity Checks

- **Echo-back:** the gripper reports the active recipe ID so the controller can confirm.
- **Checksum or version:** a CRC or version number across the recipe data detects corruption or version drift.
- **Range validation:** the gripper rejects parameters outside its physical limits (stroke, force, speed).
- **Interlock with part information:** the controller compares the recipe against the part identity from a barcode, RFID, or vision result.

A simple CRC-based integrity approach compares:

$$\text{CRC}_{stored} \overset{?}{=} \text{CRC}_{expected}$$

and treats any inequality as a fault, blocking motion until resolved.

### Teaching Recipes

Recipes can be created by several methods.

- **Numeric entry:** parameters typed from part drawings (most repeatable and reviewable).
- **Manual teach (jog):** jog the jaws to the part and capture the position.
- **Grip-to-teach:** command a gentle grip on the actual part and record the resulting width, then derive approach and window values with offsets.
- **Automatic teach routines:** the gripper closes on a reference part at a low force, measures the width, and proposes recipe values for operator review.

A derived-parameter rule from a taught width $w_{taught}$ might be:

$$w_{approach} = w_{taught} + \delta_{approach}, \qquad w_{min} = w_{taught} - \delta_{tol}, \qquad w_{max} = w_{taught} + \delta_{tol}$$

The offsets $\delta_{approach}$ and $\delta_{tol}$ are chosen from the application tolerance study, not from the teach result alone.

**Key Points**

- Teach on a **representative** part, and confirm across several parts to capture the real tolerance spread.
- Treat auto-generated values as proposals and have a qualified person verify them before release to production.
- Record who taught the recipe, when, and on which part lot.

### Recipe Design Workflow

1. **Characterize the part:** dimensions, tolerances, mass, material, fragility, surface finish, and grip features.
2. **Select grip mode:** outside or inside, and jaw style (pads, shaped jaws, custom fingers).
3. **Compute holding force:** use the holding equation with worst-case acceleration and a safety factor.
4. **Check part limits:** confirm that the grip force does not exceed the part's damage threshold or allowable contact pressure.
5. **Set positions:** approach, pre-contact, window, and release.
6. **Set motion parameters:** approach speed, contact speed, acceleration.
7. **Define detection and error logic:** thresholds, timeouts, and responses.
8. **Test on sample parts:** verify grip, transport, and release across the tolerance range.
9. **Validate and freeze:** assign a version, document, and lock against unauthorized edits.

The **feasible force window** for a recipe lies between the minimum holding force and the maximum allowable force:

$$F_{min,hold} \le F_{grip} \le F_{max,part}$$

A recipe is only viable if $F_{min,hold} < F_{max,part}$ with usable margin. When these values are close, consider changing jaw pads to raise $\mu_p$, adding shaped jaws to use form fit, or reducing transport acceleration.

**Example**

For a $0.8\ \text{kg}$ part, two contacts, pad friction $0.5$, peak acceleration $8\ \text{m/s}^2$, and safety factor $2$:

$$F_{min,hold} = \frac{0.8\,(9.81 + 8)}{2 \times 0.5}\times 2 = \frac{14.25}{1.0}\times 2 \approx 28.5\ \text{N}$$

If the part can withstand about $60\ \text{N}$ without damage, the feasible window is roughly $28.5$ to $60\ \text{N}$, and a setpoint near the lower-middle portion, such as $35$ to $40\ \text{N}$, leaves margin on both sides. [Inference] The part damage limit must come from testing or specification, not from this calculation.

### Recipe Versioning and Change Control

Because recipes affect part quality and safety, manage them like software configurations.

- **Unique IDs and semantic versions** (for example, `1.3`) for each recipe.
- **Change log:** what changed, why, by whom, and the approval.
- **Access control:** restrict who can edit or download recipes, by role.
- **Golden master library:** a controlled copy held centrally, with gripper-resident copies verified against it.
- **Automatic replacement support:** when a gripper is swapped, download the recipe set from the master to the new unit and verify by checksum.
- **Audit trail:** record the recipe ID and version used for each production cycle where traceability is required.

### Changeover Management

Changeover between part types can involve both a recipe change and a physical jaw change.

| Changeover Type | Actions | Risk to Manage |
| --- | --- | --- |
| Recipe only | Select new recipe, verify echo | Wrong recipe selected |
| Recipe plus jaw pad change | Change pads, update jaw offset, select recipe | Mismatched pad and recipe |
| Full finger change | Swap fingers, re-home, update stroke reference, select recipe | Incorrect offset, stroke limit collisions |

#### Jaw Offset and Stroke Referencing

When fingers change, the zero-width reference shifts. Recipes are expressed in a defined reference (either gripper base stroke or tool-referenced width). Keep the reference convention consistent, and re-home or re-teach the zero after a finger change.

The relation between the gripper stroke reading $x_g$ and the actual jaw-to-jaw width $w$ with finger offset $o_f$ per side is:

$$w = x_g + 2\,o_f$$

Errors in $o_f$ shift every width in the recipe by twice that error for a symmetric two-finger gripper.

**Key Points**

- Encode the finger set in the recipe (or as a separate tool ID) so a wrong finger and recipe pairing can be detected.
- Automated changeovers often use RFID or a tool ID signal to confirm the mounted finger set.

### Integration with Control Programs

A recipe-driven PLC or robot program typically follows a pattern like the pseudocode below.

```python
# Illustrative recipe-driven grip routine.
# Register and command names are hypothetical; use the manufacturer's documentation.

RECIPES = {
    12: {"name": "Bracket_A", "approach": 45.0, "window": (39.0, 41.0), "force": 30.0},
    13: {"name": "Bracket_B", "approach": 62.0, "window": (55.0, 57.0), "force": 45.0},
}

def select_recipe(gripper, recipe_id):
    gripper.write("recipe_select", recipe_id)
    echo = gripper.read("active_recipe")
    if echo != recipe_id:
        raise RuntimeError("Recipe echo mismatch: expected %d got %d" % (recipe_id, echo))
    # Optional integrity check against the expected checksum
    if gripper.read("recipe_crc") != EXPECTED_CRC[recipe_id]:
        raise RuntimeError("Recipe CRC mismatch")

def grip_part(gripper, recipe_id, timeout_s=3.0):
    select_recipe(gripper, recipe_id)
    gripper.command("grip")                      # edge-triggered execute
    result = gripper.wait_done(timeout_s)        # returns outcome code and measured width
    lo, hi = RECIPES[recipe_id]["window"]
    if result.outcome != "gripped":
        raise RuntimeError("Grip failed: %s" % result.outcome)
    if not (lo <= result.width_mm <= hi):
        gripper.command("release")
        raise RuntimeError("Wrong part size: %.2f mm" % result.width_mm)
    return result
```

#### Program Design Tips

- Run recipe selection during a non-critical motion phase (for example, while the robot travels) to hide the selection latency.
- Do not change recipes while a part is held unless the recipe change is explicitly a regrip step.
- Confirm the outcome code, not just a Done signal, since Done alone does not indicate a valid grip.
- Handle each failure outcome with a defined recovery, and never silently retry indefinitely.

### Safety and Collaborative Considerations

- **Force limits per recipe:** in collaborative cells, each recipe must respect clamping force limits where a person could be contacted. Recipes with higher force may need guarding, reduced speed, or different jaw shapes.
- **Recipe-dependent hazard analysis:** a recipe with higher force, wider stroke, or faster closing changes the hazard, so the risk assessment must cover every recipe in use, not only the default.
- **Safe defaults:** on power-up or communication loss, the gripper should revert to a conservative state (for example, hold position or lowest permitted force) rather than an arbitrary previous recipe. The correct behavior comes from the risk assessment.
- **Protection against unintended recipe change:** limit write access and use verification, so a stray write cannot select a high-force recipe.
- **Reference standards:** ISO 10218-1 and -2, ISO/TS 15066, and ISO 13849-1 provide guidance on robot safety, collaborative operation, and safety-related control functions.

[Inference] Standard fieldbus recipe selection is generally not a safety-rated function, so safety-critical limits should be enforced by a certified safety mechanism or by design of the force limit itself, and not by recipe data alone.

### Diagnostics and Quality Monitoring

Recipe-based operation enables statistical monitoring of gripping quality.

- **Grip width trend:** track measured width per cycle. Drift may indicate part variation, jaw wear, or pad wear.
- **Force reached versus target:** persistent shortfalls signal friction changes, current limits, or mechanical wear.
- **Cycle time trend:** growing closing time can indicate friction increase or contamination.
- **Outcome counters:** number of no-part, wrong-size, and slip events per recipe.
- **Statistical process control:** compute mean and standard deviation of width and apply control limits:

$$UCL = \bar{w} + 3\sigma_w, \qquad LCL = \bar{w} - 3\sigma_w$$

A sustained shift of $\bar{w}$ or growth in $\sigma_w$ prompts inspection before parts are dropped or damaged.

**Example**

A recipe for a nominal $40.00\ \text{mm}$ part yields a measured width mean of $40.05\ \text{mm}$ with $\sigma_w = 0.06\ \text{mm}$:

$$UCL = 40.05 + 0.18 = 40.23\ \text{mm}, \qquad LCL = 40.05 - 0.18 = 39.87\ \text{mm}$$

If the recipe window is $39.0$ to $41.0\ \text{mm}$, the process sits well inside it, and any single reading outside about $39.87$ to $40.23\ \text{mm}$ flags an unusual event worth investigating.

### Failure Modes and Mitigation

| Failure Mode | Cause | Consequence | Mitigation |
| --- | --- | --- | --- |
| Wrong recipe active | Selection error, stale value, race between write and command | Crushed or dropped part | Echo-back, checksum, interlock with part ID |
| Recipe corruption | Memory error, interrupted download | Unpredictable grip behavior | CRC validation, atomic download with commit flag |
| Partial parameter write | Multi-register write interrupted | Inconsistent recipe fields | Write to a staging area, then commit, verify afterward |
| Window too tight | Underestimated tolerance stack-up | False rejects, line stoppages | Base window on measured repeatability and tolerance study |
| Window too wide | Overly permissive limits | Mixed parts pass undetected | Tighten using measured distribution |
| Wrong finger set | Manual changeover error | Offset error, collision, wrong width reading | Tool ID or RFID, finger set in recipe |
| Force too high for part | Recipe copied from a stiffer part | Part damage | Per-part force limit, review on release |
| Force too low | Overestimated friction | Slip during acceleration | Holding force calculation with margin, slip test |
| Offset drift after jaw wear | Pad wear | Width shift, reduced force | Wear monitoring, periodic re-teach |
| Recipe change during hold | Program logic error | Sudden force or position change | Interlock recipe change with part-present state |

### Testing and Validation

**Recipe qualification test.** For each recipe, grip a sample set spanning the tolerance range, and record achieved force, width, and outcome. Confirm the feasible force window is respected.

**Holding test.** Run representative robot trajectories at maximum acceleration with the part held, and confirm no slip.

**Fault-case test.** Present no part, an undersized part, an oversized part, and an obstruction, and verify the correct outcome code and response for each.

**Selection integrity test.** Attempt invalid recipe numbers, interrupted downloads, and mismatched checksums, and confirm that motion is inhibited.

**Power and communication loss test.** Remove power and communication during grip and during recipe selection, and verify safe behavior and recovery to the correct recipe.

**Changeover test.** Perform the full changeover procedure, including finger change and re-homing, and confirm positional accuracy.

**Repeatability and capability study.** Measure the width repeatability, and compute a process capability index against the recipe window:

$$C_{pk} = \min\!\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are the upper and lower window limits. [Inference] Common industrial practice targets a $C_{pk}$ of 1.33 or higher, but the requirement depends on the application and quality system.

**Long-term stability test.** Re-check width and force after many cycles to detect drift.

### Selection Guidelines

- **Two part types, simple PLC:** digital I/O with two or three stored recipes.
- **Several part types with basic diagnostics:** IO-Link with recipe number in process data and parameters in the IODD.
- **Many part types or continuously variable sizes:** fieldbus with numeric position and force setpoints, or controller-resident recipes.
- **Strict traceability and change control:** a hybrid or MES-managed recipe library with versioning and checksum verification.
- **Fragile or variable parts:** force-terminated recipes with a slow contact stage.
- **Rigid, tight-tolerance parts:** position-terminated or two-stage recipes with width windows for verification.
- **Collaborative cells:** conservative force limits per recipe, and a documented risk assessment for each.

### Common Pitfalls

- Treating a recipe as only a position, and ignoring force, speed, and detection settings.
- Copying a recipe from a similar part without re-validating force and windows.
- Selecting a recipe and commanding the grip in the same cycle without confirming the echo.
- Setting width windows tighter than the demonstrated repeatability.
- Forgetting to update the finger offset after a jaw change.
- Assuming a Done signal means a valid grip, and skipping the outcome check.
- Editing recipes in production without version control or access limits.
- Ignoring pad wear, which shifts width and force over time.
- Using a single safety factor for every part, regardless of fragility or consequence of a drop.

### Conclusion

Multi-position and recipe-based gripping let a single electric gripper serve many part types by storing complete, validated parameter sets for geometry, force, motion, detection, and error handling. Sound implementations define approach, pre-contact, grip, and release positions from a tolerance study, choose between position-terminated, force-terminated, and two-stage strategies, and use part-presence windows to verify each grip. Reliability depends on disciplined recipe management: unique versions, checksum and echo-back verification, controlled storage architecture, and access limits, coupled with changeover procedures that account for finger offsets. Together with per-recipe safety review, statistical monitoring, and fault-case validation, recipes convert gripper flexibility into repeatable, traceable, and safe production behavior.

**Related Topics**

- Jaw and finger design: pads, shaped jaws, and form-fit gripping
- Grip force calculation and safety factor selection
- Force control and current-based force estimation
- Part-presence detection and width verification methods
- IO-Link parameterization and IODD-based recipe management
- Tool identification with RFID for automatic finger recognition
- Statistical process control and capability analysis for gripping
- MES integration and recipe version governance
- Regrip and in-hand manipulation sequences
- Collaborative gripper limits under ISO/TS 15066