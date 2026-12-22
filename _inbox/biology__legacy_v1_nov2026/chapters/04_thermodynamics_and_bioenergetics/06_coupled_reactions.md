## Coupled Reactions

### Overview and Definition

A **coupled reaction** is a pairing of two or more chemical processes in which an energetically unfavorable (endergonic) process is made to proceed by linkage to an energetically favorable (exergonic) one, so that the overall free-energy change of the combined process is negative. Coupling is the central mechanism by which living cells drive biosynthesis, active transport, mechanical work, and signal amplification using a limited set of energy-rich donor molecules.

Two prerequisite concepts are used throughout:

- **Gibbs free energy change ($\Delta G$):** the quantity that predicts whether a process can proceed spontaneously at constant temperature and pressure. $\Delta G < 0$ is exergonic (favorable as written); $\Delta G > 0$ is endergonic (unfavorable as written).
- **Standard transformed free-energy change ($\Delta G^{\circ\prime}$):** the free-energy change under biochemical standard conditions (pH 7.0, 1 M reactants and products, 25 °C, defined $Mg^{2+}$), related to the equilibrium constant by $\Delta G^{\circ\prime} = -RT\ln K'_{eq}$.

### Thermodynamic Basis of Coupling

Free energy is a state function, so the free-energy changes of sequential or linked reactions are additive:

$$\Delta G_{net} = \Delta G_{1} + \Delta G_{2} + \dots + \Delta G_{n}$$

The same additivity applies to standard values:

$$\Delta G^{\circ\prime}_{net} = \sum_i \Delta G^{\circ\prime}_i$$

Because $\Delta G^{\circ\prime} = -RT\ln K'_{eq}$, additivity of free energies means that **equilibrium constants of summed reactions multiply**:

$$K'_{net} = K'_1 \times K'_2 \times \dots \times K'_n$$

An endergonic reaction with $K'_{eq} \ll 1$ can therefore be pulled toward products if it is summed with an exergonic reaction whose $K'_{eq} \gg 1$.

**Requirement for genuine coupling.** Additivity applies to the overall accounting, but physical coupling requires a mechanistic link. The two processes must share a **common intermediate** (a compound produced by one reaction and consumed by the other), or be linked through a **common enzyme, protein conformational change, or membrane-bound gradient**. Two unrelated reactions occurring in the same compartment do not exchange free energy. For example, ATP hydrolysis alone, with no mechanism that transfers a phosphoryl group or drives a conformational change, only releases heat.

### Worked Thermodynamic Example: Glucose Phosphorylation

$$\text{Glucose} + P_i \rightarrow \text{Glucose-6-phosphate} + H_2O \qquad \Delta G^{\circ\prime} = +13.8\ \text{kJ/mol}$$



$$\text{ATP} + H_2O \rightarrow \text{ADP} + P_i \qquad \Delta G^{\circ\prime} = -30.5\ \text{kJ/mol}$$



$$\text{Glucose} + \text{ATP} \rightarrow \text{Glucose-6-phosphate} + \text{ADP} \qquad \Delta G^{\circ\prime} = -16.7\ \text{kJ/mol}$$

Equilibrium constants:

$$K'_{1} = e^{-13.8/2.58} \approx 4.8 \times 10^{-3}$$



$$K'_{2} = e^{30.5/2.58} \approx 1.4 \times 10^{5}$$



$$K'_{net} = K'_1 K'_2 \approx 650$$

The unfavorable reaction (equilibrium ratio of roughly 1:200 in favor of reactants) becomes strongly favorable when coupled. In the enzyme **hexokinase**, the reaction is not literally two separate steps: the enzyme transfers the terminal phosphoryl group of ATP directly to glucose. The split into hydrolysis plus phosphorylation is a thermodynamic accounting device.

```mermaid
flowchart LR
    subgraph R1["Endergonic reaction"]
        A["Glucose + Pi"] -->|"ΔG°' = +13.8 kJ/mol"| B["Glucose-6-phosphate + H2O"]
    end
    subgraph R2["Exergonic reaction"]
        C["ATP + H2O"] -->|"ΔG°' = -30.5 kJ/mol"| D["ADP + Pi"]
    end
    R1 --> N["Net (hexokinase): Glucose + ATP -> Glucose-6-phosphate + ADP<br/>ΔG°' = -16.7 kJ/mol"]
    R2 --> N
```

