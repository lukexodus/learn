## Antibiotics That Target Translation


Protein synthesis is one of the most heavily exploited targets in antibacterial therapy. The bacterial 70S ribosome differs from the eukaryotic cytosolic 80S ribosome in rRNA sequence, protein composition, and the structure of key functional sites, which allows many compounds to inhibit bacterial translation with acceptable host toxicity. More than half of the antibiotic classes in clinical use act on the ribosome or on translation factors. These agents bind the 30S subunit (decoding center, initiation, tRNA entry), the 50S subunit (peptidyl transferase center, nascent peptide exit tunnel), or elongation factors (EF-G, EF-Tu), and they interfere with initiation, decoding, peptide bond formation, translocation, or release. This reference covers ribosomal architecture as a drug target, mechanisms of each major class, bacteriostatic versus bactericidal behavior, resistance mechanisms, selectivity and toxicity, quantitative pharmacology, experimental methods, and common pitfalls.

---

### Overview

**Key Points**

- The bacterial ribosome (70S = 30S + 50S) has three tRNA sites (A, P, E), a decoding center in the 16S rRNA of the 30S subunit, a peptidyl transferase center (PTC) in the 23S rRNA of the 50S subunit, and a nascent peptide exit tunnel (NPET) that spans the 50S subunit.
- Most ribosome-targeting antibiotics bind rRNA rather than ribosomal proteins. Binding pockets are formed mainly by conserved rRNA nucleotides, so single-nucleotide mutations or methylations in rRNA commonly cause resistance.
- **30S-targeting classes** include aminoglycosides, tetracyclines, spectinomycin, and kasugamycin. **50S-targeting classes** include macrolides, lincosamides, streptogramins, chloramphenicol, oxazolidinones, pleuromutilins, and phenicols. **Factor-targeting agents** include fusidic acid (EF-G) and kirromycin (EF-Tu).
- Most translation inhibitors are bacteriostatic. Aminoglycosides are the classic bactericidal exception, because misreading produces aberrant membrane proteins. Classification as bactericidal or bacteriostatic depends on organism, concentration, and growth conditions, so it should be treated as a general tendency.
- Resistance arises by target modification (rRNA methylation or mutation, ribosomal protein mutation), ribosome protection proteins, efflux, enzymatic drug inactivation, and, for some agents, reduced uptake.
- Host toxicity is partly explained by the bacterial-like mitochondrial ribosome, which can be affected by some agents (chloramphenicol, linezolid, and aminoglycosides, for example).

---

### Ribosome Architecture as a Drug Target

| Feature | Location | Role | Representative drug classes that bind |
| --- | --- | --- | --- |
| Decoding center (A site of 16S rRNA, helix 44) | 30S | Checks codon-anticodon pairing using nucleotides A1492, A1493, and G530 | Aminoglycosides |
| Tetracycline binding site (Tet-1, near helix 34 and helix 31) | 30S, A site vicinity | Blocks aminoacyl-tRNA accommodation | Tetracyclines |
| P site and mRNA path (16S rRNA, head domain) | 30S | Initiation, tRNA retention | Kasugamycin, edeine, pactamycin |
| Helix 34 (head) | 30S | Translocation | Spectinomycin |
| Peptidyl transferase center (23S rRNA, domain V) | 50S | Peptide bond formation | Chloramphenicol, linezolid, lincosamides, streptogramin A, pleuromutilins |
| Nascent peptide exit tunnel (NPET) | 50S, extends from the PTC to the solvent side | Passage and early folding of nascent chain | Macrolides, ketolides, streptogramin B |
| GTPase-associated center / sarcin-ricin loop | 50S | Activation of EF-Tu and EF-G GTP hydrolysis | Thiostrepton (and ricin in eukaryotes) |
| Elongation factors | Soluble | Aminoacyl-tRNA delivery (EF-Tu), translocation (EF-G) | Kirromycin, fusidic acid |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="800" height="470" role="img" aria-labelledby="abTitle">
<title id="abTitle">Antibiotic Binding Sites on the Bacterial 70S Ribosome (svg_diagram)</title>
<rect x="0" y="0" width="800" height="470" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Antibiotic Binding Sites on the Bacterial 70S Ribosome (svg_diagram)</text>
<ellipse cx="400" cy="140" rx="190" ry="75" fill="#a6cee3" stroke="#1f78b4" stroke-width="2" />
<text x="400" y="132" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">50S subunit</text>
<text x="400" y="152" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">23S rRNA + 5S rRNA + proteins</text>
<ellipse cx="400" cy="250" rx="140" ry="50" fill="#b2df8a" stroke="#33a02c" stroke-width="2" />
<text x="400" y="246" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111111">30S subunit</text>
<text x="400" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">16S rRNA + proteins</text>
<line x1="230" y1="310" x2="570" y2="310" stroke="#e31a1c" stroke-width="3" />
<text x="400" y="328" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">mRNA</text>
<rect x="20" y="70" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="120" y="93" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Macrolides: exit tunnel (NPET)</text>
<line x1="220" y1="89" x2="320" y2="125" stroke="#555555" stroke-width="1.5" />
<rect x="580" y="70" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="680" y="93" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Chloramphenicol, linezolid: PTC</text>
<line x1="580" y1="89" x2="470" y2="140" stroke="#555555" stroke-width="1.5" />
<rect x="580" y="120" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="680" y="143" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Lincosamides, pleuromutilins: PTC</text>
<line x1="580" y1="139" x2="480" y2="155" stroke="#555555" stroke-width="1.5" />
<rect x="20" y="200" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="120" y="223" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Aminoglycosides: decoding center</text>
<line x1="220" y1="219" x2="330" y2="245" stroke="#555555" stroke-width="1.5" />
<rect x="580" y="215" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="680" y="238" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Tetracyclines: A site (aa-tRNA block)</text>
<line x1="580" y1="234" x2="500" y2="248" stroke="#555555" stroke-width="1.5" />
<rect x="20" y="270" width="200" height="38" rx="6" fill="#fdbf6f" stroke="#ff7f00" stroke-width="1.5" />
<text x="120" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Spectinomycin: head, translocation</text>
<line x1="220" y1="289" x2="320" y2="262" stroke="#555555" stroke-width="1.5" />
<rect x="20" y="340" width="230" height="38" rx="6" fill="#cab2d6" stroke="#6a3d9a" stroke-width="1.5" />
<text x="135" y="363" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Fusidic acid: EF-G (post-translocation)</text>
<rect x="550" y="340" width="230" height="38" rx="6" fill="#cab2d6" stroke="#6a3d9a" stroke-width="1.5" />
<text x="665" y="363" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Kirromycin: EF-Tu (blocks release)</text>
<text x="400" y="420" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" font-style="italic" fill="#555555">Schematic only: positions are approximate and not to scale.</text>
<text x="400" y="438" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" font-style="italic" fill="#555555">Some binding sites overlap, so cross-resistance is common within and between classes.</text>
</svg>

