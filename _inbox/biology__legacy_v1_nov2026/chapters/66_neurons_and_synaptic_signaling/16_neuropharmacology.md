## Neuropharmacology


### Definition and Scope

**Neuropharmacology** is the study of how drugs and other chemical agents alter the function of the nervous system. It covers molecular targets (receptors, ion channels, transporters, enzymes), cellular and synaptic effects, circuit and behavioral outcomes, and clinical use in neurological and psychiatric disease. It has two overlapping branches:

- **Molecular and cellular neuropharmacology:** how drugs bind and modify specific targets and change neuronal signaling.
- **Behavioral and clinical neuropharmacology:** how those changes alter cognition, mood, movement, sleep, pain, and consciousness, including adverse effects, tolerance, and dependence.

**Refresher (chemical synaptic transmission):** A presynaptic action potential opens voltage-gated Ca²⁺ channels, and Ca²⁺ entry triggers exocytosis of neurotransmitter from vesicles. The transmitter diffuses across the synaptic cleft and activates **ionotropic receptors** (ligand-gated ion channels, fast) or **metabotropic receptors** (G protein-coupled, slower and modulatory). Signaling ends by reuptake through transporters, enzymatic degradation, or diffusion.

**Key Points**

- Nearly all psychoactive and neurological drugs act by modifying one or more steps of synaptic transmission: synthesis, storage, release, receptor activation, reuptake, or metabolism. Others act on voltage-gated ion channels or intracellular signaling.
- A drug's effect depends on its **affinity**, **efficacy**, **pharmacokinetics** (including blood–brain barrier penetration), target distribution, and the neural circuits that express the target.
- Chronic drug exposure triggers **adaptive changes** (receptor regulation, altered signaling, circuit plasticity) that underlie delayed therapeutic effects, tolerance, dependence, and withdrawal.
- Most drugs bind several targets. Clinical effects and side effects reflect the full binding profile ("polypharmacology").

### Core Principles of Drug Action

#### Occupancy and Concentration–Response

At equilibrium, the fraction of receptors occupied by a ligand follows the law of mass action:

$$\theta = \frac{[L]}{[L] + K_d}$$

where $[L]$ is the free ligand concentration and $K_d$ is the dissociation constant (the concentration giving 50% occupancy). Response is often described by the Hill–Langmuir (sigmoidal Emax) equation:

$$E = \frac{E_{\max}\,[A]^{n}}{EC_{50}^{\,n} + [A]^{n}}$$

where $E_{\max}$ is the maximal response, $EC_{50}$ the concentration giving half-maximal response (a measure of **potency**), and $n$ the Hill slope.

**Efficacy versus affinity.** Affinity is how tightly a ligand binds. **Efficacy** is how well the bound ligand activates the receptor. The **operational model of agonism** (Black and Leff) separates these:

$$E = \frac{E_m\,\tau^{n}\,[A]^{n}}{\left([A]+K_A\right)^{n} + \tau^{n}\,[A]^{n}}$$

where $K_A$ is the agonist's equilibrium dissociation constant, $E_m$ the maximal system response, and $\tau$ the **transducer ratio** combining agonist efficacy and the receptor density and coupling efficiency of the tissue. A system with high receptor density has a **receptor reserve**: a full response can be reached at low fractional occupancy, and a partial agonist can behave like a full agonist.

#### Classes of Ligand Action

| Class | Definition | Example |
| --- | --- | --- |
| Full agonist | Produces the system's maximal response | Morphine at μ-opioid receptors (in most systems) |
| Partial agonist | Submaximal response even at full occupancy; can antagonize a full agonist | Buprenorphine (μ), aripiprazole (D2), varenicline (α4β2 nAChR) |
| Neutral antagonist | Binds without activating; blocks agonist | Naloxone (opioid receptors; competitive) |
| Inverse agonist | Reduces constitutive receptor activity | Pitolisant (H3); many H1 "antagonists" at constitutively active receptors |
| Competitive antagonist | Reversibly competes with agonist for the same site; surmountable | Atropine (muscarinic), flumazenil (benzodiazepine site) |
| Irreversible / insurmountable antagonist | Covalent or very slowly reversible; reduces maximal response | α-Bungarotoxin (nAChR) |
| Uncompetitive / open-channel blocker | Enters and blocks the open channel; use-dependent | Ketamine, memantine (NMDARs) |
| Positive allosteric modulator (PAM) | Binds a distinct site and enhances agonist effect | Benzodiazepines at GABA-A receptors |
| Negative allosteric modulator (NAM) | Reduces agonist effect through an allosteric site | Many mGluR5 NAMs (investigational) |
| Biased agonist | Preferentially activates one signaling pathway over another | G protein–biased opioid ligands (investigational) |
| Indirect agonist | Raises endogenous transmitter levels | Reuptake inhibitors, releasers, enzyme inhibitors |

#### Competitive Antagonism and Schild Analysis

A reversible competitive antagonist shifts the agonist concentration–response curve to the right in parallel, with no change in $E_{\max}$. The shift is quantified by the **dose ratio** $DR$ (the ratio of agonist EC₅₀ with and without antagonist):

$$DR = 1 + \frac{[B]}{K_B}$$

Rearranged, this gives the **Schild equation**:

$$\log(DR - 1) = \log[B] - \log K_B$$

A plot of $\log(DR-1)$ against $\log[B]$ should be linear with **slope 1** for simple competitive antagonism, and its x-intercept gives $\log K_B$. The potency of a competitive antagonist is often given as $pA_2 = -\log_{10} K_B$ (with $K_B$ in M). Slopes different from 1 indicate non-competitive behavior, non-equilibrium conditions, or multiple binding sites.

For competition binding experiments with radioligands, the Cheng–Prusoff equation converts an IC₅₀ into an inhibition constant:

$$K_i = \frac{IC_{50}}{1 + [L]/K_d}$$

**Example**

