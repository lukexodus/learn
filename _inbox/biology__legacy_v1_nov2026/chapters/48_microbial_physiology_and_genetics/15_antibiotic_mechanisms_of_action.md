## Antibiotic Mechanisms of Action


### Overview

Antibiotics act through **selective toxicity**: they inhibit a process or structure that is essential to bacteria and absent from, or sufficiently different in, host cells. Most clinically important antibiotics fall into a small number of target categories:

1. Cell wall (peptidoglycan) synthesis
2. Cell membrane integrity (including the Gram-negative outer membrane)
3. Protein synthesis on the 70S ribosome
4. Nucleic acid synthesis and topology (DNA gyrase, topoisomerase IV, RNA polymerase, DNA damage)
5. Metabolic antagonism (folate biosynthesis)
6. Pathogen-specific pathways (for example, mycobacterial mycolic acid synthesis and ATP synthase)

**Key Points**

- Mechanism determines spectrum, pharmacodynamics, toxicity profile, and the resistance mechanisms that emerge.
- "Bactericidal" and "bacteriostatic" are operational, context-dependent labels, not fixed properties of a drug class.
- Actual activity depends on drug entry (porins, transporters, proton motive force), efflux, target accessibility, growth phase, inoculum, and medium. Behavior varies by organism and conditions.

### Foundational Concepts

#### Bacterial Envelope and Ribosome Refresher

- **Gram-positive envelope:** a cytoplasmic membrane surrounded by a thick peptidoglycan layer. Teichoic acids are embedded in it. Large molecules such as vancomycin can reach the peptidoglycan precursors directly.
- **Gram-negative envelope:** an inner membrane, a thin peptidoglycan layer in the periplasm, and an asymmetric outer membrane with lipopolysaccharide (LPS) in the outer leaflet. Hydrophilic drugs generally cross through porins (for example OmpF and OmpC in *Escherichia coli*). Resistance-nodulation-division (RND) efflux pumps such as AcrAB-TolC export many drugs.
- **70S ribosome:** composed of a 30S subunit (16S rRNA, decoding center) and a 50S subunit (23S rRNA, peptidyl transferase center or PTC, and the nascent peptide exit tunnel or NPET). It differs structurally from the eukaryotic 80S ribosome, which underlies selectivity. Mitochondrial ribosomes resemble bacterial ribosomes, which explains some host toxicities.

#### Potency and Killing Metrics

- **MIC (minimum inhibitory concentration):** the lowest concentration that prevents visible growth after standardized incubation.
- **MBC (minimum bactericidal concentration):** the lowest concentration that kills at least 99.9% of the initial inoculum, a reduction of $\geq 3\log_{10}$ CFU/mL.
- **Operational definition:** an agent is usually considered bactericidal against an organism when

$$\frac{MBC}{MIC} \leq 4$$

A ratio far above 4 (commonly $\geq 32$) indicates **tolerance**. Tolerance is survival without growth and is distinct from resistance, which is an MIC increase.

**Example**

For an MIC of 0.5 µg/mL and an MBC of 1 µg/mL, the ratio is $1/0.5 = 2$, so the drug is bactericidal against that isolate.

