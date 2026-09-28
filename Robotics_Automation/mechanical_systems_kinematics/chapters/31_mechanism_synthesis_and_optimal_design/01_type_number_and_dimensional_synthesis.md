## Type, Number, and Dimensional Synthesis


### Overview

Mechanism synthesis is the design process of determining a mechanism that produces a prescribed motion, force transmission, or path. It is traditionally decomposed into three sequential stages — type synthesis, number synthesis, and dimensional synthesis — each addressing a progressively more concrete level of design decision, from the abstract category of mechanism through the count of its links and joints down to the specific numerical dimensions that satisfy the design task.

```mermaid
flowchart LR
    A["Design Task /<br/>Motion Requirements"] --> B["Type Synthesis<br/>(what kind of mechanism?)"]
    B --> C["Number Synthesis<br/>(how many links/joints?)"]
    C --> D["Dimensional Synthesis<br/>(what link lengths/angles?)"]
    D --> E["Final Mechanism Design"]
```

### Type Synthesis

**Key Points**

Type synthesis is the selection of the general class or family of mechanism appropriate for a given task, made before any specific link count or dimension is determined — for example, choosing between a four-bar linkage, a cam-follower mechanism, a gear train, or a parallel manipulator architecture, based on the qualitative nature of the required motion (continuous rotation, oscillation, straight-line approximation, intermittent motion, precise path tracing, etc.).

- **Motion type considerations**: whether the task requires pure rotation, translation, general planar motion, or coupled motion; whether continuous or intermittent output is needed (e.g., Geneva mechanisms and ratchet mechanisms for intermittent motion versus four-bar linkages for continuous oscillation).
- **Kinematic pairs available**: revolute (pin), prismatic (sliding), cam, gear, and screw pairs each impose different constraint characteristics and are selected based on required relative motion type and load transmission requirements.
- **Practical/manufacturing constraints**: cost, available manufacturing processes, required precision, and packaging/space constraints often narrow the type choice even before formal kinematic screening.
- Historically, type synthesis relied heavily on catalogs of known mechanism types and designer experience/intuition; more systematic approaches use **graph theory** representations of kinematic chains to enumerate and classify feasible mechanism topologies satisfying a required mobility and joint-type combination.

### Number Synthesis

**Key Points**

Number synthesis (sometimes called "structural synthesis") determines the number of links and the number and type of joints (kinematic pairs) required to achieve a specified overall mobility (degrees of freedom), independent of specific dimensions. This stage is governed principally by mobility criteria.

**Grubler-Kutzbach Criterion**

For a planar mechanism, the degrees of freedom $F$ (mobility) of the assembled mechanism is given by:

$$F = 3(n-1) - 2j_1 - j_2$$

where $n$ is the total number of links (including the fixed/ground link), $j_1$ is the number of single-DOF joints (revolute or prismatic pairs, each removing 2 DOF), and $j_2$ is the number of two-DOF joints (e.g., a pin-in-slot or gear-tooth rolling-sliding contact, each removing only 1 DOF).

For spatial mechanisms, the generalized form is:

$$F = 6(n-1) - \sum_{i=1}^{j} (6 - f_i)$$

where $f_i$ is the number of degrees of freedom permitted by joint $i$ (e.g., $f_i=1$ for a revolute or prismatic joint, $f_i=3$ for a spherical joint), and the sum is taken over all $j$ joints in the mechanism.

**Worked Example**

For a standard planar four-bar linkage: $n = 4$ links (including ground), all four joints are revolute pairs ($j_1 = 4$, $j_2 = 0$):

$$F = 3(4-1) - 2(4) - 0 = 9 - 8 = 1$$

**Output**: $F = 1$ confirms the four-bar linkage has exactly one degree of freedom — a single input (e.g., the crank angle) fully determines the configuration of the entire mechanism, consistent with its standard use as a single-actuator motion-generating linkage.

**Number Synthesis Enumeration**