```python
import numpy as np

rng = np.random.default_rng(11)

EMAX, EC50, NH = 100.0, 10.0, 1.0      # % response, nM, Hill slope
KB_TRUE = 5.0                          # nM, true antagonist dissociation constant
CONC_A = np.logspace(-1, 3, 17)        # agonist concentrations, nM
ANTAGONIST = [0.0, 10.0, 30.0, 100.0, 300.0]   # nM

def response(a, b):
    """Agonist response with a surmountable competitive antagonist (Gaddum/Schild)."""
    a_eff = a / (1.0 + b / KB_TRUE)
    return EMAX * a_eff**NH / (EC50**NH + a_eff**NH)

def fit_ec50(conc, resp):
    """Hill-plot estimate of EC50 using responses between 15% and 85% of Emax."""
    m = (resp > 15) & (resp < 85)
    y = np.log10(resp[m] / (EMAX - resp[m]))
    slope, intercept = np.polyfit(np.log10(conc[m]), y, 1)
    return 10 ** (-intercept / slope), slope

ec50s = {}
for b in ANTAGONIST:
    r = response(CONC_A, b) + rng.normal(0, 1.5, CONC_A.size)   # measurement noise
    ec50s[b], hill = fit_ec50(CONC_A, r)

ec50_ctrl = ec50s[0.0]
b_vals = np.array(ANTAGONIST[1:])
dr = np.array([ec50s[b] / ec50_ctrl for b in b_vals])
slope, intercept = np.polyfit(np.log10(b_vals), np.log10(dr - 1.0), 1)
kb_est = 10 ** (-intercept / slope)   # nM; x-intercept of the Schild plot

print(f"{'[B] nM':>7} {'EC50 nM':>9} {'dose ratio':>11}")
for b in ANTAGONIST:
    print(f"{b:7.0f} {ec50s[b]:9.1f} {ec50s[b]/ec50_ctrl:11.1f}")
print(f"Schild slope = {slope:.2f}  (1.0 expected for simple competitive antagonism)")
print(f"Estimated KB = {kb_est:.1f} nM  (true {KB_TRUE} nM);  pA2 = {-np.log10(kb_est*1e-9):.2f}")
```

**Output**

```text
 [B] nM   EC50 nM  dose ratio
      0       9.8         1.0
     10      31.6         3.2
     30      73.2         7.4
    100     211.7        21.5
    300     587.5        59.7
Schild slope = 0.96  (1.0 expected for simple competitive antagonism)
Estimated KB = 4.4 nM  (true 5.0 nM);  pA2 = 8.36
```

The Schild slope near 1 and the recovered $K_B$ close to the true value confirm simple competitive antagonism in this simulation. Exact numbers vary with the noise seed and fitting range.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="sans-serif" font-size="13">

<title>Concentration-Response Curves for Agonists and Antagonists (svg_diagram)</title>

<rect x="0" y="0" width="760" height="400" fill="`#ffffff`" />

<text x="395" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#222222`">Concentration-Response Curves for Agonists and Antagonists (svg_diagram)</text>

<rect x="90" y="50" width="610" height="280" fill="none" stroke="`#999999`" />

<line x1="90" y1="255" x2="700" y2="255" stroke="`#eeeeee`" />

<line x1="90" y1="190" x2="700" y2="190" stroke="`#eeeeee`" />

<line x1="90" y1="125" x2="700" y2="125" stroke="`#eeeeee`" />

<line x1="90" y1="60" x2="700" y2="60" stroke="`#eeeeee`" />

<line x1="90" y1="320" x2="700" y2="320" stroke="`#555555`" />

<polyline points="90,317 120,315 151,312 182,306 212,296 242,281 273,258 304,226 334,190 364,154 395,122 426,99 456,84 486,74 517,68 548,65 578,63 608,61 639,61 670,60 700,60" fill="none" stroke="`#2e8b57`" stroke-width="3" />

<polyline points="90,320 120,320 151,319 182,319 212,317 242,315 273,312 304,306 334,296 364,281 395,258 426,226 456,190 486,154 517,122 548,99 578,84 608,74 639,68 670,65 700,63" fill="none" stroke="`#d9534f`" stroke-width="3" />

<polyline points="90,319 120,318 151,316 182,313 212,308 242,300 273,289 304,273 334,255 364,237 395,221 426,210 456,202 486,197 517,194 548,192 578,191 608,191 639,190 670,190 700,190" fill="none" stroke="`#2b5fa8`" stroke-width="3" />

<polyline points="90,319 120,318 151,317 182,314 212,311 242,304 273,295 304,283 334,268 364,253 395,241 426,232 456,225 486,222 517,219 548,218 578,217 608,217 639,216 670,216 700,216" fill="none" stroke="`#e08a00`" stroke-width="3" stroke-dasharray="7 4" />

<line x1="90" y1="320" x2="90" y2="326" stroke="`#555555`" />

<line x1="212" y1="320" x2="212" y2="326" stroke="`#555555`" />

<line x1="334" y1="320" x2="334" y2="326" stroke="`#555555`" />

<line x1="456" y1="320" x2="456" y2="326" stroke="`#555555`" />

<line x1="578" y1="320" x2="578" y2="326" stroke="`#555555`" />

<line x1="700" y1="320" x2="700" y2="326" stroke="`#555555`" />

<text x="90" y="346" text-anchor="middle" fill="`#222222`">-10</text>

<text x="212" y="346" text-anchor="middle" fill="`#222222`">-9</text>

<text x="334" y="346" text-anchor="middle" fill="`#222222`">-8</text>

<text x="456" y="346" text-anchor="middle" fill="`#222222`">-7</text>

<text x="578" y="346" text-anchor="middle" fill="`#222222`">-6</text>

<text x="700" y="346" text-anchor="middle" fill="`#222222`">-5</text>

<text x="395" y="368" text-anchor="middle" fill="`#222222`">log10 [agonist] (M)</text>

<text x="82" y="324" text-anchor="end" fill="`#222222`">0</text>

<text x="82" y="259" text-anchor="end" fill="`#222222`">25</text>

<text x="82" y="194" text-anchor="end" fill="`#222222`">50</text>

<text x="82" y="129" text-anchor="end" fill="`#222222`">75</text>

<text x="82" y="64" text-anchor="end" fill="`#222222`">100</text>

<text transform="rotate(-90 36 190)" x="36" y="190" text-anchor="middle" fill="`#222222`">Response (% of maximum)</text>

<line x1="108" y1="72" x2="138" y2="72" stroke="`#2e8b57`" stroke-width="3" />

<text x="146" y="76" fill="`#222222`">Full agonist</text>

<line x1="108" y1="92" x2="138" y2="92" stroke="`#d9534f`" stroke-width="3" />

<text x="146" y="96" fill="`#222222`">Full agonist + competitive antagonist</text>