```mermaid
flowchart TD
    A["Translation cycle"] --> I["Initiation"]
    A --> D["Decoding / aa-tRNA delivery"]
    A --> P["Peptide bond formation"]
    A --> T["Translocation"]
    A --> R["Termination and recycling"]
    I --> I1["Kasugamycin, edeine, pactamycin, oxazolidinones (some steps)"]
    D --> D1["Aminoglycosides: misreading"]
    D --> D2["Tetracyclines: block A-site entry"]
    D --> D3["Kirromycin: traps EF-Tu"]
    P --> P1["Chloramphenicol, lincosamides, streptogramin A, pleuromutilins, linezolid"]
    P --> P2["Macrolides, ketolides, streptogramin B: tunnel obstruction"]
    T --> T1["Spectinomycin, aminoglycosides (partial)"]
    T --> T2["Fusidic acid: traps EF-G"]
    R --> R1["Thiostrepton (factor GTPase center)"]
```

---

### Classes Acting on the 30S Subunit

#### Aminoglycosides

**Examples:** streptomycin, gentamicin, tobramycin, amikacin, kanamycin, neomycin, plazomicin (a semisynthetic agent designed to evade many modifying enzymes).

**Chemistry.** Polycationic amino-sugars linked by glycosidic bonds to a central 2-deoxystreptamine (2-DOS) ring in most members. Streptomycin has a streptidine ring instead.

**Mechanism.**

- Most 2-DOS aminoglycosides bind helix 44 (h44) of 16S rRNA at the A site. Binding displaces the universally conserved nucleotides A1492 and A1493, which flip out and mimic the conformation normally induced by a cognate codon-anticodon pair. This stabilizes near-cognate and non-cognate tRNAs and causes **misreading**.
- They also inhibit translocation and can interfere with ribosome recycling and initiation, with the relative contributions varying by compound.
- Streptomycin binds a different region (involving h44, h18, h27, and protein S12) and is known for inducing misreading.
- **Bactericidal action.** Proposed models hold that misread proteins inserted into the membrane increase permeability and drive further drug uptake, and that downstream effects such as oxidative stress contribute. [Inference: the relative contributions of membrane damage and reactive oxygen species remain under investigation.]

**Uptake.** Entry across the cytoplasmic membrane requires proton motive force and an energized transport process. Anaerobes lack sufficient electron transport-driven uptake and are intrinsically resistant, and low pH or divalent cations reduce activity.

**Pharmacology.**

- Concentration-dependent killing with a long post-antibiotic effect, so extended-interval dosing is commonly used. The pharmacodynamic index most associated with efficacy is the ratio of peak concentration to minimum inhibitory concentration ($C_{\max}/\text{MIC}$), with targets of roughly 8-10 often cited for gram-negative infections. Targets are context-dependent.
- Poor oral absorption, so systemic use is parenteral (topical or oral for gut decontamination).
- Dose adjustment is required in renal impairment, and therapeutic drug monitoring is common.

**Toxicity.** Nephrotoxicity (proximal tubule accumulation), ototoxicity (cochlear and vestibular hair cells), and neuromuscular blockade. Susceptibility to ototoxicity is associated with certain mitochondrial 12S rRNA variants (for example, m.1555A>G), which make the mitochondrial ribosome more bacteria-like.

**Resistance.**

| Mechanism | Detail |
| --- | --- |
| Aminoglycoside-modifying enzymes (AMEs) | Acetyltransferases (AAC), phosphotransferases (APH), and nucleotidyltransferases (ANT) chemically modify the drug. This is the most common mechanism in clinical isolates |
| 16S rRNA methyltransferases | ArmA and RmtA-D family enzymes methylate G1405 or A1408, conferring high-level resistance to many aminoglycosides, often on plasmids |
| Target mutation | Mutations in ribosomal protein S12 (*rpsL*) confer streptomycin resistance. 16S rRNA mutations can also contribute |
| Reduced uptake and efflux | Membrane changes, loss of proton motive force, and efflux pumps such as AcrAD-TolC in some species |