### Free-Energy Diagram of Coupling

The following diagram shows the stepwise free-energy contributions. The endergonic step climbs by $+13.8$ kJ/mol while the exergonic step falls by $-30.5$ kJ/mol, leaving a net decrease of $-16.7$ kJ/mol.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" font-family="sans-serif" font-size="13">
<title>Additivity of free energy in a coupled reaction (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Additivity of free energy in a coupled reaction (svg_diagram)</text>
<g fill="none" stroke="currentColor">
<path d="M70,50 L70,350 L720,350" stroke-width="1.5" />
<text transform="rotate(-90 28 200)" x="28" y="200" text-anchor="middle" fill="currentColor" stroke="none">Free energy (G)</text>
<line x1="100" y1="200" x2="230" y2="200" stroke-width="3" />
<text x="165" y="222" text-anchor="middle" fill="currentColor" stroke="none">Glucose + ATP</text>
<line x1="230" y1="200" x2="260" y2="160" stroke-width="1" stroke-dasharray="4 4" />
<line x1="260" y1="160" x2="390" y2="160" stroke-width="3" />
<text x="325" y="148" text-anchor="middle" fill="currentColor" stroke="none">Glucose-6-P + H2O + ADP + Pi (hypothetical, not isolated)</text>
<line x1="245" y1="198" x2="245" y2="162" stroke-width="1.5" marker-end="url(#ca)" />
<text x="253" y="184" fill="currentColor" stroke="none" font-size="11">+13.8</text>
<line x1="390" y1="160" x2="420" y2="290" stroke-width="1" stroke-dasharray="4 4" />
<line x1="420" y1="290" x2="560" y2="290" stroke-width="3" />
<text x="490" y="312" text-anchor="middle" fill="currentColor" stroke="none">Glucose-6-P + ADP</text>
<line x1="405" y1="162" x2="405" y2="288" stroke-width="1.5" marker-end="url(#ca)" />
<text x="413" y="230" fill="currentColor" stroke="none" font-size="11">-30.5</text>
<line x1="100" y1="200" x2="720" y2="200" stroke-width="0.7" stroke-dasharray="2 5" />
<line x1="640" y1="202" x2="640" y2="288" stroke-width="2" marker-end="url(#ca)" />
<text x="650" y="250" fill="currentColor" stroke="none" font-weight="bold">Net -16.7</text>
<text x="650" y="268" fill="currentColor" stroke="none" font-size="11">kJ/mol</text>
</g>
</svg>

### Mechanistic Strategies of Coupling

Cells use several distinct strategies. They differ in how the free energy of the exergonic process is physically transferred to the endergonic one.

| Strategy | Mechanism | Representative example |
| --- | --- | --- |
| Shared intermediate (group transfer) | A group (phosphoryl, adenylyl, acyl) is transferred from an energy-rich donor to a substrate, activating it | Hexokinase; aminoacyl-tRNA synthetases |
| Metabolic pull | A downstream, strongly exergonic step consumes the product of an unfavorable step and lowers $Q$ | Malate dehydrogenase followed by citrate synthase |
| Conformational coupling | Binding, hydrolysis, and product release drive cyclic changes in protein shape | Myosin, kinesin, $Na^+/K^+$-ATPase, chaperones |
| Ion-gradient coupling | Downhill ion flow drives uphill transport or synthesis, or the reverse | ATP synthase, $Na^+$/glucose symporter |
| Redox coupling | Exergonic electron transfer drives proton pumping or biosynthetic reduction | Electron transport chain, NADPH-dependent biosynthesis |
| Substrate-level phosphorylation | A high phosphoryl-transfer-potential intermediate transfers phosphate to ADP | Pyruvate kinase, phosphoglycerate kinase |

### Shared-Intermediate Coupling via Group Transfer

In group-transfer coupling, the energy-rich donor does not simply hydrolyze. Instead, a fragment is transferred covalently to the substrate, forming an activated intermediate that is then displaced in a subsequent favorable step.

**Phosphoryl transfer.** A kinase transfers the $\gamma$-phosphoryl group of ATP to a substrate (hexokinase, phosphofructokinase-1).

**Adenylyl transfer.** ATP donates AMP, releasing pyrophosphate (PPi). Subsequent hydrolysis of PPi by inorganic pyrophosphatase ($\Delta G^{\circ\prime} \approx -19.2$ kJ/mol) makes the overall process effectively irreversible.

**Example: Glutamine synthetase.** The direct condensation of glutamate and ammonium is endergonic:

$$\text{Glutamate} + NH_4^+ \rightarrow \text{Glutamine} + H_2O \qquad \Delta G^{\circ\prime} = +14.2\ \text{kJ/mol}$$

The enzyme first phosphorylates glutamate using ATP, forming the activated intermediate $\gamma$-glutamyl phosphate. Ammonium then attacks this intermediate, displacing phosphate:

$$\text{Glutamate} + ATP \rightarrow \gamma\text{-glutamyl phosphate} + ADP$$



$$\gamma\text{-glutamyl phosphate} + NH_4^+ \rightarrow \text{Glutamine} + P_i + H^+$$



$$\text{Net: Glutamate} + NH_4^+ + ATP \rightarrow \text{Glutamine} + ADP + P_i + H^+ \qquad \Delta G^{\circ\prime} \approx -16.3\ \text{kJ/mol}$$

The net value is obtained by summing $+14.2$ and $-30.5$ kJ/mol. The covalent phosphoryl intermediate is the physical embodiment of coupling.

**Example: Amino acid activation.** Aminoacyl-tRNA synthetases couple amino acid attachment to tRNA with ATP cleavage to AMP and PPi, followed by hydrolysis of PPi. The effective free-energy input corresponds to cleavage of two phosphoanhydride bonds, even though one ATP is consumed per aminoacyl-tRNA formed.

```mermaid
flowchart TD
    S1["Glutamate + ATP"] -->|"Step 1: phosphoryl transfer"| I["gamma-glutamyl phosphate (enzyme-bound intermediate) + ADP"]
    I -->|"Step 2: nucleophilic attack by NH4+"| P["Glutamine + Pi"]
    NOTE["Net: Glutamate + NH4+ + ATP -> Glutamine + ADP + Pi<br/>Net ΔG°' about -16.3 kJ/mol"]
    P --> NOTE
```

### Metabolic Pull: Sequential Coupling Through Concentration Control

A thermodynamically unfavorable reaction can run forward if a downstream reaction keeps the product concentration low enough that the actual mass-action ratio $Q$ stays below $K'_{eq}$. Actual free energy is:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q = RT\ln\frac{Q}{K'_{eq}}$$