<line x1="108" y1="112" x2="138" y2="112" stroke="`#2b5fa8`" stroke-width="3" />

<text x="146" y="116" fill="`#222222`">Partial agonist (Emax = 50%)</text>

<line x1="108" y1="132" x2="138" y2="132" stroke="`#e08a00`" stroke-width="3" stroke-dasharray="7 4" />

<text x="146" y="136" fill="`#222222`">Full agonist + non-competitive antagonist</text>

<text x="395" y="390" text-anchor="middle" font-size="11" fill="`#777777`">Illustrative curves: log EC50 = -8; dose ratio 10 for the competitive antagonist; Hill slope 1</text>

</svg>

#### Allosteric Modulation and Biased Agonism

- **Allosteric modulators** bind topographically distinct sites. In the allosteric ternary complex model, a modulator changes agonist affinity by a cooperativity factor $\alpha$ and efficacy by a factor $\beta$. PAMs have $\alpha$ or $\beta > 1$, and NAMs have values $< 1$. Allosteric modulators can offer subtype selectivity and a "ceiling" on effect because they depend on endogenous transmitter.
- **Biased agonism (functional selectivity):** different ligands stabilize different receptor conformations, favoring G protein or β-arrestin pathways. This is an active design strategy for safer analgesics and antipsychotics, though clinical benefit remains to be shown.

#### Therapeutic Index

The **therapeutic index** compares toxic and effective doses:

$$TI = \frac{TD_{50}}{ED_{50}}$$

Drugs with a narrow therapeutic index (lithium, phenytoin, and others) need plasma-level monitoring, and small changes in absorption, clearance, or interacting drugs can cause toxicity.

### Pharmacokinetics for CNS Drugs

#### Blood–Brain Barrier

Brain capillary endothelial cells are joined by **tight junctions** and express **efflux transporters** such as P-glycoprotein (ABCB1). Drugs enter the CNS mainly by passive diffusion of small, lipophilic, un-ionized molecules or by carrier-mediated transport.

| Factor | Effect on brain entry |
| --- | --- |
| Lipophilicity | Higher lipophilicity favors diffusion, but excess increases nonspecific binding and metabolic liability |
| Ionization | Only the un-ionized form diffuses readily. For a weak base, the un-ionized fraction is $1/(1+10^{\,pK_a - pH})$ |
| Molecular size and polar surface area | CNS drug design heuristics favor lower molecular weight (often below ~450 Da), lower polar surface area, and few hydrogen-bond donors |
| Efflux transporters | P-gp substrates are pumped out (e.g., second-generation antihistamines are less sedating than first-generation ones) |
| Carrier transport | L-DOPA enters via the large neutral amino acid transporter (LAT1) |
| Plasma protein binding | Only unbound drug is free to cross |

The key measure of brain exposure is the **unbound brain-to-plasma partition coefficient** $K_{p,uu}$, the ratio of unbound drug concentration in brain to that in plasma. Delivery strategies for poorly penetrant drugs include intrathecal or intraventricular administration, intranasal delivery, and receptor-mediated transport of biologics.

#### Core Pharmacokinetic Relationships

For a first-order, one-compartment model:

$$C(t) = C_0\,e^{-k t}, \qquad t_{1/2} = \frac{\ln 2}{k}, \qquad CL = k\,V_d$$

Steady state is reached after roughly 4–5 half-lives. For repeated dosing at interval $\tau$:

$$C_{\mathrm{avg,ss}} = \frac{F\,D}{CL\,\tau}, \qquad R_{\mathrm{acc}} = \frac{1}{1 - e^{-k\tau}}$$

where $F$ is oral bioavailability, $D$ the dose, and $R_{\mathrm{acc}}$ the accumulation ratio. A loading dose is $D_L = C_{\mathrm{target}}\,V_d / F$. After first-order oral absorption with rate constant $k_a$, concentration follows the Bateman function:

$$C(t) = \frac{F\,D\,k_a}{V_d\,(k_a - k)}\left(e^{-kt} - e^{-k_a t}\right)$$

Some drugs show **saturable (Michaelis–Menten) elimination**:

$$\frac{dC}{dt} = -\frac{V_{\max}\,C}{K_m + C}$$

which makes steady-state concentration disproportionately sensitive to dose. Phenytoin is the classic example.

**Example**

```python
import numpy as np

# One-compartment model, first-order absorption and elimination
F, DOSE_MG = 0.9, 20.0                 # bioavailability, dose (mg)
V_L, T_HALF_H, KA = 100.0, 12.0, 1.5   # volume (L), half-life (h), absorption rate (1/h)
TAU_H = 24.0                           # dosing interval (h)
KE = np.log(2) / T_HALF_H
CL = KE * V_L                          # clearance (L/h)

def single_dose(t):
    """Bateman function: concentration (mg/L) after one oral dose at t = 0."""
    t = np.asarray(t, dtype=float)
    c = F * DOSE_MG * KA / (V_L * (KA - KE)) * (np.exp(-KE * t) - np.exp(-KA * t))
    return np.where(t >= 0, c, 0.0)

t = np.arange(0.0, 24.0 * 10 + 0.01, 0.1)
conc = sum(single_dose(t - n * TAU_H) for n in range(10))     # superposition of 10 daily doses

t1 = np.arange(0, 24.01, 0.1)
first = single_dose(t1)
tmax = t1[first.argmax()]
cavg_ss = F * DOSE_MG / (CL * TAU_H)                          # theoretical average at steady state
R_acc = 1.0 / (1.0 - np.exp(-KE * TAU_H))                     # accumulation ratio
last_day = conc[(t >= 24 * 9) & (t <= 24 * 10)]

print(f"CL = {CL:.2f} L/h, t1/2 = {T_HALF_H:.0f} h")
print(f"First dose:  Cmax = {first.max():.3f} mg/L at Tmax = {tmax:.1f} h")
print(f"Day 10:      Cmax = {last_day.max():.3f} mg/L, Cmin = {last_day.min():.3f} mg/L")
print(f"Cavg,ss (theory) = {cavg_ss:.3f} mg/L; Cavg day 10 (sim) = {last_day.mean():.3f} mg/L")
print(f"Accumulation ratio (theory) = {R_acc:.2f}; simulated Cmax ratio day10/day1 = {last_day.max()/first.max():.2f}")
```