#### Tetracyclines

**Examples:** tetracycline, doxycycline, minocycline, tigecycline (a glycylcycline), eravacycline, omadacycline.

**Mechanism.** Tetracyclines bind the 30S subunit at a primary site near the A site (involving h34 and h31 of 16S rRNA) and sterically block accommodation of aminoacyl-tRNA, which prevents elongation. They are generally bacteriostatic. The ternary complex (EF-Tu-GTP-aa-tRNA) can still bind, but the aa-tRNA cannot fully enter the A site.

**Pharmacology.** Time-dependent or exposure-dependent activity, commonly evaluated with the ratio of the area under the concentration-time curve to MIC ($\text{AUC}/\text{MIC}$). Divalent and trivalent cations (calcium, magnesium, iron, aluminum) chelate tetracyclines and reduce absorption.

**Toxicity and cautions.** Tooth discoloration and bone effects in developing children, photosensitivity, and gastrointestinal effects. Tetracyclines can also inhibit mitochondrial translation to a limited degree.

**Resistance.**

| Mechanism | Detail |
| --- | --- |
| Efflux pumps | Tet(A), Tet(B), and related proteins of the major facilitator superfamily export drug. Tigecycline is a poor substrate for many of these pumps, though overexpression of RND pumps (for example, AcrAB) can reduce activity |
| Ribosomal protection proteins (RPPs) | Tet(M) and Tet(O) are GTPase relatives of EF-G that bind the ribosome and dislodge tetracycline |
| Enzymatic inactivation | Tet(X) family flavin-dependent monooxygenases destroy tetracyclines, including tigecycline in some variants |
| Target mutation | 16S rRNA (h34) mutations or rare ribosomal protein changes |

#### Spectinomycin

An aminocyclitol that binds helix 34 in the head of the 30S subunit and inhibits translocation by blocking swiveling of the head. It is bacteriostatic and structurally related to, but distinct from, the aminoglycosides, and it does not cause misreading. It is used mainly for gonorrhea in settings where it is available.

#### Initiation inhibitors of the 30S subunit

- **Kasugamycin** binds the mRNA channel near the P and E sites, interfering with the path of mRNA and initiator tRNA binding. It is used in agriculture against rice blast and some bacterial diseases. Leaderless mRNAs are comparatively less sensitive in some studies.
- **Edeine and pactamycin** bind near the P site and block initiator tRNA binding or translocation. They are mostly used as research tools because they also affect eukaryotic ribosomes.

---

### Classes Acting on the 50S Subunit

#### Macrolides, ketolides, and macrolide relatives

**Examples:** erythromycin, clarithromycin, azithromycin (an azalide), telithromycin and solithromycin (ketolides), fidaxomicin (structurally different, and acts on RNA polymerase rather than the ribosome).

**Chemistry.** A large macrocyclic lactone ring (14-, 15-, or 16-membered) with sugar substituents, commonly desosamine and cladinose.

**Mechanism.**

- Macrolides bind in the nascent peptide exit tunnel adjacent to the PTC, interacting mainly with nucleotides of domain V (for example, A2058 and A2059, *E. coli* numbering) and with domain II.
- The classical model proposed that they simply plug the tunnel. Current evidence supports a **context-specific** model: the drug does not block all peptide synthesis, but it stalls translation of specific nascent chains depending on the amino acid sequence, the identity of the penultimate residues, and the drug. Peptides are often released prematurely as peptidyl-tRNA that drops off the ribosome (peptidyl-tRNA drop-off). Ribosome profiling studies have mapped sequence-dependent stalling in both bacteria and in the presence of drugs.
- Ketolides add extra contacts (for example, with domain II), which helps retain activity against some resistant strains.

**Inducible resistance.** Erm (erythromycin ribosome methylation) enzymes dimethylate A2058 of 23S rRNA, causing cross-resistance to macrolides, lincosamides, and streptogramin B (the MLS$_B$ phenotype). In many strains, *erm* expression is induced by a macrolide through a regulatory leader peptide (for example, ErmCL, ErmBL) that stalls the ribosome in the presence of the drug, which unfolds an mRNA structure and exposes the *erm* ribosome-binding site. This is a clear example of translation-based regulation, in which the drug itself triggers the resistance gene.

```mermaid
flowchart TD
    A["Macrolide enters cell and binds ribosome exit tunnel"] --> B["Leader peptide ermCL translated"]
    B --> C["Ribosome stalls on ermCL (drug-dependent)"]
    C --> D["mRNA structure rearranges: erm SD sequence exposed"]
    D --> E["Erm methyltransferase synthesized"]
    E --> F["Erm dimethylates A2058 in 23S rRNA"]
    F --> G["Macrolide binding reduced: MLS-B resistance"]
```

**Other resistance mechanisms.**

