## Coefficient of Fluctuation of Energy

### Overview

The coefficient of fluctuation of energy is a dimensionless quantity that characterizes how non-uniform an engine's (or machine's) turning moment diagram is, expressed as the ratio of the maximum fluctuation of energy to the total work done per cycle. Unlike the coefficient of fluctuation of speed — which is a design target chosen based on the driven machinery's tolerance for speed variation — the coefficient of fluctuation of energy is essentially an inherent property of the torque-generating mechanism itself (the engine's turning moment characteristic), independent of whatever flywheel may later be fitted to control speed variation.

### Definition

**Key Points**

The coefficient of fluctuation of energy, denoted $C_E$ (also written $K_E$ in some references), is defined as:

$$C_E = \frac{\Delta E}{\text{Work done per cycle}}$$

where:

- $\Delta E$ is the **maximum fluctuation of energy**, obtained from the turning moment diagram as the difference between the maximum and minimum values of the cumulative energy curve over one complete cycle.
- **Work done per cycle** is the total work delivered by the engine over one complete cycle, computed as the mean turning moment multiplied by the total crank angle of the cycle:



  $$\text{Work done per cycle} = T_{mean} \times \theta_{cycle}$$

  with $\theta_{cycle} = 2\pi$ radians for a two-stroke engine (one revolution per cycle) or $4\pi$ radians for a four-stroke engine (two revolutions per cycle).

Combining these, the coefficient of fluctuation of energy can be written explicitly as:

$$C_E = \frac{\Delta E}{T_{mean}\,\theta_{cycle}}$$

### Physical Interpretation

**Key Points**

- $C_E$ answers the question: "How large is the energy fluctuation *relative to the total work the engine does in one cycle*?" — it is a **shape descriptor** of the turning moment diagram, reflecting how peaky, spiky, or uniform the torque delivery is over the cycle.
- A turning moment diagram that is nearly flat (constant torque close to the mean throughout the cycle) has a **small** $C_E$, since little surplus/deficit energy accumulates relative to the total work done.
- A turning moment diagram with a single sharp, tall power-stroke peak and long near-zero or negative regions (characteristic of a single-cylinder four-stroke engine) has a **large** $C_E$, since a substantial fraction of the total cyclic work is delivered in a short angular interval, producing large energy excursions relative to the mean.
- Because $C_E$ depends only on the shape of the turning moment diagram (not on the flywheel), it is **fixed once the engine's cylinder arrangement, number of cylinders, and pressure characteristics are fixed** — adding a larger flywheel changes the resulting speed fluctuation $C_s$, but does not change $C_E$ itself.

### Relationship to Number of Cylinders

**Key Points**

- Single-cylinder engines (particularly four-stroke) exhibit comparatively **large** values of $C_E$, since only one power stroke occurs per two revolutions, concentrating nearly all useful work into a short angular window.
- As the number of evenly-phased cylinders in a multi-cylinder engine increases, the individual cylinders' power strokes overlap and interleave in crank angle, causing the combined turning moment diagram to flatten out — this **reduces** the combined engine's $C_E$ relative to what a single cylinder alone would exhibit.
- This trend (decreasing $C_E$ with increasing, evenly-phased cylinder count) is the fundamental reason multi-cylinder engines require proportionally smaller flywheels than single-cylinder engines for a comparable degree of speed regulation, since a smaller $C_E$ directly implies a smaller $\Delta E$ for the same mean torque and cycle work.

### Using $C_E$ Together with $C_s$ in Flywheel Design

**Key Points**