### Target Map

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-labelledby="amoa-title">
<title id="amoa-title">Antibiotic Target Map of a Bacterial Cell (svg_diagram)</title>
<rect width="780" height="440" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Antibiotic Target Map of a Bacterial Cell (svg_diagram)</text>
<rect x="220" y="60" width="340" height="340" rx="70" fill="#eef5e6" stroke="#5b7f3a" stroke-width="6" />
<rect x="236" y="76" width="308" height="308" rx="58" fill="#f9fbf6" stroke="#8aa66a" stroke-width="3" />
<ellipse cx="320" cy="236" rx="38" ry="26" fill="#c9d7ee" stroke="#3b5b94" stroke-width="2" />
<ellipse cx="320" cy="200" rx="26" ry="15" fill="#dfe8f6" stroke="#3b5b94" stroke-width="2" />
<text x="320" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2e57">30S</text>
<text x="320" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b2e57">50S</text>
<path d="M430 120 C 480 135, 390 165, 455 190 S 400 235, 465 258" fill="none" stroke="#b5483a" stroke-width="4" />
<circle cx="447" cy="190" r="12" fill="#f1d9a8" stroke="#a77a1f" stroke-width="2" />
<text x="447" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="9" fill="#5a3f00">RNAP</text>
<text x="395" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#7a2e24">DNA</text>
<rect x="300" y="322" width="160" height="32" rx="8" fill="#f6e3f0" stroke="#8a3d73" stroke-width="2" />
<text x="380" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#5a1f4a">Folate pathway</text>
<rect x="10" y="60" width="190" height="62" rx="6" fill="#eef5e6" stroke="#5b7f3a" />
<text x="20" y="80" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2f4a1c">Cell wall (peptidoglycan)</text>
<text x="20" y="98" font-family="Arial, sans-serif" font-size="11" fill="#222222">Beta-lactams, glycopeptides,</text>
<text x="20" y="113" font-family="Arial, sans-serif" font-size="11" fill="#222222">fosfomycin, bacitracin</text>
<line x1="200" y1="91" x2="224" y2="110" stroke="#5b7f3a" stroke-width="2" />
<rect x="10" y="150" width="190" height="50" rx="6" fill="#f9fbf6" stroke="#8aa66a" />
<text x="20" y="170" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2f4a1c">Membrane</text>
<text x="20" y="187" font-family="Arial, sans-serif" font-size="11" fill="#222222">Daptomycin, polymyxins</text>
<line x1="200" y1="175" x2="240" y2="175" stroke="#8aa66a" stroke-width="2" />
<rect x="10" y="226" width="190" height="50" rx="6" fill="#dfe8f6" stroke="#3b5b94" />
<text x="20" y="246" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b2e57">30S subunit</text>
<text x="20" y="263" font-family="Arial, sans-serif" font-size="11" fill="#222222">Aminoglycosides, tetracyclines</text>
<line x1="200" y1="251" x2="296" y2="203" stroke="#3b5b94" stroke-width="2" />
<rect x="10" y="300" width="190" height="68" rx="6" fill="#c9d7ee" stroke="#3b5b94" />
<text x="20" y="320" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b2e57">50S subunit</text>
<text x="20" y="337" font-family="Arial, sans-serif" font-size="11" fill="#222222">Macrolides, lincosamides,</text>
<text x="20" y="352" font-family="Arial, sans-serif" font-size="11" fill="#222222">chloramphenicol, oxazolidinones</text>
<line x1="200" y1="334" x2="290" y2="246" stroke="#3b5b94" stroke-width="2" />
<rect x="580" y="96" width="190" height="50" rx="6" fill="#fbeae7" stroke="#b5483a" />
<text x="590" y="116" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#7a2e24">DNA gyrase and topo IV</text>
<text x="590" y="133" font-family="Arial, sans-serif" font-size="11" fill="#222222">Fluoroquinolones</text>
<line x1="580" y1="121" x2="452" y2="152" stroke="#b5483a" stroke-width="2" />
<rect x="580" y="186" width="190" height="50" rx="6" fill="#faf0d8" stroke="#a77a1f" />
<text x="590" y="206" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a3f00">RNA polymerase</text>
<text x="590" y="223" font-family="Arial, sans-serif" font-size="11" fill="#222222">Rifamycins, fidaxomicin</text>
<line x1="580" y1="211" x2="459" y2="191" stroke="#a77a1f" stroke-width="2" />
<rect x="580" y="290" width="190" height="50" rx="6" fill="#f6e3f0" stroke="#8a3d73" />
<text x="590" y="310" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1f4a">Folate synthesis</text>
<text x="590" y="327" font-family="Arial, sans-serif" font-size="11" fill="#222222">Sulfonamides, trimethoprim</text>
<line x1="580" y1="315" x2="462" y2="338" stroke="#8a3d73" stroke-width="2" />
</svg>

### Summary Classification

| Target | Class (examples) | Molecular target | Typical effect |
| --- | --- | --- | --- |
| Cell wall | Penicillins, cephalosporins, carbapenems, monobactams | Penicillin-binding proteins (PBPs) | Bactericidal (growing cells) |
| Cell wall | Vancomycin, teicoplanin, lipoglycopeptides | D-Ala-D-Ala terminus of Lipid II | Bactericidal (slow to variable) |
| Cell wall | Fosfomycin | MurA | Bactericidal |
| Cell wall | D-cycloserine | Alanine racemase, D-Ala-D-Ala ligase | Bacteriostatic to bactericidal |
| Cell wall | Bacitracin | Undecaprenyl pyrophosphate (C55-PP) | Bactericidal (topical use) |
| Membrane | Daptomycin | Phosphatidylglycerol-rich membrane, Ca²⁺-dependent | Bactericidal |
| Membrane | Polymyxins (colistin) | Lipid A of LPS | Bactericidal |
| 30S ribosome | Aminoglycosides | 16S rRNA helix 44 (A site) | Bactericidal |
| 30S ribosome | Tetracyclines, glycylcyclines | 16S rRNA, A site | Bacteriostatic |
| 50S ribosome | Macrolides, ketolides | 23S rRNA, NPET | Mostly bacteriostatic |
| 50S ribosome | Lincosamides, chloramphenicol, oxazolidinones, pleuromutilins | 23S rRNA, PTC | Mostly bacteriostatic |
| 50S ribosome | Streptogramins A + B | PTC and NPET | Bactericidal as a combination |
| Nucleic acids | Fluoroquinolones | DNA gyrase, topoisomerase IV | Bactericidal |
| Nucleic acids | Rifamycins | RNA polymerase β subunit | Bactericidal (notably in mycobacteria) |
| Nucleic acids | Nitroimidazoles, nitrofurans | DNA and other macromolecules after reduction | Bactericidal |
| Folate | Sulfonamides | Dihydropteroate synthase (DHPS) | Bacteriostatic |
| Folate | Trimethoprim | Dihydrofolate reductase (DHFR) | Bacteriostatic alone; combination can be bactericidal |

