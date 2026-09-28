## Gruebler and Kutzbach Mobility Criteria

### Overview

The **Gruebler and Kutzbach mobility criteria** are algebraic formulas used to compute the **degrees of freedom (DOF)**, or **mobility** ($M$), of a kinematic chain — the number of independent input motions required to fully define the position of every link in the chain. These criteria are the primary analytical tool for determining, before any detailed kinematic analysis, whether a mechanism is a **mechanism** (movable, $M \geq 1$), a **structure** (rigid, $M = 0$), or **overconstrained/statically indeterminate** ($M < 0$).

The formulas are named after **Martin Grübler** (who derived the planar case) and **Franz Kutzbach** (who extended it to spatial mechanisms and generalized the joint-DOF treatment).

---

### Grübler's Criterion (Planar Mechanisms, Lower Pairs Only)

Grübler's original formulation applies to planar mechanisms in which **all joints are 1-DOF lower pairs** (revolute or prismatic):

$$M = 3(n-1) - 2j$$

where:

- $n$ = total number of links (including the fixed/ground link)
- $j$ = number of 1-DOF joints (revolute or prismatic pairs)
- The factor 3 reflects that each link in planar motion has 3 DOF ($x$, $y$, $\theta$) before constraint; $(n-1)$ excludes the ground link since it contributes zero DOF by definition
- The factor 2 reflects that each 1-DOF planar lower pair removes 2 of the 3 planar DOF between the two links it connects

**Worked Example: Four-Bar Linkage**

$n = 4$ (ground + 3 moving links), $j = 4$ (four revolute joints):

$$M = 3(4-1) - 2(4) = 9 - 8 = 1$$

Result: 1 DOF — confirming the four-bar linkage requires exactly one input (e.g., rotating the crank) to fully determine the configuration of all links.

---

### Kutzbach's Criterion (Planar Mechanisms, Generalized for Higher Pairs)

Kutzbach extended Grübler's equation to explicitly separate **1-DOF joints** from **2-DOF joints** (higher pairs such as cam-follower or gear-tooth contact):

$$M = 3(n-1) - 2j_1 - j_2$$

where:

- $j_1$ = number of 1-DOF joints (lower pairs: revolute, prismatic, screw)
- $j_2$ = number of 2-DOF joints (higher pairs: cam-follower point contact, gear tooth contact)

**Key Points**

- [Confirmed] Kutzbach's equation reduces to Grübler's equation exactly when $j_2 = 0$ (i.e., a mechanism composed entirely of lower pairs) — Grübler's formula is a special case of Kutzbach's more general one.
- A 2-DOF joint removes only 1 constraint (out of the 3 planar DOF between two links), compared to the 2 constraints removed by a 1-DOF joint — this is why $j_2$ carries a coefficient of 1 rather than 2 in the formula.

**Worked Example: Cam-Follower Mechanism**

Consider a mechanism with $n = 3$ links (ground, cam, follower), $j_1 = 1$ (revolute joint mounting the cam to ground), $j_2 = 1$ (cam-follower point contact):

$$M = 3(3-1) - 2(1) - 1(1) = 6 - 2 - 1 = 3$$

