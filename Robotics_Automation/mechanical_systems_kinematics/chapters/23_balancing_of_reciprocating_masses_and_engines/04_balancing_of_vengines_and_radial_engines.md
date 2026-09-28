## Balancing of V-Engines and Radial Engines


### Overview

V-engines and radial engines arrange multiple cylinders around a common crank axis at an angle to one another, rather than in a single in-line row. This geometric arrangement fundamentally changes how the primary and secondary reciprocating inertia forces combine, since each cylinder bank's line of stroke is no longer parallel to the others. Balancing analysis therefore requires resolving each cylinder's inertia force into a common coordinate system before summing, in contrast to the in-line case where all forces already share a single line of action.

### V-Engine Configuration and the Common Crank-Pin Arrangement

**Key Points**

- In a V-engine, two cylinder banks are set at a **V-angle** $2\alpha$ (or sometimes denoted $\beta$) to each other, with both connecting rods typically sharing a **single common crank pin** (in the simplest, "single-pin" V-engine arrangement) or, in more complex designs, using articulated/fork-and-blade rod arrangements.
- With a shared crank pin, both pistons execute reciprocating motion along their own respective lines of stroke, but both motions are driven by the **same** crank angle $\theta$ (measured from a reference, often the bisector of the V-angle).
- The displacement, velocity, and acceleration of each piston must be derived along its own inclined line of stroke, which is offset from the crank's reference direction by the half-angle $\alpha$ on each side.

### Resultant Force for a Single V-Pair (Symmetric V, Equal Cylinders)

**Key Points**

For a symmetric V-engine with two identical cylinders (mass $m$, crank radius $r$ each) set at half-angle $\alpha$ on either side of a central reference line, and sharing a common crank at angle $\theta$:

- Each cylinder's primary force acts along its own line of stroke, at angle $+\alpha$ and $-\alpha$ respectively from the reference line.
- Resolving both primary forces into components along the reference (bisector) line and perpendicular to it, and summing:
  - The components **along the bisector** add constructively.
  - The components **perpendicular to the bisector** partially cancel (fully cancel only for specific special angles).
- For the classic **90° V-twin/V-configuration** (i.e., $\alpha = 45°$), a well-known special-case result is that the **resultant primary force has constant magnitude and rotates uniformly** with the crank — rather than pulsating along a single line as in an in-line engine — because the sine and cosine components combine such that the resultant traces a circular locus. This constant-magnitude, rotating resultant can then be **completely balanced by a single rotating counterweight** on the crankshaft, sized appropriately, unlike the in-line case where a purely reciprocating (pulsating) residual typically cannot be fully cancelled by a rotating mass alone.
- For V-angles other than $90°$, the resultant primary force generally has a rotating component (balanceable by a counterweight) plus a residual pulsating component (not fully balanceable by rotation alone), so $90°$ occupies a special, favorable position in V-engine balancing theory.

### General V-Engine Force Resolution Procedure

**Key Points**

