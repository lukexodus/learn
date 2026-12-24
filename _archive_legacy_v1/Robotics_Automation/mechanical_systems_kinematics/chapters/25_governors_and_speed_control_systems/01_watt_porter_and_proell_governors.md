## Watt, Porter, and Proell Governors


### Overview

Watt, Porter, and Proell governors are centrifugal (fly-ball) governors used to regulate engine speed by sensing rotational speed through the radial displacement of rotating balls and feeding that displacement back to control the fuel or steam supply. They form a progressive family: the Watt governor is the simplest, purely gravity-loaded configuration; the Porter governor adds a central dead load to increase sensitivity and controlling force at practical speeds; and the Proell governor modifies the arm geometry to further amplify the height change for a given speed change, improving sensitivity without excessive height.

### Common Operating Principle

**Key Points**

- All three governors consist of two rotating balls (flyballs) attached to arms that pivot from a rotating spindle driven by the engine (usually through gearing from the crankshaft).
- As engine speed increases, the balls fly outward due to increased centrifugal force, raising a central sleeve on the spindle; as speed decreases, the balls fall inward under gravity (and any additional loading), lowering the sleeve.
- This sleeve motion is mechanically linked to the engine's fuel or steam control valve, so that an increase in speed **reduces** fuel/steam supply (correcting the overspeed) and a decrease in speed **increases** supply (correcting the underspeed) — this is the fundamental negative-feedback control action common to all centrifugal governors.
- The relationship between engine speed $N$ (or angular velocity $\omega$) and the governor's **height** $h$ (the vertical distance from the ball's plane to the point of suspension/pivot, along the spindle axis) is the key design relationship distinguishing the three types.

### Watt Governor

**Key Points**

- The simplest configuration: two balls, each of mass $m$, suspended by arms of length $l$ pivoted directly from a point on the spindle axis, with **no additional central load** on the sleeve — only the weight of the balls themselves and the arms provide the restoring force.
- For the Watt governor, neglecting the mass of the arms, the governing equation of motion balances centrifugal force, ball weight, and arm tension, yielding the classic relation:



  $$h = \frac{g}{\omega^2}$$

  where $h$ is the height (vertical distance from the ball centre to the pivot) and $\omega$ is the angular velocity of the spindle.
- **Key limitation**: because $h \propto 1/\omega^2$, at the **high speeds** typical of practical engines, the corresponding height $h$ becomes impractically small (the balls sit very close to the pivot, and the sleeve barely moves for a given change in speed), making the Watt governor **too sensitive to be practical at ordinary engine operating speeds** and suited mainly to educational/illustrative use or very low-speed applications.

### Porter Governor

**Key Points**

- The Porter governor modifies the Watt configuration by adding a **central dead load** $W$ (typically borne by the sleeve, connected via extended lower arms) to the ball arms, increasing the total gravitational restoring force and thereby moving the operating range of $h$ back into a practical size at real engine speeds.
- With the central load $W$ (in addition to ball weight $mg$), and assuming the upper and lower arms both intersect the spindle axis (i.e., no offset), the governing relation becomes:



  $$h = \frac{g}{\omega^2}\left(\frac{m+M}{m}\right)$$

  where $M = W/g$ is the mass equivalent of the central dead load (some texts use $q = M/m$ as a dimensionless load ratio), and the factor $\left(\dfrac{m+M}{m}\right)$ accounts for how the central load, transmitted through the lower arms, adds effectively to the gravitational restoring force experienced by the balls.
- **[Inference]** When the upper and lower arms are not equal in length, or when they do not both intersect the spindle axis at a common point, an additional geometric correction factor (commonly involving the ratio of upper to lower arm lengths and any offset) modifies this basic relation — the exact form depends on the specific arm geometry adopted, so the appropriate variant of the Porter governor equation should be selected based on the actual linkage configuration being analyzed.
- By adding the central load $M$, the Porter governor achieves a **practical height $h$** at ordinary engine speeds, making it far more suitable for real engine speed regulation than the unloaded Watt configuration — this was the historical motivation for its development.

### Proell Governor

**Key Points**

