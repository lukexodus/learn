## Part Presentation and Fixturing Interaction


A gripper never works in isolation: it picks from, and places into, some form of presentation (tray, conveyor, feeder, bin, pallet, fixture) whose geometry and accuracy determine whether the grasp succeeds. This topic covers how parts are presented, how presentation error propagates into the grasp, how grippers and fixtures interact during pick and place (including clearance, constraint conflicts, and release behavior), and how to design the two together as one system.

### Fundamentals

The **presentation system** delivers a part to a known region, and the **fixture** locates and constrains the part for a process or placement. The gripper sits between them and must:

1. **Acquire** the part despite presentation error.
2. **Transfer** it without losing the part or its orientation.
3. **Deliver** it into a fixture or process station with sufficient accuracy.
4. **Release** it cleanly without disturbing the located pose.

**Key Points**

- Presentation accuracy is a shared error budget: the better the presentation, the simpler (and cheaper) the gripper can be.
- The gripper needs physical access to the part: clearance for fingers, approach path, and retract path must exist in both the presentation and the fixture.
- A fixture and a gripper both try to define part position; if they do so simultaneously and rigidly, the system is overconstrained.
- Design the presentation, gripper, and fixture concurrently, because a change in one changes the requirements on the others.

### Terminology

| Term | Meaning |
| --- | --- |
| Presentation | The method and accuracy with which a part is delivered to the pick zone |
| Pick pose | Position and orientation at which the gripper acquires the part |
| Place pose | Position and orientation at which the part is delivered |
| Fixture | Device that locates and holds a part for an operation |
| Locator | Fixed element (pin, pad, stop) that defines part position |
| Clamp | Element that applies force to hold a part against locators |
| Nest | Pocket or cavity that positions a part in a tray or pallet |
| 3-2-1 rule | Locating scheme using 3 points on the primary plane, 2 on the secondary, 1 on the tertiary, constraining 6 degrees of freedom |
| Capture range | Misalignment the gripper can accept and still acquire the part |
| Access clearance | Free space around the part needed for fingers and approach motion |

### Presentation Methods

| Method | Accuracy (typical, [Inference]) | Orientation known? | Notes |
| --- | --- | --- | --- |
| Fixture or nest (dedicated) | High (about ±0.05 to ±0.3 mm) | Yes | Part-specific; best for repeatable pick and place |
| Tray or pallet with pockets | Medium to high | Yes | Pocket clearance sets error; stack height varies |
| Conveyor with mechanical stop | Medium | Partly | Stop defines one axis; lateral position from guide rails |
| Conveyor with vision tracking | Depends on camera and calibration | Yes (measured) | Latency and encoder synchronization matter |
| Vibratory or flexible feeder | Medium | Partly (often needs vision) | Parts may present in a few stable poses |
| Bowl feeder | Medium to high | Yes (mechanically oriented) | Dedicated to a part family; high throughput |
| Bin picking | Low without vision | No | Requires 3D vision, collision-aware planning |
| Hand-loaded or robot-to-robot handoff | Variable | Variable | Depends on process control |

Accuracy values are indicative only; measure the actual system.

### Error Propagation from Presentation to Grasp

The pick-pose error combines presentation and robot contributions. Treating contributions as independent and random:

$$e_{pick} = \sqrt{e_{present}^2 + e_{robot}^2 + e_{vision}^2 + e_{calib}^2}$$

and for systematic biases (calibration offsets, tool center point error) that do not average out, add linearly:

$$e_{pick,total} = e_{pick} + e_{systematic}$$

[Inference: the RSS assumption requires independence; correlated errors (for example a shared calibration frame) should be added directly.]

The gripper's capture range $c$ must exceed this total:

$$c \ge e_{pick,total} + \text{margin}$$

**Example**

Tray pocket clearance yields ±0.8 mm presentation error; robot repeatability ±0.05 mm; no vision; calibration systematic offset 0.1 mm.