- The design sequence typically proceeds as follows: first, the turning moment diagram (from the engine's indicator diagram and mechanism geometry) yields $T_{mean}$ and the cumulative energy curve, from which $\Delta E$ and hence $C_E$ are computed as **fixed properties of the engine**.
- Separately, the driven application's required smoothness dictates a target $C_s$ (coefficient of fluctuation of speed), which is a **design choice**, not a property of the engine.
- These are combined via the standard relation $\Delta E \approx I\,\omega_{mean}^2\,C_s$ to solve for the flywheel moment of inertia $I$ needed to convert the engine's inherent $\Delta E$ (reflected in its $C_E$) into the desired, much smaller, speed variation $C_s$.
- $C_E$ and $C_s$ are **numerically unrelated in general** — an engine's $C_E$ might be, for example, $0.20$ (20% of cyclic work as energy fluctuation) while the design target $C_s$ might be as tight as $0.01$ (1% speed variation); the flywheel's entire purpose is to bridge this large gap between the inherent energy fluctuation and the required speed smoothness.

### Worked Example

**Example**

A single-cylinder four-stroke engine develops a mean turning moment of $T_{mean} = 850$ N·m. From the turning moment diagram, the maximum fluctuation of energy is found to be $\Delta E = 4800$ J.

**Step 1 — Work done per cycle** (four-stroke, so $\theta_{cycle} = 4\pi$ rad):

$$\text{Work per cycle} = T_{mean} \times 4\pi = 850 \times 4\pi \approx 10{,}681 \text{ J}$$

**Step 2 — Coefficient of fluctuation of energy:**

$$C_E = \frac{\Delta E}{\text{Work per cycle}} = \frac{4800}{10{,}681} \approx 0.4494$$

**Output**

This engine has a coefficient of fluctuation of energy of approximately **0.449** (about 45%) — meaning the maximum energy swing over one cycle amounts to nearly half the total work the engine delivers per cycle, a relatively large value consistent with the pronounced single-cylinder, single-power-stroke turning moment pattern. This same $\Delta E = 4800$ J would then be used, together with a separately chosen target $C_s$, to determine the required flywheel moment of inertia — the $C_E$ value itself does not change regardless of what flywheel is subsequently fitted.

### $C_E$ vs. Number of Cylinders Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 280">
<text x="70" y="20" font-size="14" font-weight="bold">Coefficient of Fluctuation of Energy Trend (svg_diagram)</text>
<line x1="50" y1="230" x2="460" y2="230" stroke="#999" stroke-width="1" />
<text x="380" y="250" font-size="10">Number of cylinders</text>
<line x1="50" y1="230" x2="50" y2="50" stroke="#999" stroke-width="1" />
<text x="10" y="55" font-size="10">C_E</text>

<path d="M 70,70 Q 150,160 230,195 T 400,220" fill="none" stroke="#1f77b4" stroke-width="3" />
<circle cx="70" cy="70" r="4" fill="#d62728" />
<text x="55" y="60" font-size="9" fill="#d62728">1 cyl (large C_E)</text>
<circle cx="180" cy="175" r="4" fill="#ff7f0e" />
<text x="165" y="165" font-size="9" fill="#ff7f0e">4 cyl</text>
<circle cx="290" cy="205" r="4" fill="#2ca02c" />
<text x="270" y="195" font-size="9" fill="#2ca02c">6 cyl</text>
<circle cx="400" cy="220" r="4" fill="#9467bd" />
<text x="370" y="210" font-size="9" fill="#9467bd">8+ cyl (small C_E)</text>
</svg>

### Analysis Flow

```mermaid
flowchart TD
    A[Turning moment diagram for engine] --> B[Compute T_mean = area under curve divided by cycle angle theta_cycle]
    B --> C[Compute Delta E from cumulative energy curve max minus min]
    C --> D[Compute Work per cycle = T_mean times theta_cycle]
    D --> E[C_E = Delta E divided by Work per cycle]
    E --> F[C_E is fixed property of engine turning moment shape]
    F --> G[Separately choose target C_s based on driven application]
    G --> H[Combine Delta E and target C_s via I = Delta E / omega_mean^2 times C_s]
    H --> I[Flywheel moment of inertia bridges gap between inherent C_E and required C_s]
```

### Practical Considerations

- **[Inference]** Because $C_E$ depends on cylinder count, firing arrangement, and the pressure-crank-angle characteristic, comparing $C_E$ values across fundamentally different engine types (e.g., a single-cylinder engine vs. a six-cylinder engine) is meaningful primarily as a qualitative indicator of turning moment non-uniformity, and precise numerical comparisons should account for the specific indicator diagrams involved rather than assuming a universal single-value-per-cylinder-count relationship.
- $C_E$ should not be confused with $C_s$: a common conceptual error is to assume a "small" or "large" $C_E$ directly implies a correspondingly small or large *actual* speed variation — the actual speed variation experienced depends on the flywheel's moment of inertia, which is a separate design choice made specifically to control $C_s$ regardless of the engine's inherent $C_E$.
- **[Unverified]** Specific typical $C_E$ value ranges quoted for particular standard engine configurations (single-cylinder, various multi-cylinder counts) vary across textbooks and depend on the assumed indicator diagram shape, so a precise figure for a specific real engine should be derived from that engine's actual turning moment diagram rather than taken from a generic reference table.
- Reducing $C_E$ through engine design changes (e.g., increasing cylinder count, optimizing firing order) is often a design alternative to increasing flywheel size, since a lower inherent $\Delta E$ (reflected in a lower $C_E$) reduces the flywheel moment of inertia needed to achieve any given target $C_s$.

### Next Steps

- Fluctuation of energy and speed (foundational derivation of $\Delta E$ used in $C_E$)
- Coefficient of fluctuation of speed (the paired, application-driven design target)
- Turning moment diagrams for engines (source of the torque data underlying $C_E$)
- Multi-cylinder crank phasing and its effect on combined turning moment smoothness
- Flywheel design: from moment of inertia to physical rim dimensions