**Output**

```text
CL = 5.78 L/h, t1/2 = 12 h
First dose:  Cmax = 0.158 mg/L at Tmax = 2.3 h
Day 10:      Cmax = 0.213 mg/L, Cmin = 0.062 mg/L
Cavg,ss (theory) = 0.130 mg/L; Cavg day 10 (sim) = 0.130 mg/L
Accumulation ratio (theory) = 1.33; simulated Cmax ratio day10/day1 = 1.35
```

The simulated day-10 average matches the theoretical steady-state average. Peak concentration accumulates about 1.3-fold, close to the theoretical accumulation ratio. These are illustrative values for a hypothetical drug.

#### Metabolism, Interactions, and Pharmacogenomics

- **Cytochrome P450 enzymes** (especially CYP3A4, CYP2D6, CYP2C19, CYP2C9, CYP1A2) metabolize most CNS drugs. Inhibitors raise levels of substrates and inducers lower them. Carbamazepine and phenytoin are enzyme inducers, and fluoxetine and paroxetine are strong CYP2D6 inhibitors.
- **Genetic polymorphisms** alter metabolism. Examples are CYP2D6 poor and ultrarapid metabolizers (affecting many antidepressants, antipsychotics, and codeine activation) and CYP2C19 variants (affecting some antidepressants and clobazam).
- **HLA-B*15:02** carriers of East and Southeast Asian ancestry have elevated risk of severe cutaneous reactions with carbamazepine, so genotyping is recommended in some guidelines before treatment.

#### Receptor Occupancy as a Link between Dose and Effect

Positron emission tomography (PET) with receptor radioligands measures target occupancy in living brain. Representative findings:

- Therapeutic antipsychotic effect is typically associated with striatal **D2 receptor occupancy of roughly 65–80%**. Higher occupancy increases extrapyramidal side effects, and clozapine achieves efficacy at lower D2 occupancy [Inference: attributed to its multi-receptor profile and loose D2 binding].
- Clinically effective SSRI doses typically occupy roughly 80% of serotonin transporters, and further dose increases add little occupancy.

### Sites of Drug Action at the Synapse

```mermaid
flowchart LR
    S["Precursor uptake and synthesis"] --> ST["Vesicular storage"]
    ST --> R["Exocytotic release"]
    R --> CL["Synaptic cleft"]
    CL --> PR["Postsynaptic receptors"]
    CL --> AU["Presynaptic autoreceptors and heteroreceptors"]
    CL --> RU["Reuptake transporters"]
    CL --> EN["Enzymatic degradation"]
    PR --> SM["Ion channels and second messengers"]
    SM --> GE["Gene expression and plasticity"]
    E1["L-DOPA with carbidopa; synthesis enzyme inhibitors"] -.-> S
    E2["Reserpine and VMAT2 inhibitors"] -.-> ST
    E3["Amphetamine; botulinum toxin; levetiracetam; gabapentinoids"] -.-> R
    E4["Agonists, antagonists, PAMs, NAMs, channel blockers"] -.-> PR
    E5["SSRIs, SNRIs, cocaine, methylphenidate, tiagabine"] -.-> RU
    E6["MAO inhibitors, COMT inhibitors, cholinesterase inhibitors"] -.-> EN
    E7["Clonidine, mirtazapine, pitolisant"] -.-> AU
    E8["Lithium; PDE inhibitors"] -.-> SM
```

| Step | Drug strategy | Examples |
| --- | --- | --- |
| Synthesis | Supply precursor or inhibit rate-limiting enzyme | L-DOPA with carbidopa (peripheral decarboxylase inhibitor); α-methyltyrosine (tyrosine hydroxylase inhibitor) |
| Vesicular storage | Block vesicular transporters | Reserpine (VMAT1/2); tetrabenazine, valbenazine, deutetrabenazine (VMAT2); vesamicol (VAChT) |
| Release | Enhance, reverse, or block release | Amphetamine (reverses transporters, disrupts storage); botulinum toxin (cleaves SNAREs); levetiracetam (SV2A ligand); gabapentin and pregabalin (α2δ subunit of voltage-gated Ca²⁺ channels) |
| Receptor activation | Agonists, antagonists, modulators | See system-by-system sections below |
| Reuptake | Block plasma membrane transporters | SSRIs, SNRIs, tricyclics, bupropion, methylphenidate, cocaine, tiagabine (GAT-1) |
| Degradation | Inhibit enzymes | MAO inhibitors (selegiline, rasagiline, phenelzine), COMT inhibitors (entacapone), cholinesterase inhibitors (donepezil), vigabatrin (GABA transaminase) |
| Autoreceptors | Modify feedback | Clonidine (α2), mirtazapine (α2 antagonist), pitolisant (H3 inverse agonist) |
| Postsynaptic signaling | Alter second messengers | Lithium (inositol monophosphatase and GSK-3 inhibition, proposed); phosphodiesterase inhibitors |

### Drug Targets by Molecular Class

| Class | Representative targets | Drug examples |
| --- | --- | --- |
| Ligand-gated ion channels | GABA-A, nicotinic ACh, glycine, 5-HT3, NMDA, AMPA, kainate receptors | Benzodiazepines, varenicline, ondansetron, ketamine, perampanel |
| G protein-coupled receptors | Dopamine, serotonin, adrenergic, muscarinic, opioid, cannabinoid, orexin, histamine, mGluR, GABA-B, adenosine | Antipsychotics, triptans, opioids, suvorexant, baclofen, THC |
| Voltage-gated ion channels | Nav, Cav (L, N, P/Q, T, α2δ), Kv (KCNQ) | Carbamazepine, lamotrigine, ethosuximide, ziconotide, gabapentinoids, ezogabine (withdrawn), dalfampridine |
| Neurotransmitter transporters | SERT, NET, DAT, GAT, VMAT, VAChT, EAATs | SSRIs, atomoxetine, methylphenidate, tiagabine, tetrabenazine |
| Enzymes | MAO-A/B, COMT, AChE, GABA-T, tyrosine hydroxylase, FAAH, PDEs | Rasagiline, entacapone, donepezil, vigabatrin |
| Synaptic vesicle proteins | SV2A | Levetiracetam, brivaracetam |
| Peptide and protein targets | CGRP and its receptor, amyloid-β | Gepants, CGRP monoclonal antibodies, anti-amyloid antibodies |
| Nucleic acid targets | *SMN2* pre-mRNA splicing in spinal muscular atrophy | Intrathecal antisense oligonucleotides (e.g., nusinersen) |