**Example: Malate dehydrogenase and citrate synthase**

$$\text{Malate} + NAD^+ \rightarrow \text{Oxaloacetate} + NADH + H^+ \qquad \Delta G^{\circ\prime} = +29.7\ \text{kJ/mol}$$



$$\text{Oxaloacetate} + \text{Acetyl-CoA} + H_2O \rightarrow \text{Citrate} + CoA + H^+ \qquad \Delta G^{\circ\prime} \approx -32.2\ \text{kJ/mol}$$



$$\text{Net: Malate} + NAD^+ + \text{Acetyl-CoA} + H_2O \rightarrow \text{Citrate} + NADH + CoA + 2H^+ \qquad \Delta G^{\circ\prime} \approx -2.5\ \text{kJ/mol}$$

At 310 K ($RT \approx 2.58$ kJ/mol), the malate dehydrogenase step is exergonic only if $Q < e^{-29.7/2.58} \approx 1 \times 10^{-5}$. Citrate synthase keeps oxaloacetate at very low concentration, helping to satisfy this condition. Reported mitochondrial oxaloacetate concentrations are very low, but exact values vary with tissue and metabolic state.

**Example: Glycolysis.** Triose phosphate isomerase catalyzes dihydroxyacetone phosphate $\rightleftharpoons$ glyceraldehyde-3-phosphate with $\Delta G^{\circ\prime} \approx +7.5$ kJ/mol. Rapid consumption of glyceraldehyde-3-phosphate by glyceraldehyde-3-phosphate dehydrogenase keeps its concentration low and draws the isomerization forward.

### Coupling Through Pyrophosphate Hydrolysis

Many biosynthetic reactions release PPi, which inorganic pyrophosphatase hydrolyzes:

$$PP_i + H_2O \rightarrow 2P_i \qquad \Delta G^{\circ\prime} \approx -19.2\ \text{kJ/mol}$$

This step is an example of **sequential coupling by a pull reaction**. A reaction that is only mildly favorable or near equilibrium, such as DNA polymerization (nucleotide incorporation releases PPi), is rendered effectively irreversible when PPi is removed. Biosynthesis of nucleic acids, fatty acyl-CoA, and activated sugar nucleotides all exploit this principle.

### Phosphoryl-Transfer Potential and Energy Ladders

Compounds can be arranged by their standard free energy of hydrolysis. A compound with a more negative $\Delta G^{\circ\prime}$ of hydrolysis can, in principle, transfer its phosphoryl group to one lower on the list.

| Compound | $\Delta G^{\circ\prime}$ of hydrolysis (kJ/mol) |
| --- | --- |
| Phosphoenolpyruvate | −61.9 |
| 1,3-Bisphosphoglycerate | −49.3 |
| Phosphocreatine | −43.1 |
| ATP (to ADP + Pi) | −30.5 |
| Glucose-1-phosphate | −20.9 |
| Fructose-6-phosphate | −15.9 |
| Glucose-6-phosphate | −13.8 |
| Glycerol-3-phosphate | −9.2 |

Values are approximate and vary with pH, ionic strength, and $Mg^{2+}$ concentration.

ATP occupies an **intermediate** position on this ladder. That position allows ATP to be both formed from higher-energy donors (for example, phosphoenolpyruvate in pyruvate kinase, or 1,3-bisphosphoglycerate in phosphoglycerate kinase) and used to phosphorylate lower-energy acceptors (for example, glucose). This makes ATP a universal carrier of phosphoryl groups.

**Example: Pyruvate kinase**

$$\text{PEP} + H_2O \rightarrow \text{Pyruvate} + P_i \qquad \Delta G^{\circ\prime} = -61.9\ \text{kJ/mol}$$



$$ADP + P_i \rightarrow ATP + H_2O \qquad \Delta G^{\circ\prime} = +30.5\ \text{kJ/mol}$$



$$\text{PEP} + ADP \rightarrow \text{Pyruvate} + ATP \qquad \Delta G^{\circ\prime} = -31.4\ \text{kJ/mol}$$

### Coupling in Oxidation-Reduction Reactions

For redox reactions, free energy relates to the standard reduction potential difference:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$

where $n$ is the number of electrons transferred, $F = 96.485\ \text{kJ V}^{-1}\text{mol}^{-1}$ is the Faraday constant, and $\Delta E^{\circ\prime} = E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor}$.

**Example: NADH oxidation by $O_2$.** With $E^{\circ\prime}(NAD^+/NADH) = -0.320$ V and $E^{\circ\prime}(\tfrac{1}{2}O_2/H_2O) = +0.816$ V:

$$\Delta E^{\circ\prime} = 0.816 - (-0.320) = 1.136\ \text{V}$$



$$\Delta G^{\circ\prime} = -2(96.485)(1.136) \approx -219\ \text{kJ/mol}$$

This highly exergonic electron flow is coupled in the mitochondrial electron transport chain to endergonic proton translocation across the inner membrane. The resulting proton-motive force then drives ATP synthesis. Electron transfer through Complexes I, III, and IV is mechanistically linked to proton pumping through conformational changes in the proteins. The exact proton stoichiometries have been refined over time and may vary by organism and condition.

### Chemiosmotic Coupling

The **proton-motive force (PMF)** has two components, an electrical potential ($\Delta\psi$) and a pH gradient ($\Delta pH$):

$$\Delta G_{H^+} = F\Delta\psi - 2.303\,RT\,\Delta pH$$

with sign convention defined by the direction of proton movement. Using the conventional form for inward proton movement across the inner mitochondrial membrane:

$$\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$$

Typical mitochondrial values are often cited as $\Delta\psi \approx 150$ to 180 mV and $\Delta pH \approx 0.5$ to 1.0 unit, giving a free-energy drop per proton on the order of 20 kJ/mol. These values vary with cell type and metabolic state.

**ATP synthase** couples the exergonic return of protons down the PMF to the endergonic synthesis of ATP:

$$ADP + P_i + nH^+_{out} \rightarrow ATP + H_2O + nH^+_{in}$$

The coupling is mechanical. Proton flow through the $F_o$ subunit rotates the $c$-ring and the central stalk, driving conformational changes in the $F_1$ catalytic head. The binding-change mechanism describes how the three catalytic sites cycle through states that bind substrates, form ATP, and release product. Because ATP synthesis requires roughly 50 kJ/mol or more under cellular conditions, several protons must flow per ATP formed. Reported ratios depend on the number of $c$-subunits in the $c$-ring and differ among organisms.

```mermaid
flowchart LR
    NADH["NADH + 1/2 O2"] -->|"electron transport (exergonic, about -219 kJ/mol)"| PUMP["Proton pumping across inner membrane"]
    PUMP --> PMF["Proton-motive force (electrochemical gradient)"]
    PMF -->|"downhill proton flow through Fo"| ROT["Rotation of c-ring and central stalk"]
    ROT -->|"conformational change in F1"| ATPSYN["ADP + Pi -> ATP (endergonic)"]
```

### Coupling in Membrane Transport

**Primary active transport** couples ATP hydrolysis (or light or redox energy) directly to transport against a gradient.

**Example: $Na^+/K^+$-ATPase.** For each ATP hydrolyzed, three $Na^+$ ions are exported and two $K^+$ ions are imported. Transport free energy for moving a solute $S$ across a membrane:

$$\Delta G_{transport} = RT\ln\frac{[S]_{in}}{[S]_{out}} + zF\Delta\psi$$

where $z$ is the charge of the solute. The pump must supply this energy per ion moved. Phosphorylation of an aspartate residue by ATP and subsequent conformational change drive transport, which is an example of conformational coupling with a covalent phosphoenzyme intermediate.

**Secondary active transport** uses a pre-existing gradient of one species to drive uphill movement of another:

- **Symporters** move both solutes in the same direction (for example, $Na^+$/glucose cotransporter SGLT1 in intestinal epithelium).
- **Antiporters** move solutes in opposite directions (for example, $Na^+/Ca^{2+}$ exchanger).

The $Na^+$ gradient maintained by the $Na^+/K^+$-ATPase therefore indirectly powers many other transport processes, linking several coupling steps in series.

### Coupling in Biosynthesis and Mechanical Work

**Protein synthesis.** Each peptide bond requires hydrolysis of high-energy phosphate bonds during amino acid activation (aminoacyl-tRNA formation) and during translation (GTP hydrolysis by elongation factors EF-Tu and EF-G). The overall energetic cost is commonly summarized as at least four high-energy phosphate equivalents per peptide bond formed. This count may vary slightly depending on accounting conventions and proofreading.

**Muscle contraction.** ATP binding to myosin causes detachment from actin. ATP hydrolysis cocks the myosin head. Release of $P_i$ and ADP accompanies the power stroke, which converts chemical free energy to mechanical work. This is conformational coupling in a cycle.

**Gluconeogenesis.** Several glycolytic steps are strongly exergonic and not reversible. Gluconeogenesis bypasses them using coupled reactions that consume ATP and GTP, for example pyruvate carboxylase (ATP-dependent carboxylation) followed by PEP carboxykinase (GTP-dependent). The overall conversion of two pyruvate to glucose requires six nucleotide triphosphate equivalents (4 ATP and 2 GTP) plus 2 NADH.

### Computing Coupled Reaction Energetics

The following Python script calculates net free-energy changes, equilibrium constants, and the actual free-energy change under specified concentrations.

