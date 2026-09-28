## Introduction to Modal Analysis


### Overview

Modal analysis is the study of a mechanical system's dynamic characteristics in terms of its **natural frequencies**, **mode shapes**, and **modal damping ratios** — collectively known as the system's **modal parameters**. Rather than analyzing a structure's response directly in physical coordinates (the actual displacements of each mass or point), modal analysis reformulates the problem in terms of independent, uncoupled **modal coordinates**, dramatically simplifying the analysis of complex multi-degree-of-freedom (MDOF) systems. This approach underlies both analytical (theoretical) modal analysis, used to predict a structure's dynamic behavior from its mass and stiffness properties, and experimental modal analysis, used to measure these properties directly from a physical test structure.

### Key Points

- A system with $n$ degrees of freedom possesses $n$ natural frequencies and $n$ corresponding mode shapes.
- Mode shapes possess a mathematical property called **orthogonality**, which allows the coupled equations of motion to be transformed into a set of independent, uncoupled single degree of freedom equations.
- The transformation from physical coordinates to **modal coordinates** is the central technique enabling this simplification, known as **modal decomposition** or **modal superposition**.
- Modal analysis can be performed **analytically** (from a mathematical model) or **experimentally** (from measured vibration test data).

### From Multi-Degree-of-Freedom Equations to Modal Form

For an undamped MDOF system with $n$ degrees of freedom, the equations of motion in matrix form are:

$$[M]\{\ddot{x}\} + [K]\{x\} = \{F(t)\}$$

where $[M]$ and $[K]$ are the $n \times n$ mass and stiffness matrices, $\{x\}$ is the vector of physical displacement coordinates, and $\{F(t)\}$ is the vector of applied forces.

Solving the free-vibration eigenvalue problem $\left([K]-\omega_i^2[M]\right)\{\phi_i\}=\{0\}$ for each of the $n$ natural frequencies $\omega_i$ yields $n$ corresponding **mode shape vectors** $\{\phi_i\}$, each describing the relative pattern of motion across all degrees of freedom when the system vibrates purely at frequency $\omega_i$.

### The Modal Matrix

Collecting all $n$ mode shape vectors as columns forms the **modal matrix** $[\Phi]$:

$$[\Phi] = \left[\{\phi_1\} \ \{\phi_2\} \ \cdots \ \{\phi_n\}\right]$$

This matrix serves as the transformation bridge between physical coordinates $\{x\}$ and **modal coordinates** $\{q\}$ (also called principal or normal coordinates):

$$\{x\} = [\Phi]\{q\}$$

Each modal coordinate $q_i$ represents the time-varying contribution (amplitude) of mode $i$ to the total physical response — the actual physical displacement at any point is the weighted sum of contributions from all modes, weighted by the corresponding entries of the mode shape vectors.

### Orthogonality of Mode Shapes

A fundamental mathematical property of mode shapes derived from the eigenvalue problem is **orthogonality** with respect to both the mass and stiffness matrices:

$$\{\phi_i\}^T[M]\{\phi_j\} = 0 \quad \text{for } i \neq j$$



$$\{\phi_i\}^T[K]\{\phi_j\} = 0 \quad \text{for } i \neq j$$

This orthogonality is the mathematical property that makes modal decomposition possible: when the full modal matrix is used to transform the coupled equations of motion, the off-diagonal (cross-coupling) terms vanish, leaving a set of **independent, uncoupled equations**, one for each mode.

**[Inference]** Orthogonality strictly holds for the classical (undamped or proportionally damped) eigenvalue problem with real-valued mode shapes; systems with general, non-proportional damping do not, in general, possess this same clean real-mode orthogonality property, requiring more advanced complex modal analysis techniques in those cases.

### Diagonalization: Modal Mass and Modal Stiffness

Substituting $\{x\} = [\Phi]\{q\}$ into the matrix equation of motion and pre-multiplying by $[\Phi]^T$:

$$[\Phi]^T[M][\Phi]\{\ddot{q}\} + [\Phi]^T[K][\Phi]\{q\} = [\Phi]^T\{F(t)\}$$

Due to orthogonality, the products $[\Phi]^T[M][\Phi]$ and $[\Phi]^T[K][\Phi]$ become **diagonal matrices**:

$$[\Phi]^T[M][\Phi] = \begin{bmatrix} M_1 & & \\ & M_2 & \\ & & \ddots \end{bmatrix}, \qquad [\Phi]^T[K][\Phi] = \begin{bmatrix} K_1 & & \\ & K_2 & \\ & & \ddots \end{bmatrix}$$

