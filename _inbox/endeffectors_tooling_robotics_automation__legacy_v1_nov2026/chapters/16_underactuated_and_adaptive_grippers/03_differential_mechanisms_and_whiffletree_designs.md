## Differential Mechanisms and Whiffletree Designs

### Overview

A **differential mechanism** splits one input (force, torque, or displacement) among several outputs. The outputs can move independently, but they share the input in a fixed proportion. The result is *force-sharing* with *motion freedom*. If one output is blocked by an obstacle, the other outputs keep moving until they are blocked too.

A **whiffletree** (also called a whippletree, swingletree, or evener) is a hierarchical differential built from pivoting beams. It splits one input into $n$ outputs through a tree of seesaws. Originally a harness part for equalizing the pull of draft animals, it is now used for structural load testing, mirror and pad supports, and robot end-effectors.

In grippers, these mechanisms are used for the following purposes:

- Sharing grip force between fingers, so each finger carries a predetermined fraction of the actuator force.
- Distributing torque between the phalanges of one finger (underactuated fingers).
- Letting fingers or pads adapt to uneven or off-center objects with a single actuator.
- Equalizing load among arrays of pads or vacuum cups for large, nonflat, or varied parts.

*Underactuation* means a gripper has more degrees of freedom than actuators. The unactuated degrees of freedom are called **differential degrees of freedom**, and the mechanism determines how they respond to contact.

**Key Points**

- In a lossless differential, force-sharing weights and displacement-averaging weights are the same: $F_i = w_i F_{in}$ and $x_{in}=\sum_i w_i x_i$, with $\sum_i w_i = 1$.
- A differential builds grip force only after **all** outputs are in contact or at a limit; until then the unconstrained outputs keep moving.
- A binary whiffletree with $n$ leaves needs $n-1$ beams, so its degree of underactuation is $n-1$.
- Friction, beam tilt limits, and hard stops limit how closely real mechanisms match the ideal equal-force behavior.
- Differentials equalize force, while synchronizing mechanisms (rack-and-pinion, gear trains) equalize position. The two are different design choices with different grasp behavior.

### Principles

#### Virtual Work and Duality

For a lossless differential with one input and $n$ outputs, virtual work requires:

$$F_{in}\,\delta x_{in}=\sum_{i=1}^{n}F_i\,\delta x_i$$

If equilibrium forces are $F_i=w_iF_{in}$, then:

$$x_{in}=\sum_{i=1}^{n}w_i\,x_i,\qquad \sum_{i=1}^{n}w_i=1$$

So the same weights that distribute force also average displacement. Equal weights make the input travel the mean of the output travels.

#### All-or-Nothing Force Build-Up

A seesaw with output 1 blocked and output 2 free cannot sustain a force: a free output carries no load, so its force is zero, and equilibrium then forces the blocked output's force to zero as well. The beam simply rotates and the free output advances. Therefore:

- Substantial grip force appears only after every output is in contact or at a stop.
- Before that, the only forces are spring preloads and friction.
- Contact order does not matter, which is what makes the mechanism adaptive.

#### Stroke and Speed Redistribution

When $m$ of $n$ equally weighted outputs are blocked and the rest move together, the free outputs move at:

$$x_{free}=\frac{n}{n-m}\,x_{in}$$

The same multiplier applies to velocity. The remaining fingers speed up as others stop, so the last finger can strike the object with higher speed. Differential grippers therefore need a stroke budget and impact control.

### Taxonomy

```mermaid
flowchart TD
    A["Differential mechanisms for grippers"] --> B["Mechanical lever-type"]
    A --> C["Flexible-element type"]
    A --> D["Rotary gear type"]
    A --> E["Fluidic type"]
    B --> B1["Seesaw / balance beam"]
    B --> B2["Whiffletree (hierarchical seesaws)"]
    B --> B3["Compliant whiffletree (flexures)"]
    C --> C1["Movable pulley (tendon differential)"]
    C --> C2["Sliding tendon over fixed pulley (capstan friction)"]
    D --> D1["Bevel gear differential"]
    D --> D2["Planetary (Willis) differential"]
    D --> D3["Limited-slip or locking variants"]
    E --> E1["Parallel cylinders on common pressure"]
    E --> E2["Flow dividers"]
```