```python
import math

R = 8.314e-3        # kJ mol^-1 K^-1
T = 310.15          # K (37 °C)
RT = R * T

def keq(dg0):
    """Equilibrium constant from standard transformed free energy (kJ/mol)."""
    return math.exp(-dg0 / RT)

def couple(*dg0_values):
    """Sum standard free energies; return net dG0' and net K'eq."""
    net = sum(dg0_values)
    return net, keq(net)

def actual_dg(dg0, q):
    """Actual dG from dG0' and mass-action ratio Q."""
    return dg0 + RT * math.log(q)

# 1. Hexokinase: glucose + Pi -> G6P (+13.8), ATP hydrolysis (-30.5)
net, k = couple(13.8, -30.5)
print(f"Hexokinase net dG0' = {net:.1f} kJ/mol, K'eq = {k:.0f}")

# 2. Glutamine synthetase: +14.2 coupled to ATP hydrolysis
net, k = couple(14.2, -30.5)
print(f"Glutamine synthetase net dG0' = {net:.1f} kJ/mol, K'eq = {k:.0f}")

# 3. Malate dehydrogenase pulled by citrate synthase
net, k = couple(29.7, -32.2)
print(f"MDH + citrate synthase net dG0' = {net:.1f} kJ/mol, K'eq = {k:.2f}")

# 4. Required Q for malate dehydrogenase to run forward on its own
q_max = keq(29.7)
print(f"MDH alone is exergonic only if Q < {q_max:.2e}")

# 5. Redox: NADH + 1/2 O2, n = 2, dE = 1.136 V, F in kJ/(V mol)
F = 96.485
dg_redox = -2 * F * 1.136
print(f"NADH oxidation dG0' = {dg_redox:.0f} kJ/mol")

# 6. Actual dG of ATP hydrolysis at illustrative cellular concentrations
q = (0.5e-3 * 5e-3) / 5e-3
print(f"ATP hydrolysis actual dG = {actual_dg(-30.5, q):.1f} kJ/mol")
```

**Output**

```text
Hexokinase net dG0' = -16.7 kJ/mol, K'eq = 650
Glutamine synthetase net dG0' = -16.3 kJ/mol, K'eq = 566
MDH + citrate synthase net dG0' = -2.5 kJ/mol, K'eq = 2.64
MDH alone is exergonic only if Q < 9.77e-06
NADH oxidation dG0' = -219 kJ/mol
ATP hydrolysis actual dG = -50.1 kJ/mol
```

Numerical output may differ slightly in the last digit depending on the constants and temperature used.

### Cellular Conditions Maintain Coupling Capacity

**Mass-action ratio of the ATP/ADP/Pi system.** Cells maintain $[ATP]/[ADP][P_i]$ far above its equilibrium value, which makes the actual free energy of ATP hydrolysis much more negative than the standard value (commonly cited as roughly −50 to −65 kJ/mol). This displacement from equilibrium is the thermodynamic "charge" that allows ATP to drive coupled reactions.

**Energy charge.** The adenylate energy charge is defined as:

$$EC = \frac{[ATP] + \tfrac{1}{2}[ADP]}{[ATP] + [ADP] + [AMP]}$$

Values near 0.8 to 0.95 are typical of healthy cells. Catabolic pathways are stimulated at low energy charge, while anabolic pathways are stimulated at high energy charge, reflecting regulation of coupling capacity.

**Adenylate kinase.** This enzyme catalyzes $2ADP \rightleftharpoons ATP + AMP$ with an equilibrium constant near 1. It buffers ATP levels and amplifies small drops in ATP into larger relative changes in AMP, which serves as a sensitive signal for AMP-activated regulation.

**Phosphagen buffering.** Phosphocreatine and creatine kinase maintain ATP concentration in tissues with large and rapid energy demand, such as muscle and brain, through the reversible reaction $PCr + ADP \rightleftharpoons Cr + ATP$.

### Limits and Efficiency of Coupling

- **Thermodynamic efficiency.** Coupling is never perfectly efficient. A fraction of the free energy of the driving reaction is dissipated as heat because processes proceed at finite rates away from equilibrium.
- **Stoichiometry matters.** The driving reaction must supply at least as much free energy as the driven reaction requires, so the number of ATP consumed or protons passed per event is set by the energy demand and the actual $\Delta G$ under cellular conditions.
- **Futile cycles.** Running opposing coupled pathways simultaneously (for example, glycolysis and gluconeogenesis) wastes ATP. Reciprocal regulation of the key enzymes prevents this.
- **Kinetic requirements.** Coupling requires a catalytic mechanism. Thermodynamic feasibility alone does not guarantee that a reaction will run; enzymes are needed to channel energy through the shared intermediate or conformational change.
- **Standard versus actual values.** Using $\Delta G^{\circ\prime}$ to judge direction in vivo can be misleading; the actual $\Delta G$ depends on measured concentrations.

### Coupling Strategies Compared

