## Bioinspired and Evolutionary Design Approaches


### Overview

Bioinspired and evolutionary design approaches borrow from biology in two ways:

1. **Structure-inspired design (biomimicry):** copying or abstracting geometries and material architectures from organisms, such as trabecular bone, honeycombs, nacre, plant stems, sponge skeletons, and branching vascular networks.
2. **Process-inspired design (algorithms):** copying the mechanisms that produce those structures. These include adaptive bone remodeling, tree growth, natural selection, swarm behavior, and slime-mould network formation. They become computational design algorithms: remodeling-based growth rules, evolutionary structural optimization, genetic algorithms, evolution strategies, particle swarms, and quality-diversity search.

Additive manufacturing (AM) suits both. It can build hierarchical, graded, and internally complex geometries that conventional processes cannot, and the geometries produced by bioinspired algorithms are often irregular and organic.

**Topology optimization refresher.** Topology optimization finds the distribution of material in a design domain that best meets an objective under constraints. The standard gradient-based formulation (SIMP, Solid Isotropic Material with Penalization) minimizes compliance $C$ subject to a volume limit:

$$\min_{\mathbf{x}}\; C=\mathbf{f}^{T}\mathbf{u}\quad\text{s.t.}\quad \mathbf{K}(\mathbf{x})\mathbf{u}=\mathbf{f},\;\; \sum_e v_e x_e \le V^{*}$$

with element stiffness interpolated as $E(x_e)=E_{min}+x_e^{p}\,(E_0-E_{min})$. Here $\mathbf{K}$ is the global stiffness matrix, $\mathbf{u}$ the displacement vector, $\mathbf{f}$ the load vector, $x_e\in[0,1]$ the element density, $v_e$ the element volume, $V^{*}$ the allowed volume, and $p$ the penalty exponent (commonly 3). Bioinspired and evolutionary methods address the same kind of problem. They differ in how they search: by heuristic rules, by discrete add/remove updates, or by population-based stochastic search.

**Key Points**