### Neurotransmitter Systems and Their Pharmacology

#### Glutamatergic System

| Target | Agent | Notes |
| --- | --- | --- |
| NMDAR, channel pore (uncompetitive) | Ketamine, esketamine, memantine, phencyclidine, dextromethorphan | Ketamine and esketamine produce rapid antidepressant effects in treatment-resistant depression; memantine is used in moderate to severe Alzheimer's disease |
| NMDAR, competitive antagonists | D-AP5 | Mainly research tools |
| AMPAR, non-competitive antagonist | Perampanel | Adjunct antiepileptic; psychiatric side effects reported |
| Glutamate release modulation | Riluzole | Used in ALS; mechanism includes reduced glutamate release and Na⁺ channel effects |
| mGluR modulators | Group I NAMs, group II/III agonists and PAMs | Investigational |

NMDAR hypofunction is invoked in models of schizophrenia because NMDAR channel blockers produce psychosis-like and cognitive effects in humans. The mechanism of ketamine's antidepressant action (e.g., disinhibition of pyramidal neurons, mTOR signaling, synaptic potentiation) is still under investigation.

#### GABAergic and Glycinergic Systems

**Refresher (GABA-A receptors):** GABA-A receptors are pentameric ligand-gated Cl⁻ channels. In mature neurons Cl⁻ influx hyperpolarizes or shunts the membrane, producing fast inhibition. Subunit composition (e.g., α1–6, β1–3, γ2, δ) determines pharmacology and localization.

| Agent | Mechanism | Principal use |
| --- | --- | --- |
| Benzodiazepines (diazepam, lorazepam, clonazepam) | PAM at the α/γ2 interface; **increase the frequency** of channel opening | Anxiety, seizures, sedation, muscle relaxation, alcohol withdrawal |
| Barbiturates (phenobarbital) | PAM that **prolongs opening duration**; direct activation at high concentrations | Seizures, anesthesia induction (limited by narrow safety margin) |
| "Z-drugs" (zolpidem) | Preferential action at α1-containing receptors | Insomnia |
| Flumazenil | Competitive antagonist at the benzodiazepine site | Benzodiazepine reversal (may precipitate seizures or withdrawal) |
| Neurosteroids (brexanolone, zuranolone, allopregnanolone) | PAMs at synaptic and extrasynaptic receptors | Postpartum depression |
| Propofol, etomidate | PAM and direct activation | Anesthesia |
| Ethanol | Potentiates GABA-A receptors; inhibits NMDARs; other targets | Intoxication, dependence |
| Baclofen | GABA-B (Gi/o-coupled) agonist | Spasticity; abrupt withdrawal from intrathecal therapy can be dangerous |
| Tiagabine | GAT-1 inhibitor | Epilepsy |
| Vigabatrin | Irreversible GABA transaminase inhibitor | Infantile spasms, refractory seizures; risk of visual field defects |
| Strychnine | Glycine receptor antagonist | Convulsant toxin |

Subtype hypotheses: α1 is associated with sedation, α2/α3 with anxiolysis, and α5 with memory effects [Inference: derived from knock-in mouse studies and subtype-selective compounds and not fully mirrored in humans].

#### Cholinergic System

| Target | Agent | Notes |
| --- | --- | --- |
| Nicotinic receptors | Nicotine (agonist, causes desensitization), varenicline (α4β2 partial agonist) | Nicotine dependence |
| Muscarinic antagonists | Atropine, scopolamine, benztropine, oxybutynin | Anticholinergic effects: dry mouth, constipation, urinary retention, blurred vision, confusion |
| Muscarinic agonists | Pilocarpine; xanomeline (M1/M4-preferring, combined with trospium to limit peripheral effects) | Xanomeline-trospium has been developed for schizophrenia |
| Cholinesterase inhibitors | Donepezil, rivastigmine, galantamine (reversible); organophosphates (irreversible) | Symptomatic treatment of Alzheimer's disease; organophosphate poisoning causes cholinergic crisis |
| Neuromuscular blockers | Rocuronium, succinylcholine | Peripheral nicotinic receptor blockade or depolarization |

#### Dopaminergic System

| Target | Agent | Use and notes |
| --- | --- | --- |
| Precursor / peripheral decarboxylase inhibitor | L-DOPA + carbidopa | Parkinson's disease; long-term use is associated with motor fluctuations and dyskinesias |
| D2-like agonists | Pramipexole, ropinirole, bromocriptine, apomorphine | Parkinson's disease; impulse control disorders reported |
| MAO-B inhibitors | Selegiline, rasagiline, safinamide | Prolong dopamine action |
| COMT inhibitors | Entacapone, opicapone | Extend L-DOPA effect |
| D2 antagonists ("typical" antipsychotics) | Haloperidol, chlorpromazine | Psychosis; extrapyramidal effects, hyperprolactinemia |
| "Atypical" antipsychotics | Clozapine, olanzapine, risperidone, quetiapine | Combined D2 and 5-HT2A antagonism plus other receptors; metabolic effects |
| D2 partial agonists | Aripiprazole, brexpiprazole, cariprazine | Stabilize dopaminergic tone |
| DAT inhibitors / releasers | Methylphenidate, cocaine; amphetamine (releaser via transporter reversal and TAAR1 agonism) | ADHD, narcolepsy; high abuse potential |
| VMAT2 inhibitors | Tetrabenazine, valbenazine, deutetrabenazine | Huntington's chorea, tardive dyskinesia; tetrabenazine carries depression risk |
| Dopamine antagonists, antiemetic | Metoclopramide, domperidone | Nausea; central effects limited for domperidone |

Clozapine has unique efficacy in treatment-resistant schizophrenia and requires blood count monitoring because of agranulocytosis risk. Chronic D2 blockade can cause tardive dyskinesia. Neuroleptic malignant syndrome is a rare, life-threatening reaction (hyperthermia, rigidity, autonomic instability).

#### Noradrenergic System