- Represent each cylinder's primary force as a vector of magnitude $m\omega^2 r$ directed along that cylinder's own line of stroke, but parameterized by the **common** crank angle $\theta$ (since both pistons are driven by the same crank position, just projected differently).
- Resolve each cylinder's force into components along a chosen fixed reference (e.g., horizontal and vertical, or along/perpendicular to the V-bisector).
- Sum the resolved components across all cylinders in the bank/engine, exactly as in the in-line case, but now accounting for each cylinder's own line-of-stroke angle in the resolution step.
- Repeat the same resolution procedure separately for the **secondary force** terms (using $\cos2\theta$ and the appropriate doubled angular relationships for each cylinder's line of stroke), since a V-angle that yields favorable primary balance does not automatically yield favorable secondary balance — this mirrors the same independent-condition principle seen in in-line multi-cylinder balancing.
- For V-engines with more than two cylinder banks or multiple crank throws (e.g., V6, V8, V12 configurations), the same superposition procedure is extended across all cylinders and crank throws, combining both the V-angle resolution and the axial (couple) considerations from the general multi-plane balancing framework.

### Radial Engine Configuration

**Key Points**

- A **radial engine** arranges multiple cylinders symmetrically around a single crank throw (or a small number of throws), like spokes of a wheel, all sharing a common crank pin (in the simplest, single-row master-rod configuration) via a master connecting rod (for one cylinder) and articulated link rods (for the remaining cylinders).
- Each cylinder's line of stroke is radial, pointing outward from the crank centre at its own fixed angular position (e.g., for a 9-cylinder radial engine, cylinders are spaced at $360°/9 = 40°$ intervals).
- The high degree of rotational symmetry in a radial engine (especially with an **odd** number of cylinders per row, which is standard practice to maintain even firing intervals) tends to produce strong self-cancellation of primary force components when summed vectorially around the full circle, similar in principle to the vector-polygon cancellation seen in symmetric rotating-mass systems.
- **[Inference]** Because of this high rotational symmetry, radial engines with a sufficient number of evenly-spaced cylinders (typically five or more, and virtually always used with an odd count) are generally regarded as inherently well-balanced for primary force with comparatively little added counterweight needed, though secondary and higher-harmonic residuals still require the same independent verification as in other configurations, and exact results depend on the specific cylinder count and master-rod/link-rod geometry used.

### Worked Example: 90° V-Twin Primary Force

**Example**

A 90° V-twin engine has two cylinders, each with reciprocating mass $m = 2.5$ kg and crank radius $r = 0.06$ m, sharing a common crank pin, running at $\omega = 300$ rad/s. The two cylinder lines of stroke are at $+45°$ and $-45°$ from the bisector.

**Step 1 — Individual primary force amplitude (each cylinder):**

$$F = m\omega^2 r = 2.5 \times 300^2 \times 0.06 = 13{,}500 \text{ N}$$

**Step 2 — Resolve each cylinder's force along the bisector (x) and perpendicular (y) directions**, with crank angle $\theta$ measured from the bisector:

Cylinder A (line of stroke at $+45°$): force component along its own stroke is $F\cos\theta$; resolved into bisector coordinates using the $45°$ offset.

Cylinder B (line of stroke at $-45°$): analogous resolution with $-45°$ offset.

Using the standard V-engine result for the $90°$ case, the resultant of the two primary forces has **constant magnitude**:

$$F_R = m\omega^2 r = 13{,}500 \text{ N}$$

and this resultant **rotates** with the crank at angular velocity $\omega$, rather than pulsating along a fixed line.

**Output**

Because the resultant is a constant-magnitude rotating vector, it can be **completely balanced** by a single rotating counterweight of mass-radius product equal to $mr = 2.5 \times 0.06 = 0.15$ kg·m, mounted diametrically opposite on the crankshaft — demonstrating the classic advantage of the 90° V-twin/V-configuration for primary balance.

### V-Engine Force Resolution Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 320">
<text x="100" y="20" font-size="14" font-weight="bold">90-degree V-Engine Force Resolution (svg_diagram)</text>
<line x1="250" y1="280" x2="250" y2="60" stroke="#999" stroke-width="1" stroke-dasharray="4,2" />
<text x="255" y="55" font-size="10">Bisector reference</text>

<line x1="250" y1="200" x2="380" y2="90" stroke="#1f77b4" stroke-width="2" stroke-dasharray="3,2" />
<text x="360" y="85" font-size="10" fill="#1f77b4">Cyl A stroke line (+45deg)</text>

<line x1="250" y1="200" x2="120" y2="90" stroke="#ff7f0e" stroke-width="2" stroke-dasharray="3,2" />
<text x="70" y="85" font-size="10" fill="#ff7f0e">Cyl B stroke line (-45deg)</text>

<circle cx="250" cy="200" r="70" fill="none" stroke="#2ca02c" stroke-width="1.5" stroke-dasharray="2,2" />
<line x1="250" y1="200" x2="300" y2="140" stroke="#d62728" stroke-width="3" />
<text x="305" y="140" font-size="10" fill="#d62728">Resultant F_R (constant mag, rotates with crank)</text>
<circle cx="250" cy="200" r="4" fill="black" />
</svg>

### Balancing Analysis Flow

```mermaid
flowchart TD
    A[Identify engine type: V-engine or radial engine] --> B[Determine each cylinder's line-of-stroke angle relative to reference]
    B --> C[Express each cylinder's primary force as vector along its own stroke line, function of common crank angle theta]
    C --> D[Resolve all vectors into common x-y reference frame]
    D --> E[Sum resolved components to find resultant primary force]
    E --> F{Resultant constant magnitude and rotating, e.g. 90deg V?}
    F -->|Yes| G[Fully balance using single rotating counterweight]
    F -->|No| H[Residual pulsating primary component remains; partial balancing only]
    D --> I[Repeat resolution using cos 2theta terms for secondary force]
    I --> J{Secondary resultant zero or manageable?}
    J -->|No| K[Consider secondary balance shaft or accept residual]
    J -->|Yes| L[Secondary balance achieved]
```

### Practical Considerations

- **[Inference]** The specific V-angle chosen for a given production V-engine is typically a compromise among primary/secondary balance quality, packaging constraints (overall engine width/height), and firing-interval/torque-smoothness requirements, so not all V-engines use the balance-optimal $90°$ angle even though it offers the cleanest primary-force cancellation for a two-cylinder V-pair.
- Radial engines historically saw wide use in aircraft applications partly due to their favorable balance characteristics combined with good power-to-weight ratio and air-cooling geometry, though the balancing advantage is only one of several design factors (others include frontal area, cooling, and reliability) that influenced their historical adoption.
- **[Unverified]** Exact primary/secondary balance quality for a specific radial engine cylinder count (e.g., 7-cylinder vs. 9-cylinder vs. 14-cylinder twin-row) depends on the specific master-rod/articulated-rod geometry and should be verified against that engine's actual kinematic layout rather than assumed purely from cylinder count and symmetry.
- Multi-row radial engines (e.g., twin-row or four-row configurations) introduce additional axial spacing between rows, reintroducing couple-balance considerations analogous to the axial-plane treatment used in general multi-plane and in-line multi-cylinder balancing, layered on top of the single-row angular symmetry benefits.

### Next Steps

- Balancing of in-line multi-cylinder engines (comparison case for parallel-stroke configurations)
- Primary and secondary unbalanced forces (foundational single-cylinder theory)
- Partial balancing of locomotives (rotating-only partial balancing case)
- Master-rod and articulated-rod kinematics in radial engines
- Firing order and torsional vibration in V and radial engine crankshafts