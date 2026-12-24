## Pharmacokinetics


### Overview

Pharmacokinetics (PK) is the quantitative study of what the body does to a drug, encompassing absorption, distribution, metabolism, and excretion (collectively abbreviated ADME). It provides the mathematical framework for predicting drug concentration over time in the body, forming the basis for rational dosing regimen design.

```mermaid
flowchart LR
    A[Absorption] --> B[Distribution]
    B --> C[Metabolism]
    C --> D[Excretion]
    B -.-> E[Site of action: pharmacologic effect]
    C -.-> D
```

### Absorption

**Key Points**

- Absorption is the process by which a drug moves from its site of administration into the systemic circulation, relevant for all routes except direct intravenous administration, which bypasses absorption entirely
- Passive diffusion across lipid membranes is the dominant absorption mechanism for most small-molecule drugs, favoring lipophilic, non-ionized drug forms; the ratio of ionized to non-ionized drug at a given pH is described by the Henderson-Hasselbalch equation
- Bioavailability ($F$) is the fraction of an administered dose that reaches systemic circulation unchanged, equal to 1 (100%) for intravenous administration by definition and typically less than 1 for oral and other extravascular routes due to incomplete absorption and first-pass metabolism
- First-pass metabolism refers to hepatic (and sometimes intestinal) metabolism of orally administered drugs before they reach systemic circulation, since venous drainage from the gastrointestinal tract passes through the liver via the hepatic portal vein prior to entering systemic circulation

$$F = \frac{AUC_{oral}}{AUC_{IV}} \times \frac{Dose_{IV}}{Dose_{oral}}$$

where $AUC$ is the area under the plasma concentration-time curve.

### Distribution

**Key Points**

- Distribution describes the reversible transfer of drug between the bloodstream and body tissues, governed by factors including tissue blood flow, plasma protein binding, lipophilicity, and the presence of physiological barriers
- The volume of distribution ($V_d$) is a proportionality constant relating total drug amount in the body to plasma concentration; it is a theoretical volume, not necessarily corresponding to any actual physiological compartment

$$V_d = \frac{\text{Total amount of drug in body}}{\text{Plasma drug concentration}}$$

- A low $V_d$ (approximating plasma volume, ~5 L) suggests the drug remains largely confined to the vascular compartment, often due to high plasma protein binding or large molecular size; a high $V_d$ (potentially far exceeding total body water, >42 L) suggests extensive tissue distribution or sequestration, common for highly lipophilic drugs that accumulate in adipose tissue
- Only unbound (free) drug is generally considered pharmacologically active and available to cross membranes; extensive plasma protein binding (commonly to albumin for acidic drugs and alpha-1 acid glycoprotein for basic drugs) reduces the free fraction available for distribution and action
- The blood-brain barrier and placental barrier are specialized physiological barriers that restrict distribution of many drugs, particularly larger, more polar, or actively effluxed molecules (e.g., via P-glycoprotein transport)

### Metabolism (Biotransformation)

**Key Points**

- Metabolism converts drugs into metabolites, generally increasing polarity to facilitate renal or biliary excretion, though metabolites can be pharmacologically active, inactive, or in some cases (prodrugs) represent the conversion from an inactive administered form to the active therapeutic agent
- **Phase I reactions** (oxidation, reduction, hydrolysis) typically introduce or expose a functional group, most commonly mediated by cytochrome P450 (CYP) enzymes located predominantly in hepatocyte smooth endoplasmic reticulum
- **Phase II reactions** (conjugation) attach an endogenous polar group (glucuronic acid, sulfate, glutathione, acetyl, or methyl groups) to the drug or its Phase I metabolite, substantially increasing water solubility for excretion
- Phase I and Phase II reactions can occur independently, sequentially, or a compound may undergo only one phase, depending on its existing functional groups

```mermaid
flowchart TD
    A[Parent drug] --> B{Phase I: CYP450-mediated oxidation/reduction/hydrolysis}
    B --> C[Phase I metabolite: functional group exposed]
    C --> D{Phase II: Conjugation}
    D --> E[Glucuronidation]
    D --> F[Sulfation]
    D --> G[Glutathione conjugation]
    D --> H[Acetylation/Methylation]
    E --> I[Polar, excretable metabolite]
    F --> I
    G --> I
    H --> I
    A -.->|Some drugs skip Phase I| D
```