| Mechanism | Detail |
| --- | --- |
| rRNA methylation (Erm) | MLS$_B$ cross-resistance. Cfr methylates A2503 and gives a different resistance spectrum (see below) |
| 23S rRNA mutations | A2058G and A2059G (and other nucleotides). In organisms with few rRNA operon copies (for example, *Mycobacterium*, *Helicobacter pylori*), single mutations are sufficient to cause clinically relevant resistance |
| Efflux | Mef(A) and Msr(A) in streptococci and staphylococci, and RND pumps in gram-negative bacteria |
| Drug inactivation | Esterases (Ere) and phosphotransferases (Mph) |
| Ribosomal protein mutations | L4 and L22 alterations near the tunnel |

**Toxicity.** QT interval prolongation (more prominent with some members), gastrointestinal effects through motilin receptor agonism (erythromycin), and CYP3A4 drug interactions (notably erythromycin and clarithromycin).

#### Lincosamides

**Examples:** clindamycin, lincomycin.

**Mechanism.** Bind the PTC and the entrance of the exit tunnel, overlapping with macrolide and streptogramin B sites, and inhibit peptide bond formation and early peptide elongation. Bacteriostatic generally. Clindamycin is used for gram-positive and anaerobic infections, and the Erm methylation causes cross-resistance (and may be inducible by macrolides, producing the "D-test" phenotype).

**Toxicity.** *Clostridioides difficile*-associated colitis is a prominent adverse effect, because of disruption of the gut microbiota.

#### Streptogramins

**Examples:** quinupristin-dalfopristin (an injectable combination), pristinamycin.

**Mechanism.** The combination contains **group A** (dalfopristin; PTC binding, blocks aa-tRNA positioning and induces a conformational change that increases the affinity of group B) and **group B** (quinupristin; tunnel binding, blocks elongation). Together they can be bactericidal against some organisms, even though each component alone is bacteriostatic. Resistance occurs through Erm methylation (to group B), Vat acetyltransferases (to group A), Vga ABC-F proteins, and efflux.

#### Phenicols

**Examples:** chloramphenicol, thiamphenicol, florfenicol (veterinary).

**Mechanism.** Bind the A site of the PTC at the 23S rRNA and inhibit peptide bond formation. Binding is **context-specific**: ribosome profiling and structural studies indicate that chloramphenicol inhibits peptide bond formation most effectively when specific residues (for example, alanine, and to a lesser degree serine and threonine) are in the penultimate position of the nascent chain, whereas other contexts permit elongation. The drug is generally bacteriostatic.

**Toxicity.** Dose-related reversible bone marrow suppression, rare idiosyncratic aplastic anemia, and gray baby syndrome in neonates with immature glucuronidation. Some of the toxicity is attributed to mitochondrial ribosome inhibition (this is a proposed mechanism, and other mechanisms may contribute).

**Resistance.** Chloramphenicol acetyltransferases (CAT) are the best-known mechanism (acetylation of the drug), plus efflux (Cml, Flo), Cfr methylation (A2503), and rRNA mutations.

#### Oxazolidinones

**Examples:** linezolid, tedizolid.

**Mechanism.** Bind the PTC A-site pocket of the 50S subunit and interfere with positioning of the aminoacyl end of tRNA. The classical description is inhibition of formation of the 70S initiation complex, but newer work indicates that they inhibit elongation in a context-dependent manner as well, particularly when small residues (Ala, Ser, Thr) occupy the penultimate position of the nascent peptide, and that they can also inhibit termination in some contexts. Overall the drugs are bacteriostatic against most organisms (bactericidal against some streptococci).

**Toxicity.** Myelosuppression (thrombocytopenia with prolonged courses), peripheral and optic neuropathy, lactic acidosis (related to mitochondrial protein synthesis inhibition), and serotonin syndrome risk through weak monoamine oxidase inhibition when combined with serotonergic drugs.

**Resistance.** 23S rRNA mutations (for example, G2576T, and others), Cfr methylation of A2503, OptrA and PoxtA (ABC-F protein) ribosome protection, and L3 and L4 protein mutations. In organisms with many rRNA operon copies, resistance may require mutation of several copies, so it can arise progressively during prolonged therapy.

#### Pleuromutilins

**Examples:** lefamulin (for human use), tiamulin and valnemulin (veterinary), retapamulin (topical).

**Mechanism.** Bind to the PTC with the tricyclic core in the A-site pocket and the extension reaching toward the P site, which creates an induced-fit pocket and interferes with proper positioning of the tRNA acyl ends. Bacteriostatic generally.

**Resistance.** Cfr methylation, Vga(A) and Lsa(A) ABC-F proteins, and mutations in L3 and 23S rRNA.

#### The PTC-targeting resistance phenotype (PhLOPSA)

The Cfr methyltransferase methylates C-8 of A2503 in 23S rRNA near the PTC. Because phenicols, lincosamides, oxazolidinones, pleuromutilins, and streptogramin A overlap at the PTC, Cfr causes cross-resistance to all of them, a pattern abbreviated **PhLOPSA** (Phenicol, Lincosamide, Oxazolidinone, Pleuromutilin, Streptogramin A). Some newer compounds were designed to partly retain activity against Cfr-expressing strains. The *cfr* gene can be plasmid-borne, so it can spread horizontally.

#### ABC-F proteins as ribosome protection factors

ABC-F family ATPases (for example, Vga, Lsa, Msr, OptrA, PoxtA) bind the ribosome, extend a domain into the PTC, and dislodge PTC-bound antibiotics. They provide resistance to several 50S-targeting classes, and their spectra differ among members.

