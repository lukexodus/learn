## Continuity Equation and Conservation of Mass


### Physical Basis: Conservation of Mass

The continuity equation is the direct mathematical expression of the **principle of conservation of mass** applied to fluid flow: in the absence of a source or sink within a control volume, mass cannot be created or destroyed as it flows through a system. For fluid flowing through a pipe, hose, or hydraulic circuit, this means that the mass flow rate entering any section of the circuit must equal the mass flow rate leaving it, provided there is no accumulation of fluid within that section (i.e., steady-state flow).

### General Continuity Equation

For a fluid flowing through a conduit of varying cross-sectional area, the general (compressible-flow) form of the continuity equation is:

$$\rho_1 A_1 v_1 = \rho_2 A_2 v_2$$

where:

- $\rho$ = fluid density at each section
- $A$ = cross-sectional flow area at each section
- $v$ = average fluid velocity at each section

This equation states that the mass flow rate ($\dot{m} = \rho A v$) is conserved between any two points along a flow path with no branching, leakage, or accumulation.

### Incompressible Flow Simplification

Hydraulic fluids are, for nearly all practical engineering purposes, treated as **incompressible** — meaning density does not change appreciably with pressure across the normal operating range of a hydraulic system. Under this assumption, $\rho_1 = \rho_2$, and density cancels out of the general continuity equation, yielding the simplified and far more widely used form:

$$A_1 v_1 = A_2 v_2 = Q$$

where $Q$ is the **volumetric flow rate**, a constant along the flow path (again, assuming no branching or leakage). This is the form of the continuity equation used in the overwhelming majority of hydraulic system calculations.

Since $Q = A \times v$, it follows directly that:

$$v = \frac{Q}{A}$$

This relationship is the single most frequently applied fluid-mechanics equation in practical hydraulic circuit design, since it directly relates pump flow output, actuator velocity, and internal conduit/actuator geometry.

### Application 1 — Cylinder Extension Speed

For a hydraulic cylinder receiving flow $Q$ into its cap-side (piston-side) chamber, the extension speed of the piston rod is:

$$v_{ext} = \frac{Q}{A_{piston}}$$

where $A_{piston}$ is the full bore area of the piston:

$$A_{piston} = \frac{\pi D^2}{4}$$

with $D$ the bore diameter.

### Application 2 — Cylinder Retraction Speed and the Rod-Area Effect

A critical and frequently tested consequence of the continuity equation in double-acting hydraulic cylinders arises from the asymmetry between the cap-side (full bore) area and the rod-side (annular) area, since the piston rod occupies part of the rod-side chamber's cross-section.

The rod-side annular area is:

$$A_{rod\_side} = \frac{\pi (D^2 - d^2)}{4}$$

where $d$ is the rod diameter.

Because $A_{rod\_side} < A_{piston}$, applying the same continuity relationship $v = Q/A$ for retraction with the same input flow $Q$ yields a **faster retraction speed than extension speed** for the same pump flow rate:

$$v_{ret} = \frac{Q}{A_{rod\_side}} > v_{ext} = \frac{Q}{A_{piston}}$$

This is a direct, non-intuitive consequence of continuity/conservation of mass that has major practical design implications: regenerative circuits, meter-out flow control valve sizing, and cylinder synchronization calculations all depend on correctly accounting for this rod-area asymmetry.

### Worked Example — Cylinder Speed Calculation

A hydraulic cylinder has a bore diameter of $D = 8 \text{ cm}$ and a rod diameter of $d = 4.5 \text{ cm}$. Pump flow is $Q = 40 \text{ L/min}$.

**Step 1 — Calculate piston (cap-side) area:**

$$A_{piston} = \frac{\pi (8)^2}{4} = \frac{\pi \times 64}{4} = 50.27 \text{ cm}^2$$

**Step 2 — Calculate rod-side annular area:**

$$A_{rod\_side} = \frac{\pi (8^2 - 4.5^2)}{4} = \frac{\pi (64 - 20.25)}{4} = \frac{\pi \times 43.75}{4} = 34.36 \text{ cm}^2$$

**Step 3 — Calculate extension speed:**

Converting flow to consistent units: $Q = 40 \text{ L/min} = 40{,}000 \text{ cm}^3/\text{min}$

$$v_{ext} = \frac{40{,}000 \text{ cm}^3/\text{min}}{50.27 \text{ cm}^2} = 795.7 \text{ cm/min} \approx 7.96 \text{ m/min}$$

**Step 4 — Calculate retraction speed (same input flow):**