| Type | Force split | Motion relation | Typical use in grippers | Main limitation |
| --- | --- | --- | --- | --- |
| Seesaw | Set by arm ratio | Weighted mean of two outputs | Two fingers or two phalanges | Limited tilt range |
| Whiffletree | Product of branch weights | Weighted mean recursively | 3+ fingers, pad arrays, multi-point lifting | Beam mass, pivot friction accumulates |
| Movable pulley | Equal tension per branch | Branch travels sum to twice pulley travel | Tendon-driven hands | Tendon stretch, friction |
| Bevel differential | Equal torque (symmetric) | Carrier speed = mean of two outputs | Rotary actuators with two outputs | Backlash, size |
| Planetary differential | Torque ratio $Z_s:Z_r$ | Willis equation | Biased torque split | Gear friction |
| Fluidic | Proportional to piston areas | Volume flow splits | Pneumatic multi-finger grippers | Compressibility, leakage |

### Seesaw Differential

For a beam with the input pivot between two outputs at arm lengths $a_1$ and $a_2$ (distance from input pivot to each output):

$$F_1=F_{in}\frac{a_2}{a_1+a_2},\qquad F_2=F_{in}\frac{a_1}{a_1+a_2}$$



$$x_{in}=\frac{a_2\,x_1+a_1\,x_2}{a_1+a_2}$$

The output with the shorter arm carries more force. Equal arms give equal forces.

**Tilt limit.** If the beam of total length $L=a_1+a_2$ can rotate by at most $\beta_{max}$, the largest tolerable mismatch between the two output travels is:

$$\Delta x_{max}=L\sin\beta_{max}$$

Once the beam reaches a stop, it behaves as a rigid link and stops equalizing force.

**Pivot friction.** For pin radius $r_p$, friction coefficient $\mu_p$, and equal arms $a$ (distance from input pivot to each output), a first-order bound on the force imbalance is:

$$\frac{\lvert F_1-F_2\rvert}{F_{in}}\le\frac{\mu_p\,r_p}{a}$$

For example, $\mu_p=0.1$, $r_p=2$ mm, and $a=20$ mm give a bound of 1%.

### Whiffletree Design

#### Tree Structure and Weights

Each beam splits the force that reaches it by its arm ratio. A leaf's weight is the product of the split fractions along its path from the root. A tree with $n$ leaves has $n-1$ beams if every beam is binary.