Given a target mobility $F$ and a chosen set of available joint types, number synthesis enumerates all structurally distinct combinations of link count and joint count/type satisfying the mobility equation, then further filters these using **graph-theoretic isomorphism analysis** to eliminate structurally identical (isomorphic) kinematic chains that would otherwise be redundantly listed as distinct candidates. This produces a catalog of distinct feasible topologies (e.g., all distinct 1-DOF planar chains with a given total link count) from which a designer selects candidates for further dimensional refinement.

```mermaid
flowchart TD
    A["Target Mobility F"] --> B["Enumerate link/joint<br/>combinations satisfying<br/>Grubler-Kutzbach equation"]
    B --> C["Filter via graph<br/>isomorphism analysis"]
    C --> D["Catalog of distinct<br/>feasible topologies"]
```

### Dimensional Synthesis

**Key Points**

Dimensional synthesis determines the specific numerical dimensions (link lengths, joint offsets, angles) of a chosen mechanism topology (already fixed by type and number synthesis) so that it satisfies a precise motion, path, or function-generation requirement. This is the most mathematically developed of the three synthesis stages and is generally categorized into three classical problem types.

**Function Generation**

The mechanism must produce a specified relationship between input and output angles (or displacements): $\phi_{output} = f(\phi_{input})$, matching a desired function at a discrete set of **precision points** rather than continuously (since a simple linkage generally cannot exactly reproduce an arbitrary continuous function). Freudenstein's equation is the classical analytical tool for four-bar function generation, relating the four link lengths to input-output angle pairs via a closed-form trigonometric relationship, allowing up to a limited number of precision points (commonly cited as up to five for four-bar mechanisms using more advanced formulations, though the standard three-precision-point Freudenstein method is most widely taught) to be matched exactly.

**Path Generation**