**Cytochrome P450 Enzymes**

- The CYP3A4 isoform metabolizes the largest proportion of clinically used drugs among individual CYP isoforms, making it a frequent site of clinically significant drug-drug interactions
- CYP2D6, CYP2C9, and CYP2C19 are additional clinically important isoforms exhibiting well-characterized genetic polymorphisms that produce poor, intermediate, extensive, and ultrarapid metabolizer phenotypes across different individuals, forming a core basis of clinical pharmacogenomics
- Enzyme induction (increased enzyme synthesis following exposure to certain drugs, e.g., rifampin, carbamazepine) increases metabolic clearance of co-administered substrates over a period of days to weeks as new enzyme protein is synthesized; enzyme inhibition (competitive or mechanism-based blockade of enzyme activity) increases substrate plasma concentration more rapidly, often within the timeframe of a single dosing interval

### Excretion

**Key Points**

- Renal excretion is the predominant elimination route for many drugs and metabolites, involving three component processes: glomerular filtration (of unbound drug), active tubular secretion (via transporter proteins, capable of moving even protein-bound drug), and passive tubular reabsorption (favoring non-ionized, lipophilic forms back into circulation)
- Biliary excretion into the gastrointestinal tract is significant for certain drugs, particularly larger molecules and glucuronide conjugates; enterohepatic recirculation can occur when biliary-excreted conjugates are hydrolyzed by gut bacterial enzymes back to the parent compound and reabsorbed, prolonging the drug's effective half-life
- Minor excretion routes include pulmonary excretion (relevant for volatile anesthetics and gases), and excretion via sweat, saliva, and breast milk, the latter being clinically relevant to lactation safety assessments

### Key Pharmacokinetic Parameters

**Clearance ($CL$)** describes the volume of plasma from which drug is completely removed per unit time, and is the primary parameter determining maintenance dosing rate at steady state.

$$CL = \frac{\text{Rate of elimination}}{\text{Plasma concentration}} = k_e \times V_d$$

**Half-life ($t_{1/2}$)** is the time required for plasma drug concentration to decrease by 50%, related to clearance and volume of distribution rather than being an independent primary parameter:

$$t_{1/2} = \frac{0.693 \times V_d}{CL}$$

**Key Points**

- Approximately 4–5 half-lives are required to reach steady-state plasma concentration during repeated dosing, and similarly approximately 4–5 half-lives are required for a drug to be considered substantially eliminated after discontinuation, following first-order elimination kinetics
- Steady state occurs when the rate of drug administration equals the rate of elimination, resulting in stable average plasma concentrations across each dosing interval at a fixed dosing regimen

### First-Order vs. Zero-Order Kinetics

**Key Points**

- Most drugs follow first-order elimination kinetics, in which a constant fraction (not a constant amount) of drug is eliminated per unit time, producing an exponential decline in plasma concentration and a constant half-life independent of dose
- A small number of drugs (e.g., ethanol, phenytoin at therapeutic-to-toxic doses, high-dose aspirin) exhibit zero-order (saturation) kinetics at clinically relevant concentrations, in which a constant amount of drug is eliminated per unit time because the elimination pathway (commonly an enzyme system) becomes saturated; under zero-order kinetics, half-life is not constant and increases with dose, and small dose increases can produce disproportionately large increases in steady-state plasma concentration

$$\text{First-order: } \frac{dC}{dt} = -k \cdot C \qquad \text{Zero-order: } \frac{dC}{dt} = -k_0$$