Three fingers do not fit a perfectly balanced binary tree, so use an unequal first split. For equal finger weights, the top beam splits $1/3:2/3$ (arm ratio $2:1$, longer arm toward the lighter branch), and the second beam splits $1/2:1/2$.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 380" width="560" height="380" role="img">
<title>Three-Finger Whiffletree (svg_diagram)</title>
<text x="20" y="24" font-family="sans-serif" font-size="15" font-weight="bold" fill="#888">Three-Finger Whiffletree (svg_diagram)</text>
<line x1="320" y1="50" x2="320" y2="110" stroke="#c0392b" stroke-width="4" stroke-linecap="round" />
<polygon points="314,58 326,58 320,44" fill="#c0392b" />
<text x="332" y="56" font-family="sans-serif" font-size="12" fill="#888">F_in, x_in (actuator pull)</text>
<line x1="80" y1="110" x2="440" y2="110" stroke="#4a90d9" stroke-width="8" stroke-linecap="round" />
<text x="110" y="98" font-family="sans-serif" font-size="12" fill="#4a90d9">top beam, arm ratio 2:1</text>
<line x1="80" y1="110" x2="80" y2="290" stroke="#888" stroke-width="3" />
<line x1="440" y1="110" x2="440" y2="200" stroke="#888" stroke-width="3" />
<line x1="380" y1="200" x2="500" y2="200" stroke="#2e8b57" stroke-width="8" stroke-linecap="round" />
<text x="350" y="226" font-family="sans-serif" font-size="12" fill="#2e8b57">second beam, arm ratio 1:1</text>
<line x1="380" y1="200" x2="380" y2="290" stroke="#888" stroke-width="3" />
<line x1="500" y1="200" x2="500" y2="290" stroke="#888" stroke-width="3" />
<rect x="60" y="290" width="40" height="14" fill="#d9822b" />
<rect x="360" y="290" width="40" height="14" fill="#d9822b" />
<rect x="480" y="290" width="40" height="14" fill="#d9822b" />
<circle cx="320" cy="110" r="6" fill="#fff" stroke="#555" stroke-width="2" />
<circle cx="80" cy="110" r="5" fill="#fff" stroke="#555" stroke-width="2" />
<circle cx="440" cy="110" r="5" fill="#fff" stroke="#555" stroke-width="2" />
<circle cx="440" cy="200" r="6" fill="#fff" stroke="#555" stroke-width="2" />
<circle cx="380" cy="200" r="5" fill="#fff" stroke="#555" stroke-width="2" />
<circle cx="500" cy="200" r="5" fill="#fff" stroke="#555" stroke-width="2" />
<text x="88" y="200" font-family="sans-serif" font-size="12" fill="#888">F_in/3</text>
<text x="448" y="160" font-family="sans-serif" font-size="12" fill="#888">2F_in/3</text>
<text x="388" y="262" font-family="sans-serif" font-size="12" fill="#888">F_in/3</text>
<text x="508" y="262" font-family="sans-serif" font-size="12" fill="#888">F_in/3</text>
<text x="40" y="326" font-family="sans-serif" font-size="12" fill="#d9822b">finger 1 pad</text>
<text x="340" y="326" font-family="sans-serif" font-size="12" fill="#d9822b">finger 2 pad</text>
<text x="460" y="326" font-family="sans-serif" font-size="12" fill="#d9822b">finger 3 pad</text>
<text x="20" y="356" font-family="sans-serif" font-size="12" fill="#888">Equal force per finger: F_i = F_in/3; input travel x_in = (x1 + x2 + x3)/3</text>
</svg>

#### Effective Stiffness and Compliance

If finger $i$ contacts at position $d_i$ with contact stiffness $k_i$ (object plus pad), then after all contacts are made:

$$x_i=d_i+\frac{w_iF_{in}}{k_i},\qquad x_{in}=\sum_i w_i d_i+F_{in}\sum_i\frac{w_i^2}{k_i}$$

The whiffletree input therefore sees a stiffness of:

$$K_{eff}=\left(\sum_i\frac{w_i^2}{k_i}\right)^{-1}$$

and the input must travel $x_0=\sum_i w_id_i$ before force begins to build.

#### Beam Geometry

The mismatch between the branch displacements of a beam of length $L$ sets its tilt:

$$\sin\beta=\frac{\lvert \bar{x}_{left}-\bar{x}_{right}\rvert}{L}$$

where $\bar{x}$ is the weighted-mean displacement of each subtree. Choose beam lengths so that the largest expected object-size spread keeps every beam below its stop angle.

#### Practical Tree Layouts

| Fingers/pads | Layout | Notes |
| --- | --- | --- |
| 2 | One seesaw | Simplest, widely used |
| 3 | $1/3:2/3$ top beam plus one equal beam | Equal weights per finger |
| 4 | Balanced binary tree (3 beams) | Equal weights, symmetric |
| 6 or 8 | Balanced binary tree (5 or 7 beams) | Multi-pad arrays, vacuum cup arrays |
| Unequal weights | Choose arm ratios from the target weights | Biased force sharing |