---

### Translation Factor Inhibitors

#### Fusidic acid (EF-G inhibitor)

A steroid-like antibiotic that binds EF-G on the ribosome after GTP hydrolysis and translocation, locking EF-G on the ribosome in its post-translocational state and preventing its release and further elongation cycles. It is used mainly against *Staphylococcus aureus* in settings where it is licensed.

**Resistance.** Mutations in *fusA* (EF-G), acquisition of FusB-family proteins that bind EF-G and promote its dissociation from the ribosome, and FusC and related determinants.

#### Kirromycin and related elfamycins (EF-Tu inhibitors)

Kirromycin binds EF-Tu and prevents its release from the ribosome after GTP hydrolysis, which stalls the ribosome with EF-Tu-GDP in place. Pulvomycin inhibits ternary complex formation. These compounds are used mainly as research tools and as leads, and they have been difficult to develop clinically because of limited pharmacokinetics and spectrum.

#### Thiostrepton and related thiopeptides

Thiostrepton binds the GTPase-associated center (L11 and the 23S rRNA helices) and blocks the function of factors (EF-G, IF2, and others) that need that site. It is mainly of research interest and for veterinary or topical use because of poor solubility.

#### Mupirocin (tRNA synthetase inhibitor)

Mupirocin inhibits bacterial isoleucyl-tRNA synthetase by mimicking an isoleucyl-AMP intermediate. It does not bind the ribosome, but it blocks translation by depleting charged tRNA$^{\text{Ile}}$. It is used topically against *Staphylococcus aureus*. Resistance arises by mutations in the *ileS* gene (low-level) or acquisition of *mupA* (a second, resistant IleRS, high-level).

---

### Other Translation-Related Agents

| Agent | Target | Mechanism | Notes |
| --- | --- | --- | --- |
| Puromycin | Ribosomal A site (both domains) | Mimics the aminoacyl end of tRNA, accepts the nascent chain, and causes premature release | A research tool, not a therapeutic, because it acts on eukaryotic ribosomes as well |
| Hygromycin B | 30S, decoding region (also eukaryotic) | Inhibits translocation and induces misreading | Selection marker in molecular biology |
| Negamycin | 30S, near h34 | Causes misreading and has readthrough activity in eukaryotes | Research interest as a readthrough agent |
| Tuberactinomycins (viomycin, capreomycin) | Interface between 30S and 50S (h44, H69) | Stabilize tRNA in the A site and inhibit translocation | Second-line antituberculosis agents. Resistance by *tlyA* methyltransferase loss |
| Orthosomycins (avilamycin, evernimicin) | 50S near the A site (H89, L16) | Block aminoacyl-tRNA accommodation | Used mostly in veterinary medicine |
| Sparsomycin | 50S, PTC (P site) | Binds the P-site substrate site, inhibits peptidyl transfer | Also inhibits eukaryotes |
| Dalbavancin and related lipoglycopeptides | Cell wall (not translation) | Included here only to clarify that they are not translation inhibitors |  |
| Bedaquiline | ATP synthase (not translation) | Not a translation inhibitor. Listed to avoid confusion |  |

---

### Bacteriostatic vs. Bactericidal Behavior

| Property | Representative drugs | Comment |
| --- | --- | --- |
| Typically bactericidal | Aminoglycosides, quinupristin-dalfopristin (some organisms) | Aminoglycoside killing is concentration-dependent |
| Typically bacteriostatic | Tetracyclines, macrolides, lincosamides, chloramphenicol, oxazolidinones, fusidic acid | Killing can occur at higher concentrations or against susceptible organisms (for example, chloramphenicol against some meningeal pathogens) |

**Important caveats.**

- The distinction is defined operationally. A drug is called bactericidal when the ratio of the minimum bactericidal concentration (MBC) to the MIC is $\leq 4$ (a commonly used convention), and bacteriostatic when the ratio is higher. It depends on the organism, inoculum, medium, and growth phase.
- In clinical practice, bacteriostatic agents are often effective in patients with intact immunity, but in severe infections such as endocarditis and in neutropenic hosts, bactericidal agents are generally preferred. This is a clinical generalization and should not be applied uniformly.
- Combining a bacteriostatic ribosome inhibitor with a bactericidal cell wall agent can produce antagonism in some contexts, because cell wall agents require growth for killing. Interactions depend on the combination and organism.

---

### Quantitative Pharmacology

#### Minimum inhibitory concentration and dose-response

Growth inhibition by an antibiotic can be modeled by the Hill (sigmoid $E_{\max}$) equation, where the growth rate $\mu$ declines with drug concentration $C$:

$$\mu(C) = \mu_{\max} - \frac{(\mu_{\max} - \mu_{\min})\,C^{h}}{C^{h} + EC_{50}^{h}}$$

Here $\mu_{\max}$ is the drug-free growth rate, $\mu_{\min}$ is the maximal achievable net rate (negative if killing occurs), $EC_{50}$ is the concentration producing half the maximal effect, and $h$ is the Hill coefficient. The MIC is a threshold value defined in practice by visible growth inhibition rather than by any parameter of this model. Steep curves (large $h$) are typical of bactericidal agents, whereas shallower ones are typical of many bacteriostatic agents.

#### Ribosome occupancy and growth rate