### Cell Wall Synthesis Inhibitors

#### Peptidoglycan Biosynthesis Refresher

Peptidoglycan is a mesh of glycan strands (alternating N-acetylglucosamine, GlcNAc, and N-acetylmuramic acid, MurNAc) cross-linked by short peptide stems. Synthesis occurs in three compartments:

1. **Cytoplasm:** UDP-GlcNAc is converted to UDP-MurNAc by MurA and MurB. The Mur ligases (MurC to MurF) then build the pentapeptide, which ends in D-Ala-D-Ala. D-Ala-D-Ala is made by alanine racemase (Alr) and D-Ala-D-Ala ligase (Ddl).
2. **Membrane:** MraY transfers the phospho-MurNAc-pentapeptide onto the lipid carrier undecaprenyl phosphate (C55-P) to form Lipid I. MurG adds GlcNAc to form Lipid II. The flippase MurJ translocates Lipid II across the membrane.
3. **Periplasm or extracellular face:** glycosyltransferases (bifunctional class A PBPs and SEDS proteins such as RodA and FtsW) polymerize the glycan strand. DD-transpeptidases (the PBP transpeptidase domains) cross-link the stem peptides, releasing the terminal D-Ala. The released C55-PP is dephosphorylated back to C55-P and recycled.

```mermaid
flowchart TD
    A["UDP-GlcNAc"] -->|"MurA, MurB"| B["UDP-MurNAc"]
    B -->|"MurC, MurD, MurE, MurF"| C["UDP-MurNAc-pentapeptide ending D-Ala-D-Ala"]
    C -->|"MraY with C55-P"| D["Lipid I"]
    D -->|"MurG adds GlcNAc"| E["Lipid II"]
    E -->|"MurJ flippase"| F["Lipid II on the outer face of the membrane"]
    F -->|"Glycosyltransferase step"| G["Elongated glycan strand"]
    G -->|"DD-transpeptidase step"| H["Cross-linked peptidoglycan"]
    G -->|"Releases C55-PP"| I["C55-PP recycled to C55-P by UppP"]
    FOS["Fosfomycin"] -.->|"blocks MurA"| A
    DCS["D-cycloserine"] -.->|"blocks Alr and Ddl, depleting D-Ala-D-Ala"| C
    BAC["Bacitracin"] -.->|"sequesters C55-PP"| I
    VAN["Vancomycin"] -.->|"binds D-Ala-D-Ala"| F
    BLA["Beta-lactams"] -.->|"acylate PBP transpeptidase"| H
```

#### Beta-Lactams

**Mechanism.** The strained four-membered β-lactam ring mimics the acyl-D-Ala-D-Ala terminus of the peptide stem. The catalytic serine of a PBP attacks the ring carbonyl and forms a covalent acyl-enzyme that hydrolyzes very slowly, so the enzyme is effectively inactivated.

**Consequences of PBP inhibition:**

- Cross-linking falls, and glycan synthesis and hydrolysis become uncoordinated. Autolysins and a futile cycle of wall synthesis and degradation contribute to cell death.
- Lysis occurs mainly in actively growing cells. Non-growing cells are often tolerant.
- Selective PBP inhibition produces characteristic morphologies in Gram-negative bacteria.

| Agent (example) | Preferred PBP in *E. coli* | Typical morphology |
| --- | --- | --- |
| Cephalexin, aztreonam, ceftazidime | PBP3 (FtsI, division) | Filamentation |
| Mecillinam | PBP2 (elongation) | Round or spherical cells |
| Imipenem | PBP2 and PBP1a/1b | Spheroplast-like cells, rapid lysis |

**Entry and exposure.** In Gram-negative bacteria, β-lactams must cross porins to reach periplasmic PBPs. Periplasmic β-lactamases hydrolyze the ring. Loss of porins and upregulated efflux reduce effective exposure.

**Notable variants:**