[Inference] A raw DOF count of 3 for a basic cam-follower pair typically indicates the presence of an idle/redundant DOF (e.g., the follower's own spin about its contact point, if it is a roller) rather than 3 genuinely useful output motions; identifying and excluding such idle freedoms is a standard follow-up step after applying the formula, though which DOF are "idle" depends on the specific mechanism geometry.

```mermaid
flowchart TD
    A["Kutzbach Equation: M = 3(n-1) - 2j1 - j2"] --> B[Count links n]
    A --> C[Count 1-DOF joints j1]
    A --> D[Count 2-DOF joints j2]
    B --> E[Compute M]
    C --> E
    D --> E
    E --> F{M value}
    F -->|M greater than 0| G[Mechanism - movable]
    F -->|M equals 0| H[Structure - rigid, statically determinate]
    F -->|M less than 0| I[Overconstrained structure - statically indeterminate]
```

---

### Spatial (3D) Generalization

For spatial mechanisms, each unconstrained rigid body has 6 DOF (3 translations + 3 rotations), so the generalized spatial mobility equation is:

$$M = 6(n-1) - \sum_{i=1}^{j} c_i = 6(n-1) - \sum_{i=1}^{j}(6 - f_i)$$

where $f_i$ is the number of DOF permitted by joint $i$ (1 for revolute/prismatic/screw, 2 for cylindrical, 3 for spherical/planar, etc.), and $c_i = 6 - f_i$ is the number of constraints that joint imposes.

**Example: Spatial Mechanism with Mixed Joint Types**

Consider a spatial chain with $n = 4$ links connected by 2 revolute joints ($f=1$ each) and 1 spherical joint ($f=3$):

$$M = 6(4-1) - \left[(6-1) + (6-1) + (6-3)\right] = 18 - [5 + 5 + 3] = 18 - 13 = 5$$

**Key Points**

- [Confirmed] The spatial equation is the fully general form; the planar Grübler/Kutzbach equations are dimensional reductions of it, obtained by replacing 6 DOF-per-link with 3 DOF-per-link (since planar rigid-body motion has only 3 DOF: two translations and one rotation).

---

### Interpreting the Result: $M > 0$, $M = 0$, $M < 0$

| Mobility Result | Classification | Interpretation |
| --- | --- | --- |
| $M \geq 1$ | Mechanism | Chain has $M$ independent input(s); movable with $M$ degrees of freedom |
| $M = 0$ | Structure (statically determinate) | Chain is rigid; no relative motion possible between links; a valid, non-redundant truss/frame |
| $M < 0$ | Overconstrained structure (statically indeterminate) | Chain has more constraints than DOF requires; rigid but with redundant members/joints, common in trusses over-braced beyond minimum stability requirement |

**Key Points**

- [Confirmed] A calculated $M < 0$ does not necessarily mean the structure is physically impossible to build — many real overconstrained structures exist and function correctly (e.g., certain symmetric spatial linkages, some vehicle suspension geometries) — it means the **formula's idealized assumptions** (generic/non-special link geometry) are violated by special geometric relationships (e.g., parallel or intersecting joint axes) that create redundant, rather than conflicting, constraints.
- [Confirmed] This limitation — the formula failing for mechanisms with special geometric conditions — is a well-documented shortcoming of the Grübler/Kutzbach criteria; the classic counterexample is the **Sarrus linkage**, which calculates to $M = -1$ (structure) via the general spatial formula but is physically a working 1-DOF mechanism due to its symmetric, non-generic joint axis arrangement.

---

### Common Pitfalls in Applying the Criteria

**Key Points**

- **Idle (passive) degrees of freedom:** A joint DOF that does not affect the mechanism's overall input-output motion (e.g., a roller follower's free spin about its own axis) still counts toward the raw formula result, but should be identified and subtracted separately for the *effective* mobility relevant to motion transmission.
- **Redundant constraints:** Occur when a joint constraint duplicates a constraint already imposed elsewhere in the loop due to special geometry (e.g., two parallel revolute axes in a spatial loop) — these inflate the constraint count without actually reducing real mobility, causing the raw formula to underpredict $M$.
- **Multiple joints at a single point (coincident joints):** Must be carefully counted as the correct number of *effective* simple joints (e.g., a ternary link connected to two other links at the same physical pivot point is generally still two separate revolute joints for counting purposes, not one).
- **Fixed link selection:** The ground link is arbitrary in an unconstrained kinematic chain (mobility is a chain-topology property, not dependent on which link is chosen as ground) — but once fixed for analysis, all subsequent position/velocity results are relative to that choice of ground.

---

### Comparative Summary Table

| Criterion | Applicability | Formula | Key Assumption |
| --- | --- | --- | --- |
| Grübler | Planar, lower pairs only | $M = 3(n-1) - 2j$ | All joints are 1-DOF |
| Kutzbach (planar) | Planar, mixed pair types | $M = 3(n-1) - 2j_1 - j_2$ | Joints are 1-DOF or 2-DOF |
| Kutzbach-Grübler (spatial) | General spatial mechanisms | $M = 6(n-1) - \sum(6-f_i)$ | Generic (non-special) link geometry; fails for special symmetric cases |

**Related Topics**

- Kinematic chains and closed versus open loops
- Lower pairs and higher pairs
- Classification of kinematic pairs by constraint type
- Overconstrained mechanisms and the Sarrus linkage exception
- Grashof's criterion for four-bar linkage classification
- Idle and redundant degrees of freedom in mechanism synthesis