### Tendon (Flexible) Differentials

**Movable pulley.** A tendon wraps a pulley attached to the input and ends at two fingers. Each branch carries equal tension:

$$F_{in}=2T,\qquad x_{in}=\tfrac12(x_1+x_2)$$

This is the tendon analogue of the equal-arm seesaw and is a classic way to distribute force across multiple joints or fingers. The Hirose–Umetani Soft Gripper (1978) is a widely cited example of a tendon-and-pulley differential in a gripper.

**Sliding tendon over a fixed pulley.** If the tendon slides instead of rolling, friction creates unequal tensions limited by the capstan equation:

$$T_{high}\le T_{low}\,e^{\mu\varphi}$$

For $\mu=0.2$, a half-wrap ($\varphi=\pi/2$) gives a ratio of about 1.37, and a full half-turn ($\varphi=\pi$) gives about 1.87. Use rolling pulleys or low-friction sleeves when equal tension matters.

**Joint torque distribution.** In a tendon-driven finger, joint torque is tension times pulley radius, $\tau_i=r_iT_i$. Different pulley radii and a series of differentials give the constant torque ratios of an underactuated finger.

### Gear Differentials

#### Bevel Differential

For a symmetric bevel differential with carrier (input) speed $\omega_c$ and side outputs $\omega_1,\omega_2$:

$$\omega_c=\frac{\omega_1+\omega_2}{2},\qquad T_1=T_2=\frac{T_c}{2}$$

If one output stalls, the other turns at $2\omega_c$.

#### Planetary (Willis) Differential

For a sun gear ($Z_s$ teeth), ring gear ($Z_r$ teeth), and carrier:

$$Z_s\,\omega_s+Z_r\,\omega_r=(Z_s+Z_r)\,\omega_c$$



$$T_s:T_r=Z_s:Z_r$$

This gives a biased torque split determined by tooth counts, equivalent to a whiffletree with unequal arms.

#### Locking and Limited-Slip Variants

In grippers, a gear differential lets two fingers or two drive axes self-adjust, but its tendency to slip can cause an object to be released when one finger loses contact. A locking or limited-slip stage (clutch, brake, ratchet, or friction preload) lets the grasp hold position, so a gripper can maintain force with the actuator off [design pattern; verify for each application].

### Fluidic Differentials

Pneumatic or hydraulic cylinders connected to a shared pressure source provide automatic force equalization:

$$F_i=p\,A_i,\qquad w_i=\frac{A_i}{\sum_jA_j}$$

Equal-area cylinders give equal finger forces, and unequal areas give a biased split. Air compressibility, seal friction, and leakage limit how precisely force is shared, and the gripper pose is unconstrained when the pressure drops.

### Compliant Whiffletrees

Replace pin joints with flexure hinges to remove friction and backlash, and to allow monolithic printing or machining. Their stiffness adds a restoring torque, so the equal-force ideal holds only approximately [Inference; depends on flexure stiffness relative to load]. Compliant whiffletrees suit lightweight pad carriers and small grippers, but large rotations are limited by flexure strain.

### Integration into Grippers

#### Force Sharing Among Fingers

A differential between fingers lets a three-finger gripper close on an off-center object: each finger advances until contact, and the final grip forces are equal. A rigid coupling would push the object toward the first finger that contacts it, or leave some fingers with little force.

#### Torque Distribution Within a Finger

In an underactuated finger, joint torques are $\boldsymbol\tau=\mathbf t\,\tau_a$, where $\mathbf t$ is the transmission vector. A differential in the transmission (pulley radii, planetary tooth ratio) fixes $\mathbf t$ regardless of finger posture, which makes the design equations simpler than for linkage-defined ratios.

#### Pad Arrays and Multi-Point Lifting

Mounting pads or vacuum cups on a whiffletree lets each pad follow the surface and carry a nearly equal share of the load. This is used for sheet-like or slightly curved parts such as panels, glass, and composite plies, where a rigid multi-cup plate would leave some cups unloaded or leaking [design pattern; verify for each application].