$$e_{pick} = \sqrt{0.8^2 + 0.05^2} = 0.802\ \text{mm}$$



$$e_{pick,total} = 0.802 + 0.1 = 0.902\ \text{mm}$$

**Output**

The gripper needs a per-side capture range of at least about 0.9 mm plus margin. Chamfered or V-shaped finger tips with roughly 1.5 mm lead-in would satisfy this with margin.

### Orientation Error

Angular error $\phi$ of a rectangular part with half-width $w/2$ and half-length $l/2$ changes the width presented across the closing direction. The projected width is:

$$W(\phi) = w\cos\phi + l\sin\phi$$

The increase over nominal must be included in the approach clearance:

$$\Delta W = W(\phi) - w \approx l\,\phi \quad (\text{small } \phi,\ \phi \text{ in radians})$$

**Example**

Part 40 mm wide by 100 mm long with ±2° orientation error ($\phi = 0.0349$ rad):

$$\Delta W = 100 \times 0.0349 \approx 3.49\ \text{mm}$$

**Output**

The effective width grows by about 3.5 mm at the extreme, which is far larger than typical positioning errors. This is why elongated parts in loosely oriented trays often require centering fingers, wider opening, or vision-based angle correction.

### Access and Clearance

The gripper must reach the part without colliding with the presentation or neighboring parts.

| Clearance type | What to check |
| --- | --- |
| Lateral (finger) clearance | Space for fingers beside the part: finger thickness plus open-width clearance plus error |
| Vertical (approach) clearance | Finger length below the grip plane; tray wall height; stack neighbors |
| Pitch between parts | Adjacent-part spacing must exceed the finger thickness plus clearance on each side |
| Retract path | Free path for lifting the part out of the nest without dragging |
| Gripper body clearance | Body, cables, and sensors against tray walls and fixtures |

A basic pitch check for a row of parts gripped by fingers of thickness $t_f$:

$$p \ge w_{part} + 2\,(t_f + c_{open})$$

where $p$ is center-to-center spacing, $w_{part}$ is the part width along the pitch direction, and $c_{open}$ is the per-side opening clearance. When pitch is tight, use narrow fingers, grip from the top or by internal features, or pick from a different orientation.

**Example**

Part width 30 mm, finger thickness 4 mm, opening clearance 1.5 mm per side:

$$p \ge 30 + 2(4 + 1.5) = 41\ \text{mm}$$

**Output**

Adjacent parts must be at least 41 mm apart center-to-center for an external grip along that direction. If the tray pitch is 35 mm, a top grip, vacuum pick, or nest cut-outs for fingers are needed.

### Nest and Pocket Design

- **Pocket clearance** is the gap between the part and the pocket wall. Larger clearance eases loading but increases presentation error.
- **Lead-in on pocket walls** (chamfers) guides parts during loading and reduces jamming.
- **Finger relief cut-outs** in the pocket give the fingers access to grip surfaces near the base of the part.
- **Part-lift features** (a pocket with a slot or ejector) raise the part to expose grip surfaces.
- **Datum orientation** in the nest should match the gripper's datum so that a datum-jaw gripper contacts a consistent reference.

Presentation error from pocket clearance per axis:

$$e_{pocket} = \pm \frac{C_{pocket}}{2}$$

where $C_{pocket}$ is total diametral or width clearance between pocket and part (assuming the part can rest anywhere within the pocket).

### Fixture Interaction at Placement

#### Locating schemes

The 3-2-1 scheme constrains six degrees of freedom with minimum contacts, so the part is neither loose nor overconstrained. A gripper delivering a part to such a fixture must:

- Place the part with enough accuracy that locators engage (within the fixture's capture geometry).
- Allow the part to seat against locators (the gripper must not hold it rigidly off-datum).
- Release without dragging the part off its datums.

#### Fighting constraints

When a rigid gripper holds a part and the part is simultaneously forced into a rigid fixture, the two locating systems disagree by the error $\delta$, and internal force builds up:

$$F = k_{eff}\,\delta, \qquad \frac{1}{k_{eff}} = \frac{1}{k_{gripper}} + \frac{1}{k_{fixture}}$$

Consequences include part deformation, gripper wear, fixture damage, and inconsistent seating.

Mitigations:

| Mitigation | Description |
| --- | --- |
| Release-then-clamp | Gripper opens (partially or fully) after the part touches locators, then the fixture clamps |
| Clamp-then-release | Fixture clamps first, the gripper releases after fixture force has taken over |
| Gripper compliance | Floating fingers, soft pads, or compliance mounts absorb the difference |
| Force-limited closing | Electric gripper current limit or pneumatic pressure reduction during seating |
| Fixture compliance | Spring-loaded locators or floating clamps |
| Coordinated sequencing | Controller interlocks enforce order: place, seat, clamp, release |

**Key Points**

- Sequencing matters as much as mechanics: the order of gripper release and fixture clamp determines which system defines the final position.
- After release, the fixture (not the gripper) should define part pose; verify that the release motion does not push or drag the part.

### Release Behavior

Release can disturb the part in several ways:

| Effect | Cause | Mitigation |
| --- | --- | --- |
| Part shifts on release | Jaw opens asymmetrically; one finger drags while opening | Symmetric release; open a small amount first; use a datum-side finger that stays at the reference |
| Part lifted off datum | Adhesion (oil, elastomer pad tack) or friction with a retreating finger | Slower initial retract, pad materials with low tack, ejector or hold-down |
| Part tilts | Finger releases unevenly on tall parts | Sequential release from the top, guide features |
| Part drops before seating | Release above the fixture surface | Verify height; use a controlled placement force |
| Vacuum residue holds part | Slow vacuum decay | Blow-off pulse, vacuum break valve |

### Datum Alignment and Reference Transfer

The reference datum for the gripper and the fixture should be consistent so that positioning errors do not accumulate across handoffs. Considerations:

1. Identify the **functional datum** of the part (the feature that matters for downstream accuracy).
2. Choose gripping surfaces and locating features that relate to that datum through a short, low-variation dimensional chain.
3. Avoid gripping on cast or forged surfaces if the downstream operation needs precise location relative to machined features.
4. Where several handoffs occur (feeder to gripper to fixture to second gripper), track the error accumulation:

$$e_{chain} = \sqrt{\sum_{j=1}^{N} e_j^2}$$

[Inference: assumes independent handoff errors; systematic offsets add directly.]

### Vision-Guided Presentation

When presentation is uncontrolled, vision provides pose measurements. Integration issues:

- **Hand-eye calibration:** The transform between the camera frame and the robot frame introduces systematic error.
- **Latency:** For moving conveyors, position must be extrapolated using encoder data:

$$x_{pick}(t) = x_{detect} + v_{conv}\,(t - t_{detect})$$

- **Pose uncertainty:** Report confidence; the gripper's capture range must exceed the vision uncertainty.
- **Grasp planning:** Choose a grasp that is reachable, collision-free relative to neighbors and walls, and robust to residual error.
- **Verification:** After the grasp, closing width or a wrist force reading can confirm the part is correct and correctly gripped.

```python
import numpy as np

def conveyor_pick_pose(x_detect, y_detect, v_conv, t_detect, t_now, t_latency=0.0):
    """Predict pick position on a linear conveyor moving along +x.

    x_detect, y_detect: detected part position (m) in robot base frame
    v_conv: conveyor speed (m/s)
    t_detect: detection timestamp (s)
    t_now: current time (s)
    t_latency: additional pipeline latency (s) not captured in timestamps
    """
    dt = (t_now - t_detect) + t_latency
    return np.array([x_detect + v_conv * dt, y_detect])

pose = conveyor_pick_pose(0.40, 0.10, v_conv=0.25, t_detect=10.00, t_now=10.30, t_latency=0.05)
print(np.round(pose, 4))
```

**Output**

```plaintext
[0.4875 0.1   ]
```

The part has advanced $0.25 \times 0.35 = 0.0875$ m since detection. Timing errors convert directly into position error: a 20 ms timing uncertainty at 0.25 m/s corresponds to 5 mm.

### Sequence of a Pick-Transfer-Place Cycle

```mermaid
sequenceDiagram
    participant R as Robot
    participant G as Gripper
    participant P as Presentation
    participant F as Fixture
    R->>P: Move to pre-pick pose above part
    R->>G: Open to approach width
    R->>P: Descend to pick pose
    G->>P: Close (position or force target)
    G-->>R: Report closed width and part presence
    R->>P: Retract along clear path
    R->>F: Move to pre-place pose
    R->>F: Descend to seating height
    F-->>R: Locators engaged (sensor or force threshold)
    alt Clamp-then-release
        F->>F: Clamp part
        G->>F: Open and release
    else Release-then-clamp
        G->>F: Partially open
        F->>F: Clamp part
        G->>F: Fully open
    end
    R->>F: Retract along clear path
    F-->>R: Verify part seated
```

### Sensing and Verification

| Check | Method | Purpose |
| --- | --- | --- |
| Part present at pick | Presence sensor, vision, or gripper closed-width window | Avoid empty picks |
| Correct part | Closed width, weight (F/T sensor), vision | Prevent mixing variants |
| Grasp quality | Force or current reading, slip detection | Detect poor grasps before transfer |
| Fixture seated | Contact sensor, air-gap sensor, force reading | Confirm placement before release |
| Part left in fixture | Post-release presence check | Detect part carried away on retract |
| Fixture clear for next part | Presence sensor | Avoid double loading |

Acceptance-window logic for verifying that closed width matches the expected part:

```python
def check_grip(width_mm, nominal_mm, tol_mm, empty_width_mm, eps_mm=0.2):
    if width_mm <= empty_width_mm + eps_mm:
        return "EMPTY"
    if abs(width_mm - nominal_mm) <= tol_mm:
        return "OK"
    return "OUT_OF_TOLERANCE"

print(check_grip(49.8, 50.0, 0.5, 2.0))
print(check_grip(2.1, 50.0, 0.5, 2.0))
print(check_grip(52.0, 50.0, 0.5, 2.0))
```

**Output**

```plaintext
OK
EMPTY
OUT_OF_TOLERANCE
```

### Gripper and Fixture Co-Design

Design decisions that should be made together:

| Decision | Gripper side | Fixture or presentation side |
| --- | --- | --- |
| Grip surface | Which faces the fingers touch | Which faces the locators use; keep them different where possible |
| Finger access | Finger thickness and shape | Cut-outs, slots, or open sides for finger entry |
| Approach direction | Top, side, or internal | Fixture walls and clamps must not block the path |
| Location strategy | Centering or datum jaw | Locators and lead-in geometry |
| Release strategy | Open width and sequence | Clamp timing and hold-down |
| Error budget | Capture range | Presentation accuracy and fixture capture range |
| Cycle time | Open and close time, travel | Clamp time, indexing time |

Rules of thumb (design guidance, not universal limits):

1. Grip on surfaces that are not needed as locating surfaces in the fixture.
2. Give the fixture a **capture geometry** (chamfers, tapered pins) larger than the gripper's expected placement error.
3. Keep clamps and locators clear of the fingers' approach and retract envelope.
4. Avoid needing the gripper to position the part more accurately than its own repeatability plus compliance allows; let the fixture do the final locating.

### Worked Example: Machined Housing Loaded into a Fixture

A cell loads aluminum housings (80 mm × 60 mm × 40 mm, 0.9 kg) from a 4 × 3 tray into a machining fixture with two locating pins and a stop.

1. **Presentation:** Tray pockets have 1.0 mm total clearance per axis, so $e_{pocket} = \pm 0.5$ mm. Robot repeatability ±0.05 mm.
2. **Pick error:** $e_{pick} = \sqrt{0.5^2 + 0.05^2} = 0.503$ mm; with 0.1 mm systematic offset, total 0.60 mm.
3. **Gripper:** A parallel two-jaw gripper with chamfered finger tips (1.5 mm lead-in) and a total stroke of 10 mm holds the 60 mm faces externally; tray pockets have finger relief slots on the two gripped sides.
4. **Placement:** Fixture pins have 3 mm tapered lead-ins, exceeding the estimated placement error of about 0.7 mm (0.6 mm pick error plus 0.1 mm gripper centering error).
5. **Sequencing:** The gripper lowers the housing until a contact sensor confirms seating, opens 0.5 mm (partial release) so the part is free to settle on the pins, then the fixture clamps, then the gripper opens fully and retracts.
6. **Verification:** A presence sensor confirms the part is seated and the gripper retracts empty.

**Output**

The tray sets the coarse position, the gripper's lead-in absorbs pick error, and the fixture's tapered pins provide final location. No component is asked to be more accurate than it can be.

### Common Failure Modes

| Failure | Cause | Mitigation |
| --- | --- | --- |
| Collision with neighbors on pick | Tight pitch, missing finger relief | Narrow fingers, relief slots, top or internal grip |
| Missed pick or empty grasp | Presentation error exceeds capture range | Improve presentation, add vision, widen lead-in |
| Part shifts when the gripper closes | Part sits on high-friction surface and is centered by the gripper | Low-friction support, lift part, datum jaw |
| Part will not seat in fixture | Placement error larger than fixture capture range | Larger lead-in, compliance, vision-guided placement |
| Fixture or part damage | Gripper and fixture both constrain rigidly | Sequence release and clamp, add compliance, force limit |
| Part pulled out of fixture on retract | Friction or pad tack | Release fully before retract, slower initial retract, hold-down |
| Conveyor pick offset | Latency or encoder scaling error | Calibrate timing, verify encoder synchronization |
| Wrong part orientation | Presentation allows flipped poses | Poka-yoke features, vision orientation check |
| Cycle time loss | Full-stroke open, excessive settle time | Minimum safe opening, tuned sequence |

### Design Checklist

1. Define pick and place accuracy requirements for the process.
2. Characterize presentation error (pocket clearance, feeder repeatability, vision uncertainty) by measurement.
3. Compute pick error and compare against gripper capture range.
4. Verify access clearance, pitch, and approach and retract paths.
5. Choose grip surfaces that do not conflict with fixture locators.
6. Identify which system (gripper or fixture) defines the final position and design the other to be compliant or to release.
7. Define the sequence of seat, clamp, and release and implement interlocks.
8. Add sensing for part presence, seating, and post-release verification.
9. Validate with parts at tolerance extremes and with worst-case presentation error.

### Conclusion

Part presentation and fixturing determine the difficulty of the grasping problem: presentation sets the pick error the gripper must absorb, and the fixture sets the accuracy and constraint conditions at placement. Good systems divide the error budget deliberately, giving the gripper enough capture range and compliance for acquisition, and giving the fixture geometry and locators for final location. Conflicts arise when both try to locate the part rigidly at once, so sequencing, compliance, and release strategy must be designed explicitly. Clearances, accuracies, and stiffness values vary by hardware and setup, so verify with measurement and testing under worst-case conditions.

**Related Topics**

- Fixture design principles and the 3-2-1 locating scheme
- Vision-guided robot picking and hand-eye calibration
- Conveyor tracking and encoder synchronization
- Tray, nest, and pallet design for robotic handling
- Bin picking and grasp planning
- Peg-in-hole insertion and remote center compliance
- Release strategies and vacuum break control
- Poka-yoke and error-proofing in robotic cells
- Tolerance stack-up and error-budget analysis