- **Anti-MRSA cephalosporins (ceftaroline, ceftobiprole):** bind PBP2a, the low-affinity transpeptidase encoded by *mecA*. They also bind an allosteric site that opens the active site.
- **Cefiderocol:** a siderophore-conjugated cephalosporin that exploits TonB-dependent iron transporters to enter Gram-negative cells (a "Trojan horse" strategy) and then targets PBP3.
- **Carbapenems:** stable against many extended-spectrum β-lactamases and bind multiple PBPs.

#### Beta-Lactamase Inhibitors

β-lactamases are enzymes that hydrolyze the β-lactam ring. Inhibitors are co-administered to protect the partner β-lactam.

- **Classical inhibitors (clavulanate, sulbactam, tazobactam):** β-lactam-like suicide inhibitors that acylate the β-lactamase serine and form a stable or rearranged adduct.
- **Diazabicyclooctanes (avibactam, relebactam, durlobactam):** reversibly carbamoylate the active-site serine and can recyclize to release intact inhibitor. Their spectrum covers various class A, C, and some D enzymes, depending on the agent.
- **Boronates (vaborbactam):** cyclic boronic acid transition-state analogs that form a reversible covalent bond with the serine.
- Sulbactam also has intrinsic PBP-binding activity against *Acinetobacter baumannii*, which is exploited in sulbactam-durlobactam.
- Metallo-β-lactamases (class B) use zinc and are not inhibited by serine-targeting inhibitors.

#### Glycopeptides and Lipoglycopeptides

- **Vancomycin, teicoplanin:** bind the D-Ala-D-Ala terminus of Lipid II and nascent peptidoglycan through a network of five hydrogen bonds. This physically blocks glycosyltransferase and transpeptidase access (steric hindrance), not enzyme active sites directly.
- **Spectrum limit:** vancomycin (about 1450 Da) cannot cross the Gram-negative outer membrane, so it is active against Gram-positive organisms.
- **Lipoglycopeptides (dalbavancin, oritavancin, telavancin):** lipophilic side chains anchor the drug in the membrane and enhance binding and dimerization. Oritavancin and telavancin also perturb membrane integrity or potential.

**Resistance link:** VanA-type resistance replaces the terminal D-Ala with D-lactate (D-Ala-D-Lac). This removes one hydrogen bond and lowers vancomycin affinity by roughly three orders of magnitude.

#### Other Cell Wall Agents

- **Fosfomycin:** a phosphoenolpyruvate (PEP) analog that covalently alkylates a cysteine in the MurA active site. It enters cells via the GlpT and UhpT transporters.
- **D-cycloserine:** a D-alanine analog that inhibits Alr and Ddl, depleting the D-Ala-D-Ala dipeptide. It is used mainly for multidrug-resistant tuberculosis.
- **Bacitracin:** with a divalent metal ion, it binds C55-PP and prevents dephosphorylation, starving the lipid carrier cycle. It is largely limited to topical use because of nephrotoxicity.
- **Teixobactin (investigational):** binds pyrophosphate-sugar moieties of Lipid II and the teichoic acid precursor Lipid III.

### Membrane-Active Agents

#### Polymyxins

Polymyxin B and colistin (polymyxin E) are polycationic lipopeptides. They bind the anionic phosphates of **lipid A** in LPS and displace stabilizing Mg²⁺ and Ca²⁺ (self-promoted uptake). This permeabilizes the outer membrane, after which the drug damages the inner membrane, causing leakage and death. They are active against many Gram-negative bacteria. Some genera (for example *Proteus*, *Serratia*, *Providencia*, *Morganella*) are intrinsically resistant because of LPS modifications. Nephrotoxicity and neurotoxicity are dose-limiting.

#### Daptomycin

Daptomycin is a cyclic lipopeptide active against Gram-positive bacteria. In the presence of Ca²⁺ it inserts into the cytoplasmic membrane, binds phosphatidylglycerol, and oligomerizes. This leads to ion leakage, membrane depolarization, and disruption of cell envelope synthesis. Models differ on the relative contributions of pore formation versus disruption of fluid membrane microdomains. It is inactivated by pulmonary surfactant and so is not used for pneumonia.

### Protein Synthesis Inhibitors

Translation has four stages: initiation, elongation (aminoacyl-tRNA accommodation at the A site, peptide bond formation at the PTC, and EF-G-mediated translocation), termination, and recycling. Antibiotics intercept different steps.

```mermaid
flowchart LR
    A["Initiation complex: 30S + mRNA + fMet-tRNA + 50S"] --> B["A-site aminoacyl-tRNA accommodation"]
    B --> C["Peptide bond formation at PTC"]
    C --> D["Translocation by EF-G"]
    D --> B
    C --> E["Nascent peptide passes through NPET"]
    OXA["Oxazolidinones"] -.-> A
    TET["Tetracyclines"] -.-> B
    AG["Aminoglycosides"] -.->|"misreading and translocation block"| B
    CHL["Chloramphenicol, lincosamides, pleuromutilins"] -.-> C
    MAC["Macrolides, streptogramin B"] -.-> E
    SPC["Spectinomycin, fusidic acid"] -.-> D
```