For a simple model of the competitive reversible binding of an antibiotic $A$ to ribosomes, the fraction of ribosomes occupied is:

$$\theta = \frac{[A]}{[A] + K_d}$$

where $K_d$ is the dissociation constant. If translation capacity limits growth, the growth rate falls approximately in proportion to the fraction of free ribosomes:

$$\mu \approx \mu_0\,(1 - \theta)$$

**Example.** For $K_d = 1\ \mu\text{M}$ and $[A] = 3\ \mu\text{M}$ (intracellular):

$$\theta = \frac{3}{3 + 1} = 0.75, \qquad \mu \approx 0.25\,\mu_0$$

This predicts growth at about a quarter of the drug-free rate. The model neglects ribosome upregulation, which cells use to compensate (bacteria adjust ribosome content as growth conditions change), drug efflux, and the context-dependence of inhibition. Parameter values here are illustrative.

#### Time-kill and pharmacodynamic indices

| Index | Definition | Associated drug behavior |
| --- | --- | --- |
| $C_{\max}/\text{MIC}$ | Peak concentration divided by MIC | Concentration-dependent killers (aminoglycosides) |
| $\text{AUC}_{24}/\text{MIC}$ | 24-hour area under the curve divided by MIC | Tetracyclines, linezolid, azithromycin, and fluoroquinolones |
| $fT>\text{MIC}$ | Fraction of the dosing interval that the free concentration exceeds MIC | Time-dependent agents (beta-lactams, and some macrolides, clindamycin in some analyses) |

**Example: AUC/MIC.** If the free drug $\text{AUC}_{24}$ is 60 mg·h/L and the MIC is 2 mg/L, then $\text{AUC}_{24}/\text{MIC} = 30$. Many analyses of linezolid, for example, have proposed values on the order of 80-120 (total drug) for efficacy, so this hypothetical exposure might be insufficient. Published targets depend on the infection and the analysis method, and they should be verified against current references.

#### Mutational resistance supply

The expected number of resistant mutants in a population of size $N$ with per-cell mutation rate $\mu_m$ to a resistant allele is $N\mu_m$. Because the number of copies of rRNA operons influences how many mutations are needed, organisms with 1-2 operons (for example, *M. tuberculosis*, *H. pylori*) are more prone to rapid resistance from single point mutations than organisms with 7 (for example, *E. coli*), where recessive mutations in only one copy are often masked until gene conversion spreads them.

---

### Selectivity and Toxicity

| Basis of selectivity | Explanation |
| --- | --- |
| rRNA sequence and structure differences | Nucleotides in the binding pockets differ between bacterial and eukaryotic cytosolic ribosomes (for example, position 1408 in 16S rRNA is A in bacteria and G in the eukaryotic cytosolic ribosome, which accounts for some of the aminoglycoside selectivity) |
| Differences in uptake | Bacterial energized uptake concentrates some drugs (aminoglycosides, tetracyclines) in bacteria |
| Different proteins | Variation in ribosomal protein sequence and presence |

**Mitochondrial ribosomes** (55S in mammals) retain bacterial-like features, so several classes cause mitochondrial toxicity: chloramphenicol (bone marrow suppression), linezolid (myelosuppression, lactic acidosis), aminoglycosides (ototoxicity, particularly in carriers of susceptibility variants), and tetracyclines to a limited extent. Toxicity is often associated with prolonged therapy and varies by individual.

**Other adverse effects unrelated to the ribosome.** Many are due to off-target interactions or effects on the microbiome (for example, *C. difficile* infection after clindamycin).

---

### Resistance Mechanisms: Summary

```mermaid
flowchart TD
    R["Resistance to translation inhibitors"] --> T["Target alteration"]
    R --> P["Target protection"]
    R --> E["Efflux / reduced uptake"]
    R --> I["Drug inactivation"]
    T --> T1["rRNA point mutations (A2058G, G2576T, h34, h44)"]
    T --> T2["rRNA methylation (Erm, Cfr, ArmA/Rmt, TlyA loss)"]
    T --> T3["Ribosomal protein mutations (S12, L3, L4, L22)"]
    P --> P1["Tet(M)/Tet(O): dislodge tetracycline"]
    P --> P2["ABC-F proteins: Vga, Lsa, Msr, OptrA, PoxtA"]
    P --> P3["FusB/FusC: protect EF-G"]
    E --> E1["Major facilitator superfamily pumps (Tet, Mef, Cml)"]
    E --> E2["RND pumps in gram-negatives (AcrAB-TolC)"]
    I --> I1["AMEs: AAC, APH, ANT"]
    I --> I2["CAT: chloramphenicol acetyltransferase"]
    I --> I3["Tet(X): tetracycline monooxygenase"]
    I --> I4["Ere / Mph: macrolide esterases and phosphotransferases"]
```

| Class | Dominant resistance mechanisms |
| --- | --- |
| Aminoglycosides | AMEs, 16S rRNA methyltransferases, S12 mutation (streptomycin), reduced uptake |
| Tetracyclines | Efflux, ribosomal protection (Tet(M), Tet(O)), Tet(X) |
| Macrolides | Erm methylation, 23S rRNA mutation, efflux (Mef, Msr), esterases |
| Lincosamides | Erm methylation, Lnu nucleotidyltransferases, Cfr, Lsa |
| Phenicols | CAT enzymes, efflux, Cfr |
| Oxazolidinones | 23S rRNA mutations, Cfr, OptrA, PoxtA, L3/L4 mutations |
| Fusidic acid | *fusA* mutations, FusB/FusC |
| Mupirocin | *ileS* mutations, *mupA* |

