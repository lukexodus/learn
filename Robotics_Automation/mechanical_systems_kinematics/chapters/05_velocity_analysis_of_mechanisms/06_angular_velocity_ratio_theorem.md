## Angular Velocity Ratio Theorem

### Overview

The **angular velocity ratio theorem** states that the ratio of angular velocities between two rigid bodies in planar motion is inversely proportional to the distances from their common instantaneous center to each body's respective fixed center of rotation (or, more generally, to the segments defined along the line of the three relevant instant centers). This theorem is the direct computational foundation of the instantaneous center method's application to velocity ratio determination, and it underlies the standard "law of gearing" analysis used for gear trains, cam mechanisms, and any pair of bodies in rolling or pivoting contact.

---

### Statement of the Theorem

For two rigid bodies, 2 and 4, each rotating about their own fixed centers ($O_2$ and $O_4$ respectively, relative to the ground link 1), with $I_{24}$ denoting their mutual instantaneous center (found via Kennedy's theorem if not a primary/joint-based instant center), the theorem states:

$$\frac{\omega_2}{\omega_4} = \frac{O_4\,I_{24}}{O_2\,I_{24}}$$

**Key Points**

- [Confirmed] The ratio is **inverted** relative to the distance ratio: the body whose fixed center is **closer** to the common instant center $I_{24}$ has the **larger** angular velocity, and vice versa — this inverse relationship is the essential content of the theorem, not merely a restatement that a ratio exists.
- [Confirmed] The theorem follows directly from the requirement that point $I_{24}$, being the instant center of relative motion between bodies 2 and 4, must have the **same absolute velocity magnitude** whether computed as a point rotating with body 2 about $O_2$, or as a point rotating with body 4 about $O_4$ — equating $\omega_2 \cdot (O_2I_{24}) = \omega_4 \cdot (O_4I_{24})$ and rearranging directly produces the stated ratio.

---

### Derivation from First Principles

Consider the instant center $I_{24}$ as a physical point momentarily coincident on both body 2 and body 4. Viewed as a point on body 2 (rotating about fixed center $O_2$ at angular velocity $\omega_2$), its velocity magnitude is:

$$v_{I_{24}} = \omega_2 \cdot (O_2\,I_{24})$$

Viewed as a point on body 4 (rotating about fixed center $O_4$ at angular velocity $\omega_4$), its velocity magnitude is:

$$v_{I_{24}} = \omega_4 \cdot (O_4\,I_{24})$$

**Key Points**

- [Confirmed] Since $I_{24}$ is by definition a single physical point with a single, unambiguous velocity value at this instant (it is the instant center of *relative* motion between the two bodies, meaning the two bodies have matching velocity at that point, not that the point has zero velocity in an absolute sense — zero relative velocity between the two bodies at that point, not necessarily zero absolute velocity, unless $I_{24}$ also happens to coincide with a fixed pivot), these two expressions for $v_{I_{24}}$ must be equal:

$$\omega_2 \cdot (O_2\,I_{24}) = \omega_4 \cdot (O_4\,I_{24})$$

Rearranging directly gives the angular velocity ratio theorem stated above.

```mermaid
flowchart TD
    A["Instant center I24 shared by bodies 2 and 4"] --> B["Viewed via body 2: v = omega2 * (O2 to I24)"]
    A --> C["Viewed via body 4: v = omega4 * (O4 to I24)"]
    B --> D["Both expressions equal same physical velocity at I24"]
    C --> D
    D --> E["omega2 / omega4 = (O4 to I24) / (O2 to I24)"]
```

---

### Application to Gear Trains: The Pitch Point

For two gears in mesh, the **pitch point** — the point of tangency between the two pitch circles — is precisely the instant center of relative motion between the two gears (assuming ideal, no-slip rolling contact between the pitch circles, which is the defining kinematic condition of proper gear tooth action).

**Key Points**

- [Confirmed] Applying the angular velocity ratio theorem directly to the pitch point recovers the standard **gear velocity ratio** relationship: since the distances from each gear's center to the pitch point are simply the pitch circle radii $r_1$ and $r_2$,

$$\frac{\omega_1}{\omega_2} = \frac{r_2}{r_1} = \frac{N_2}{N_1}$$

(the last equality following because pitch circle radius is directly proportional to tooth count for gears of a given diametral pitch/module).

- [Confirmed] This demonstrates that the standard gear ratio formula — often introduced as an independent rule in gear design — is in fact a direct special case of the general angular velocity ratio theorem, applied to the specific instant center that happens to be the pitch point for meshing gears.

---

### Application to Four-Bar Linkages

For a four-bar linkage, applying the theorem to the secondary instant center $I_{24}$ (crank relative to rocker, located via Kennedy's theorem — see the instantaneous center of velocity method for the full construction):

$$\frac{\omega_2}{\omega_4} = \frac{O_4\,I_{24}}{O_2\,I_{24}} = \frac{I_{14}\,I_{24}}{I_{12}\,I_{24}}$$

**Key Points**

- [Confirmed] Here $O_2 = I_{12}$ and $O_4 = I_{14}$ (the fixed ground pivots are themselves the primary instant centers relating each link to the ground), so the theorem's general statement directly reproduces the velocity ratio expression already used in the instantaneous center of velocity method for four-bar linkage analysis — confirming that the earlier four-bar velocity ratio formula presented there is precisely an application of this more general theorem.
- [Confirmed] Because $I_{24}$'s location changes continuously as the four-bar linkage moves through its cycle (unlike the fixed pitch point of a gear pair, which has fixed geometry), the velocity ratio for a four-bar linkage is correspondingly **variable** throughout the motion cycle, in direct contrast to the constant velocity ratio of a gear pair.

---

### Sign Convention: Same or Opposite Rotational Sense

**Key Points**

- [Confirmed] Whether the two angular velocities $\omega_2$ and $\omega_4$ rotate in the **same** or **opposite** direction depends on whether the instant center $I_{24}$ lies **between** the two fixed centers $O_2$ and $O_4$, or **outside** the segment joining them.
- If $I_{24}$ lies **between** $O_2$ and $O_4$ (as is typical for external gear meshing, where the pitch point lies on the line connecting the two gear centers, between them), the two bodies rotate in **opposite** senses (one clockwise, one counterclockwise) — matching the familiar observation that two externally meshing gears rotate in opposite directions.
- If $I_{24}$ lies **outside** the segment $O_2O_4$ (as occurs for internal gear meshing, or for certain four-bar linkage configurations), the two bodies rotate in the **same** sense.

```mermaid
flowchart TD
    A["Locate instant center I24 relative to fixed centers O2 and O4"] --> B{"I24 between O2 and O4?"}
    B -->|Yes| C["Bodies rotate in opposite senses - e.g. external gear mesh"]
    B -->|No, I24 outside segment| D["Bodies rotate in same sense - e.g. internal gear mesh"]
```

---

### Angular Velocity Ratio Theorem Compared to Related Concepts

| Related Concept | Relationship to the Angular Velocity Ratio Theorem |
| --- | --- |
| Kennedy-Aronhold theorem | Provides the construction method for locating $I_{24}$ itself; the angular velocity ratio theorem then uses that located point to compute the actual velocity ratio value |
| Gear velocity ratio (tooth-count formula) | A specific, constant-geometry special case of this general theorem, applied at the fixed pitch point of two meshing gears |
| Velocity ratio and mechanical advantage | The angular velocity ratio theorem provides the specific method for *computing* velocity ratio in linkage mechanisms; mechanical advantage then follows as its reciprocal under the ideal, lossless-mechanism assumption |
| Instantaneous center of velocity method | The angular velocity ratio theorem is the specific quantitative payoff of having located the relevant instant centers via that broader method |

**Key Points**

- [Confirmed] This theorem represents the point at which the purely geometric instant-center construction (Kennedy's theorem) is converted into a specific, numerically useful **velocity ratio value** — Kennedy's theorem alone only establishes *where* the relevant instant centers are located; the angular velocity ratio theorem is what extracts a quantitative angular velocity relationship from that geometric information.
- [Inference] Because this theorem applies identically to gear pairs, cam-follower pitch curves (under a rolling-contact assumption), and linkage secondary instant centers, it is often presented in mechanism-design curricula as a single unifying principle connecting what might otherwise appear to be three separate analysis techniques (gear ratio formulas, cam velocity analysis, and linkage instant-center analysis) — though the specific pedagogical framing and terminology used varies across textbooks and institutions.

**Related Topics**

- The Kennedy Aronhold theorem
- The instantaneous center of velocity method
- Velocity ratio and mechanical advantage
- Gear tooth contact and the pitch point as an instant center
- Internal versus external gear meshing
- Analytical velocity analysis by differentiation