The mechanism must guide a point on the coupler link (the floating link connecting input and output links, not directly grounded) through a prescribed path — either as a set of discrete precision points the coupler curve must pass through, or approximating a continuous target curve (e.g., an approximately straight-line segment, as in Watt's linkage or the Chebyshev linkage, both historically important straight-line-generating four-bar mechanisms).

**Motion Generation**

The most general classical dimensional synthesis problem: the mechanism must guide an entire rigid body (not just a single point) through a prescribed sequence of positions and orientations (precision poses), requiring the coupler link itself to pass through specified poses rather than merely tracing a point path.

```mermaid
flowchart LR
    A["Dimensional Synthesis<br/>Problem Types"] --> B["Function Generation<br/>input angle -> output angle"]
    A --> C["Path Generation<br/>coupler point traces a path"]
    A --> D["Motion Generation<br/>coupler body passes through poses"]
```

### Analytical Dimensional Synthesis: Freudenstein's Equation

For a planar four-bar linkage with ground link $r_1$, input crank $r_2$, coupler $r_3$, and output rocker $r_4$, the loop-closure vector equation is algebraically manipulated to eliminate the coupler angle, yielding **Freudenstein's equation** relating input angle $\theta_2$ and output angle $\theta_4$:

$$K_1\cos\theta_4 - K_2\cos\theta_2 + K_3 = \cos(\theta_2 - \theta_4)$$

where the synthesis constants are defined in terms of the link lengths:

$$K_1 = \frac{r_1}{r_2}, \quad K_2 = \frac{r_1}{r_4}, \quad K_3 = \frac{r_2^2 - r_3^2 + r_4^2 + r_1^2}{2\,r_2\,r_4}$$

For three specified precision-point pairs $(\theta_{2,i}, \theta_{4,i})$, $i = 1,2,3$, substituting each pair into Freudenstein's equation yields three linear equations in the three unknowns $K_1, K_2, K_3$, solvable directly by standard linear algebra (matrix inversion or Gaussian elimination). Once $K_1, K_2, K_3$ are known, the link length ratios ($r_1/r_2$, $r_1/r_4$, and the combination defining $r_3$) are recovered, with one overall scale factor remaining free (set by a chosen physical size constraint).

**Example**

Given three precision point pairs (input angle, required output angle): $(30°, 40°)$, $(60°, 70°)$, $(90°, 110°)$, substituting each into Freudenstein's equation produces:

$$K_1\cos(40°) - K_2\cos(30°) + K_3 = \cos(30°-40°)$$



$$K_1\cos(70°) - K_2\cos(60°) + K_3 = \cos(60°-70°)$$



$$K_1\cos(110°) - K_2\cos(90°) + K_3 = \cos(90°-110°)$$

**Output**: This yields a $3\times3$ linear system in $K_1, K_2, K_3$; solving it (via matrix inversion) gives the numeric values of $K_1, K_2, K_3$, from which the ratios $r_1/r_2$ and $r_1/r_4$ are extracted directly, and $r_3$ is recovered from the $K_3$ expression once $r_1, r_2, r_4$ (or their ratios, with one length chosen as the scale reference) are known. [Inference] The specific numeric solution depends on carrying out the trigonometric evaluation and matrix solve precisely; practitioners typically verify the resulting linkage via a full forward-kinematics sweep to confirm the branch/assembly mode obtained is the physically intended one and free of unwanted mechanism defects (see Grashof condition and branch defects below).

### Design Constraints in Dimensional Synthesis

**Key Points**

- **Grashof's criterion**: for a four-bar linkage with link lengths $s$ (shortest), $l$ (longest), and $p, q$ (the two intermediate lengths), if $s + l \le p + q$, the linkage is Grashof (at least one link can fully rotate relative to its neighbors); if $s + l > p+q$, it is non-Grashof (all links are limited to oscillation). This classification must be checked against the synthesized dimensions to confirm the mechanism achieves the intended full-rotation or oscillating behavior.
- **Branch and order defects**: a synthesized dimension set may satisfy the precision-point equations but require the mechanism to pass through a different assembly branch (configuration) between precision points than physically achievable without disassembly, or may reach the precision points in an incorrect sequential order along the motion cycle — both are considered synthesis defects requiring redesign or a different solution branch even though the raw precision-point equations are satisfied.
- **Transmission angle**: the angle between the coupler and the output link (or floating link and follower) at each point in the motion cycle; a transmission angle too far from 90° indicates poor force transmission efficiency and high bearing loads, so acceptable dimensional synthesis solutions are typically further screened against a minimum acceptable transmission angle (a common design guideline targets keeping the transmission angle within roughly 40°-140° throughout the cycle, though specific acceptable limits vary by application torque/precision requirements).

### Numerical and Optimization-Based Dimensional Synthesis

For synthesis problems with more precision points than can be satisfied exactly by a given topology's degrees of freedom (an "over-determined" problem), or when additional design constraints (transmission angle limits, space/packaging constraints, avoiding branch defects) must be simultaneously satisfied, **optimization-based synthesis** formulates the problem as minimizing a structural error function:

$$\min_{\mathbf{r}} \sum_{i=1}^{m} \left[ f(\theta_{2,i}, \mathbf{r}) - \theta_{4,i}^{desired} \right]^2$$

subject to Grashof, transmission-angle, and packaging constraints, solved using nonlinear programming methods (gradient-based local optimization, genetic algorithms, or other metaheuristic global-search methods for problems with many local minima). This approach generalizes dimensional synthesis beyond the exact-precision-point limits of closed-form methods like Freudenstein's equation, at the cost of losing an exact analytical guarantee and generally requiring iterative computation.

### Related Topics

- Freudenstein's equation and analytical four-bar function generation in depth
- Grashof's criterion and four-bar linkage mobility classification
- Coupler curve analysis and atlas-based path generation synthesis
- Transmission angle optimization and force-transmission efficiency in linkage design
- Graph theory representation and isomorphism detection in kinematic chain enumeration
- Optimization-based (genetic algorithm, gradient) mechanism dimensional synthesis