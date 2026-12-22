## Aminoacyl tRNA Synthetases


Aminoacyl-tRNA synthetases (aaRSs) are the enzymes that attach amino acids to their cognate transfer RNAs (tRNAs). A tRNA is an adaptor RNA of about 76 nucleotides. Its 3′ CCA end carries the amino acid and its anticodon pairs with an mRNA codon. Because the ribosome selects a tRNA by codon–anticodon pairing and does not inspect the amino acid attached to it, the aaRSs are the only point in the genetic code where an amino acid is matched to its anticodon. This is why the tRNA charging rules are called the "second genetic code." In most organisms there is one aaRS per amino acid, each with two jobs: select the right amino acid from a pool of chemically similar candidates, and select the right tRNA(s) from a pool of structurally similar RNAs.

**Key Points**

- aaRSs catalyze a two-step reaction: amino acid activation to an **aminoacyl adenylate (aa-AMP)**, then transfer of the aminoacyl group to the 3′ end of tRNA.
- The 20 canonical aaRSs fall into two unrelated structural **classes** (Class I and Class II, ten each) with different folds, ATP conformations, and modes of tRNA approach.
- Class I enzymes generally aminoacylate the **2′-OH** of tRNA A76 and Class II enzymes generally the **3′-OH** (PheRS is a Class II exception).
- Fidelity relies on a **double-sieve** strategy: the synthetic site rejects amino acids that are too large, and a separate **editing site** hydrolyzes amino acids that are too small or otherwise wrong.
- Some organisms and organelles lack GlnRS, AsnRS, or CysRS and use **indirect pathways** (tRNA misacylation followed by enzymatic conversion).
- aaRSs also have non-translational (moonlighting) roles in signaling, translation control, and immunity, and their mutations cause human disease.
- aaRSs are validated drug targets (mupirocin, tavaborole) and the main tool for genetic code expansion.

### Biological Role and the Second Genetic Code

The ribosome decodes mRNA by codon–anticodon geometry and does not recheck the amino acid carried by the tRNA. This was shown experimentally in the Chapeville–Lipmann–Benzer experiment (1962). Cysteinyl-tRNA^Cys^ was chemically converted to alanyl-tRNA^Cys^ with Raney nickel, and the alanine was then incorporated at cysteine codons. Any error made when a tRNA is charged therefore becomes a protein error.

Overall translational error rates are commonly cited at roughly $10^{-3}$ to $10^{-4}$ per codon (values vary by codon, organism, and growth condition). Meeting this accuracy requires the aaRSs to discriminate between amino acids that differ by a single methyl group or hydroxyl, and to discriminate among about 40–50 distinct cellular tRNA species that share the same overall L-shaped fold.

### Reaction Chemistry

The overall reaction, which requires $\mathrm{Mg^{2+}}$, is:

$$\text{aa} + \text{tRNA} + \text{ATP} \xrightarrow{\text{aaRS},\ \mathrm{Mg^{2+}}} \text{aa-tRNA} + \text{AMP} + \text{PP}_i$$

It proceeds in two partial reactions.

**Step 1, amino acid activation (adenylation):**

$$\text{aa} + \text{ATP} \rightleftharpoons \text{aa-AMP} + \text{PP}_i$$

The carboxylate of the amino acid attacks the α-phosphate of ATP (an in-line, SN2-like displacement) to form a mixed carboxylic–phosphoric anhydride. The adenylate stays tightly bound to the enzyme.

**Step 2, aminoacyl transfer:**

$$\text{aa-AMP} + \text{tRNA} \rightleftharpoons \text{aa-tRNA} + \text{AMP}$$

A hydroxyl group on the terminal ribose (A76) of tRNA attacks the carbonyl carbon of the adenylate. This forms an ester bond and releases AMP.

**Energetics (approximate values that vary with conditions and amino acid):**