| Target | Agent | Use |
| --- | --- | --- |
| α2 agonists | Clonidine, guanfacine, dexmedetomidine | Hypertension, ADHD, sedation, withdrawal symptoms; abrupt clonidine withdrawal can cause rebound hypertension |
| α1 antagonist | Prazosin | Hypertension; used off-label for trauma-related nightmares (evidence mixed) |
| β-blockers | Propranolol | Migraine prophylaxis, tremor, performance anxiety |
| NET inhibitors | Atomoxetine, reboxetine | ADHD, depression |
| SNRIs | Venlafaxine, duloxetine | Depression, anxiety, neuropathic pain |

#### Serotonergic System

| Target | Agent | Use and notes |
| --- | --- | --- |
| SERT | SSRIs (fluoxetine, sertraline, escitalopram) | Depression, anxiety disorders, OCD; delayed therapeutic onset |
| SERT/NET | SNRIs, tricyclic antidepressants | Tricyclics also block histamine H1, muscarinic, and α1 receptors and are cardiotoxic in overdose |
| MAO | Phenelzine, tranylcypromine | Treatment-resistant depression; dietary tyramine and drug interaction hazards |
| 5-HT1A partial agonist | Buspirone | Generalized anxiety |
| 5-HT1B/1D agonists | Triptans | Acute migraine |
| 5-HT3 antagonists | Ondansetron | Nausea and vomiting; QT prolongation risk |
| 5-HT2A agonists | LSD, psilocybin (via psilocin) | Psychedelics; under clinical investigation for several psychiatric conditions |
| Releasers | MDMA | Reverses SERT and releases serotonin |
| Multi-receptor | Mirtazapine (α2, 5-HT2, 5-HT3, H1 antagonism), bupropion (DAT/NET inhibition) | Depression |

The mechanism of delayed antidepressant response is not fully resolved. Proposed contributions include desensitization of somatodendritic 5-HT1A autoreceptors, changes in neurotrophic signaling, and slow circuit-level plasticity [Inference: these remain hypotheses]. The simple "serotonin deficiency" explanation of depression is not well supported.

**Serotonin syndrome** results from excess serotonergic activity (e.g., combining MAO inhibitors with SSRIs or certain opioids). Features include altered mental status, autonomic instability, hyperreflexia, clonus, and hyperthermia.

#### Histaminergic and Orexin Systems

| Target | Agent | Use |
| --- | --- | --- |
| H1 antagonists (first generation) | Diphenhydramine, hydroxyzine | Sedating; also antimuscarinic effects |
| H1 antagonists (second generation) | Loratadine, cetirizine | P-gp substrates; limited CNS penetration |
| H3 inverse agonist | Pitolisant | Narcolepsy |
| Dual orexin receptor antagonists | Suvorexant, lemborexant, daridorexant | Insomnia |
| Wake-promoting agents | Modafinil, armodafinil | Narcolepsy and shift-work disorder; mechanism includes weak DAT inhibition and is not fully defined |

#### Opioid System

**Refresher (opioid receptors):** μ, δ, and κ opioid receptors are Gi/o-coupled GPCRs. Activation lowers cAMP, opens GIRK K⁺ channels, and inhibits presynaptic Ca²⁺ channels, reducing neuronal excitability and transmitter release.

| Agent | Action | Notes |
| --- | --- | --- |
| Morphine, oxycodone, fentanyl | μ agonists | Analgesia; respiratory depression, constipation, euphoria, dependence |
| Methadone | μ agonist, also NMDAR antagonist and monoamine reuptake effects | Opioid use disorder, pain; QT prolongation |
| Buprenorphine | High-affinity μ partial agonist | Opioid use disorder, pain; ceiling effect on respiratory depression |
| Naloxone | Competitive antagonist | Overdose reversal |
| Naltrexone | Competitive antagonist (long-acting) | Opioid and alcohol use disorders |
| Loperamide | μ agonist, P-gp substrate | Peripherally restricted at standard doses |

#### Cannabinoid and Endocannabinoid System

CB1 receptors (Gi/o-coupled) are abundant on presynaptic terminals. Δ⁹-tetrahydrocannabinol (THC) is a CB1 partial agonist. Cannabidiol (CBD) acts on multiple targets and has approved use in certain refractory epilepsies. Synthetic cannabinoids include dronabinol and nabilone. Inhibitors of the endocannabinoid-degrading enzymes FAAH and MAGL are investigational.

#### Adenosine and Purinergic System

Adenosine acts on A1 (Gi/o, inhibitory) and A2A (Gs, enriched in striatum) receptors. **Caffeine** is a non-selective A1 and A2A antagonist and a weak phosphodiesterase inhibitor at high concentrations. Istradefylline, an A2A antagonist, is used as adjunct therapy in Parkinson's disease.

#### Voltage-Gated Ion Channel Drugs

| Drug | Primary target | Use |
| --- | --- | --- |
| Phenytoin, carbamazepine, lamotrigine, lacosamide | Nav channels (stabilize inactivated state; use-dependent) | Focal and generalized tonic-clonic seizures; carbamazepine also trigeminal neuralgia |
| Valproate | Multiple: Nav, T-type Cav, GABA metabolism | Broad-spectrum antiepileptic, bipolar disorder; teratogenic |
| Ethosuximide | T-type Cav channels | Absence seizures |
| Gabapentin, pregabalin | α2δ subunit of Cav channels | Neuropathic pain, epilepsy, anxiety (pregabalin) |
| Ziconotide | N-type Cav channel blocker | Severe chronic pain (intrathecal) |
| Local anesthetics (lidocaine, bupivacaine) | Nav channel pore block | Regional anesthesia, antiarrhythmic |
| Dalfampridine (4-aminopyridine) | Kv channel blocker | Walking improvement in multiple sclerosis; seizure risk |
| KCNQ openers | Kv7 channels | Antiepileptic (ezogabine was withdrawn for adverse effects) |
| Lithium | Inositol monophosphatase, GSK-3 (proposed) | Bipolar disorder; narrow therapeutic index, renal and thyroid effects |

#### General Anesthetics

Intravenous agents (propofol, etomidate) are GABA-A PAMs. Volatile anesthetics act on GABA-A receptors, glycine receptors, and two-pore-domain K⁺ channels, among other targets. Nitrous oxide, xenon, and ketamine inhibit NMDARs. Dexmedetomidine acts as an α2 agonist. No single universal mechanism explains anesthesia.

### Pharmacology of Neurological and Psychiatric Disorders