### Plasma Concentration-Time Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300">
<text x="260" y="22" font-size="15" text-anchor="middle" font-weight="bold">Plasma Concentration vs. Time (svg_diagram)</text>
<line x1="60" y1="250" x2="480" y2="250" stroke="black" stroke-width="2" />
<line x1="60" y1="250" x2="60" y2="40" stroke="black" stroke-width="2" />
<text x="270" y="280" font-size="12" text-anchor="middle">Time</text>
<text x="25" y="145" font-size="12" text-anchor="middle" transform="rotate(-90,25,145)">Plasma Concentration</text>
<path d="M 70 240 C 100 60, 130 55, 150 70 C 220 130, 300 195, 460 235" stroke="#2b6cb0" stroke-width="3" fill="none" />
<line x1="60" y1="150" x2="480" y2="150" stroke="#999" stroke-width="1" stroke-dasharray="4,4" />
<text x="485" y="153" font-size="10" fill="#666">MEC</text>
<line x1="60" y1="90" x2="480" y2="90" stroke="#c0392b" stroke-width="1" stroke-dasharray="4,4" />
<text x="485" y="93" font-size="10" fill="#c0392b">MTC</text>
<text x="130" y="55" font-size="11">Cmax</text>
<line x1="150" y1="70" x2="150" y2="250" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />
<text x="150" y="265" font-size="10" text-anchor="middle">Tmax</text>
</svg>

The therapeutic window lies between the minimum effective concentration (MEC) and minimum toxic concentration (MTC); dosing regimens are designed so plasma concentration remains within this window across the dosing interval.

### Compartmental Modeling

**Key Points**

- A one-compartment model treats the body as a single homogeneous unit in which drug distributes instantaneously and uniformly, appropriate for drugs with rapid distribution relative to elimination
- A two-compartment model separates a central compartment (blood and highly perfused organs) from a peripheral compartment (less perfused tissues), producing a biphasic plasma concentration-time curve with a distinct distribution phase followed by an elimination phase, more accurately representing drugs with slower or more complex tissue distribution
- Non-compartmental analysis (NCA) estimates PK parameters (e.g., AUC via the trapezoidal rule) directly from observed concentration-time data without assuming a specific compartmental structure, commonly used in clinical PK studies

### Loading and Maintenance Dose Calculations

**Key Points**

- A loading dose achieves therapeutic plasma concentration rapidly, calculated primarily from the volume of distribution rather than clearance, useful when immediate therapeutic effect is needed and waiting 4–5 half-lives for natural accumulation to steady state is clinically unacceptable

$$\text{Loading dose} = \frac{C_{target} \times V_d}{F}$$

- A maintenance dose sustains steady-state concentration within the therapeutic window and is calculated from clearance and desired average steady-state concentration, administered at a rate matching ongoing elimination

$$\text{Maintenance dose rate} = \frac{CL \times C_{ss,target}}{F}$$

### Special Populations and Clinical Considerations

**Key Points**

- Renal impairment reduces clearance of renally eliminated drugs and their active metabolites, often requiring dose reduction or extended dosing intervals guided by estimated glomerular filtration rate or creatinine clearance
- Hepatic impairment can reduce metabolic clearance of hepatically metabolized drugs and may also reduce plasma protein synthesis (e.g., albumin), altering both metabolism and protein binding
- Pediatric and geriatric populations exhibit differences in body composition, organ function, and enzyme expression that alter volume of distribution, clearance, and half-life relative to typical adult values, generally requiring individualized dosing rather than simple linear scaling by body weight alone [Inference: the specific magnitude of these differences is drug- and age-dependent and should be based on population-specific clinical data rather than generalized assumption]
- Drug-drug interactions affecting CYP enzyme induction/inhibition, transporter function (e.g., P-glycoprotein), or plasma protein binding displacement are a major source of altered pharmacokinetics in patients on multiple concurrent medications

### Limitations and Considerations

**Key Points**

- Pharmacokinetic parameters derived from population studies represent central tendencies and do not fully capture inter-individual variability arising from genetics, organ function, age, and concurrent disease or medications
- Therapeutic drug monitoring (measuring actual plasma concentrations) is used clinically for drugs with a narrow therapeutic index or high inter-patient PK variability, since population-average dosing may not reliably predict an individual patient's plasma concentration
- Non-linear (dose-dependent) pharmacokinetics, protein binding saturation, and active transport saturation can cause simple linear PK models to inaccurately predict concentrations at higher doses, requiring more complex modeling approaches in these situations

### Related Topics

- Pharmacodynamics and dose-response relationships
- Cytochrome P450 pharmacogenomics
- Therapeutic drug monitoring
- Drug-drug interaction mechanisms
- Renal and hepatic dose adjustment principles
- Compartmental and physiologically-based pharmacokinetic (PBPK) modeling