Many resistance genes are located on mobile genetic elements (plasmids, transposons, integrative conjugative elements), which allows horizontal spread between species.

---

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| MIC determination (broth microdilution, agar dilution, gradient strips) | Quantify susceptibility | Standardized by organizations such as CLSI and EUCAST, which publish breakpoints |
| Time-kill curves | Bactericidal vs. bacteriostatic behavior, concentration dependence | Requires viable counts at multiple time points |
| In vitro translation assays (E. coli S30 extracts, PURE system) with reporter such as luciferase | Direct measurement of translation inhibition | Distinguishes translation inhibitors from other targets |
| Ribosome profiling with antibiotics | Mapping drug-induced pausing and context-specificity (for example, macrolides, chloramphenicol, linezolid) | Choice of drug pretreatment affects footprint distributions |
| Toeprinting | Mapping ribosome stalling positions on mRNA | Primer extension inhibition |
| Cryo-EM and X-ray crystallography | Structures of ribosome-antibiotic complexes (including *Thermus thermophilus* and *E. coli* ribosomes) | Used for structure-guided drug design |
| Chemical probing (DMS footprinting, SHAPE) | rRNA nucleotides protected by drug binding | Defines binding sites |
| Reporter-based screens (for example, double-reporter systems for ribosome stalling vs. inhibition of transcription) | Mechanism-of-action classification | Helps triage hits by distinguishing translation inhibitors from DNA damage agents |
| Genome sequencing of resistant mutants | Identifies mutations in rRNA, ribosomal proteins, and factors | Copy number of rRNA operons must be considered |
| Whole-cell labeling with puromycin analogs or amino acid analogs | Measures global protein synthesis | Needs appropriate controls |

**Example analysis: interpreting a cross-resistance pattern.** A *Staphylococcus aureus* isolate is resistant to linezolid, chloramphenicol, clindamycin, tiamulin, and quinupristin (streptogramin A component) but remains susceptible to erythromycin. This pattern, which spans phenicols, lincosamides, oxazolidinones, pleuromutilins, and streptogramin A without macrolide resistance, is consistent with Cfr-mediated methylation of A2503 (the PhLOPSA phenotype). It would not fit an Erm-mediated MLS$_B$ phenotype, which includes macrolides and streptogramin B but not oxazolidinones. Confirmation requires molecular testing (for example, PCR or sequencing for *cfr*), and ABC-F proteins or other mechanisms could produce overlapping patterns.

```python
# Simple illustration: classify resistance phenotype patterns (educational only)
# Real classification requires molecular confirmation and current breakpoints.

phenotypes = {
    "MLSB (Erm)":  {"macrolide": True,  "lincosamide": True,  "strepB": True,  "phenicol": False, "oxazolidinone": False, "pleuromutilin": False},
    "PhLOPSA (Cfr)": {"macrolide": False, "lincosamide": True, "strepB": False, "phenicol": True,  "oxazolidinone": True,  "pleuromutilin": True},
}

observed = {"macrolide": False, "lincosamide": True, "strepB": False,
            "phenicol": True, "oxazolidinone": True, "pleuromutilin": True}

for name, pattern in phenotypes.items():
    matches = sum(pattern[k] == observed[k] for k in pattern)
    print(f"{name}: {matches}/{len(pattern)} phenotype features match")
```

**Output**



```
MLSB (Erm): 3/6 phenotype features match
PhLOPSA (Cfr): 6/6 phenotype features match
```

---

### Clinical Use and Stewardship Considerations

| Class | Typical clinical contexts (general) | Notes |
| --- | --- | --- |
| Aminoglycosides | Serious gram-negative infections, synergy in endocarditis, tuberculosis (streptomycin, amikacin), topical use | Monitoring of renal function and levels |
| Tetracyclines | Respiratory and sexually transmitted infections, rickettsial and tick-borne diseases, acne, and, for newer agents, complicated skin or community-acquired pneumonia | Chelation with cations, photosensitivity |
| Macrolides | Atypical respiratory pathogens, pertussis, certain sexually transmitted infections, *H. pylori* regimens | QT prolongation, interaction profile |
| Lincosamides | Anaerobic and staphylococcal infections, toxin suppression in severe streptococcal disease | *C. difficile* risk |
| Chloramphenicol | Reserved use in serious infections when alternatives are unsuitable | Hematologic monitoring |
| Oxazolidinones | Drug-resistant gram-positive infections (MRSA, VRE), and in some regimens for drug-resistant tuberculosis | Duration-related myelosuppression and neuropathy |
| Pleuromutilins | Lefamulin for community-acquired bacterial pneumonia | Limited use, QT considerations |
| Fusidic acid | Staphylococcal infections where licensed | Typically used with a second agent to limit resistance |

Specific indications, doses, and regulatory availability vary by country and over time, and they should be checked against current guidelines. Stewardship principles include selecting the narrowest effective agent, using appropriate dose and duration, obtaining cultures, and using combination therapy where needed to limit resistance.