- Bioinspired design is useful when function is abstracted (load path, hierarchy, grading, branching rule), not when form is copied without regard to scale, material, or process.
- Remodeling and growth rules (Wolff's law, uniform-stress axiom) give fast, physically motivated heuristics. They are not guaranteed optimal.
- Evolutionary Structural Optimization (ESO) and Bi-directional ESO (BESO) are element-level add/remove heuristics. BESO with a compliance sensitivity number and a filter is a practical, mesh-independent method. ESO and BESO are not population-based genetic algorithms despite the name.
- Population-based algorithms (genetic algorithms, evolution strategies, differential evolution, particle swarm) are gradient-free. They handle non-differentiable, discrete, multi-objective, and simulation-in-the-loop problems, but their cost grows quickly with the number of design variables.
- Encoding is the most important design decision. Evolving a few dozen parameters of a lattice, Voronoi, or implicit-field model is tractable. Evolving every voxel is not.
- AM constraints (overhang angle, minimum feature size, powder escape, anisotropy, as-built geometry deviation) must be inside the evolutionary loop, or the best-scoring design may be unbuildable.
- All parameter values, thresholds, and rates in this reference are commonly reported starting points. They depend on the problem, material, machine, and software, and must be validated.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Biomimetics / biomimicry | Transfer of principles from biological systems to engineering design (ISO 18458 defines terminology and methodology) |
| Functional adaptation | The tendency of living bone to change density and architecture in response to mechanical load (Wolff's law, Roux) |
| Strain energy density (SED) | Elastic energy stored per unit volume, $U=\tfrac12\boldsymbol{\sigma}:\boldsymbol{\varepsilon}$ |
| Hard-kill / soft-kill | Hard-kill removes elements entirely. Soft-kill gives them a very small stiffness so they can be re-admitted |
| ESO / BESO | Evolutionary Structural Optimization / Bi-directional ESO, which add or remove elements using sensitivity or stress criteria |
| Sensitivity number | A scalar that ranks elements by how much their removal would hurt the objective |
| Genetic algorithm (GA) | Population-based search with selection, crossover, and mutation on encoded designs |
| Evolution strategy (ES) | Population-based search that mutates real-valued vectors with self-adapted step sizes. CMA-ES is a widely used variant |
| Fitness | The scalar (or vector) quality measure the algorithm tries to optimize |
| Genotype / phenotype | The encoded representation that is evolved / the decoded geometry that is evaluated |
| Pareto front | The set of non-dominated designs in a multi-objective problem |
| Quality-diversity (QD) | Algorithms that return many high-performing designs spread across descriptors, such as MAP-Elites |
| Generative (developmental) encoding | A compact program or function that grows a structure, so one gene can influence many features |
| Murray's law | A branching rule that relates parent and child channel radii in an efficient flow network |
| Hierarchical structure | A structure with distinct architecture at several length scales |

**Gibson–Ashby scaling refresher.** For cellular solids, effective modulus scales with relative density $\rho_r$ as $E^{*}/E_s=C\,\rho_r^{\,n}$, where $E_s$ is the parent material modulus, $n\approx2$ for bending-dominated cells, and $n\approx1$ for stretch-dominated cells. It is used below to translate density fields into lattice parameters.

---

### Taxonomy of Approaches

```mermaid
flowchart TD
    A["Bioinspired and evolutionary design"] --> B["Structure-inspired (biomimicry)"]
    A --> C["Process-inspired (algorithms)"]
    B --> B1["Morphology: trabeculae, honeycomb, TPMS, Voronoi"]
    B --> B2["Material architecture: nacre, Bouligand, graded fibers"]
    B --> B3["Networks: Murray's law, constructal, vascular"]
    C --> C1["Adaptive growth: remodeling, CAO, SKO"]
    C --> C2["Evolutionary add/remove: ESO, BESO"]
    C --> C3["Population search: GA, ES, DE, GP"]
    C --> C4["Swarm and colony: PSO, ACO, Physarum"]
    C --> C5["Quality-diversity: MAP-Elites, novelty search"]
```

---

### Biological Design Principles Relevant to AM

#### Recurring Principles

1. **Load-path alignment:** material is placed along principal stress trajectories (trabecular alignment in the femoral head, grain direction in wood).
2. **Functional grading:** properties change smoothly in space (dense cortical shell, porous cancellous core; fibre density gradients in bamboo culms).
3. **Hierarchy:** structure at nano, micro, meso, and macro scales gives combinations of stiffness and toughness that single-scale designs struggle to reach.
4. **Multifunctionality:** one structure carries load, transports fluid, regulates heat, and supports tissue growth.
5. **Material economy and adaptation:** biological structures grow where needed and resorb where not, within the limits of growth, metabolism, and repair.
6. **Crack and failure management:** soft interfaces, sliding platelets, and fibre bridging localize damage and add toughness.

#### Natural Exemplars and AM Transfer

| Biological system | Structural feature | Function | AM transfer | Caveat |
| --- | --- | --- | --- | --- |
| Trabecular (cancellous) bone | Stress-aligned, irregular open-cell network | Lightweight load transfer, tissue ingrowth | Voronoi and stress-aligned lattices, graded porosity | Bone is a remodeling living tissue, while AM lattices are static |
| Cortical bone | Osteonal (lamellar, fibre-reinforced) microstructure | Toughness through crack deflection | Fibre-oriented composites, layered printing | Anisotropy depends on build orientation |
| Nacre (mother of pearl) | Hard platelets in a soft organic matrix ("brick and mortar") | High toughness through platelet sliding | Multi-material jetting of stiff/soft phases | Biological scale and mineral phase are not reproduced by most AM processes |
| Mantis-shrimp dactyl club | Helicoidal (Bouligand) fibre layers | Impact and fracture resistance | Rotated-ply fibre or layered architectures | Needs fibre-orientation control |
| Bamboo and plant stems | Hollow tube, radial fibre gradient, diaphragms at nodes | Bending and buckling resistance | Graded tubes, hollow struts with internal ribs | Wall thickness must exceed AM minimums and allow powder removal |
| Venus' flower basket sponge (*Euplectella*) | Square grid with diagonal bracing, cylindrical cage | Delayed buckling and improved strength per mass | Diagonally braced lattice cages (reported in the literature to improve buckling resistance) | Tested relative to other lattices, not to every alternative |
| Diatom frustules | Hierarchical porous silica shell | High strength-to-weight, filtration | Hierarchical porous shells | Brittle ceramic behavior |
| Butterfly wing scales (e.g., *Callophrys rubi*) | Gyroid-type network | Structural colour | Gyroid TPMS lattices | Optical function depends on nanometre scale |
| Bird pneumatic bone | Thin hollow shell with internal struts | Light bending resistance | Hollow sections with internal bracing | Internal struts need powder escape paths |
| Vascular and respiratory networks | Hierarchical branching channels | Efficient fluid transport | Heat exchangers, manifolds, microfluidic channels | Minimum channel size and powder removal limit the number of generations |
| Shark skin, lotus leaf, gecko foot | Surface micro-texture | Drag reduction, wetting, adhesion | Textured surfaces by AM or post-processing | Textures are often below the process resolution |

#### Methodology and Cautions

Biomimetic design usually follows two directions:

- **Biology push:** start from an interesting organism, extract the functional principle, abstract it, and test it on a problem.
- **Problem pull:** start from an engineering need, search biology for solutions to the same function, and abstract.

Both end with an engineering model and validation. ISO 18458 and the VDI 6220 guideline describe the process. Cautions:

- **Form is not function.** Copying a shape without its material, scale, or loading conditions often fails to reproduce the benefit.
- **Biology satisfices.** Natural structures are shaped by multiple objectives and constraints (growth, metabolism, repair, history), so they are not guaranteed mechanical optima for an engineering requirement.
- **Material mismatch.** Biological composites are hydrated, anisotropic, and rate-dependent. AM metals, polymers, and ceramics behave differently, including their anisotropy from layer-wise build.
- **Scale effects.** Mechanisms that work at the micrometre scale may not scale to centimetres, and the reverse also applies.

---

### Adaptive Growth and Remodeling Algorithms

#### Wolff's Law and Functional Adaptation

Wolff (1892) and Roux described how bone adapts its architecture to load. Frost's mechanostat model adds strain thresholds: below a lower window bone is resorbed, within a window it is maintained, and above an upper window it is built. Remodeling simulations (Weinans, Huiskes, Grootenboer, 1992 and later work) express this as a stimulus-driven density update. One common form uses the strain energy per unit density as the stimulus:

$$\psi=\frac{U}{\rho}$$



$$\frac{d\rho}{dt}=\begin{cases}B\left(\psi-(1+s)\,k\right) & \psi>(1+s)\,k\\[4pt] 0 & (1-s)\,k\le\psi\le(1+s)\,k\\[4pt] B\left(\psi-(1-s)\,k\right) & \psi<(1-s)\,k\end{cases}$$

Here $\rho$ is the apparent density of an element, $U$ the strain energy density, $k$ the reference stimulus (set point), $s$ the half-width of the "lazy zone" (dead zone), and $B$ a rate constant. Density is clipped between $\rho_{min}$ and $\rho_{max}$. Iterating the finite element solution and the density update gives a converged density field that resembles trabecular patterns. The model constants are calibrated or assumed, and many variants exist.

**Use in AM design:**

1. Run the remodeling loop on a design domain with the service loads.
2. Map the final density $\rho$ to a relative density $\rho_r$ and then invert a lattice property law (such as Gibson–Ashby) to obtain a local strut diameter or sheet thickness.
3. Generate a graded lattice (strut, Voronoi, or TPMS) from that field.
4. Verify the realized stiffness by homogenized or fully resolved finite element analysis.

#### Axiom of Uniform Stress, CAO, and SKO

Mattheck and Burkhardt (1990) proposed that trees grow to even out surface stress, adding wood at stress peaks and not at low-stress regions. Two computational methods follow from this idea:

- **Computer-Aided Optimization (CAO):** growth is simulated by making high-stress regions "swell" through a thermal-expansion analogy, which smooths notches and reduces stress concentrations.
- **Soft Kill Option (SKO):** the modulus of low-stressed regions is reduced, and that of highly stressed regions is increased, with a rule that links modulus to a stress or SED measure.

These methods are mostly used for stress-concentration relief and shape optimization of load-bearing parts such as brackets, notches, and joints. They are efficient but heuristic: they equalize stress and do not directly minimize compliance, so the result may not be optimal for another objective.

---

### Evolutionary Structural Optimization (ESO) and Bi-directional ESO (BESO)

#### ESO

ESO (Xie and Steven, 1993) starts from a full design domain and removes inefficient material in steps:

1. Run a finite element analysis.
2. Compute the von Mises stress $\sigma^{vM}_e$ of each element and the maximum $\sigma^{vM}_{max}$.
3. Delete elements that satisfy

$$\frac{\sigma^{vM}_e}{\sigma^{vM}_{max}}<RR_i$$

where $RR_i$ is the current rejection ratio.

4. Repeat until no more elements meet the criterion (steady state).

5. Increase the rejection ratio, $RR_{i+1}=RR_i+ER$, where $ER$ is the evolutionary rate, and continue.

Commonly cited starting values are $RR_0\approx 1\,\%$ and $ER\approx 1\,\%$. Because ESO only removes elements, a wrongly removed element is never restored, and published analyses (for example Zhou and Rozvany, 2001) showed that stress-based rejection can produce results that are not optimal for some problems. The stress criterion is a heuristic, not a general optimality condition.

#### BESO

BESO (Querin, Steven, Xie, 1998, with later convergent and mesh-independent formulations by Huang and Xie) allows both removal and addition. The compliance-based, soft-kill version is standard today.

**Binary design variables:** $x_e\in\{x_{min},1\}$, where $x_{min}$ is small (commonly $10^{-3}$) so the stiffness matrix stays non-singular.

**Sensitivity number.** With mean compliance defined as $C=\tfrac12\mathbf{f}^{T}\mathbf{u}$ and the penalized interpolation $E=x^{p}E_0$, the sensitivity number is the (scaled) negative derivative of compliance:

$$\alpha_e=-\frac{1}{p}\frac{\partial C}{\partial x_e}=\frac12\,x_e^{\,p-1}\,\mathbf{u}_e^{T}\mathbf{K}_e^{0}\,\mathbf{u}_e$$

Here $\mathbf{u}_e$ is the element displacement vector and $\mathbf{K}_e^{0}$ the stiffness matrix of a solid element. For solid elements ($x_e=1$) this is half the element strain energy. For void elements it is scaled by $x_{min}^{\,p-1}$. A large $\alpha_e$ means that removing the element would raise compliance a lot.

**Filtering and history.** To avoid mesh dependence and checkerboard patterns, sensitivities are smoothed over a radius $r_{min}$:

$$\alpha_e^{f}=\frac{\sum_{j}w_{ej}\,\alpha_j}{\sum_{j}w_{ej}},\qquad w_{ej}=\max\left(0,\;r_{min}-\Delta(e,j)\right)$$

where $\Delta(e,j)$ is the distance between element centres. History averaging, $\alpha_e^{k}\leftarrow\tfrac12\left(\alpha_e^{k}+\alpha_e^{k-1}\right)$, stabilizes convergence.

**Volume evolution.** The target volume fraction at iteration $k+1$ is

$$V_{k+1}=\max\left(V_k\,(1-ER),\;V^{*}\right)$$

where $V^{*}$ is the final target fraction. Typical literature values are $ER\approx1$–$2\,\%$, $p=3$, and $r_{min}$ of a few element widths.

**Update.** Elements are ranked by $\alpha^{f}_e$. A threshold is chosen so that the new volume equals $V_{k+1}$, and elements above it become solid while those below it become void. An admission ratio can cap how many elements are added per iteration.

**Convergence.** Iteration stops when the volume has reached $V^{*}$ and the change in objective over the last few iterations is below a tolerance (for example, the relative change of the compliance moving average over $N=5$ iterations falls below a small value such as $10^{-4}$).

```mermaid
flowchart TD
    A["Discretize domain, set loads, supports, V*, ER, r_min"] --> B["Initialize x_e (usually all solid)"]
    B --> C["Finite element analysis"]
    C --> D["Compute sensitivity numbers"]
    D --> E["Filter and average with previous iteration"]
    E --> F["Compute next target volume V(k+1)"]
    F --> G["Threshold: top-ranked elements solid, others soft-void"]
    G --> H{"V = V* and objective converged?"}
    H -- "No" --> C
    H -- "Yes" --> I["Post-process: smooth, extract geometry, AM check"]
```

#### ESO/BESO Compared With Gradient-Based Methods

- BESO uses first-order sensitivities, so it is closely related to SIMP in information content, but it enforces a discrete (solid/void) design at every iteration. This gives crisp boundaries without a separate projection step.
- Volume is controlled explicitly and monotonically, which is convenient for lightweighting studies.
- Convergence behavior can oscillate, and results depend on the filter radius and evolution rate. Results should be checked against a second method for critical designs.
- Extending BESO to stress, buckling, or fatigue constraints needs additional sensitivity formulations, and stress-constrained BESO is less mature than stiffness-based BESO [Inference].

---

### Population-Based Evolutionary and Swarm Algorithms

#### Genetic Algorithms

A GA (Holland, 1975) maintains a population of encoded designs. Each generation:

1. **Evaluate** fitness for every individual (a finite element or surrogate run).
2. **Select** parents with a bias toward better fitness (tournament selection, roulette wheel, rank selection).
3. **Recombine** parents (single-point, uniform, or simulated binary crossover; blend crossover for real values).
4. **Mutate** offspring (bit flips for binary genes, Gaussian or polynomial mutation for real genes).
5. **Replace** the population, usually with **elitism** that carries the best few individuals forward unchanged.

Commonly used starting values: crossover probability 0.8–0.9, mutation probability about $1/L$ per gene for a chromosome of $L$ genes, tournament size 2–3. These are tuned per problem.

#### Evolution Strategies and CMA-ES

Evolution strategies work on real-valued vectors and use the notation $(\mu/\rho\,{+},\,\lambda)$ for parents, mixing number, and offspring. CMA-ES (Hansen and Ostermeier, 2001) adapts a multivariate normal search distribution:

$$\mathbf{x}_k^{(g+1)}\sim\mathbf{m}^{(g)}+\sigma^{(g)}\,\mathcal{N}\left(\mathbf{0},\mathbf{C}^{(g)}\right),\qquad k=1,\dots,\lambda$$

Here $\mathbf{m}$ is the distribution mean, $\sigma$ the global step size, and $\mathbf{C}$ the covariance matrix, which learns correlations between variables. CMA-ES is well suited to continuous, moderately sized (tens to low hundreds of variables) problems, such as the parameters of a graded lattice or implicit-field model.

#### Differential Evolution

DE (Storn and Price, 1997) builds a trial vector from the difference of population members:

$$\mathbf{v}_i=\mathbf{x}_{r1}+F\,(\mathbf{x}_{r2}-\mathbf{x}_{r3})$$

Here $r1,r2,r3$ are distinct random indices and $F$ is a scale factor. The trial vector is mixed with $\mathbf{x}_i$ by binomial crossover (rate $CR$) and kept if it is at least as good. Commonly suggested settings are population size 5–10 times the number of variables, $F\approx0.4$–$1.0$, and $CR$ between 0.1 and 1.

#### Particle Swarm Optimization

PSO (Kennedy and Eberhart, 1995) moves particles through the design space under the influence of their own best position $\mathbf{p}_i$ and the swarm's best position $\mathbf{g}$:

$$\mathbf{v}_i\leftarrow w\,\mathbf{v}_i+c_1 r_1(\mathbf{p}_i-\mathbf{x}_i)+c_2 r_2(\mathbf{g}-\mathbf{x}_i),\qquad \mathbf{x}_i\leftarrow\mathbf{x}_i+\mathbf{v}_i$$

Here $r_1,r_2$ are uniform random numbers in $[0,1]$. Constriction-based settings of $w\approx0.73$ and $c_1=c_2\approx1.5$ are common starting points.

#### Genetic Programming and Symbolic Evolution

Genetic programming (GP) evolves expression trees or programs. In AM it is used to:

- evolve implicit-function formulas that define lattice geometry or local density fields,
- evolve rules for generative geometry, and
- perform symbolic regression, deriving compact property models (for example effective stiffness as a function of lattice parameters) from simulation or test data.

#### Colony, Network, and Other Bioinspired Heuristics

- **Ant colony optimization (ACO):** pheromone-guided path construction, used for routing, assembly sequences, and toolpath or support-layout problems.
- **Physarum (slime mould) network models:** Tero et al. (2010) showed that a flow-feedback model, in which tubes thicken with flux and thin without it, generates networks comparable in cost and robustness to a human-designed rail network. The same rule can generate branching channel or truss layouts.
- **Simulated annealing:** physics-inspired and not biological, but frequently used with evolutionary methods.

#### Multi-Objective Evolution

Real AM problems rarely have one objective (mass, stiffness, fatigue life, build time, support volume, permeability). A design $\mathbf{x}_a$ **dominates** $\mathbf{x}_b$ for minimization if

$$f_i(\mathbf{x}_a)\le f_i(\mathbf{x}_b)\ \ \forall i\quad\text{and}\quad \exists\,j:\ f_j(\mathbf{x}_a)<f_j(\mathbf{x}_b)$$

The non-dominated set is the Pareto front. NSGA-II (Deb et al., 2002) ranks the population by non-dominated sorting and preserves spread through a crowding-distance measure. Alternatives include MOEA/D (decomposition into scalar subproblems) and indicator-based methods. A common front-quality measure is the **hypervolume** relative to a reference point $\mathbf{r}$:

$$HV(P,\mathbf{r})=\lambda\left(\bigcup_{\mathbf{p}\in P}\left[\mathbf{p},\mathbf{r}\right]\right)$$

where $\lambda$ is the Lebesgue measure (volume) of the region dominated by set $P$ and bounded by $\mathbf{r}$. Larger is better, and it is comparable only when the same reference point and normalization are used.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 345" width="760" height="345" role="img">
<rect width="760" height="345" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pareto Front of Evolved Designs (svg_diagram)</text>
<line x1="80" y1="290" x2="700" y2="290" stroke="#333333" stroke-width="2" />
<line x1="80" y1="290" x2="80" y2="50" stroke="#333333" stroke-width="2" />
<text x="390" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Mass (minimize) →</text>
<text transform="rotate(-90 32 170)" x="32" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Compliance (minimize) →</text>
<g fill="#9aa5b1" stroke="#5d6b79">
<circle cx="200" cy="125" r="5" />
<circle cx="160" cy="110" r="5" />
<circle cx="250" cy="160" r="5" />
<circle cx="330" cy="185" r="5" />
<circle cx="430" cy="205" r="5" />
<circle cx="500" cy="215" r="5" />
<circle cx="610" cy="235" r="5" />
</g>
<polyline points="120,90 150,140 200,180 270,208 370,228 520,245" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<g fill="#2e7d32" stroke="#1b4d1f">
<circle cx="120" cy="90" r="6" />
<circle cx="150" cy="140" r="6" />
<circle cx="200" cy="180" r="6" />
<circle cx="270" cy="208" r="6" />
<circle cx="370" cy="228" r="6" />
<circle cx="520" cy="245" r="6" />
</g>
<circle cx="120" cy="245" r="6" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="130" y="268" font-family="Arial, sans-serif" font-size="11" fill="#b03a2e">Ideal point (unreachable)</text>
<circle cx="450" cy="62" r="6" fill="#2e7d32" stroke="#1b4d1f" />
<text x="465" y="66" font-family="Arial, sans-serif" font-size="12" fill="#111111">Non-dominated (Pareto) designs</text>
<circle cx="450" cy="84" r="5" fill="#9aa5b1" stroke="#5d6b79" />
<text x="465" y="88" font-family="Arial, sans-serif" font-size="12" fill="#111111">Dominated designs</text>
<circle cx="450" cy="106" r="6" fill="#ffffff" stroke="#b03a2e" stroke-width="2" />
<text x="465" y="110" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ideal point</text>
<text x="380" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Both objectives are minimized, so lower-left is better. Illustrative positions, not computed data.</text>
</svg>

#### Quality-Diversity and Novelty Search

Standard optimizers return one best design. Quality-diversity methods such as **MAP-Elites** (Mouret and Clune, 2015) return an archive of the best design found in each cell of a user-defined descriptor space (for example porosity and anisotropy ratio, or mass and build height). **Novelty search** rewards behavioral difference rather than fitness. These suit generative design, where the designer wants a range of high-performing, structurally different options.

#### Interactive Evolution

In interactive evolutionary computation, a human assigns or adjusts fitness (aesthetics, ergonomics, preferences). It is often combined with objective measures when part of the design goal cannot be written as an equation.

---

### Encodings for AM Structures

The genotype defines the search space. Choose the smallest encoding that can represent a useful range of designs.

| Encoding | Genes | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Direct voxel or element map | One binary or real gene per element | Maximum freedom | Search space grows as $2^{N}$, which is intractable for population search at realistic mesh sizes |
| Parametric lattice | Cell type, cell size, strut diameter, grading exponents | Compact, manufacturable, interpretable | Limited design freedom |
| Voronoi / seed-point model | Seed coordinates and strut radii | Bone-like, irregular, tunable | Many seeds are needed for fine control, and strut thickness may violate minimum size |
| Implicit field / TPMS parameters | Coefficients of a level-set function, local thickness or period fields | Smooth, self-supporting, graded | Property prediction needs homogenization or simulation |
| Moving morphable components or primitives | Position, size, and angle of beams or plates | Explicit geometry, fewer variables than voxels | Component overlap logic and limited topology variety |
| L-system / grammar | Production rules and iteration count | Plant-like branching, hierarchical growth | Mapping rule changes to performance can be non-smooth |
| Generative network encoding (CPPN) | Weights and connections of a function network of coordinates (Stanley, 2007) | Regularity, symmetry, repetition, scale-free detail | Hard to impose manufacturing constraints directly |

Generative encodings were used in work on evolving 3D objects and soft robots (Clune and Lipson, 2011; Cheney et al., 2013), where a compact genome produced structured, regular, and sometimes biologically reminiscent bodies. A well-known example of evolutionary design is the genetic-algorithm-designed NASA ST5 spacecraft antenna, whose non-intuitive form was produced by evolution rather than by hand.

**Search-space reasoning:** for a binary encoding of $N$ elements there are $2^{N}$ possible designs. A 3D model with 24,000 elements has about $10^{7224}$ possibilities, so any population search must rely on structure (a compact encoding or a gradient-informed update), not enumeration.

---

### Manufacturing Constraints in the Evolutionary Loop

An evolutionary algorithm will exploit any gap in the constraint definition. Build the AM constraints into decoding, repair, or the fitness function:

| Constraint | Typical handling |
| --- | --- |
| Minimum feature size (strut, wall, hole) | Filter or projection at decode time, minimum thickness bounds in the gene ranges, or penalty from a geometric check |
| Maximum feature size or thickness | Bound the genes, or penalize local thick sections that cause heat accumulation |
| Overhang / self-support | Overhang filter (Langelaar, 2016 describes an AM filter for topology optimization), strut-angle constraint in lattice genes, or penalty on unsupported area |
| Powder or resin escape | Connectivity check on the void phase, a minimum number of openings, minimum window size |
| Build orientation | Include orientation as a gene, or evaluate worst-case orientation |
| Support volume and removal | Add support volume or support-contact area to the objectives |
| Build height and time | Penalty or objective |
| Anisotropy | Use orientation-dependent material properties in the finite element model |
| As-built deviation | Apply compensation, or evaluate robustness over sampled diameter and modulus variation |
| Residual stress and distortion | Include a fast thermo-mechanical prediction, or apply geometry rules (graded transitions, avoiding sharp stiff-to-flexible changes) |

**Constraint handling methods in evolutionary search:**

- **Penalty functions:** add a penalty term proportional to the violation. They are simple, but weights are problem-dependent.
- **Feasibility rules:** feasible solutions beat infeasible ones, and among infeasible solutions the smaller violation wins (the rule used in NSGA-II's constrained form).
- **Repair:** modify a decoded design to restore feasibility (for example, thicken a thin strut or add a vent hole).
- **Constraint-aware encoding:** make infeasible designs unrepresentable by limiting gene ranges.

---

### Bioinspired Structures and Networks in Practice

#### Stress-Aligned and Bone-Like Lattices

Principal stress directions from a finite element analysis can orient lattice struts so that they follow load paths, as trabeculae do. The workflow is: compute the stress tensor, extract principal directions, generate an oriented strut or Voronoi network with local density from a topology or remodeling result, and verify with a homogenized model. Orientation-aware lattices tend to carry the design load with less material than uniform lattices [Inference: the gain is load-case dependent].

#### Voronoi and Stochastic Foam Evolution

For a Voronoi lattice, the genes can be seed positions (or a density function from which seeds are sampled) and strut radii. A minimum seed spacing prevents very short edges or thin struts. Fitness is evaluated by finite element analysis of a beam-element model. Randomness in the lattice means properties must be assessed statistically, with multiple seed realizations per candidate when variability matters.

#### TPMS and Implicit-Field Evolution

A TPMS such as the gyroid can be written as a level set, for example

$$\sin x\cos y+\sin y\cos z+\sin z\cos x=t$$

with the offset $t$ controlling density. Evolving spatially varying $t$, cell size, or orientation fields gives graded, smooth, self-supporting structures. The decoded geometry still needs checks for minimum wall thickness and powder removal.

#### Branching Networks and Murray's Law

Murray (1926) showed that a vessel network minimizing the sum of pumping power and a metabolic cost proportional to vessel volume has a cubic relation between parent and child radii for laminar flow:

$$r_p^{3}=\sum_i r_{c,i}^{3}$$

**Derivation sketch.** For laminar (Poiseuille) flow, $Q=\dfrac{\pi r^{4}\Delta p}{8\mu L}$ and wall shear stress is $\tau_w=\dfrac{4\mu Q}{\pi r^{3}}$. Requiring uniform $\tau_w$ means $Q\propto r^{3}$. Flow conservation $Q_p=\sum Q_{c,i}$ then gives the cube law. For a symmetric bifurcation, the child radius is

$$r_c=\frac{r_p}{2^{1/3}}\approx0.794\,r_p$$

In turbulent flow the optimal exponent is different (classically about 7/3), and the law ignores non-Newtonian effects, pulsation, and manufacturing limits. Applied to AM heat exchangers, manifolds, and fluid distributors, the rule gives a starting geometry. The number of generations is limited by the minimum printable channel diameter and the ability to remove powder from small channels.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<rect width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Murray's Law Bifurcating Network (svg_diagram)</text>
<g stroke="#1f5fa8" stroke-linecap="round" fill="none">
<line x1="60" y1="160" x2="150" y2="160" stroke-width="16" />
<line x1="150" y1="160" x2="260" y2="100" stroke-width="12.7" />
<line x1="150" y1="160" x2="260" y2="220" stroke-width="12.7" />
<line x1="260" y1="100" x2="370" y2="65" stroke-width="10.1" />
<line x1="260" y1="100" x2="370" y2="135" stroke-width="10.1" />
<line x1="260" y1="220" x2="370" y2="185" stroke-width="10.1" />
<line x1="260" y1="220" x2="370" y2="255" stroke-width="10.1" />
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle" font-weight="bold">
<text x="105" y="298">Generation 0</text>
<text x="205" y="298">Generation 1</text>
<text x="315" y="298">Generation 2</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#444444" text-anchor="middle">
<text x="105" y="314">r = 1.000 r0</text>
<text x="205" y="314">r = 0.794 r0</text>
<text x="315" y="314">r = 0.630 r0</text>
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111">
<text x="440" y="100" font-weight="bold">Laminar-flow rule</text>
<text x="440" y="124">r_p³ = r_c1³ + r_c2³</text>
<text x="440" y="148">Symmetric split: r_c = 0.794 r_p</text>
<text x="440" y="172">Wall shear stress equal in all branches</text>
<text x="440" y="196">Channels per generation: 2^g</text>
<text x="440" y="220" fill="#444444" font-size="11">Stroke widths drawn proportional to radius.</text>
<text x="440" y="236" fill="#444444" font-size="11">Practical depth is limited by minimum channel size</text>
<text x="440" y="252" fill="#444444" font-size="11">and by powder removal from small channels.</text>
</g>
</svg>

#### Hierarchical and Multiscale Design

Concurrent multiscale design combines a macro-scale density field (from topology optimization, remodeling, or BESO) with micro-scale lattice cells. The macro field gives local relative density, which the micro-scale cell property law (homogenization or Gibson–Ashby fits) converts into strut or sheet dimensions. Hierarchical designs, where struts are themselves lattices, can raise specific stiffness or energy absorption in some cases, but they multiply the AM resolution, powder removal, and inspection burden. Evolutionary algorithms are commonly used to search the parameters of the unit cell (cell type, relative density, grading) when the property map is available only from simulation.

---

### Hybrid and Surrogate-Assisted Approaches

Population search requires thousands of evaluations. Common cost reductions:

- **Surrogate models:** train a Kriging (Gaussian process), radial basis function, or neural network model on a sample of evaluations, then let the evolutionary algorithm search the surrogate and periodically add true evaluations (infill criteria such as expected improvement). Surrogate accuracy near the Pareto front must be verified.
- **Reduced-order and homogenized models:** use effective-property models instead of fully resolved lattices during search, then verify the final design in full detail.
- **Memetic (hybrid) algorithms:** seed or refine the population with a gradient-based result (a topology-optimized design as one parent), or apply local search to elites.
- **Multi-fidelity evaluation:** coarse meshes early, fine meshes for elites.
- **Parallel evaluation:** fitness evaluations are independent, so near-linear speedup is possible on clusters or cloud resources, limited by licensing and communication overhead.
- **Caching and early termination:** skip repeated genotypes, and abort evaluation of designs that fail a cheap constraint check.

---

### Design Workflow for Evolutionary Generative Design

```mermaid
flowchart TD
    A["Define objectives, constraints, design domain, loads"] --> B["Choose encoding and decoder"]
    B --> C["Initialize population (random, seeded, or from topology optimization)"]
    C --> D["Decode genotype to geometry"]
    D --> E["AM constraint check and repair"]
    E --> F["Evaluate: FEA, CFD, surrogate"]
    F --> G["Rank: constraint rules, Pareto sort, crowding"]
    G --> H{"Stop criterion met?"}
    H -- "No" --> I["Select, crossover, mutate, keep elites"]
    I --> D
    H -- "Yes" --> J["Choose candidates from Pareto front or archive"]
    J --> K["Detailed verification: fine mesh, robustness, fatigue, buckling"]
    K --> L["DfAM finishing: smoothing, orientation, supports, powder escape"]
    L --> M["Build, inspect, test"]
    M --> N["Update surrogate, compensation, and design rules"]
```

**Step notes**

1. **Define the problem:** specify load cases (including worst cases), objectives, hard constraints, material model (with orientation-dependent properties for AM), and allowed design space and keep-out regions.
2. **Choose an encoding:** prefer compact parameterizations that guarantee basic validity.
3. **Set algorithm settings:** population size, generation limit, operators, and termination criteria. Record the random seed.
4. **Run multiple independent trials:** stochastic algorithms need repeated runs, and results should be reported with statistics (mean, spread, best), not a single lucky run.
5. **Select and refine:** choose from the Pareto front using requirements, robustness, and manufacturability. Evolved geometry often needs smoothing or filleting before release.
6. **Verify independently:** reanalyze the final geometry with a refined mesh and a different solver setting, and check failure modes the search did not optimize (buckling, fatigue, contact).

---

### Comparison of Approaches

| Approach | Design variables | Gradient needed | Global search | Typical cost | Best suited for | Main risks |
| --- | --- | --- | --- | --- | --- | --- |
| SIMP / level-set topology optimization | Thousands to millions (element densities) | Yes | Local optimum | Tens to hundreds of FE solves | Stiffness-driven layout | Local optima, gray regions |
| Remodeling / CAO / SKO | Element densities or shape nodes | No (rule-based) | Local | Tens of FE solves | Stress smoothing, bone-like fields | Heuristic, not optimal for a stated objective |
| ESO / BESO | Element-level binary | Uses sensitivity (BESO) or stress rule (ESO) | Local | Tens to hundreds of FE solves | Lightweighting with explicit volume control | Parameter sensitivity, non-optimal results for some stress-based cases |
| GA / DE / PSO / CMA-ES | Roughly 5–200 parameters | No | Better exploration, no global guarantee | Thousands of evaluations | Non-differentiable, mixed discrete/continuous, simulation-in-the-loop | Cost, premature convergence |
| NSGA-II / MOEA/D | Same as above | No | Pareto front | Thousands to tens of thousands of evaluations | Multi-objective trade-offs | Cost, front quality depends on settings |
| MAP-Elites / novelty search | Same as above | No | Diverse set | Many evaluations | Design exploration and options | Descriptor choice affects results |
| Surrogate-assisted EA | Roughly 5–100 parameters | No | Explores cheaply | Hundreds of true evaluations | Expensive simulations | Surrogate error |

Gradient-based topology optimization is usually much cheaper than population search for pure stiffness-type problems with many variables. Evolutionary methods are chosen for non-differentiable criteria, discrete choices, multi-objective exploration, and simulations without gradients. Commercial generative-design tools combine topology optimization with multiple design studies, but the exact algorithms are vendor-specific and not always fully documented [Unverified].

---

### Worked Example

**Example**

Three planning calculations for an evolutionary design study:

1. **BESO volume schedule.** A design starts at volume fraction 1.0, with $ER=0.02$ and a target $V^{*}=0.40$. Find the volume at selected iterations and the number of iterations needed to reach the target.
2. **Search-space and cost estimate.** A 3D design domain of $60\times20\times20$ elements is considered for a binary element-wise GA with population 50, 100 generations, 2 s per evaluation (assumed), and 16 cores. Compare with a BESO run of 100 finite element solves.
3. **Murray's law network.** A feed channel of radius $r_0$ splits symmetrically through 3 generations. Compute the radii and the total cross-sectional area ratio.

```python
import math

# --- Part 1: BESO volume schedule ---
ER, V_TARGET = 0.02, 0.40
v, k = 1.0, 0
history = {}
while v > V_TARGET:
    v = max(v * (1 - ER), V_TARGET)
    k += 1
    history[k] = v

for kk in (10, 20, 30, 40, k):
    print(f"iter {kk:2d}: V = {history[kk]:.4f}")
print(f"Iterations to reach target volume: {k}")
print(f"Analytic iteration count: {math.ceil(math.log(V_TARGET) / math.log(1 - ER))}")

# --- Part 2: search-space and cost estimate ---
n_elem = 60 * 20 * 20
log10_space = n_elem * math.log10(2)
pop, gens, t_eval, cores = 50, 100, 2.0, 16
evals = pop * gens
serial_h = evals * t_eval / 3600
parallel_min = evals * t_eval / cores / 60
beso_solves = 100
beso_min = beso_solves * t_eval / 60

print()
print(f"Elements: {n_elem}")
print(f"log10(number of binary designs): {log10_space:.2f}")
print(f"GA evaluations: {evals}")
print(f"GA serial time: {serial_h:.2f} h")
print(f"GA time on {cores} cores (ideal): {parallel_min:.1f} min")
print(f"BESO time ({beso_solves} solves, serial): {beso_min:.1f} min")
print(f"Evaluation ratio GA/BESO: {evals / beso_solves:.0f}x")

# --- Part 3: Murray's law radii ---
print()
r0 = 1.0
for g in range(4):
    r = r0 * 2 ** (-g / 3)
    n = 2 ** g
    area_ratio = n * (r / r0) ** 2
    print(f"gen {g}: r = {r:.3f} r0, channels = {n}, total area ratio = {area_ratio:.3f}")
```

**Output**

```text
iter 10: V = 0.8171
iter 20: V = 0.6676
iter 30: V = 0.5455
iter 40: V = 0.4457
iter 46: V = 0.4000
Iterations to reach target volume: 46
Analytic iteration count: 46

Elements: 24000
log10(number of binary designs): 7224.72
GA evaluations: 5000
GA serial time: 2.78 h
GA time on 16 cores (ideal): 10.4 min
BESO time (100 solves, serial): 3.3 min
Evaluation ratio GA/BESO: 50x

gen 0: r = 1.000 r0, channels = 1, total area ratio = 1.000
gen 1: r = 0.794 r0, channels = 2, total area ratio = 1.260
gen 2: r = 0.630 r0, channels = 4, total area ratio = 1.587
gen 3: r = 0.500 r0, channels = 8, total area ratio = 2.000
```

**Interpretation**

- The BESO volume decays geometrically as $V_k=V_0(1-ER)^k$, so the number of iterations to the target is $\lceil\ln(V^{*}/V_0)/\ln(1-ER)\rceil=46$. Additional iterations after the target is reached let the topology settle, which is why the total run is longer than the volume schedule alone.
- The binary design space has about $10^{7224}$ members. Even a very effective evolutionary search samples a vanishing fraction, so element-wise GA is rarely appropriate at realistic mesh sizes. The cost comparison (5,000 evaluations vs. 100) shows why gradient-informed methods such as BESO are favored for dense layouts, while GA is used on compact encodings.
- The 2 s per evaluation is an assumption. Real cost depends on mesh size, solver, and hardware. Parallel speedup shown is ideal and ignores scheduling and licensing overhead.
- In a Murray's law tree, each generation's radius is $r_0\,2^{-g/3}$, so after three generations the radius is exactly half. The total cross-sectional area grows by $2^{g/3}$ (doubling after three generations), so mean velocity falls as the channels branch. For a real part, add minimum channel size, roughness, and powder-removal limits to this idealized estimate.

---

### Code Skeletons

#### BESO Threshold Update

The following function performs the element update for a soft-kill BESO with a single threshold. It assumes the sensitivity numbers are already filtered and averaged.

```python
import numpy as np

def beso_update(alpha, vol_target_next, x_min=1e-3, tol=1e-5, max_iter=200):
    """Return a new density vector with the top-ranked elements solid.

    alpha: filtered, history-averaged sensitivity numbers (n_elem,), >= 0
    vol_target_next: target volume fraction for the next iteration
    """
    lo, hi = float(alpha.min()), float(alpha.max())
    x_new = np.where(alpha > 0.5 * (lo + hi), 1.0, x_min)
    for _ in range(max_iter):
        th = 0.5 * (lo + hi)
        x_new = np.where(alpha > th, 1.0, x_min)
        if x_new.mean() > vol_target_next:
            lo = th          # too much material: raise the threshold
        else:
            hi = th          # too little material: lower the threshold
        if (hi - lo) <= tol * max(hi, 1e-30):
            break
    return x_new
```

#### Real-Coded Genetic Algorithm With Elitism

An illustrative, minimal structure for a parametric lattice problem. The `fitness` function would call a finite element model or surrogate. The algorithm is stochastic, so results vary with the random seed.

```python
import random

def tournament(pop, fit, k=3):
    idx = random.sample(range(len(pop)), k)
    return pop[min(idx, key=lambda i: fit[i])]       # minimization

def blend_crossover(a, b, alpha=0.5):
    child = []
    for x, y in zip(a, b):
        lo, hi = min(x, y), max(x, y)
        span = hi - lo
        child.append(random.uniform(lo - alpha * span, hi + alpha * span))
    return child

def mutate(x, bounds, rate, sigma=0.1):
    out = []
    for xi, (lo, hi) in zip(x, bounds):
        if random.random() < rate:
            xi += random.gauss(0.0, sigma * (hi - lo))
        out.append(min(max(xi, lo), hi))             # keep inside gene bounds
    return out

def ga(fitness, bounds, pop_size=40, gens=60, p_cx=0.9, elite=2):
    pop = [[random.uniform(lo, hi) for lo, hi in bounds] for _ in range(pop_size)]
    rate = 1.0 / len(bounds)
    for _ in range(gens):
        fit = [fitness(x) for x in pop]
        ranked = sorted(range(pop_size), key=lambda i: fit[i])
        nxt = [pop[i][:] for i in ranked[:elite]]
        while len(nxt) < pop_size:
            p1, p2 = tournament(pop, fit), tournament(pop, fit)
            child = blend_crossover(p1, p2) if random.random() < p_cx else p1[:]
            nxt.append(mutate(child, bounds, rate))
        pop = nxt
    fit = [fitness(x) for x in pop]
    best = min(range(pop_size), key=lambda i: fit[i])
    return pop[best], fit[best]

# Example fitness for a graded lattice: genes = [d_core, d_surface, grading_exponent]
def fitness(x):
    d_core, d_surf, k = x
    mass, compliance = surrogate(d_core, d_surf, k)   # placeholder model
    penalty = 1e3 * max(0.0, 0.25 - min(d_core, d_surf))  # minimum strut 0.25 mm
    return compliance + penalty
```

Here `surrogate` is a placeholder for a finite element or fitted model. A multi-objective version would replace the scalar fitness with Pareto ranking and crowding distance.

---

### Verification, Validation, and Robustness

- **Re-analysis:** evaluate the selected design with a finer mesh and a different solver configuration. Population search can exploit modeling artifacts (coarse-mesh locking, contact simplifications), and fine re-analysis exposes them.
- **Failure modes not in the objective:** check buckling load factors, local stress concentrations, fatigue life (surface roughness and node geometry dominate in AM metal lattices), and vibration modes.
- **Robustness to AM variability:** sample strut diameter, modulus, and orientation-dependent properties within measured scatter and evaluate the spread of response (Monte Carlo or sensitivity analysis). A design that is optimal only at nominal values can be fragile.
- **Compensation and as-built geometry:** printed struts differ from the designed ones (thickening, thinning, orientation dependence). Calibrate with measured coupons and update the design rules.
- **Physical testing:** test representative coupons and at least one full-scale part. For lattices, use standards for porous and cellular metals where applicable and include fatigue testing of finished parts for load-bearing use.
- **Inspection:** micro-computed tomography can verify strut thickness, connectivity, and trapped powder in evolved geometry.
- **Reproducibility:** store seeds, encodings, algorithm parameters, solver versions, and the archive of evaluated designs.

---

### Pitfalls and Best Practices

1. **Do not evolve what you can compute.** If a gradient-based method solves the stiffness problem, use it, and reserve evolutionary search for the parts it cannot handle (discrete choices, non-differentiable criteria, multi-objective exploration).
2. **Keep the genome small and meaningful.** Prefer parameters that map to features a designer understands.
3. **Control diversity.** Loss of diversity leads to premature convergence. Use adequate population size, mutation, niching or crowding, and restarts.
4. **Treat the constraint model as part of the algorithm.** Missing constraints (overhang, minimum feature, powder escape) will be exploited by the optimizer.
5. **Run repeated trials.** Report median and spread over independent runs, not only the best result.
6. **Avoid biomimicry by appearance.** Verify that the borrowed principle still works at the target scale, with the target material and process.
7. **Check filter and mesh sensitivity in BESO.** Results should not change qualitatively with small changes in $r_{min}$, $ER$, or mesh density, apart from feature scale.
8. **Do not trust a single objective.** Evolved designs that minimize compliance may be fragile in buckling, fatigue, or manufacturing tolerance.
9. **Smooth and re-verify.** Post-processing (smoothing, filleting, thickening) changes the performance, so re-run the analysis after every geometric edit.
10. **Close the loop with data.** Feed measurements back into surrogates, compensation tables, and constraint rules so that each cycle improves the next.

---

### Software and Standards

**Tools (examples, not exhaustive; capabilities change between versions)**

| Category | Examples |
| --- | --- |
| Commercial topology optimization and generative design | Altair OptiStruct and Inspire, Autodesk Fusion generative design, Abaqus (TOSCA), ANSYS topology optimization |
| Implicit and lattice modeling | nTop, Materialise 3-matic, other field-based modeling tools |
| Evolutionary solvers in design environments | Grasshopper plugins such as Galapagos (single-objective), Octopus and Wallacei (multi-objective), and BESO tools such as Ameba |
| Open-source optimization libraries | DEAP and pymoo (evolutionary and multi-objective algorithms), pycma (CMA-ES), Platypus, Optuna (includes an NSGA-II sampler) |
| Open-source finite element | FEniCS, CalculiX, and others for the evaluation step |

**Standards and guidance (check current editions)**

| Document | Topic |
| --- | --- |
| ISO 18458 | Biomimetics: terminology, concepts, and methodology |
| VDI 6220 | Biomimetics: conception and strategy |
| ISO/ASTM 52900 | AM general principles and terminology |
| ISO/ASTM 52910 | AM design: requirements, guidelines, and recommendations |
| ISO 13314 | Compression testing of porous and cellular metals |

---

### Selected Foundational Literature

| Topic | Source (author, year) |
| --- | --- |
| Homogenization-based topology optimization | Bendsøe and Kikuchi, 1988 |
| Bone adaptation, Wolff's law | Wolff, 1892; Frost mechanostat model |
| Remodeling simulation | Weinans, Huiskes, Grootenboer, 1992 |
| Growth-based shape optimization (tree axiom, CAO) | Mattheck and Burkhardt, 1990 |
| ESO | Xie and Steven, 1993 |
| Validity critique of ESO-type methods | Zhou and Rozvany, 2001 |
| Bi-directional ESO | Querin, Steven, Xie, 1998 |
| Convergent, mesh-independent BESO | Huang and Xie, 2007 |
| Genetic algorithms | Holland, 1975 |
| CMA-ES | Hansen and Ostermeier, 2001 |
| Differential evolution | Storn and Price, 1997 |
| Particle swarm optimization | Kennedy and Eberhart, 1995 |
| NSGA-II | Deb et al., 2002 |
| MAP-Elites | Mouret and Clune, 2015 |
| CPPN generative encoding | Stanley, 2007 |
| Physarum network design | Tero et al., 2010 |
| Murray's law | Murray, 1926 |
| Self-supporting topology optimization for AM | Langelaar, 2016 |
| Sponge-inspired lattices | Fernandes et al., 2021 |
| Diatom shell mechanics | Hamm et al., 2003 |

Verify full citation details before formal citation.

---

**Conclusion**

Bioinspired and evolutionary design approaches give AM designers two toolkits. Biological structures supply design principles such as load-path alignment, grading, hierarchy, and efficient branching. Biological and evolutionary processes supply algorithms: remodeling and growth rules, ESO and BESO, and population-based search with genetic algorithms, evolution strategies, swarms, and quality-diversity archives. Their strengths differ. Gradient-informed methods such as BESO are efficient for layout, and population-based methods handle non-differentiable, discrete, and multi-objective questions at higher cost. Success depends on a compact encoding, constraints that reflect the actual AM process and post-processing chain, repeated trials, and independent verification of the selected design. Parameter values and efficiency claims in this reference are starting points that depend on the problem, material, machine, and software.

**Related Topics**

- Density-based (SIMP) and level-set topology optimization formulations
- Multi-objective optimization and Pareto front analysis
- Surrogate modeling and Bayesian optimization for expensive simulations
- Homogenization and de-homogenization for multiscale lattice design
- Stress-aligned and Voronoi lattice generation
- TPMS and implicit-field modeling for graded structures
- Self-supporting and overhang-constrained topology optimization
- Quality-diversity algorithms and design space exploration
- Murray's law and constructal design for fluid networks
- Fatigue and robustness assessment of evolved AM geometries