#### Interaction with Grasp Stability

Differentials give equal force across outputs only when all outputs are in contact. For fingers with underactuated phalanges, the transmission ratios and contact locations still need to satisfy the finger's stability conditions. A differential between fingers does not remove those conditions within a finger.

```mermaid
flowchart TD
    A["Actuator pulls input"] --> B["Free sweep: fingers move independently"]
    B --> C["First finger contacts object"]
    C --> D["Blocked finger stops; free fingers speed up by n/(n-m)"]
    D --> E{"All fingers in contact or at stops?"}
    E -->|"No"| D
    E -->|"Yes"| F["Force builds: F_i = w_i * F_in"]
    F --> G{"Any beam at tilt limit?"}
    G -->|"Yes"| H["Equalization lost for that branch"]
    G -->|"No"| I["Equal-force grasp"]
    I --> J["Optional lock holds grasp"]
```

### Design Parameters

| Parameter | Effect | Guidance |
| --- | --- | --- |
| Weights $w_i$ | Force share per finger | Equal for centering; unequal for biased tasks |
| Beam length $L$ | Tilt limit, tolerance to size spread | Size from largest object variation |
| Tilt stop angle $\beta_{max}$ | Equalization range | Keep within bearing and finger stroke limits |
| Pivot pin radius, bearing type | Friction imbalance | Use bearings or low-friction bushings |
| Return springs | Pose of free fingers, preload | Light springs to avoid dangling; do not mask grip force |
| Finger stroke | Must exceed $n/(n-m)$ times input travel | Budget for worst-case blocked fingers |
| Beam mass and center of mass | Gravity bias, inertia | Balance beams about the pivot |
| Lock or brake | Pose holding | Add if power-off holding or vibration resistance is needed |
| Actuator limits | Current/torque limit sets grip force | $F_{in}=\sum_iF_i$; divide by efficiency |

#### Design Workflow

```mermaid
flowchart LR
    A["Define object set: size spread, mass, friction"] --> B["Choose number of fingers and weights"]
    B --> C["Select differential type: lever, tendon, gear, fluidic"]
    C --> D["Size beams, arms, pivots"]
    D --> E["Compute stroke multiplier and tilt limits"]
    E --> F["Choose springs, stops, optional lock"]
    F --> G["Simulate grasp with contact stiffness"]
    G --> H["Prototype and test across object set"]
    H -->|"Mismatch, tilt-limit hits, slip"| D
```

### Worked Example

The script models a three-finger whiffletree gripper. Fingers contact the object at 0, 2, and 5 mm of finger travel, each with contact stiffness 20 N/mm, and the gripper must produce 90 N total grip force. It compares a whiffletree (top beam $1/3:2/3$, second beam $1/2:1/2$) with rigidly coupled fingers, computes beam tilts for beam lengths of 60 mm and 40 mm, and evaluates stroke multipliers, friction bounds, and a planetary differential.

**Example**