where $M_i = \{\phi_i\}^T[M]\{\phi_i\}$ is the **modal mass** and $K_i = \{\phi_i\}^T[K]\{\phi_i\}$ is the **modal stiffness** of mode $i$. The resulting decoupled equation for each individual mode $i$ is:

$$M_i\ddot{q}_i + K_i q_i = F_i(t)$$

where $F_i(t) = \{\phi_i\}^T\{F(t)\}$ is the **modal force**. Each of these equations is a **completely independent single degree of freedom equation**, with natural frequency:

$$\omega_i = \sqrt{\dfrac{K_i}{M_i}}$$

### Diagram: Modal Decomposition Concept

```mermaid
flowchart TD
    A[Coupled MDOF equations: M*xddot + K*x = F(t), n physical coordinates] --> B[Solve eigenvalue problem: det(K - omega^2*M) = 0]
    B --> C[Obtain n natural frequencies omega_1 ... omega_n]
    C --> D[Obtain n mode shape vectors phi_1 ... phi_n]
    D --> E[Assemble modal matrix Phi from mode shape vectors as columns]
    E --> F[Transform coordinates: x = Phi * q]
    F --> G[Apply orthogonality: Phi^T*M*Phi and Phi^T*K*Phi become diagonal]
    G --> H[Obtain n independent uncoupled SDOF equations, one per mode]
    H --> I[Solve each SDOF modal equation independently for q_i of t]
    I --> J[Transform back to physical response: x = Phi * q]
```

### Modal Superposition for Forced Response

Once each modal equation is solved independently for its modal coordinate time history $q_i(t)$ (using standard SDOF forced-vibration techniques, including damping if a proportional damping model is assumed), the **total physical response** is reconstructed by superposition:

$$\{x(t)\} = \sum_{i=1}^{n}\{\phi_i\}q_i(t) = [\Phi]\{q(t)\}$$

This is the essential power of modal analysis: a potentially large and fully coupled system of $n$ simultaneous differential equations is reduced to $n$ completely independent SDOF problems, each solvable using familiar single degree of freedom methods, with the final result reconstructed by simple linear superposition.

### Modal Truncation

In practical engineering analysis, particularly for systems with many degrees of freedom (such as finite element models with thousands of DOFs), it is rarely necessary to include all $n$ modes in the superposition. Since **higher modes typically contribute progressively less to the overall response** for most practical loading conditions (especially for loads with limited frequency content), the modal series is often **truncated**, retaining only the first several modes that dominate the response of interest:

$$\{x(t)\} \approx \sum_{i=1}^{m}\{\phi_i\}q_i(t), \quad m \ll n$$

This **modal truncation** dramatically reduces computational effort while maintaining acceptable accuracy for the frequency range of engineering interest, and is a standard technique in large-scale structural dynamics and finite element vibration analysis.

**[Inference]** The appropriate number of modes $m$ to retain depends on the frequency content of the applied loading and the frequency range of engineering interest; a common practical guideline is to include all modes with natural frequencies somewhat above the highest significant excitation frequency, though the specific margin required varies by application and is often verified through convergence checks on the response of interest.

### Proportional (Rayleigh) Damping in Modal Analysis

To retain the mathematical convenience of modal decoupling when damping is present, a common simplifying assumption is **proportional damping** (also called Rayleigh damping), where the damping matrix $[C]$ is assumed to be a linear combination of the mass and stiffness matrices:

$$[C] = \alpha[M] + \beta[K]$$

for some constants $\alpha$ and $\beta$. Under this assumption, $[C]$ is **also diagonalized** by the same modal matrix $[\Phi]$ that diagonalizes $[M]$ and $[K]$, allowing each modal equation to retain its independent SDOF form, now including a modal damping term:

$$M_i\ddot{q}_i + C_i\dot{q}_i + K_i q_i = F_i(t)$$

with an associated **modal damping ratio** $\zeta_i$ for each mode. This proportional damping assumption, while a simplification of real physical damping mechanisms, is widely used precisely because it preserves the powerful modal decoupling property.

**[Unverified]** Real structural damping is generally not exactly proportional to $[M]$ and $[K]$; the Rayleigh damping model is an engineering approximation whose accuracy for a specific structure depends on how closely its actual damping distribution matches this assumed form, and this approximation is more commonly justified through practical convenience and reasonable empirical agreement than through a fundamental physical derivation.

### Experimental Modal Analysis (Overview)

While the discussion above describes **analytical modal analysis** (deriving modal parameters from a known mathematical model, such as a finite element model), **experimental modal analysis (EMA)** determines the same modal parameters — natural frequencies, mode shapes, and damping ratios — directly from measured vibration data on a physical structure.