$$v_{ret} = \frac{40{,}000 \text{ cm}^3/\text{min}}{34.36 \text{ cm}^2} = 1{,}164.1 \text{ cm/min} \approx 11.64 \text{ m/min}$$

The retraction speed is approximately 46% faster than the extension speed for the identical input flow rate — a direct result of the reduced rod-side flow area, entirely consistent with the continuity equation.

### Application 3 — Flow Branching and Parallel Circuits

Where a flow path branches into multiple parallel paths (e.g., a flow divider feeding two actuators, or leakage at a fitting), conservation of mass requires that the sum of flows leaving the branch point equal the flow entering it:

$$Q_{in} = Q_1 + Q_2 + \dots + Q_n$$

This principle underlies the analysis of flow-divider circuits, regenerative circuits (where rod-side exhaust flow is redirected back into the cap-side supply), and leakage accounting in circuit diagnostics.

### Continuity in a Cylinder System (svg_diagram)

<svg viewBox="0 0 740 300" xmlns="http://www.w3.org/2000/svg" font-family="Arial, sans-serif">
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Continuity Equation in a Double-Acting Cylinder (svg_diagram)</text>
<rect x="80" y="90" width="400" height="90" fill="#dfe9f5" stroke="#3b6ea5" stroke-width="2"/>
<rect x="440" y="105" width="180" height="60" fill="#b0c4de" stroke="#3b6ea5" stroke-width="2"/>
<rect x="600" y="120" width="18" height="30" fill="#555"/>
<line x1="30" y1="135" x2="80" y2="135" stroke="#333" stroke-width="3" marker-end="url(#arrIn)"/>
<text x="30" y="120" font-size="11" fill="#1a1a1a">Q in</text>

<text x="260" y="140" text-anchor="middle" font-size="12" fill="`#1a3a5c`">Cap-side (piston area A₁)</text>

<text x="530" y="140" text-anchor="middle" font-size="11" fill="`#1a3a5c`">Rod-side (A₂ < A₁)</text>

<text x="260" y="220" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1a1a1a`">v₁ = Q / A₁ (extension)</text>

<text x="530" y="220" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1a1a1a`">v₂ = Q / A₂ (retraction)</text>

<text x="400" y="250" text-anchor="middle" font-size="12" fill="`#a53b3b`">Since A₂ < A₁ → v₂ > v₁</text>

<defs>
<marker id="arrIn" markerWidth="8" markerHeight="8" refX="4" refY="4" orient="auto">
<path d="M0,0 L8,4 L0,8 z" fill="#333"/>
</marker>
</defs>
</svg>

### Logical Flow: From Mass Conservation to Cylinder Sizing

```mermaid
flowchart TD
    A[Conservation of mass<br/>no creation/destruction of fluid mass] --> B[General continuity equation<br/>rho1 A1 v1 = rho2 A2 v2]
    B --> C{Fluid incompressible?}
    C -->|Yes, standard hydraulic assumption| D[Simplified continuity<br/>A1 v1 = A2 v2 = Q]
    D --> E[Actuator velocity<br/>v = Q / A]
    E --> F[Cap-side vs rod-side area asymmetry]
    F --> G[Retraction faster than extension<br/>for same input flow]
    D --> H[Flow branching / parallel paths<br/>Qin = sum of Qout]
```

### Key Points

- The continuity equation is the fluid-mechanics expression of conservation of mass: mass flow rate is conserved along a flow path with no accumulation, branching, or leakage.
- For hydraulic fluid, treated as incompressible, the equation simplifies to $A_1 v_1 = A_2 v_2 = Q$, making volumetric flow rate $Q$ the conserved quantity along a simple flow path.
- The relationship $v = Q/A$ is the primary tool for calculating actuator velocity from pump flow and actuator geometry.
- Double-acting cylinders exhibit a critical asymmetry: the rod-side annular area is smaller than the cap-side piston area, so retraction speed exceeds extension speed for the same input flow rate — a direct, quantifiable consequence of continuity.
- At flow branch points (dividers, regenerative circuits, leakage paths), the sum of outflows must equal the inflow, per conservation of mass.

**Next Steps**

- Bernoulli's equation and energy conservation in flowing fluids
- Regenerative hydraulic circuits exploiting the rod-side/cap-side area difference
- Reynolds number, laminar vs. turbulent flow regimes in hydraulic conduits
- Pressure drop and head loss calculations through pipes, fittings, and valves
- Cylinder synchronization techniques in multi-actuator hydraulic circuits