#### 30S-Targeting Agents

- **Aminoglycosides (gentamicin, tobramycin, amikacin, streptomycin):** bind helix 44 of 16S rRNA near the decoding center. Binding flips out nucleotides A1492 and A1493, which stabilizes near-cognate tRNA pairing (mistranslation) and also inhibits translocation. Misfolded membrane proteins may damage the membrane and enhance further drug uptake. Uptake depends on the proton motive force and electron transport, so anaerobes are intrinsically resistant, and activity falls in acidic or divalent-cation-rich environments. Killing is concentration-dependent with a post-antibiotic effect.
- **Tetracyclines (doxycycline, minocycline):** bind the 30S subunit and sterically block aminoacyl-tRNA delivery to the A site. They are bacteriostatic. Tigecycline, eravacycline, and omadacycline are glycylcycline or aminomethylcycline derivatives that retain activity against many ribosomal-protection and efflux-based resistance mechanisms.
- **Spectinomycin:** binds helix 34 of 16S rRNA and blocks EF-G-mediated translocation. It is bacteriostatic and used in specific settings such as gonorrhea in some regions.

#### 50S-Targeting Agents

- **Macrolides and ketolides (erythromycin, azithromycin, clarithromycin, telithromycin):** bind within the NPET near the PTC (contacts include 23S rRNA nucleotides A2058 and A2059, *E. coli* numbering). Inhibition is context-specific. Nascent peptide sequence determines whether translation stalls, and peptidyl-tRNA can drop off. Ketolides make an additional contact in domain II.
- **Lincosamides (clindamycin):** bind at the PTC, overlapping the A and P sites, and interfere with peptide bond formation.
- **Streptogramins (quinupristin-dalfopristin):** group A (dalfopristin) binds the PTC and induces a conformational change that increases the affinity of group B (quinupristin), which binds in the NPET. Together they are synergistic and bactericidal.
- **Chloramphenicol:** binds the A-site cleft of the PTC and inhibits peptide bond formation in a context-dependent way (strongest when the penultimate residue of the nascent chain is small, such as Ala, Ser, or Thr). It inhibits mitochondrial ribosomes, which relates to bone marrow toxicity.
- **Oxazolidinones (linezolid, tedizolid):** bind the A-site pocket of the PTC and interfere with proper positioning of aminoacyl-tRNA and initiation complex formation. Mitochondrial protein synthesis inhibition and weak monoamine oxidase inhibition underlie myelosuppression and serotonergic interactions.
- **Pleuromutilins (lefamulin):** bind the PTC with an induced fit, occupying both the A and P site regions.

#### Other Translation Inhibitors

- **Mupirocin:** competitively inhibits bacterial isoleucyl-tRNA synthetase (topical use).
- **Fusidic acid:** locks EF-G on the ribosome after GTP hydrolysis, preventing its release and halting translocation cycles.

**Key Points**

- Ribosomal drugs are commonly bacteriostatic, but this varies with drug, species, and concentration.
- Aminoglycosides and the streptogramin pair are notable bactericidal exceptions.
- Mitochondrial ribosome similarity explains several class-specific toxicities.

### Nucleic Acid Synthesis Inhibitors

#### Fluoroquinolones

**Topology refresher.** DNA supercoiling is described by the linking number:

$$Lk = Tw + Wr$$

where $Tw$ is twist and $Wr$ is writhe. DNA gyrase (GyrA2GyrB2) uses ATP to introduce negative supercoils, changing $Lk$ by $-2$ per catalytic cycle. Topoisomerase IV (ParC2ParE2) mainly decatenates interlinked daughter chromosomes after replication.

**Mechanism.** Fluoroquinolones (ciprofloxacin, levofloxacin, moxifloxacin) intercalate at the DNA-enzyme interface and stabilize the covalent **cleavage complex**, a topoisomerase poison mechanism (typically via a water-metal ion bridge). Stabilized complexes block replication forks and are converted into permanent double-strand breaks, inducing the SOS response (RecA-mediated LexA cleavage). Gyrase is the primary target in many Gram-negative bacteria, whereas topoisomerase IV is the primary target of some agents in some Gram-positive bacteria. Primary versus secondary targeting varies by drug and species.

**Related inhibitors:**

- **Aminocoumarins (novobiocin):** inhibit the GyrB ATPase function.
- **Novel bacterial topoisomerase inhibitors (gepotidacin) and spiropyrimidinetriones (zoliflodacin):** bind topoisomerase sites distinct from fluoroquinolones.