| Feature | Group transfer | Metabolic pull | Conformational | Gradient-based |
| --- | --- | --- | --- | --- |
| Physical link | Covalent intermediate | Shared metabolite concentration | Protein shape change | Electrochemical gradient |
| Typical driver | ATP, PEP, acyl-CoA | Downstream exergonic step | ATP, GTP | Proton or sodium gradient |
| Typical product | Activated substrate | Pathway flux | Work (motion, transport) | ATP or transported solute |
| Reversibility | Often controlled by PPi removal | Depends on downstream step | Cycle can run in reverse in vitro | Reversible in principle |
| Example | Hexokinase | Citrate synthase pulling malate dehydrogenase | Myosin | ATP synthase |

### Common Misconceptions

- **"ATP hydrolysis drives reactions by releasing heat."** Free energy is transferred through a shared intermediate or conformational mechanism, not through heat.
- **"The phosphate bond in ATP is high-energy because bond breaking releases energy."** Bond breaking always requires energy. The large negative $\Delta G$ arises from the overall stability difference between reactants and products (charge repulsion, resonance, ionization, solvation).
- **"Coupling makes an endergonic reaction itself exergonic."** The individual endergonic step retains its positive $\Delta G$; only the combined net process has a negative $\Delta G$.
- **"Any two reactions in a cell are coupled."** Without a common intermediate or mechanical link, no free energy is transferred.
- **"A positive $\Delta G^{\circ\prime}$ means a reaction cannot occur in cells."** Actual concentrations (through $Q$) and downstream pull can make the actual $\Delta G$ negative.
- **"Coupled reactions are always two separate steps."** Many are concerted within a single active site, and the stepwise split is a thermodynamic accounting aid.

**Key Points**

- Coupled reactions combine an exergonic and an endergonic process so the net free-energy change is negative.
- Free energies are additive: $\Delta G_{net} = \sum \Delta G_i$, while equilibrium constants multiply.
- Genuine coupling needs a mechanistic link: a shared intermediate, a common enzyme, a conformational change, or a transmembrane gradient.
- Hexokinase illustrates group-transfer coupling: $+13.8$ kJ/mol plus $-30.5$ kJ/mol gives $-16.7$ kJ/mol.
- Metabolic pull (for example, citrate synthase removing oxaloacetate) lowers $Q$ and makes an unfavorable step proceed, and PPi hydrolysis ($\Delta G^{\circ\prime} \approx -19.2$ kJ/mol) makes many biosynthetic steps effectively irreversible.
- ATP sits at an intermediate position on the phosphoryl-transfer potential scale, which allows it to accept phosphoryl groups from higher-energy donors and donate them to lower-energy acceptors.
- Redox coupling ($\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$) and chemiosmotic coupling link electron flow, proton gradients, and ATP synthesis.
- Cells keep ATP, ADP, and $P_i$ far from equilibrium, which makes the actual $\Delta G$ of ATP hydrolysis (about −50 kJ/mol or more negative) larger in magnitude than the standard value.
- Reported thermodynamic values vary with pH, temperature, ionic strength, and $Mg^{2+}$ concentration, and in vivo concentrations vary by cell type and metabolic state.

**Conclusion**

Coupled reactions allow cells to accomplish thermodynamically uphill tasks, including biosynthesis, active transport, and mechanical work, by linking them to downhill processes through shared intermediates, conformational changes, concentration pull, and ion gradients. Because free energy is a state function, the energetics of coupling can be calculated by simple summation, but the physical realization always depends on enzymes that channel energy through a specific mechanism. Correct analysis separates standard values from actual cellular free-energy changes and recognizes that thermodynamic feasibility, mechanistic linkage, and kinetic catalysis are all necessary for coupling to function.

**Related Topics**

- ATP structure, hydrolysis, and the ATP/ADP cycle
- Phosphoryl-transfer potential and high-energy compounds
- Substrate-level phosphorylation versus oxidative phosphorylation
- Electron transport chain and the proton-motive force
- ATP synthase and the binding-change mechanism
- Primary and secondary active transport
- Adenylate energy charge and metabolic regulation
- Reduction potentials, NAD(P)H, and electron carriers
- Futile cycles and reciprocal regulation of opposing pathways
- Thermodynamics of biosynthesis (protein, nucleic acid, and lipid synthesis)