**General experimental procedure:**

1. Excite the structure using a known input (e.g., an instrumented impact hammer, or an electrodynamic shaker with controlled input, such as a swept-sine or random signal).
2. Measure the structure's response (typically acceleration) at multiple points using accelerometers.
3. Compute the **Frequency Response Function (FRF)** at each measurement point, relating output response to input force in the frequency domain.
4. Identify natural frequencies as peaks in the FRF magnitude, extract damping ratios from the sharpness of these peaks (e.g., via the half-power bandwidth method), and reconstruct mode shapes from the relative amplitude and phase of the FRF across all measurement points at each identified natural frequency.

This experimental approach is essential for validating analytical models (such as finite element predictions) against real physical behavior, and for characterizing structures where an accurate analytical model is unavailable or impractical to develop.

### Diagram: Analytical vs. Experimental Modal Analysis

```mermaid
flowchart LR
    A[Physical structure or mathematical model] --> B{Analysis approach?}
    B -- Analytical --> C[Build mass and stiffness matrices from geometry and material properties]
    C --> D[Solve eigenvalue problem numerically or analytically]
    D --> E[Obtain natural frequencies and mode shapes]
    B -- Experimental --> F[Instrument structure with accelerometers and known excitation]
    F --> G[Measure Frequency Response Functions at multiple points]
    G --> H[Identify peaks: natural frequencies; peak sharpness: damping ratios]
    H --> I[Reconstruct mode shapes from relative FRF amplitude and phase]
    E --> J[Compare and validate: analytical model vs. experimental results]
    I --> J
```

### Worked Example: Simple 2-Mode Modal Decomposition Concept

Returning to a 2-DOF system with known mode shapes $\{\phi_1\} = \{1, 2.414\}^T$ and $\{\phi_2\} = \{1, -0.414\}^T$ (consistent with a previously analyzed two-mass spring system), and mass matrix $[M] = \text{diag}(2, 2)$ kg:

**Modal mass for mode 1:**

$$M_1 = \{\phi_1\}^T[M]\{\phi_1\} = \begin{bmatrix}1 & 2.414\end{bmatrix}\begin{bmatrix}2 & 0\\0 & 2\end{bmatrix}\begin{Bmatrix}1\\2.414\end{Bmatrix} = 2(1)^2 + 2(2.414)^2 = 2 + 11.65 = 13.65\ \text{kg}$$

**Modal mass for mode 2:**

$$M_2 = \{\phi_2\}^T[M]\{\phi_2\} = 2(1)^2 + 2(-0.414)^2 = 2 + 0.343 = 2.343\ \text{kg}$$

These modal masses, together with the corresponding modal stiffnesses (computed analogously using $[K]$), define each mode's independent SDOF behavior, confirming that each mode can indeed be treated and solved as its own separate single degree of freedom system once the mode shapes are known.

### Why Modal Analysis Is Central to Vibration Engineering

- **Computational efficiency**: Large finite element models with tens of thousands of degrees of freedom become tractable by reducing the problem to a manageable number of dominant modes.
- **Physical insight**: Mode shapes provide direct visual and quantitative insight into how a structure actually deforms at each natural frequency, guiding design modifications to avoid problematic resonances.
- **Design modification guidance**: Understanding which modes are most easily excited by expected loading, and which areas of a structure experience the largest modal displacement (helping identify optimal locations for stiffening, mass addition, or damping treatment).
- **Model validation**: Experimental modal analysis provides a direct means of verifying that an analytical or finite element model accurately represents the real physical structure's dynamic behavior.

### Conclusion

Modal analysis transforms the potentially complex problem of coupled multi-degree-of-freedom vibration into a set of independent, uncoupled single degree of freedom problems, one for each natural mode of the system, by exploiting the orthogonality property of mode shapes with respect to the mass and stiffness matrices. This modal decomposition — whether derived analytically from a mathematical model or extracted experimentally from measured vibration data — underlies virtually all practical structural dynamics analysis, from simple multi-mass systems through large-scale finite element models, and provides both the computational efficiency and physical insight necessary for effective vibration-conscious mechanical and structural design.

**Related Topics**

- Two degree of freedom systems and the origin of coupled equations of motion
- Multi-degree-of-freedom systems and eigenvalue extraction methods
- Experimental modal analysis: frequency response functions and modal testing techniques
- Finite element modal analysis and mesh convergence
- Proportional (Rayleigh) damping and its limitations in structural dynamics