```python
import numpy as np

# Tree: leaf = finger index (int); node = (w_left, left, right)
# w_left is the fraction of the node's force sent to the left branch.
TREE = (1/3, 0, (0.5, 1, 2))          # top beam 1:2, second beam 1:1


def leaf_weights(tree, w=1.0, out=None):
    out = {} if out is None else out
    if isinstance(tree, int):
        out[tree] = w
    else:
        wl, l, r = tree
        leaf_weights(l, w * wl, out)
        leaf_weights(r, w * (1 - wl), out)
    return out


def subtree_disp(tree, x):
    """Displacement of a node's input point = weighted mean of its branches."""
    if isinstance(tree, int):
        return x[tree]
    wl, l, r = tree
    return wl * subtree_disp(l, x) + (1 - wl) * subtree_disp(r, x)


def beam_report(tree, x, lengths, rep=None):
    rep = [] if rep is None else rep
    if isinstance(tree, int):
        return rep
    idx = len(rep)
    rep.append(None)
    wl, l, r = tree
    beam_report(l, x, lengths, rep)
    beam_report(r, x, lengths, rep)
    diff = abs(subtree_disp(l, x) - subtree_disp(r, x))
    rep[idx] = (idx, wl, diff, np.degrees(np.arcsin(diff / lengths[idx])))
    return rep


def whiffletree(d, k, w, F):
    """All fingers in contact; finger i has contact position d_i and stiffness k_i."""
    d, k, w = (np.asarray(v, float) for v in (d, k, w))
    Fi = w * F
    x = d + Fi / k
    return Fi, x, float((w * x).sum())


def rigid(d, k, F):
    """Rigidly coupled fingers (common travel X); active-set solution."""
    d, k = np.asarray(d, float), np.asarray(k, float)
    order = np.argsort(d)
    for m in range(1, len(d) + 1):
        act = order[:m]
        X = (F + (k[act] * d[act]).sum()) / k[act].sum()
        nxt = d[order[m]] if m < len(d) else np.inf
        if d[act].max() < X <= nxt:
            Fi = np.zeros(len(d))
            Fi[act] = k[act] * (X - d[act])
            return Fi, X


if __name__ == "__main__":
    d, k, F = [0.0, 2.0, 5.0], [20.0, 20.0, 20.0], 90.0       # mm, N/mm, N
    w = np.array([leaf_weights(TREE)[i] for i in range(3)])
    Fw, xw, xin = whiffletree(d, k, w, F)
    Fr, X = rigid(d, k, F)
    print("leaf weights      :", np.round(w, 4))
    print("whiffletree  F_i  :", np.round(Fw, 1), "N   input travel %.3f mm" % xin)
    print("whiffletree  x_i  :", np.round(xw, 2), "mm")
    print("rigid coupling F_i:", np.round(Fr, 1), "N   common travel %.3f mm" % X)
    print("effective stiffness K_eff = %.2f N/mm" % (1 / np.sum(w**2 / np.array(k))))
    print("\nBeam   w_left  tip mismatch(mm)  tilt(deg)")
    for idx, wl, diff, tilt in beam_report(TREE, xw, [60.0, 40.0]):
        print(f"{idx:4d}  {wl:6.3f}  {diff:10.2f}      {tilt:8.2f}")

    print("\nn  m_blocked  free-finger travel/speed multiplier n/(n-m)")
    for n in (2, 3, 4, 8):
        print(f"{n}  m=1: {n/(n-1):5.3f}   m=n-1: {n/1:5.1f}")

    mu_p, r_p, a = 0.1, 2.0, 20.0
    print("\nPivot friction imbalance bound |F1-F2|/Fin <= mu*r/a = %.3f" % (mu_p * r_p / a))
    for phi in (np.pi / 2, np.pi):
        print("Capstan ratio e^(mu*phi), mu=0.2, phi=%.2f rad: %.2f" % (phi, np.exp(0.2 * phi)))

    Zs, Zr, Tc, wc = 20, 40, 3.0, 100.0
    Ts, Tr = Tc * Zs / (Zs + Zr), Tc * Zr / (Zs + Zr)
    ws = ((Zs + Zr) * wc - Zr * 0.0) / Zs                       # ring stalled
    print("\nPlanetary differential: T_s=%.2f N*m, T_r=%.2f N*m (ratio Zs:Zr), sun speed with ring stalled: %.0f rpm" % (Ts, Tr, ws))
```

**Output**