**Contested point:** whether reactive oxygen species (ROS) production is a general downstream contributor to bactericidal killing remains debated, and a general ROS-mediated mechanism should be treated as [Unverified] across drug classes.

#### RNA Polymerase Inhibitors

- **Rifamycins (rifampin, rifabutin, rifapentine):** bind a pocket in the β subunit (*rpoB*) within the DNA/RNA channel, about 12 Å from the active site. They sterically block extension of the nascent RNA beyond roughly 2 to 3 nucleotides (abortive initiation). They do not affect complexes already in elongation. Bacterial RNA polymerase is inhibited at concentrations that spare the human enzyme.
- **Fidaxomicin:** a narrow-spectrum macrocycle that binds the RNA polymerase "switch region", preventing the clamp closure required for open complex formation. It is used against *Clostridioides difficile*.

#### Prodrugs That Damage DNA

- **Metronidazole and other 5-nitroimidazoles:** the nitro group is reduced by low-redox-potential electron carriers (ferredoxin, pyruvate-ferredoxin oxidoreductase) in anaerobes and some microaerophiles. This generates short-lived radical intermediates that damage DNA. Selectivity comes from the requirement for reductive activation.
- **Nitrofurantoin:** reduced by bacterial nitroreductases (NfsA and NfsB) to reactive intermediates that damage multiple macromolecules, including DNA and ribosomal proteins. It is used for urinary tract infections because it concentrates in urine.

### Folate Pathway Antimetabolites

Bacteria synthesize folate de novo, whereas humans obtain it from the diet, which gives these drugs their selectivity. Tetrahydrofolate (THF) supplies one-carbon units for thymidylate, purines, methionine, and glycine.

```mermaid
flowchart LR
    P["PABA + DHPPP (6-hydroxymethyl-7,8-dihydropterin pyrophosphate)"] -->|"DHPS (folP)"| D1["Dihydropteroate"]
    D1 -->|"DHFS (folC)"| D2["Dihydrofolate (DHF)"]
    D2 -->|"DHFR (folA)"| T["Tetrahydrofolate (THF)"]
    T --> O["One-carbon units"]
    O --> N["Thymidylate, purines, methionine, glycine"]
    SMX["Sulfonamides"] -.->|"compete with PABA"| P
    TMP["Trimethoprim"] -.->|"inhibits DHFR"| T
```

- **Sulfonamides (sulfamethoxazole) and dapsone:** structural analogs of para-aminobenzoic acid (PABA). They compete for DHPS and can be incorporated into dead-end pterin-sulfonamide products.
- **Trimethoprim:** a competitive inhibitor of bacterial DHFR with many-fold higher affinity for the bacterial enzyme than for the human enzyme.
- **Sequential blockade:** trimethoprim-sulfamethoxazole is given at a fixed 1:5 mass ratio, which yields roughly a 1:20 ratio in serum. The combination often shows synergy and can be bactericidal through depletion of thymidylate (thymineless death), whereas each drug alone is typically bacteriostatic.
- **Interferents:** thymidine and PABA in the environment (for example pus or some media) can antagonize activity.

### Antimycobacterial Mechanisms

The mycobacterial envelope contains an arabinogalactan-linked layer of long-chain mycolic acids, which makes it a distinctive target.

| Agent | Activation | Target and mechanism |
| --- | --- | --- |
| Isoniazid | Prodrug activated by catalase-peroxidase KatG | The activated radical couples with NAD⁺, forming an adduct that inhibits InhA (enoyl-ACP reductase), blocking mycolic acid synthesis |
| Ethionamide | Prodrug activated by EthA | Also targets InhA via an NAD adduct |
| Ethambutol | None | Inhibits arabinosyltransferases (EmbA, EmbB, EmbC), disrupting arabinogalactan and lipoarabinomannan synthesis |
| Pyrazinamide | Prodrug converted to pyrazinoic acid by PncA | Several models are proposed (including PanD targeting and disruption of membrane energetics); the mechanism is not fully resolved |
| Bedaquiline | None | Binds subunit c of F1Fo-ATP synthase (*atpE*), depleting ATP; kills slowly |
| Pretomanid, delamanid | Activated by the F420-dependent nitroreductase Ddn | Inhibit mycolic acid synthesis and release reactive nitrogen species |
| Rifampin, fluoroquinolones, aminoglycosides | As described above | RNA polymerase, gyrase, 30S ribosome |

### Emerging Mechanisms