| Disorder | Pharmacological strategies | Notes |
| --- | --- | --- |
| Parkinson's disease | L-DOPA with carbidopa, dopamine agonists, MAO-B and COMT inhibitors, amantadine, anticholinergics | Replaces lost nigrostriatal dopamine; symptomatic only |
| Epilepsy | Nav blockers, GABA enhancers, SV2A ligands, Cav blockers, AMPAR antagonists | Choice by seizure type, comorbidity, interactions, pregnancy considerations |
| Migraine | Triptans, gepants (CGRP receptor antagonists), CGRP monoclonal antibodies, β-blockers, topiramate | CGRP pathway targeting is a major recent advance |
| Alzheimer's disease | Cholinesterase inhibitors, memantine; anti-amyloid antibodies in some jurisdictions | Symptomatic benefit is modest. Anti-amyloid antibodies carry risk of amyloid-related imaging abnormalities |
| Depression | SSRIs, SNRIs, bupropion, mirtazapine, MAO inhibitors, esketamine, neurosteroids | Response often takes weeks except for ketamine-type agents |
| Bipolar disorder | Lithium, valproate, lamotrigine, atypical antipsychotics | Mood stabilization; monitoring needed |
| Schizophrenia | D2 antagonists and partial agonists; clozapine for treatment resistance | Positive symptoms respond better than negative or cognitive symptoms |
| Anxiety disorders | SSRIs, SNRIs, buspirone, benzodiazepines (short-term), pregabalin | Benzodiazepines carry dependence risk |
| ADHD | Stimulants (methylphenidate, amphetamine), atomoxetine, α2 agonists | Enhance catecholamine signaling in prefrontal circuits |
| Insomnia | Orexin antagonists, Z-drugs, benzodiazepines, low-dose doxepin | Cognitive behavioral therapy is first-line in many guidelines |
| Narcolepsy | Modafinil, pitolisant, sodium oxybate, stimulants | Orexin deficiency in type 1 |
| Spasticity | Baclofen, tizanidine, botulinum toxin | Different targets (GABA-B, α2, release machinery) |
| Neuropathic pain | Gabapentinoids, SNRIs, tricyclics, Nav blockers, topical capsaicin (TRPV1) | Opioids have limited and debated benefit |
| ALS | Riluzole, edaravone | Modest survival benefit |
| Huntington's disease / tardive dyskinesia | VMAT2 inhibitors | Reduce hyperkinetic movements |
| Spinal muscular atrophy | Intrathecal antisense oligonucleotides, gene therapy | Disease-modifying; targets *SMN* expression |

**Hypotheses about psychiatric disease and their limits**

| Hypothesis | Evidence | Limitations |
| --- | --- | --- |
| Dopamine hypothesis of schizophrenia | Antipsychotic potency correlates with D2 affinity; amphetamine can induce psychosis | Negative and cognitive symptoms are poorly addressed; D2 blockade is not sufficient for all patients |
| Monoamine hypothesis of depression | Most antidepressants increase monoamine signaling | Delayed onset, modest effect sizes, rapid effects of ketamine suggest other mechanisms |
| Glutamate hypothesis of schizophrenia and depression | NMDAR antagonists induce psychosis-like or antidepressant effects | Translation into new drugs has been uneven |
| GABA hypothesis of anxiety | Benzodiazepines are anxiolytic | Tolerance and dependence limit use |

### Adaptation, Tolerance, Dependence, and Addiction

**Definitions**

| Term | Meaning |
| --- | --- |
| Tolerance | Reduced response to a drug after repeated exposure, requiring higher doses; may be pharmacokinetic (e.g., enzyme induction) or pharmacodynamic |
| Sensitization | Increased response to repeated exposure (e.g., locomotor sensitization to psychostimulants) |
| Physical dependence | Adaptation such that abrupt cessation produces a withdrawal syndrome |
| Withdrawal | Signs and symptoms after stopping or reducing the drug, often opposite to the drug's acute effects |
| Substance use disorder (addiction) | Compulsive use despite harm, with craving and relapse risk; not equivalent to physical dependence |

**Mechanisms of adaptation**

- **Receptor desensitization and downregulation:** GPCR kinases phosphorylate agonist-bound receptors and recruit β-arrestin, which uncouples them from G proteins and promotes internalization.
- **Compensatory signaling changes:** chronic opioid exposure upregulates the cAMP pathway ("cAMP superactivation"). When the opioid is removed, unopposed cAMP signaling contributes to withdrawal in neurons such as locus coeruleus.
- **Transcriptional adaptations:** CREB and the long-lived transcription factor ΔFosB in reward circuits.
- **Synaptic plasticity:** drug-evoked changes in AMPAR and NMDAR properties at synapses in the ventral tegmental area and nucleus accumbens, including altered AMPAR subunit composition after withdrawal from cocaine.
- **Stress system recruitment:** corticotropin-releasing factor and dynorphin–κ opioid signaling contribute to negative affect during withdrawal.

```mermaid
flowchart TD
    A["Binge and intoxication: drug-induced dopamine and opioid reward signaling"] --> B["Withdrawal and negative affect: reduced reward function and stress systems engaged"]
    B --> C["Preoccupation and anticipation: craving with weakened prefrontal control"]
    C --> A
```

**Treatment pharmacology (examples)**

| Condition | Agents | Mechanism |
| --- | --- | --- |
| Opioid use disorder | Methadone, buprenorphine (agonist therapy); naltrexone | Substitution with long-acting agonists reduces withdrawal and craving; antagonist blocks effects |
| Opioid overdose | Naloxone | Competitive μ-receptor antagonism |
| Alcohol use disorder | Naltrexone, acamprosate, disulfiram | Opioid blockade, glutamatergic modulation, aldehyde dehydrogenase inhibition |
| Alcohol and sedative withdrawal | Benzodiazepines under supervision | Replace GABAergic tone; abrupt withdrawal of alcohol or benzodiazepines can cause seizures |
| Nicotine dependence | Nicotine replacement, varenicline, bupropion | Partial agonism, replacement, catecholamine effects |

### Drug Interactions and Safety

*This section is educational reference material and not medical advice. Prescribing decisions belong with qualified clinicians.*