- The Proell governor uses the **same fundamental loaded (Porter-type) configuration** — central dead load, two balls, upper and lower arms — but modifies the geometry by extending the **ball arms upward and outward** from an point on the lower arm extension (rather than pivoting the ball arm directly from the same point as the upper suspension arm), so that the balls are mounted on separate short auxiliary arms attached at an angle to the main upper/lower arm linkage.
- This modified geometry means that a small change in governor height $h$ (and hence sleeve position) produces a **larger radial displacement** of the balls (and correspondingly a more amplified centrifugal force response) compared to an equivalent Porter governor at the same height and speed — the Proell configuration effectively provides **greater sensitivity** for a given sleeve travel.
- The governing height relation for the Proell governor takes a modified form incorporating the specific arm geometry (the angle and length of the auxiliary ball-carrying arm relative to the main upper arm), commonly expressed as:



  $$h = \frac{g}{\omega^2}\left(\frac{m+M}{m}\right)\left(\frac{FD}{FC}\right)$$

  where $F$ is the point on the extended lower arm from which the ball's auxiliary arm pivots, $D$ is the ball's position, and $C$ is the point where the instantaneous center of the ball's arm motion intersects the spindle axis — the ratio $FD/FC$ captures the specific geometric amplification introduced by the offset ball-arm mounting.
- **[Unverified]** The precise geometric ratio term in the Proell governor equation depends on the exact linkage configuration (specific arm lengths, pivot point locations, and angles) used in a given design, and the general form given above should be adapted to the specific governor's actual geometry using force/moment analysis of that particular linkage rather than applied as a fixed universal formula.

### Comparison Summary

| Governor | Loading | Height Relation | Practical Speed Suitability |
| --- | --- | --- | --- |
| **Watt** | Ball weight only (no central load) | $h = g/\omega^2$ | Impractically small $h$ at ordinary engine speeds; mainly illustrative |
| **Porter** | Ball weight + central dead load $M$ | $h = (g/\omega^2)\left(\dfrac{m+M}{m}\right)$ | Practical $h$ at real engine speeds; historically widely used |
| **Proell** | Ball weight + central dead load $M$, with offset ball-arm geometry | $h = (g/\omega^2)\left(\dfrac{m+M}{m}\right)\left(\dfrac{FD}{FC}\right)$ | Practical $h$ with enhanced sensitivity due to geometric amplification |

### Worked Example (Watt vs. Porter Comparison)

**Example**

An engine's governor spindle rotates at $N = 90$ rpm.

**Step 1 — Angular velocity:**

$$\omega = \frac{2\pi \times 90}{60} = 9.425 \text{ rad/s}$$

**Step 2 — Watt governor height:**

$$h_{Watt} = \frac{g}{\omega^2} = \frac{9.81}{(9.425)^2} = \frac{9.81}{88.83} \approx 0.1104 \text{ m}$$

**Step 3 — Porter governor height**, assuming ball mass $m = 4$ kg, central dead load $M = 20$ kg (equivalent mass):

$$h_{Porter} = \frac{g}{\omega^2}\left(\frac{m+M}{m}\right) = 0.1104 \times \left(\frac{4+20}{4}\right) = 0.1104 \times 6 \approx 0.6624 \text{ m}$$

**Output**

At this modest speed of 90 rpm, the unloaded Watt governor already gives a workable height of about 11 cm, but at typical higher engine speeds this value would shrink rapidly (since $h \propto 1/\omega^2$); adding a 20 kg central dead load in the Porter configuration increases the effective height sixfold to about 66.2 cm at the same speed — illustrating directly how the added dead load restores a practical, measurable operating height, and by extension a workable sleeve travel, that would otherwise be too small to reliably control the fuel/steam valve linkage in the unloaded Watt case.

### Governor Configurations Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300">
<text x="120" y="20" font-size="14" font-weight="bold">Watt, Porter, Proell Governor Layouts (svg_diagram)</text>

<line x1="90" y1="50" x2="90" y2="90" stroke="black" stroke-width="2" />
<line x1="90" y1="90" x2="50" y2="150" stroke="#1f77b4" stroke-width="2" />
<line x1="90" y1="90" x2="130" y2="150" stroke="#1f77b4" stroke-width="2" />
<circle cx="50" cy="150" r="8" fill="#1f77b4" />
<circle cx="130" cy="150" r="8" fill="#1f77b4" />
<text x="55" y="185" font-size="10">Watt (no central load)</text>