- **Outer membrane biogenesis targets:** darobactin binds the lateral gate of BamA (the machinery that folds outer membrane proteins). Lolamicin targets the LolCDE lipoprotein transporter. Zosurabalpin has been reported to inhibit lipopolysaccharide transport by the Lpt machinery in *Acinetobacter baumannii*.
- **Novel topoisomerase inhibitors:** gepotidacin and zoliflodacin (described above).
- **Siderophore conjugates:** cefiderocol uses bacterial iron uptake to enhance entry.
- **Next-generation β-lactam/inhibitor pairs:** such as sulbactam-durlobactam and cefepime-enmetazobactam.

The clinical status of newer agents changes rapidly and should be verified against current regulatory and guideline sources.

### Pharmacodynamics Linked to Mechanism

Drug effect as a function of concentration is commonly modeled with a Hill (sigmoid $E_{max}$) function:

$$E = \frac{E_{max}\,C^{\gamma}}{EC_{50}^{\gamma} + C^{\gamma}}$$

Net population change can be written as

$$\frac{dN}{dt} = \left(k_g - E\right)N$$

where $k_g$ is the growth rate constant. Setting $E = k_g$ gives the **static concentration**:

$$C_{stasis} = EC_{50}\left(\frac{k_g}{E_{max}-k_g}\right)^{1/\gamma}$$

Pharmacodynamic indices commonly linked to efficacy:

| Class | Pattern | Index (approximate targets vary by organism, site, and guideline) |
| --- | --- | --- |
| Beta-lactams | Time-dependent | $fT_{>MIC}$ (roughly 40% to 70% of the dosing interval depending on subclass) |
| Aminoglycosides | Concentration-dependent | $C_{max}/MIC$ (often cited as $\geq 8$ to $10$) |
| Fluoroquinolones | Concentration-dependent with time-dependent features | $AUC_{24}/MIC$ (often cited near 100 to 125 for Gram-negatives) |
| Vancomycin | Time-dependent with AUC relationship | $AUC_{24}/MIC$ (about 400 to 600 for MRSA in guidelines) |
| Macrolides (azithromycin), tetracyclines, oxazolidinones | Time-dependent with prolonged effects | $AUC_{24}/MIC$ |

A **post-antibiotic effect (PAE)**, persistent suppression of growth after drug removal, is prominent for aminoglycosides, fluoroquinolones, and rifamycins, and minimal for most β-lactams against Gram-negatives.

#### Combination Effects

The fractional inhibitory concentration index (FICI) from checkerboard assays quantifies interactions:

$$FICI = \frac{MIC_{A,\,combo}}{MIC_{A,\,alone}} + \frac{MIC_{B,\,combo}}{MIC_{B,\,alone}}$$

Common interpretation (thresholds vary slightly by convention): synergy at $FICI \leq 0.5$, indifference or additivity above 0.5 up to 4, and antagonism above 4.

### Mechanism and Resistance Correspondence