| Hazard | Mechanism | Example |
| --- | --- | --- |
| Serotonin syndrome | Excess serotonergic stimulation | MAO inhibitor with SSRI, linezolid, or meperidine |
| Hypertensive crisis | Tyramine or sympathomimetic with MAO inhibition | Irreversible MAO inhibitor with tyramine-rich food |
| Neuroleptic malignant syndrome | Severe dopamine blockade | High-potency antipsychotics, abrupt dopaminergic withdrawal |
| Respiratory depression | μ-opioid and GABA-A potentiation | Opioid combined with benzodiazepine or alcohol |
| QT prolongation | Cardiac K⁺ channel (hERG) block | Methadone, citalopram, ondansetron, some antipsychotics |
| Anticholinergic burden | Muscarinic blockade | Cognitive impairment and delirium, especially in older adults |
| Seizure threshold lowering | Various | Bupropion, tramadol, clozapine, flumazenil in dependent patients |
| Teratogenicity | Developmental effects | Valproate carries high risk of neural tube defects and neurodevelopmental effects |
| Serious cutaneous reactions | Immune-mediated, HLA-associated | Carbamazepine, lamotrigine, phenytoin |
| Enzyme induction / inhibition | CYP modulation | Carbamazepine lowers many drug levels; fluoxetine inhibits CYP2D6 |
| Withdrawal and rebound | Adaptive changes | Abrupt discontinuation of clonidine, baclofen, benzodiazepines, antiepileptics, SSRIs |
| Narrow therapeutic index | Small concentration window | Lithium (typical maintenance range about 0.6–1.2 mmol/L, varies by guideline and indication), phenytoin |

### Experimental Methods

| Method | Information obtained |
| --- | --- |
| Radioligand binding | $K_d$, $B_{\max}$, $K_i$ from saturation and competition assays |
| Functional assays | cAMP, Ca²⁺ flux, GTPγS binding, β-arrestin recruitment, reporter assays; efficacy and bias |
| Patch-clamp electrophysiology | Channel and receptor currents; drug effects on gating, block, and modulation |
| Fast-scan cyclic voltammetry, microdialysis | Extracellular neurotransmitter dynamics after drug administration |
| PET and SPECT | Receptor occupancy and transporter binding in humans and animals |
| Genetically encoded sensors | Real-time neuromodulator release in vivo |
| Chemogenetics (DREADDs), optogenetics, photopharmacology | Cell-type-specific control; light-switchable ligands |
| Behavioral assays | Locomotor activity, elevated plus maze, forced swim, prepulse inhibition, conditioned place preference, self-administration, kindling, maximal electroshock and pentylenetetrazol seizure tests |
| Structure-based methods | Cryo-EM and X-ray structures of receptors, docking, molecular dynamics |
| Pharmacogenomics | Genotype-guided prediction of exposure, response, and adverse events |
| Clinical trials | Randomized, placebo-controlled assessment of efficacy and safety |

### Drug Discovery and Development

1. **Target identification and validation:** genetics, disease models, human data.
2. **Screening and lead optimization:** high-throughput and fragment screening, structure–activity relationships, selectivity profiling.
3. **ADME and brain penetration:** optimizing $K_{p,uu}$, metabolic stability, and efflux liability.
4. **Preclinical safety and efficacy:** animal models with translational biomarkers.
5. **Clinical phases I–III:** safety and dose finding, proof of concept, pivotal efficacy trials, followed by post-marketing surveillance.

Challenges specific to the CNS include the blood–brain barrier, limited validity of animal models for psychiatric disease, high placebo response in many psychiatric trials, and heterogeneity of patient populations. Emerging modalities include allosteric modulators, biased ligands, monoclonal antibodies, antisense oligonucleotides, gene therapies, neurosteroids, psychedelic-assisted therapies, and neuromodulation devices as complements to drugs.

### Common Misconceptions

- **"Drugs act on a single target."** Most CNS drugs bind several receptors, and side effects often reflect off-target binding.
- **"Higher receptor occupancy always means more benefit."** Antipsychotic and SSRI effects plateau, and higher occupancy raises side effects.
- **"Antidepressants simply raise serotonin."** Serotonin increases quickly, but clinical benefit takes weeks, which points to downstream adaptations.
- **"Physical dependence equals addiction."** Dependence is an adaptation that occurs with many appropriately used drugs. Addiction involves compulsive use and loss of control.
- **"Natural or herbal means safe."** Natural products can have potent CNS effects and interactions (for example, St John's wort induces CYP3A4 and has serotonergic activity).
- **"Benzodiazepines and barbiturates act in the same way."** Both potentiate GABA-A receptors, but benzodiazepines increase opening frequency and barbiturates prolong opening duration and can directly gate the channel at high concentrations, so the barbiturate safety margin is narrower.
- **"Blood–brain barrier penetration is all-or-none."** Penetration is a continuum affected by lipophilicity, ionization, transporters, and disease state.

### Summary

**Conclusion**

Neuropharmacology links molecular drug action to physiological and behavioral outcomes. Its foundations are occupancy theory, the distinction between affinity and efficacy, competitive and allosteric mechanisms, and pharmacokinetic principles that determine how much drug reaches its targets in the brain. Most drugs act on synaptic transmission by changing transmitter synthesis, storage, release, receptor activation, reuptake, or degradation, or by modifying voltage-gated ion channels. Each major neurotransmitter system offers distinct therapeutic opportunities and risks, from dopaminergic therapy in Parkinson's disease to GABAergic enhancement in epilepsy and anesthesia, monoaminergic modulation in depression, and opioid pharmacology in pain and addiction. Chronic exposure triggers receptor, signaling, and circuit adaptations that explain delayed effects, tolerance, dependence, and withdrawal. Drug interactions, pharmacogenomics, and narrow therapeutic windows make careful quantitative and clinical reasoning essential, and the continuing development of selective, allosteric, biologic, and nucleic-acid therapies is expanding what can be targeted.

**Related Topics**

- G protein-coupled receptor pharmacology and biased signaling
- Ligand-gated ion channel structure and allosteric modulation
- Blood–brain barrier transport and CNS drug delivery
- Pharmacokinetic and pharmacodynamic modeling
- Pharmacogenomics of CNS drugs
- Antiepileptic drug mechanisms and seizure pharmacology
- Antidepressant and antipsychotic mechanisms
- Opioid pharmacology, tolerance, and addiction neurobiology
- General anesthetic mechanisms
- Neurosteroids and psychedelic pharmacology
- Neuromodulation and neuropeptide-targeted therapies
- Drug discovery for neurodegenerative disease