<line x1="280" y1="50" x2="280" y2="90" stroke="black" stroke-width="2" />
<line x1="280" y1="90" x2="240" y2="150" stroke="#ff7f0e" stroke-width="2" />
<line x1="280" y1="90" x2="320" y2="150" stroke="#ff7f0e" stroke-width="2" />
<circle cx="240" cy="150" r="8" fill="#ff7f0e" />
<circle cx="320" cy="150" r="8" fill="#ff7f0e" />
<line x1="240" y1="150" x2="280" y2="210" stroke="#ff7f0e" stroke-width="2" />
<line x1="320" y1="150" x2="280" y2="210" stroke="#ff7f0e" stroke-width="2" />
<rect x="270" y="210" width="20" height="18" fill="#999" />
<text x="245" y="245" font-size="10">Porter (central dead load)</text>

<line x1="460" y1="50" x2="460" y2="90" stroke="black" stroke-width="2" />
<line x1="460" y1="90" x2="420" y2="150" stroke="#2ca02c" stroke-width="2" />
<line x1="460" y1="90" x2="500" y2="150" stroke="#2ca02c" stroke-width="2" />
<line x1="420" y1="150" x2="460" y2="210" stroke="#2ca02c" stroke-width="2" />
<line x1="500" y1="150" x2="460" y2="210" stroke="#2ca02c" stroke-width="2" />
<rect x="450" y="210" width="20" height="18" fill="#999" />
<line x1="420" y1="150" x2="400" y2="110" stroke="#d62728" stroke-width="2" />
<line x1="500" y1="150" x2="520" y2="110" stroke="#d62728" stroke-width="2" />
<circle cx="400" cy="110" r="8" fill="#d62728" />
<circle cx="520" cy="110" r="8" fill="#d62728" />
<text x="420" y="245" font-size="10">Proell (offset ball arms)</text>
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Determine governor type: Watt, Porter, or Proell] --> B{Central dead load present?}
    B -->|No: Watt| C[Apply h = g / omega^2]
    B -->|Yes: Porter or Proell| D[Determine mass ratio m+M over m]
    D --> E{Offset ball-arm geometry present?}
    E -->|No: Porter| F[Apply h = g/omega^2 times m+M over m]
    E -->|Yes: Proell| G[Apply h = g/omega^2 times m+M over m times FD/FC geometric ratio]
    C --> H[Evaluate resulting height h at operating speed]
    F --> H
    G --> H
    H --> I{h practical for real sleeve travel and linkage?}
    I -->|No| J[Consider adding or increasing central dead load, or Proell-type geometry]
    I -->|Yes| K[Governor configuration accepted]
```

### Practical Considerations

- **[Inference]** The historical progression from Watt to Porter to Proell reflects an ongoing effort to achieve practical governor sensitivity at the increasingly higher operating speeds of successive generations of steam engines, since the basic Watt relation's $1/\omega^2$ dependence becomes increasingly impractical as engine speed rises — the added central load (Porter) and further geometric amplification (Proell) can both be understood as responses to this same underlying scaling problem.
- All three governors, being purely centrifugal (dependent only on speed, not on load), inherently allow the controlled variable (fuel/steam supply) to settle at a **slightly different** speed for each different load condition — this residual "governor effect" characteristic is a fundamental property of this whole a family of speed-only, non-isochronous governors, distinguishing them from theoretically isochronous (constant-speed-regardless-of-load) designs.
- **[Unverified]** The specific geometric ratio term used in the Proell governor equation depends heavily on the exact linkage design (arm lengths and mounting angles) of the specific governor being analyzed, and a definitive numerical value should be derived from that governor's actual geometry rather than applied generically.
- Choice among Watt, Porter, and Proell types for a specific historical or modern application depends on required sensitivity, available physical envelope (height/space for the mechanism), and the specific operating speed range — the three represent different points along a spectrum of increasing practical sensitivity and mechanical complexity rather than strictly superior/inferior alternatives in all respects.

### Next Steps

- Sensitivity of governors and the coefficient of insensitiveness
- Hartnell and other spring-controlled governors
- Isochronous governors and stability considerations
- Governor effort and power
- Controlling force diagrams and governor stability analysis