| Class | Representative resistance mechanisms |
| --- | --- |
| Beta-lactams | β-lactamases, PBP alterations (*mecA*/PBP2a, mosaic PBPs), porin loss, efflux |
| Glycopeptides | *van* operons (D-Ala-D-Lac or D-Ala-D-Ser), cell wall thickening |
| Fosfomycin | Transporter loss (GlpT, UhpT), MurA mutations, FosA/FosB enzymes |
| Aminoglycosides | Aminoglycoside-modifying enzymes, 16S rRNA methyltransferases (ArmA, RmtB), reduced uptake |
| Tetracyclines | Efflux (Tet pumps), ribosomal protection (Tet(M)), enzymatic inactivation |
| Macrolides, lincosamides, streptogramin B | *erm* methylation of A2058, efflux (*mef*, *msr*), target mutations |
| Chloramphenicol | Chloramphenicol acetyltransferase, efflux |
| Oxazolidinones | 23S rRNA mutations (for example G2576T), *cfr* methylation of A2503 |
| Fluoroquinolones | *gyrA* and *parC* quinolone resistance-determining region (QRDR) mutations, Qnr proteins, efflux, AAC(6')-Ib-cr |
| Rifamycins | *rpoB* mutations |
| Sulfonamides, trimethoprim | Acquired insensitive DHPS (*sul*) and DHFR (*dfr*) variants, target mutations |
| Polymyxins | LPS modification (*mcr* phosphoethanolamine transferases, PmrAB/PhoPQ-mediated changes) |
| Daptomycin | Membrane charge and phospholipid changes (*mprF*, *dltABCD*) |
| Isoniazid | *katG* and *inhA* promoter mutations |

### Experimental Determination of Mechanism

```mermaid
flowchart TD
    A["Compound with measured MIC activity"] --> B["Macromolecular synthesis assay"]
    B --> C{"Which pathway is inhibited first?"}
    C -->|"DNA"| D["Gyrase supercoiling and cleavage complex assays"]
    C -->|"RNA"| E["In vitro transcription assay"]
    C -->|"Protein"| F["In vitro translation, ribosome profiling, cryo-EM"]
    C -->|"Cell wall"| G["Morphology, Lipid II binding, PBP labeling"]
    C -->|"Membrane"| H["Membrane potential and permeability dyes"]
    D --> I["Select resistant mutants and sequence"]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J["Confirm target by genetics, overexpression, and structure"]
```

**Macromolecular synthesis assay.** Growing cells are treated with the compound and incorporation of radiolabeled precursors is measured over time.

| Precursor | Pathway monitored | Expected first-affected example |
| --- | --- | --- |
| $^3$H-thymidine | DNA synthesis | Ciprofloxacin |
| $^3$H-uridine | RNA synthesis | Rifampin |
| $^3$H-leucine | Protein synthesis | Chloramphenicol |
| $^{14}$C-N-acetylglucosamine | Cell wall synthesis | Vancomycin |

Secondary effects eventually reduce all incorporation, so the earliest and most selective drop is the informative readout.

**Other approaches:**

- **Time-kill curves:** repeated sampling of CFU counts at multiples of the MIC to classify killing kinetics.
- **Chemical genomics and CRISPRi profiling:** hypersensitivity or resistance signatures across depletion libraries.
- **Bacterial cytological profiling:** fluorescence microscopy phenotypes.
- **Structural biology:** cryo-EM and X-ray crystallography of drug-target complexes.

### Worked Examples

#### Example: Classifying Killing and Synergy

```python
def classify_kill(mic, mbc):
    ratio = mbc / mic
    return ratio, "bactericidal" if ratio <= 4 else "bacteriostatic/tolerant"

def fici(mic_a_alone, mic_b_alone, mic_a_combo, mic_b_combo):
    return mic_a_combo / mic_a_alone + mic_b_combo / mic_b_alone

def interpret_fici(x):
    if x <= 0.5:
        return "synergy"
    if x <= 4:
        return "indifference/additive"
    return "antagonism"

print(classify_kill(0.5, 1.0))
print(classify_kill(0.25, 8.0))

x = fici(32, 4, 4, 0.25)   # illustrative sulfonamide + trimethoprim values (mg/L)
print(round(x, 4), interpret_fici(x))
```

**Output**

```plaintext
(2.0, 'bactericidal')
(32.0, 'bacteriostatic/tolerant')
0.1875 synergy
```

The FICI is $4/32 + 0.25/4 = 0.125 + 0.0625 = 0.1875$, which is synergistic. The MIC values here are illustrative, not measured data.

#### Example: Static Concentration from an Emax Model

```python
import numpy as np

k_g, e_max, ec50, gamma = 0.69, 3.0, 1.0, 1.5   # h^-1, h^-1, mg/L, unitless

def kill_rate(c):
    return e_max * c**gamma / (ec50**gamma + c**gamma)

def simulate(c, n0=1e6, hours=24, dt=0.01):
    n = n0
    for _ in range(int(hours / dt)):
        n += (k_g - kill_rate(c)) * n * dt
    return np.log10(n)

c_stasis = ec50 * (k_g / (e_max - k_g)) ** (1 / gamma)
print(round(c_stasis, 3))
```

**Output**

```plaintext
0.447
```

At this concentration, $E = k_g$ and the population is predicted to stay near its starting size. Concentrations above it produce net killing, and concentrations below it allow net growth. The model omits lag phase, carrying capacity, heteroresistance, adaptive resistance, and the post-antibiotic effect, so real systems deviate from it.

### Conclusion

Antibiotic mechanisms are best understood as a mapping from molecular target to physiological consequence to clinical behavior. Cell wall, membrane, ribosomal, nucleic acid, and folate agents each intercept an essential process, and the structure of each target explains selectivity, spectrum, killing pattern, and the resistance mechanisms that evolve. Reported mechanisms for several agents (for example daptomycin, pyrazinamide, and the ROS contribution to killing) are still refined as new structural and genetic evidence emerges.

**Related Topics**

- Mechanisms of antibiotic resistance (efflux, enzymatic inactivation, target modification, horizontal gene transfer)
- Beta-lactamase classification (Ambler classes A to D)
- Bacterial persistence, tolerance, and heteroresistance
- Pharmacokinetics and pharmacodynamics modeling of antimicrobial dosing
- Peptidoglycan structure and cell division machinery (divisome and elosome)
- Bacterial ribosome structure and translation factors
- DNA replication, topoisomerases, and the SOS response
- Antimycobacterial therapy and drug-resistant tuberculosis
- Antimicrobial susceptibility testing standards (CLSI and EUCAST)
- Drug discovery strategies (natural product screening, target-based screening, chemogenomics)