```text
leaf weights      : [0.3333 0.3333 0.3333]
whiffletree  F_i  : [30. 30. 30.] N   input travel 3.833 mm
whiffletree  x_i  : [1.5 3.5 6.5] mm
rigid coupling F_i: [65. 25.  0.] N   common travel 3.250 mm
effective stiffness K_eff = 60.00 N/mm

Beam   w_left  tip mismatch(mm)  tilt(deg)
   0   0.333        3.50          3.34
   1   0.500        3.00          4.30

n  m_blocked  free-finger travel/speed multiplier n/(n-m)
2  m=1: 2.000   m=n-1:   2.0
3  m=1: 1.500   m=n-1:   3.0
4  m=1: 1.333   m=n-1:   4.0
8  m=1: 1.143   m=n-1:   8.0

Pivot friction imbalance bound |F1-F2|/Fin <= mu*r/a = 0.010
Capstan ratio e^(mu*phi), mu=0.2, phi=1.57 rad: 1.37
Capstan ratio e^(mu*phi), mu=0.2, phi=3.14 rad: 1.87

Planetary differential: T_s=1.00 N*m, T_r=2.00 N*m (ratio Zs:Zr), sun speed with ring stalled: 300 rpm
```

#### Interpreting the Results

- **Force sharing.** The whiffletree gives 30 N on each finger for a 90 N total. Rigidly coupled fingers give 65 N, 25 N, and 0 N, because the third finger never reaches the object before the other two reach the target load.
- **Finger travel.** In the whiffletree, the fingers end at 1.5, 3.5, and 6.5 mm. The finger with the farthest contact travels 5 mm more than the nearest one, and the beams absorb that spread by tilting.
- **Tilt check.** The beams tilt by 3.34° and 4.30°. Stops must be placed beyond these angles, plus margin for larger object variations.
- **Stiffness.** $K_{eff}=60$ N/mm is the stiffness the actuator sees through the whiffletree. Combined with the 3.833 mm travel, it sets the actuator stroke needed before force builds.
- **Stroke and speed multiplier.** With two of three fingers blocked, the last finger moves three times as fast and as far as the input. This multiplier determines finger stroke and impact speed.
- **Friction.** The 1% pivot-friction bound is a first-order estimate for one beam. Imbalance in a multi-level tree may accumulate across levels [Inference; not benchmarked].
- **Gear differential.** The planetary differential splits 3 N·m of carrier torque as 1 N·m and 2 N·m in the ratio of tooth counts, and a stalled ring makes the sun spin three times as fast as the carrier.

The model is quasi-static and ideal, with linear contact springs and no beam inertia. Behavior may vary with friction, clearance, backlash, beam mass, and the geometry of real contacts.

### Practical Engineering Considerations

- **Pivots.** Use ball bearings, flanged bushings, or jeweled pivots for low friction. Pivot clearance causes lost motion, and misalignment couples tilt into twist.
- **Beam construction.** Light, stiff beams (aluminum, carbon fiber, reinforced polymer) reduce inertia. Keep the center of mass at the pivot to avoid gravity bias.
- **Stops and tilt limits.** Fit adjustable stops at each beam. At a stop, that branch stops sharing force equally, so size the limits above the expected object spread.
- **Return springs and detents.** Light return springs keep free fingers from dangling and set the open posture. Excess spring force hides the force from small or soft objects.
- **Locking.** A brake, ratchet, or clutch holds the grasp pose against vibration and inertia, and can hold with the actuator unpowered.
- **Sensing.** Beam angle sensors (Hall, potentiometer) reveal the contact spread, detect missing contact, and signal tilt-limit proximity. Actuator current gives the total input force, and finger forces follow from the weights $w_i$ if friction is calibrated.
- **Impact control.** Slow the closing speed before the expected last contact, or detect the first contact and reduce speed to account for the $n/(n-m)$ speed-up.
- **Sizing the actuator.** Total input force is $F_{in}=\sum_iF_i$. For a required grip force per finger $F_f$ and $n$ equally weighted fingers, $F_{in}=nF_f$, then divide by mechanism efficiency.
- **Safety.** Beams and links create pinch and shear points, so add guards or covers and check applicable standards (for example ISO 10218 and ISO/TS 15066 for collaborative applications) [verify current editions].

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| One finger carries little force | Beam stopped at tilt limit, or finger at its end stop | Increase tilt range or finger stroke; check object spread |
| Unequal finger forces | Pivot friction, spring bias, or unbalanced beams | Bearings, balanced beams, lighter springs |
| Object knocked away by last finger | Speed-up $n/(n-m)$ as fingers stop | Slow closing, detect first contact, add compliance |
| Fingers swing or rattle | Unconstrained differential DOF | Return springs, detents, damping, or a lock |
| Grasp loosens when moving | No lock, and inertia drives the differential | Add brake or clutch; limited-slip gear differential |
| Force falls over time | Pivot wear, spring fatigue, leakage (fluidic) | Replace bearings and springs, seals |
| Gripper cannot build force on an irregular part | Some finger or pad never reaches the object | Increase finger stroke or reduce the number of independently floating contacts |
| Lost motion at the pad | Pivot clearance accumulating along the tree | Tighter fits, shorter tree, preloaded bearings |