**Examples of translation-inhibitor use in veterinary and agricultural settings.** Tetracyclines, macrolides, and aminoglycosides are widely used in animals and agriculture, a practice linked to selection for resistance genes that can transfer to human pathogens. Regulations have been tightening in many jurisdictions.

---

### Drug Discovery and Emerging Directions

- **Structure-guided optimization.** High-resolution ribosome-antibiotic structures guide the design of analogs that overcome resistance (for example, ketolides retaining activity against some Erm-expressing strains, and fluorocyclines and aminomethylcyclines in the tetracycline class).
- **Totally synthetic platforms.** Semisynthetic and fully synthetic routes (for example, synthetic macrolides, lincosamides such as iboxamycin, and streptogramin analogs) enable chemical modifications that natural-product semisynthesis cannot easily reach. Some such compounds are reported to retain activity against Erm- and Cfr-expressing strains in preclinical studies.
- **Context-specific inhibitors.** Recognition that many ribosome inhibitors act in a sequence-dependent manner suggests that drug activity can be tuned by exploiting the nascent chain interactions.
- **Targeting ribosome assembly, tRNA synthetases, and translation factors.** Examples include aminoacyl-tRNA synthetase inhibitors (mupirocin, and others in development), and compounds against EF-Tu or EF-G.
- **Adjuvants and resistance breakers.** Efflux pump inhibitors, inhibitors of aminoglycoside-modifying enzymes, and compounds blocking ABC-F protein function have been explored, with limited clinical progress so far.
- **Antibiotic hybrids and bifunctional molecules.** Compounds linking two pharmacophores (for example, binding both the A site and an adjacent pocket) are in development. [Speculation: clinical impact of these approaches remains uncertain.]
- **Machine learning and computational screening.** Used to prioritize candidates and predict binding, with experimental confirmation required.
- **Delivery in difficult settings.** Strategies to improve penetration of gram-negative outer membranes and intracellular infection sites.

---

### Common Pitfalls

- Treating the "bacteriostatic" label as fixed. It depends on organism, drug concentration, inoculum, and growth phase, and in some cases the same drug is bactericidal.
- Assuming all macrolides, lincosamides, and streptogramin B agents share identical binding. They overlap, but the sites are not identical, so cross-resistance patterns are partial and depend on the mechanism (for example, efflux resistance affects macrolides but not lincosamides).
- Assuming that the "inhibition of initiation" description for oxazolidinones is complete. Evidence supports context-specific inhibition of elongation and termination as well.
- Treating macrolides as simple tunnel plugs. Current models show sequence-dependent stalling, with some nascent peptides able to pass.
- Overlooking rRNA operon copy number when interpreting the speed of resistance development.
- Confusing resistance to aminoglycosides by AMEs (enzymes that modify the drug) with 16S rRNA methylation (modification of the target). They have different spectra and clinical implications.
- Assuming that all antibiotics that inhibit protein synthesis in vitro act on the ribosome. Some (like mupirocin) target tRNA synthetases.
- Using eukaryotic-active compounds (puromycin, hygromycin B, cycloheximide in the eukaryotic case) as therapeutics. Their value is as research tools or selection agents.
- Ignoring mitochondrial effects when explaining adverse events or when interpreting toxicity in eukaryotic cell culture models.
- Interpreting MIC values across different organisms or drugs as direct measures of potency. MICs depend on breakpoints, pharmacokinetics, and testing conditions.
- Extrapolating *E. coli* ribosome structures to all bacteria without checking species-specific rRNA and protein differences (for example, *T. thermophilus* structures are often used for crystallography).
- Applying pharmacodynamic targets (such as the AUC/MIC values given as illustrations here) without confirming them against current literature for the infection and organism.

---

### Conclusion

Antibiotics that target translation exploit the structural differences between bacterial and eukaryotic ribosomes, and they act at essentially every stage: initiation (kasugamycin, edeine), decoding (aminoglycosides, tetracyclines), peptide bond formation (phenicols, oxazolidinones, lincosamides, pleuromutilins, streptogramin A), tunnel passage (macrolides, ketolides, streptogramin B), translocation (spectinomycin, fusidic acid), and aminoacylation (mupirocin). Their mechanisms are increasingly understood as context-specific and dependent on the nascent peptide and the codon, not simply as blockade of the whole process. Resistance arises through rRNA mutation and methylation, ribosomal protection, efflux, and enzymatic inactivation, and many determinants are mobile. Rational use depends on knowing the mechanism, the cross-resistance pattern, and the host toxicity profile (including mitochondrial effects). Structure-guided drug design, synthetic platforms, and mechanistic studies using ribosome profiling and cryo-EM continue to produce new candidates aimed at overcoming existing resistance.

**Related Topics**

- Bacterial ribosome structure and rRNA function
- Aminoglycoside-modifying enzymes and 16S rRNA methyltransferases
- Erm-mediated resistance and ribosome stalling regulation
- ABC-F ribosome protection proteins
- Context-specific inhibition and nascent peptide interactions
- Mitochondrial ribosomes and antibiotic toxicity
- Aminoacyl-tRNA synthetase inhibitors
- Elongation factor inhibitors: EF-G and EF-Tu
- Ribosome profiling in bacteria
- Structure-based antibiotic design and cryo-EM of drug-ribosome complexes
- Pharmacokinetics and pharmacodynamics of antibiotics
- Antibiotic stewardship and resistance surveillance
- Eukaryotic translation inhibitors as research tools