- The aminoacyl-tRNA ester has a standard free energy of hydrolysis of roughly −29 kJ/mol.
- Conversion of ATP to AMP and $\mathrm{PP_i}$ releases roughly −46 kJ/mol.
- Inorganic pyrophosphatase hydrolyzes $\mathrm{PP_i}$ to two $\mathrm{P_i}$, which removes a product and pulls the otherwise near-equilibrium reaction forward.
- Two high-energy phosphoanhydride bonds are consumed per aminoacylation event.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" role="img" aria-labelledby="rxnTitle" font-family="sans-serif">
<title id="rxnTitle">Two-Step Aminoacylation Reaction (svg_diagram)</title>
<text x="390" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Two-Step Aminoacylation Reaction (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.08">
<rect x="20" y="100" width="170" height="70" rx="10" />
<rect x="305" y="100" width="170" height="70" rx="10" />
<rect x="590" y="100" width="170" height="70" rx="10" />
</g>
<g stroke="currentColor" stroke-width="2" fill="none" marker-end="url(#arr)">
<line x1="190" y1="135" x2="302" y2="135" />
<line x1="475" y1="135" x2="587" y2="135" />
</g>
<g fill="currentColor" font-size="13" text-anchor="middle">
<text x="105" y="130" font-weight="bold">Amino acid + ATP</text>
<text x="105" y="150">(bound to aaRS, Mg²⁺)</text>
<text x="390" y="130" font-weight="bold">aaRS·aminoacyl-AMP</text>
<text x="390" y="150">(PPi released)</text>
<text x="675" y="130" font-weight="bold">Aminoacyl-tRNA + AMP</text>
<text x="675" y="150">(aaRS released)</text>
<text x="246" y="92" font-size="12" font-weight="bold">Step 1</text>
<text x="246" y="108" font-size="12">adenylation</text>
<text x="531" y="92" font-size="12" font-weight="bold">Step 2</text>
<text x="531" y="108" font-size="12">+ tRNA, aminoacyl transfer</text>
<text x="390" y="230" font-size="12">PPi + H₂O → 2 Pi (inorganic pyrophosphatase) pulls the sequence forward</text>
<text x="390" y="252" font-size="12">Class I: 2′-OH of A76 attacked first, then 2′→3′ migration. Class II: 3′-OH attacked directly.</text>
</g>
</svg>

**Mechanistic details:**

- **Class I** enzymes first form 2′-O-aminoacyl-tRNA. The aminoacyl group then migrates between the 2′- and 3′-hydroxyls by rapid, non-enzymatic transesterification. The ribosome uses the 3′-aminoacyl isomer.
- **Class II** enzymes (apart from PheRS) attack with the 3′-OH directly.
- Most aaRSs form the adenylate without tRNA. **ArgRS, GlnRS, and GluRS** require the cognate tRNA for amino acid activation, so tRNA binding is coupled to the first step in these enzymes.
- The rate-limiting step differs by class and enzyme. Product release is often limiting for Class I enzymes, whereas Class II behavior is more variable [varies by enzyme and conditions].

### Structural Organization and the Two Classes

aaRSs are modular proteins. A conserved catalytic core binds amino acid and ATP and performs aminoacyl transfer. Additional domains read the tRNA anticodon, edit mistakes, or add regulatory functions.

| Domain | Function |
| --- | --- |
| Catalytic domain | Activates the amino acid and transfers it to tRNA. Rossmann fold (Class I) or antiparallel β-sheet (Class II). |
| Anticodon-binding domain | Reads anticodon nucleotides. Its fold varies (helical bundles in many Class I enzymes, OB-folds in many Class II enzymes). |
| Editing domain | Hydrolyzes misactivated or mischarged products (see below). |
| tRNA-binding arms | Extra helical or coiled-coil elements that contact the variable arm or elbow of tRNA (for example, the long coiled-coil arm of SerRS). |
| Zinc-binding domains | Found in some enzymes (CysRS, MetRS) and in ThrRS, where zinc helps in amino acid recognition. |
| Appended domains | Eukaryote-specific additions (WHEP repeats, GST-like and leucine-zipper domains) that mediate complex formation and moonlighting. |

#### Class I versus Class II

| Feature | Class I | Class II |
| --- | --- | --- |
| Members | Arg, Cys, Gln, Glu, Ile, Leu, Met, Trp, Tyr, Val (plus archaeal and some bacterial LysRS) | Ala, Asn, Asp, Gly, His, Lys, Phe, Pro, Ser, Thr |
| Catalytic fold | Rossmann (parallel β-sheet) | Antiparallel β-sheet flanked by α-helices |
| Signature motifs | HIGH (His-Ile-Gly-His) and KMSKS | Motifs 1, 2, and 3 (motif 2 with conserved Arg, motif 3 GxGxGxGERxxxxxx) |
| Typical oligomeric state | Mostly monomers (TyrRS and TrpRS are dimers) | Mostly dimers or tetramers (PheRS α₂β₂) |
| ATP conformation | Extended | Bent |
| tRNA approach | Minor-groove side of the acceptor stem | Major-groove side of the acceptor stem |
| Initial aminoacylation site | 2′-OH | 3′-OH (PheRS is an exception) |
| Acceptor end during charging | 3′ end bent into a hairpin to enter the active site (for example, GlnRS) | 3′ end continues the helix axis into the active site |

The two classes have no detectable sequence or fold homology, which suggests ancient independent origins. LysRS is notable because both a Class I and a Class II form exist in different organisms.

#### Subclasses

| Subclass | Typical members | Notes |
| --- | --- | --- |
| Ia | MetRS, ValRS, LeuRS, IleRS, CysRS, ArgRS | Several carry an editing domain inserted in the Rossmann fold (CP1 domain). |
| Ib | GluRS, GlnRS, class I LysRS | GluRS and GlnRS need tRNA for activation. |
| Ic | TyrRS, TrpRS | Dimeric. |
| IIa | SerRS, ThrRS, ProRS, HisRS, GlyRS (eukaryotic and archaeal type) | Often have N-terminal editing or tRNA-binding arms. |
| IIb | AspRS, AsnRS, class II LysRS | OB-fold anticodon-binding domain. |
| IIc | PheRS, AlaRS, GlyRS (bacterial α₂β₂ type) | Includes the heterotetrameric PheRS. |

Subclass assignments differ slightly between sources.

**Evolutionary note.** One hypothesis proposes that the two classes originated from complementary strands of one ancestral gene (the sense–antisense hypothesis). [Speculation] This remains debated.

### Substrate Recognition

#### Amino Acid Recognition

The amino acid binding pocket reads side-chain size, shape, and polarity. Some enzymes use metal ions: ThrRS holds a zinc ion that coordinates the threonine hydroxyl and amino groups, which helps exclude the isosteric valine. Binding energy differences of only a few kJ/mol must be converted into effective selectivity, and for several enzymes this is insufficient without editing.

#### tRNA Identity Elements

Each aaRS recognizes a distinct set of **identity elements** on its cognate tRNAs, and uses **antideterminants** to reject non-cognate tRNAs. Elements cluster in the acceptor stem, discriminator base (position 73), anticodon, and variable arm.

| aaRS | Principal tRNA identity elements |
| --- | --- |
| AlaRS | G3·U70 wobble pair in the acceptor stem (a minihelix is a sufficient substrate) |
| MetRS | Anticodon CAU |
| PheRS | Anticodon and discriminator A73 |
| GlnRS | Anticodon, U1·A72 pair, and G73 |
| HisRS | Extra 5′ nucleotide G−1 paired with the discriminator C73 |
| SerRS | Long variable arm and G73. The anticodon is not read. |
| LeuRS | Discriminator A73 and the long variable arm |
| IleRS | Anticodon and modified base at position 34 in tRNA^Ile^ (see below) |

**Lysidine example.** In bacteria, tRNA^Ile2^ initially has the anticodon CAU, which reads Met codons and is recognized by MetRS. The enzyme TilS converts C34 to lysidine. This modification changes both the codon read (AUA instead of AUG) and the synthetase identity (IleRS instead of MetRS), which shows how tRNA modification reprograms the genetic code.

### Fidelity and Editing

#### The Double-Sieve Mechanism

For enzymes that must distinguish structurally similar amino acids (such as isoleucine versus valine), a single binding site cannot provide enough selectivity. The solution is a **double sieve**:

1. **Coarse sieve (synthetic site).** Larger amino acids cannot fit and are rejected by steric exclusion. Smaller near-cognate amino acids (such as valine in the IleRS active site) can still be activated at a lower rate.
2. **Fine sieve (editing site).** A second active site recognizes smaller or otherwise incorrect amino acids and hydrolyzes them. The cognate amino acid is too large for the editing site and is protected.

Discrimination between substrates reflects a free-energy difference:

$$\Delta\Delta G = RT\ln\frac{(k_{cat}/K_M)_{\text{cognate}}}{(k_{cat}/K_M)_{\text{non-cognate}}}$$

IleRS misactivates valine at roughly 1 part in 150–200 relative to isoleucine, which corresponds to $\Delta\Delta G \approx 3$ kcal/mol at 37 °C (approximate values from classical kinetic studies). With independent stages, the combined error is approximately the product of the stage errors:

$$\varepsilon_{\text{total}} \approx \varepsilon_{\text{activation}} \times \varepsilon_{\text{editing}}$$

```mermaid
flowchart TD
    A["Amino acid enters active site"] --> B{"Fits synthetic site?"}
    B -- "Too large: steric exclusion" --> C["Rejected, no adenylate formed"]
    B -- "Cognate or smaller near-cognate" --> D["Aminoacyl-AMP formed"]
    D --> E{"Cognate adenylate?"}
    E -- "Yes" --> F["Transfer to tRNA 3' end"]
    E -- "No" --> G["Pre-transfer editing: aminoacyl-AMP hydrolyzed"]
    E -- "No, but escapes" --> H["Transfer to tRNA gives mischarged tRNA"]
    F --> I["Correct aminoacyl-tRNA released"]
    H --> J{"Edited?"}
    J -- "Yes" --> K["Post-transfer editing: 3' end moves to editing site, ester hydrolyzed"]
    J -- "No" --> L["Mischarged tRNA released: error enters translation"]
```

#### Editing Pathways

- **Pre-transfer editing.** The misactivated aminoacyl-AMP is hydrolyzed before reaching tRNA, either at the synthetic site or in the editing domain.
- **Post-transfer editing.** The mischarged tRNA 3′ end (the CCA terminus) leaves the synthetic site, translocates to a separate editing site, and the ester bond is hydrolyzed.
- **Trans-editing.** Free-standing proteins hydrolyze mischarged tRNAs that the cognate aaRS has already released.

| aaRS | Near-cognate substrates edited | Editing module |
| --- | --- | --- |
| IleRS | Valine | CP1 domain |
| LeuRS | Isoleucine, norvaline, methionine | CP1 domain |
| ValRS | Threonine, α-aminobutyrate | CP1 domain |
| ThrRS | Serine | N-terminal editing domain |
| AlaRS | Glycine, serine | Separate editing domain |
| ProRS | Alanine (and cysteine in some systems) | INS domain in bacterial ProRS |
| PheRS | Tyrosine | B3/B4 domain of the β subunit |
| MetRS | Homocysteine | Pre-transfer editing, producing homocysteine thiolactone |

Free-standing trans-editing factors include **ProXp-ala** (removes Ala from tRNA^Pro^), **YbaK** (acts on Cys-tRNA^Pro^), **AlaX** proteins (remove Ser or Gly from tRNA^Ala^), and **D-aminoacyl-tRNA deacylase (DTD)**, which removes D-amino acids from tRNAs.

**Why only some aaRSs edit.** Editing domains are found in enzymes whose cognate amino acid has a close competitor that cannot be excluded at the active site. Enzymes whose substrates are structurally distinctive (TyrRS, TrpRS, ArgRS) rely on discrimination at activation.

**Kinetic proofreading cost.** Editing consumes ATP and amounts to an energy cost paid for accuracy. Cells tolerate a measurable amount of misaminoacylation in some conditions. For example, oxidative stress can induce MetRS to misacylate non-cognate tRNAs with methionine, and this has been proposed as a protective response [reported in the literature; interpretation debated].

### Indirect and Specialized Aminoacylation Pathways

Not every organism has a dedicated synthetase for every amino acid. Some tRNAs are first charged with a related amino acid, which is then converted on the tRNA.

```mermaid
flowchart TD
    subgraph Direct["Direct pathway"]
        A1["Gln + tRNA-Gln + ATP"] --> A2["GlnRS"]
        A2 --> A3["Gln-tRNA-Gln"]
    end
    subgraph Indirect["Indirect pathway (many bacteria, archaea, organelles)"]
        B1["Glu + tRNA-Gln + ATP"] --> B2["Non-discriminating GluRS"]
        B2 --> B3["Glu-tRNA-Gln"]
        B3 --> B4["GatCAB amidotransferase + Gln + ATP"]
        B4 --> B5["Gln-tRNA-Gln"]
    end
```

| System | Pathway |
| --- | --- |
| Gln-tRNA^Gln^ (many bacteria, archaea, organelles) | Non-discriminating GluRS makes Glu-tRNA^Gln^, which GatCAB amidates to Gln-tRNA^Gln^ |
| Asn-tRNA^Asn^ (many bacteria and archaea) | Non-discriminating AspRS makes Asp-tRNA^Asn^, which GatCAB amidates to Asn-tRNA^Asn^ |
| Cys-tRNA^Cys^ (some methanogens) | SepRS makes Sep-tRNA^Cys^ (phosphoserine), which SepCysS converts to Cys-tRNA^Cys^ |
| Selenocysteine (Sec) | SerRS charges tRNA^Sec^ with serine. In bacteria SelA converts it to Sec-tRNA^Sec^. In archaea and eukaryotes PSTK phosphorylates it to Sep-tRNA^Sec^, which SepSecS converts to Sec-tRNA^Sec^. |
| Pyrrolysine (Pyl) | PylRS (a Class II enzyme) charges tRNA^Pyl^ directly with pyrrolysine in organisms that encode it |
| Formylmethionine (bacteria) | MetRS makes Met-tRNA^fMet^, which methionyl-tRNA formyltransferase converts to fMet-tRNA^fMet^ |

The indirect pathways work because the intermediate misacylated tRNAs are recognized by the second enzyme (or protected by EF-Tu discrimination) and are not used on the ribosome.

### Eukaryotic Organization and Compartment-Specific Sets

- **Cytosolic and mitochondrial sets.** Eukaryotes use separate (nuclear-encoded) aaRS sets for the cytosol and mitochondria. In some cases (for example, GlyRS and LysRS in humans) one gene gives both forms.
- **Bifunctional EPRS.** In metazoans the glutamyl- and prolyl-tRNA synthetases are fused into one polypeptide linked by WHEP repeats.
- **Multi-synthetase complex (MSC).** In mammals, eight aaRS proteins (nine catalytic activities, since EPRS is bifunctional) associate with three scaffold proteins, AIMP1 (p43), AIMP2 (p38), and AIMP3 (p18). The aaRSs in the complex are EPRS, DARS, IARS, LARS, MARS, QARS, RARS, and KARS. The complex is proposed to channel charged tRNAs toward the ribosome and to serve as a reservoir of aaRSs for non-translational roles [function of channeling is debated].

### Non-Canonical (Moonlighting) Functions

| Enzyme | Reported non-translational role |
| --- | --- |
| EPRS | After phosphorylation (following interferon-γ treatment) it leaves the MSC and joins the GAIT complex, which silences translation of specific inflammatory mRNAs |
| LeuRS | Reported to act as an intracellular leucine sensor for mTORC1 signaling |
| TyrRS | Truncated fragments have cytokine-like activity |
| TrpRS | A truncated form (mini-WARS) has angiostatic activity |
| LysRS | Synthesizes diadenosine tetraphosphate (Ap4A) and has been implicated in immune signaling in mast cells [reported, mechanism still studied] |
| GlnRS | Inhibits the stress kinase ASK1 and thereby apoptosis signaling [reported] |

### Regulation and Cellular Sensing

Uncharged tRNA signals amino acid scarcity, and cells use it as a regulatory signal:

- **GCN2 kinase (eukaryotes).** A HisRS-like regulatory domain binds uncharged tRNA, activates the kinase, and leads to eIF2α phosphorylation and the integrated stress response.
- **RelA (bacteria).** RelA senses deacylated tRNA in the ribosomal A site and synthesizes (p)ppGpp, which triggers the stringent response.
- **T-box riboswitches (many Gram-positive bacteria).** The leader RNA binds a specific tRNA. Uncharged tRNA stabilizes an antiterminator, which increases expression of the corresponding aaRS or amino acid biosynthesis genes.

### Experimental Methods and Kinetics

| Method | Principle |
| --- | --- |
| ATP–PPi exchange | Measures reversible Step 1. $[^{32}\mathrm{P}]\mathrm{PP_i}$ is incorporated into ATP in the presence of amino acid and enzyme, and ATP is captured on charcoal and counted. |
| Aminoacylation assay | Radiolabeled amino acid ($^{3}$H or $^{14}$C) is incorporated into tRNA, which is precipitated with trichloroacetic acid and counted. |
| Acid–urea gel electrophoresis | At acidic pH the ester bond is stable. Charged and uncharged tRNA separate by mobility and are detected by northern blot or staining. |
| Periodate oxidation | Periodate cleaves the 3′ cis-diol of uncharged tRNA. Aminoacylated tRNA is protected, which allows charging levels to be quantified. |
| Pyrophosphate release assays | Spectrophotometric or colorimetric detection of $\mathrm{PP_i}$ or $\mathrm{P_i}$ (for example, malachite green after pyrophosphatase treatment). |
| Rapid quench-flow and pre-steady-state kinetics | Resolves individual steps (adenylate formation, transfer, product release). |
| X-ray crystallography and cryo-EM | Structures of complexes with tRNA, aminoacyl adenylate analogs, or editing substrates. |

Steady-state kinetics follow the Michaelis–Menten relationship, and discrimination between substrates is usually reported through the specificity constant:

$$v = \frac{k_{cat}[E]_0[S]}{K_M + [S]}, \qquad \text{specificity} = \frac{k_{cat}}{K_M}$$

**Example**

The script below computes the fidelity of an editing-capable synthetase from illustrative (not experimentally measured) constants. It combines discrimination at the activation step with the probability that a mischarged tRNA escapes post-transfer editing.

```python
import math

R_KJ = 8.314e-3        # kJ mol^-1 K^-1
T = 310.15             # 37 degrees C in kelvin
RT = R_KJ * T

# Illustrative specificity constants (kcat/KM, M^-1 s^-1) for amino acid activation
cognate = 1.0e6
near_cognate = 5.0e3

# Illustrative rate constants (s^-1) for a mischarged aminoacyl-tRNA bound to the enzyme
k_release = 0.25       # dissociation of mischarged product (error escapes)
k_hydrolysis = 50.0    # post-transfer hydrolysis in the editing site

f_activation = near_cognate / cognate
ddg = RT * math.log(cognate / near_cognate)
p_escape = k_release / (k_release + k_hydrolysis)
f_total = f_activation * p_escape

print(f"RT = {RT:.3f} kJ/mol at {T} K")
print(f"Activation discrimination: 1 in {round(1 / f_activation)} (DDG = {ddg:.2f} kJ/mol)")
print(f"Editing escape probability: {p_escape:.3e} (1 in {round(1 / p_escape)})")
print(f"Combined error frequency: {f_total:.3e} (1 in {round(1 / f_total):,})")
```

**Output**



```
RT = 2.579 kJ/mol at 310.15 K
Activation discrimination: 1 in 200 (DDG = 13.66 kJ/mol)
Editing escape probability: 4.975e-03 (1 in 201)
Combined error frequency: 2.488e-05 (1 in 40,200)
```

The two stages multiply, so a modest 200-fold selectivity at each stage yields a roughly 40,000-fold overall improvement. Real enzymes have more complex branching kinetics (competing pre- and post-transfer routes, tRNA-dependent steps), and the constants vary by enzyme and conditions.

### Disease and Therapeutic Relevance

| Area | Examples |
| --- | --- |
| Inherited neuropathy | Dominant mutations in GARS1, YARS1, AARS1, HARS1, and WARS1 cause Charcot–Marie–Tooth disease subtypes |
| Mitochondrial and recessive disorders | Mutations in mitochondrial aaRS genes (for example, DARS2 causing leukoencephalopathy with brainstem and spinal cord involvement and lactate elevation) cause diverse tissue-specific disease |
| Autoimmunity | Autoantibodies against aaRSs (anti-Jo-1 against HisRS, anti-PL-7 against ThrRS, anti-PL-12 against AlaRS) define the anti-synthetase syndrome |
| Antibacterial | **Mupirocin** inhibits bacterial IleRS by mimicking isoleucyl adenylate (topical use) |
| Antifungal | **Tavaborole** inhibits fungal LeuRS by trapping tRNA^Leu^ in the editing site through a boron adduct with the 3′ terminal adenosine |
| Antiparasitic and other | **Halofuginone** (ProRS), **borrelidin** (ThrRS), and **cladosporin** (Plasmodium LysRS) are studied as inhibitors |

Why mutations in these ubiquitous enzymes cause tissue-restricted disease remains incompletely understood. Hypotheses include loss of aminoacylation, toxic gain of function, and disruption of moonlighting activities. [Inference]

### Genetic Code Expansion

Orthogonal aaRS/tRNA pairs allow cells to incorporate non-canonical amino acids (ncAAs):

1. Choose a synthetase/tRNA pair from a distant organism that does not cross-react with the host's aaRSs or tRNAs. Examples are the *Methanocaldococcus jannaschii* TyrRS/tRNA^Tyr^ pair in *E. coli* and the *Methanosarcina* PylRS/tRNA^Pyl^ pair in bacteria and eukaryotic cells.
2. Change the tRNA anticodon to read a blank codon, most commonly the UAG (amber) stop codon.
3. Evolve the aaRS active site by library mutagenesis and alternating positive and negative selections, so that it charges the ncAA onto the orthogonal tRNA and ignores the 20 canonical amino acids.
4. Supply the ncAA in the medium. Ribosomes then incorporate it at the reassigned codon.

The relaxed substrate specificity of PylRS makes it especially popular for incorporating a wide range of ncAAs.

### Common Misconceptions

- **The ribosome does not proofread amino acid identity.** Errors made by an aaRS persist unless an aaRS editing step catches them.
- **There is not always exactly one aaRS gene per amino acid in every organism.** Some lack GlnRS, AsnRS, or CysRS and use indirect pathways, and eukaryotes have separate organellar sets.
- **Class I and Class II are not subfamilies of a single fold.** They are structurally unrelated.
- **Editing is not universal.** Only enzymes facing close amino acid competitors have dedicated editing activity.
- **aaRSs are not purely housekeeping enzymes.** Many have signaling, regulatory, and immune-related functions.

**Conclusion**

Aminoacyl-tRNA synthetases implement the second genetic code. Through a two-step ATP-dependent reaction, each enzyme attaches the correct amino acid to the 3′ end of its cognate tRNA, using identity elements in the tRNA and a selective amino acid pocket. The two structural classes use different folds, ATP conformations, and tRNA approach modes but converge on the same chemistry. Double-sieve editing and trans-editing factors reduce misacylation errors by orders of magnitude, and indirect pathways extend charging to amidated and selenylated residues. Beyond translation, aaRSs participate in stress sensing and signaling, are targets of clinically used antibiotics, and underpin genetic code expansion technology.

**Related Topics**

- Transfer RNA structure and identity elements
- Elongation factor EF-Tu/eEF1A and aminoacyl-tRNA delivery
- Ribosomal decoding and codon–anticodon recognition
- Wobble pairing and tRNA modifications
- Translation initiation and formylmethionyl-tRNA
- Selenocysteine and pyrrolysine incorporation
- Integrated stress response and GCN2 signaling
- Stringent response and (p)ppGpp
- Antibiotic and antiparasitic inhibitors of translation
- Orthogonal translation systems and noncanonical amino acids
- Mitochondrial translation and mitochondrial aaRS disorders