### Testing and Verification

- **Force-sharing test:** measure each finger's force (load cells or force-sensing pads) over objects with different offsets.
- **Tilt-range test:** sweep object size mismatch and record the beam angle and the force distribution when a stop is reached.
- **Closing-speed test:** measure fingertip speed at last contact for different numbers of blocked fingers.
- **Hold test:** apply inertial loads (acceleration profiles) with and without the lock.
- **Cycle life:** monitor friction, preload, and wear over repeated cycles.
- **Reporting:** gripper characteristics can be reported in the format of ISO 14539 [verify current edition].

### Comparison with Alternative Approaches

| Approach | Force sharing | Position behavior | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Differential or whiffletree** | Fixed ratio, set by weights | Outputs float independently | Equalizes forces, adapts to size spread | Force only after all contacts, speed-up, needs stroke |
| **Rigid synchronization (rack and pinion, gear train)** | Depends on object position | Fingers move together | Self-centering, precise | Unequal forces when objects are off-center |
| **Independent actuators** | Fully controllable | Fully controllable | Maximum flexibility | Cost, weight, controller complexity |
| **Spring-loaded (series-elastic) fingers** | Set by spring deflection | Fingers move independently | Simple, tolerant | Force depends on deflection, lower stiffness |
| **Linkage-based underactuation** | Posture-dependent ratios | Coupled by linkage geometry | Stiff, compact | Needs synthesis, posture-dependent torque ratios |

### Applications

- Multi-finger industrial grippers handling parts with variable size or placement.
- Underactuated fingers and hands, including tendon-and-pulley differentials.
- Pad arrays and vacuum-cup carriers for sheet metal, glass, panels, and composite plies.
- Spreader-beam end-effectors for multi-point lifting of large or flexible parts.
- Prosthetic and humanoid hands that reduce the actuator count through differentials.
- Test fixtures and calibration rigs that need equal force across multiple contacts.

**Conclusion**

Differential mechanisms and whiffletrees give a gripper a single actuator that shares force in fixed proportions while letting each finger or pad find its own position. The same weights govern force sharing and displacement averaging, and force builds only once every output is in contact or at a stop. The design work centers on choosing weights, sizing beam tilt and finger stroke for the object spread, managing the speed-up of the last free finger, and limiting friction imbalance. A lock, springs, and stops turn the ideal differential into a practical, repeatable end-effector.

**Related Topics**

- Linkage-based adaptive fingers and torque-ratio synthesis
- Tendon-driven underactuated fingers and pulley routing
- Grasp stability with underactuated phalanges and contact force positivity
- Limited-slip and locking differentials for gripper pose retention
- Compliant mechanisms, flexure hinges, and pseudo-rigid-body models
- Pneumatic and hydraulic force-equalizing circuits
- Multi-cup vacuum gripper design for nonflat parts
- Series elastic and variable stiffness grippers
- Impact and speed control at first contact
- Force and position sensing in underactuated end-effectors