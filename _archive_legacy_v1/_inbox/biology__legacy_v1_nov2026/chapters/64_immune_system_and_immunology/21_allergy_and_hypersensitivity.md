## Allergy and Hypersensitivity


### Overview

**Hypersensitivity** refers to exaggerated or inappropriate immune responses that cause tissue damage or disease on exposure to an antigen. **Allergy** is the subset of hypersensitivity in which the immune response targets typically harmless environmental antigens (allergens), most often through IgE-mediated mechanisms. Hypersensitivity reactions use the same effector machinery as protective immunity (antibodies, complement, T cells, mast cells, eosinophils), but the response is directed at the wrong target or is disproportionate in magnitude.

| Term | Definition |
| --- | --- |
| **Allergen** | An antigen that triggers an allergic (usually IgE-mediated) response |
| **Atopy** | A genetic predisposition to produce IgE against common environmental allergens, often associated with allergic rhinitis, asthma, and atopic dermatitis |
| **Sensitization** | The first phase, in which allergen-specific IgE is produced and binds to mast cells and basophils, without clinical reaction |
| **Elicitation (effector) phase** | Re-exposure of a sensitized individual, causing cross-linking of IgE and mediator release |
| **Anaphylaxis** | A severe, systemic, potentially life-threatening hypersensitivity reaction |
| **Intolerance** | Adverse reaction to a substance that does not involve an immunological mechanism (e.g., lactose intolerance) |
| **Immunological tolerance** | Specific unresponsiveness to an antigen; its failure toward harmless antigens underlies allergy |

**Key Points**

- Allergic sensitization requires a **Th2-skewed** response, with IL-4 and IL-13 driving B cell class switching to IgE.
- The high-affinity IgE receptor **FcεRI** on mast cells and basophils makes these cells long-term effectors "armed" by allergen-specific IgE.
- Hypersensitivity is classically divided into **four types (I–IV)** by effector mechanism, and many diseases involve more than one type.
- Management combines **avoidance**, **symptom control**, **immunomodulation** (allergen immunotherapy, biologics), and, for anaphylaxis, **prompt epinephrine**.
- The prevalence of allergic disease has risen in many regions over recent decades, and the causes are multifactorial and not fully resolved.

### The Gell and Coombs Classification

| Type | Name | Effector mechanism | Onset | Examples |
| --- | --- | --- | --- | --- |
| **I** | Immediate (IgE-mediated) | Allergen cross-links IgE on mast cells and basophils, releasing preformed and newly synthesized mediators | Minutes (early phase), 4–8 hours (late phase) | Allergic rhinitis, allergic asthma, food allergy, anaphylaxis, urticaria |
| **II** | Antibody-mediated cytotoxic | IgG or IgM against cell-surface or matrix antigens; complement, phagocytosis, ADCC, or receptor modulation | Minutes to hours | Hemolytic transfusion reaction, drug-induced hemolytic anemia, immune thrombocytopenia, Goodpasture syndrome, Rh incompatibility |
| **III** | Immune complex-mediated | Soluble antigen–antibody complexes deposit in tissues, activating complement and Fc receptors | Hours to days (e.g., 4–10 days for serum sickness) | Serum sickness, Arthus reaction, post-streptococcal glomerulonephritis, hypersensitivity pneumonitis (partly) |
| **IV** | Delayed-type (T cell-mediated) | Antigen-specific Th1, Th2, Th17, or CD8⁺ T cells act through cytokines or cytotoxicity | 24–72 hours or longer | Contact dermatitis, tuberculin reaction, drug rash with eosinophilia, Stevens–Johnson syndrome and toxic epidermal necrolysis (cytotoxic) |

The scheme is a simplification. Many clinical conditions (asthma, atopic dermatitis, celiac disease, drug reactions) involve overlapping mechanisms. Type IV is often subdivided (IVa–IVd) by the dominant T cell and effector pathway (Th1 and macrophages, Th2 and eosinophils, CD8⁺ cytotoxic cells, and neutrophil-recruiting T cells).

```mermaid
flowchart TD
    A["Exposure to antigen"] --> B{"Dominant effector arm"}
    B --> C["Type I: IgE on mast cells and basophils"]
    B --> D["Type II: IgG or IgM against cell-bound antigen"]
    B --> E["Type III: soluble immune complexes"]
    B --> F["Type IV: antigen-specific T cells"]
    C --> C1["Histamine, leukotrienes, prostaglandins, cytokines"]
    D --> D1["Complement lysis, opsonization, ADCC, receptor effects"]
    E --> E1["Complement and FcR activation, neutrophil recruitment, vasculitis"]
    F --> F1["Cytokines, macrophage activation, cytotoxicity"]
    C1 --> G["Rhinitis, asthma, urticaria, anaphylaxis"]
    D1 --> H["Cytopenias, transfusion reactions, receptor disease"]
    E1 --> I["Serum sickness, Arthus reaction, glomerulonephritis"]
    F1 --> J["Contact dermatitis, tuberculin reaction, severe cutaneous reactions"]
```

### Type I Hypersensitivity (IgE-Mediated)

#### Allergens

Allergens are mostly proteins (occasionally glycans or haptens bound to proteins) that are soluble, stable, abundant, and delivered at low doses across mucosal surfaces. Many have enzymatic activity or lipid-binding properties that interact with innate pathways.

| Source | Examples of allergens |
| --- | --- |
| **Inhalant** | House dust mite (Der p 1 cysteine protease, Der p 2), grass pollens (Phl p 1, Phl p 5), tree pollens (Bet v 1 in birch), weed pollens (Amb a 1 in ragweed), cat dander (Fel d 1), fungal spores (*Alternaria*, *Aspergillus*), cockroach |
| **Food** | Peanut (Ara h 1, 2, 3, 6), tree nuts, cow's milk (caseins, β-lactoglobulin), hen's egg (ovomucoid, ovalbumin), wheat, soy, fish (parvalbumin), shellfish (tropomyosin), sesame |
| **Venom** | Honeybee (phospholipase A2, Api m 1), wasp and hornet (phospholipase A1, antigen 5), fire ants |
| **Drugs** | β-lactam antibiotics (hapten formation), neuromuscular blockers, others |
| **Other** | Latex (Hev b proteins), animal proteins, occupational allergens, some vaccine components (rare) |

**Cross-reactivity** occurs when IgE recognizes similar epitopes on related proteins. Examples include **pollen–food allergy syndrome** (oral allergy syndrome, where birch-pollen-sensitized individuals react to apple or hazelnut through Bet v 1 homologs, usually with mild oral symptoms), latex–fruit syndrome, and shellfish tropomyosin cross-reactivity with house dust mite and cockroach.

#### Sensitization Phase

1. **Allergen entry and uptake.** Allergen crosses a barrier (respiratory epithelium, gut, or inflamed or disrupted skin) and is captured by dendritic cells (DCs).
2. **Epithelial alarmins.** Barrier cells release **TSLP, IL-25, and IL-33** in response to proteases, damage, or microbial products. These cytokines condition DCs and activate type 2 innate lymphoid cells (ILC2s), which produce IL-5 and IL-13.
3. **Th2 priming.** DCs migrate to the lymph node and present peptide on MHC II. Low-dose antigen, particular costimulatory patterns (e.g., OX40L), and the cytokine environment favor naive CD4⁺ T cells differentiating into **Th2** cells (master regulator GATA3, signaling through IL-4 and STAT6).
4. **Tfh and IgE class switching.** T follicular helper cells (including the IL-4-producing Tfh13 subset reported in IgE responses) provide IL-4 and CD40L to allergen-specific B cells. IL-4 and IL-13 induce class switch recombination to **ε heavy chain**. Memory IgE B cells and IgE plasma cells are generated, and IgE can arise through a sequential switch from IgG1 in some pathways.
5. **Arming of effector cells.** Secreted IgE binds FcεRI on mast cells and basophils (high affinity, with a very long residency time on tissue mast cells, measured in weeks or longer) and low-affinity **FcεRII (CD23)** on B cells and other cells.

```mermaid
flowchart TD
    A["Allergen crosses epithelial barrier"] --> B["Epithelial alarmins: TSLP, IL-25, IL-33"]
    B --> C["DC conditioning and ILC2 activation"]
    C --> D["Naive CD4+ T cell priming"]
    D --> E["Th2 cell: IL-4, IL-5, IL-13"]
    E --> F["Allergen-specific B cell"]
    F --> G["Class switch recombination to IgE (IL-4/IL-13, CD40L)"]
    G --> H["IgE binds FcεRI on mast cells and basophils"]
    H --> I["Sensitized individual"]
```

#### Effector Phase: Mast Cell and Basophil Activation

On re-exposure, multivalent allergen **cross-links** FcεRI-bound IgE. Aggregation of FcεRI initiates a signaling cascade:

1. Lyn kinase phosphorylates ITAMs on the FcεRI β and γ chains.
2. Syk is recruited and activated.
3. LAT and other adaptors assemble a signalosome, activating PLC-γ, PI3K, and Ras–MAPK pathways.
4. IP₃ triggers calcium release from the endoplasmic reticulum, followed by store-operated calcium entry.
5. Calcium and PKC drive **degranulation** (SNARE-mediated fusion), **lipid mediator synthesis** (via cytosolic phospholipase A₂), and **cytokine gene transcription** (NFAT, NF-κB).

| Mediator class | Examples | Effects |
| --- | --- | --- |
| **Preformed (granule)** | Histamine, tryptase, chymase, carboxypeptidase A3, heparin, TNF (stored), proteoglycans | Vasodilation, increased vascular permeability, smooth muscle contraction, mucus secretion, itch, tissue remodeling |
| **Newly synthesized lipids** | Leukotrienes C₄, D₄, E₄ (cysteinyl leukotrienes), prostaglandin D₂, platelet-activating factor | Bronchoconstriction, vascular leakage, eosinophil recruitment, mucus secretion |
| **Cytokines and chemokines** | IL-4, IL-5, IL-13, TNF, IL-6, CCL2, CCL3, GM-CSF | Recruitment and activation of Th2 cells, eosinophils, basophils, and other leukocytes; late-phase reaction |

**Histamine** acts through H1 to H4 receptors. H1 mediates vasodilation, increased permeability, itch, bronchial smooth muscle contraction, and sensory nerve activation. H2 contributes to gastric acid secretion and some vascular effects. Antihistamines in routine use block H1 receptors (second-generation agents are less sedating).

**Tryptase** is a mast cell-specific protease. Serum tryptase measured during or shortly after a suspected anaphylactic episode, compared with the individual's baseline, supports a diagnosis of mast cell activation. A commonly used guideline for significant elevation is:

$$\text{Tryptase}_{\text{acute}} > 1.2 \times \text{Tryptase}_{\text{baseline}} + 2 \ \mu\text{g/L}$$

**Example**

```python
def tryptase_significant(acute, baseline):
    threshold = 1.2 * baseline + 2
    return acute, threshold, acute > threshold

acute, thr, flag = tryptase_significant(acute=14.0, baseline=5.0)
print(f"Acute tryptase: {acute} ug/L")
print(f"Threshold: {thr:.1f} ug/L")
print(f"Consistent with mast cell activation: {flag}")
```

**Output**



```
Acute tryptase: 14.0 ug/L
Threshold: 8.0 ug/L
Consistent with mast cell activation: True
```

The rule is a clinical guideline whose performance varies by context, and a normal tryptase does not exclude anaphylaxis (it is often normal in food-triggered reactions).

#### Early and Late Phase Reactions

| Phase | Timing | Mediators and cells | Features |
| --- | --- | --- | --- |
| **Early (immediate)** | Minutes after exposure | Histamine, tryptase, leukotrienes, prostaglandins | Wheal and flare, sneezing, rhinorrhea, bronchospasm |
| **Late** | About 2–8 hours after, peaking around 6–12 hours | Th2 cells, eosinophils, basophils, neutrophils, cytokines | Sustained congestion, swelling, and airway inflammation; contributes to chronic disease |

#### Other Cells in Allergic Inflammation

- **Eosinophils** release major basic protein, eosinophil cationic protein, and eosinophil peroxidase, causing epithelial damage and promoting remodeling. IL-5 drives their differentiation, survival, and tissue recruitment.
- **Basophils** circulate with FcεRI and release histamine, IL-4, and IL-13. They contribute to Th2 amplification and to late-phase responses.
- **ILC2 cells** respond to alarmins with rapid IL-5 and IL-13 production, independently of antigen.
- **Th2 cells** (and Th2 memory/pathogenic effector subsets, including IL-5⁺ "Th2A" or "peTh2" cells) sustain chronic allergic inflammation.
- **Sensory neurons** interact with mast cells and ILC2s, contributing to itch, cough, and neurogenic inflammation.
- **Regulatory cells** (Tregs, Bregs, IL-10-producing cells) normally maintain tolerance, and their function is reduced in allergic individuals in many studies.

#### IgE Levels and Kinetics

Total serum IgE is the least abundant immunoglobulin in serum (on the order of nanograms to micrograms per mL, with typical adult reference ranges often cited below approximately 100 kU/L; values differ by age, region, and laboratory), but tissue-bound IgE on mast cells is amplified by high receptor affinity (dissociation constant on the order of $10^{-10}$ M). Because FcεRI expression is itself upregulated by IgE, high IgE levels increase receptor density and effector sensitivity. The monoclonal antibody **omalizumab** binds free IgE and reduces FcεRI expression.

### Clinical Manifestations of Type I Hypersensitivity

#### Allergic Rhinitis and Conjunctivitis

- Symptoms: sneezing, itching, rhinorrhea, nasal obstruction, ocular itch and tearing
- Classified as seasonal (pollens), perennial (house dust mite, animal dander, mold), or episodic
- Associated with asthma through the "united airway" concept
- Treatment: allergen avoidance, intranasal corticosteroids, second-generation oral antihistamines, intranasal antihistamines, leukotriene receptor antagonists (limited preference due to safety warnings regarding neuropsychiatric events), allergen immunotherapy

#### Allergic Asthma

- Features: reversible airflow limitation, airway hyperresponsiveness, eosinophilic or Th2-high inflammation (a subset of asthma endotypes)
- Airway remodeling includes epithelial damage, goblet cell hyperplasia, subepithelial fibrosis, and smooth muscle hypertrophy
- Diagnosis uses spirometry (a bronchodilator response of at least 12% and 200 mL increase in FEV₁ is commonly used) and tests such as FeNO
- Treatment: inhaled corticosteroids, long-acting bronchodilators, and short-acting rescue β₂-agonists; biologics for severe type 2 asthma (anti-IgE, anti-IL-5, anti-IL-5Rα, anti-IL-4Rα, and anti-TSLP)

#### Atopic Dermatitis

- A chronic, relapsing, pruritic inflammatory skin disease combining **skin barrier dysfunction** (e.g., loss-of-function mutations in **filaggrin**, *FLG*), type 2 inflammation, and microbial dysbiosis (*Staphylococcus aureus* colonization)
- Often begins in infancy and is part of the **atopic march** (the observed progression in some children from atopic dermatitis to food allergy, allergic rhinitis, and asthma; the sequence and causal links are debated)
- Treatment: emollients, topical corticosteroids and calcineurin inhibitors, topical PDE4 and JAK inhibitors, systemic dupilumab, tralokinumab, lebrikizumab, JAK inhibitors for selected patients

#### Urticaria and Angioedema

- **Urticaria:** transient wheals with itching, driven by mast cell degranulation (histamine) in the superficial dermis. Chronic spontaneous urticaria involves IgE or IgG autoantibodies (to IgE or FcεRI) and autoallergic mechanisms in many patients
- **Angioedema:** deeper swelling of dermis and subcutaneous or submucosal tissue. It is either histaminergic (with urticaria, responding to antihistamines and epinephrine) or **bradykinin-mediated** (hereditary angioedema due to C1 inhibitor deficiency or dysfunction, acquired C1 inhibitor deficiency, or ACE inhibitor-related), which does not respond to antihistamines, corticosteroids, or standard epinephrine regimens and requires specific therapies (C1 inhibitor concentrate, icatibant, ecallantide, lanadelumab, berotralstat, and others)
- Treatment of chronic urticaria includes second-generation antihistamines (often up-dosed), omalizumab, and cyclosporine in refractory cases; dupilumab and BTK inhibitors have shown efficacy in trials

#### Food Allergy

| Aspect | Details |
| --- | --- |
| **IgE-mediated reactions** | Hives, angioedema, vomiting, wheeze, hypotension, anaphylaxis, typically within minutes to 2 hours of ingestion |
| **Non-IgE-mediated disorders** | Food protein-induced enterocolitis syndrome (FPIES), food protein-induced allergic proctocolitis, celiac disease (autoimmune, a separate mechanism) |
| **Mixed** | Eosinophilic esophagitis (EoE), a Th2-driven chronic inflammatory disease of the esophagus, with food antigens as drivers |
| **Common allergens (varies by region)** | Cow's milk, egg, peanut, tree nuts, wheat, soy, fish, shellfish, sesame |
| **Natural history** | Cow's milk and egg allergy often resolve in childhood; peanut, tree nut, and seafood allergies often persist |
| **Prevention evidence** | Trials (e.g., LEAP for peanut) showed that early introduction of peanut in high-risk infants reduced peanut allergy; guidelines have shifted accordingly, though individual advice should come from clinicians |
| **Management** | Strict avoidance, readiness to treat accidental reactions (epinephrine auto-injector), oral immunotherapy for selected patients (e.g., standardized peanut protein product), omalizumab approved for reducing reactions after accidental exposure in some jurisdictions |

#### Venom and Drug Allergy

- **Venom allergy:** systemic reactions to Hymenoptera stings can be severe. Venom immunotherapy (VIT) is highly effective (commonly cited protection rates exceeding 90% in honeybee and wasp allergic patients with systemic reactions) and is typically given for 3–5 years
- **Drug allergy:** a minority of reported "drug allergies" are confirmed on evaluation. For example, a substantial proportion of patients labeled penicillin-allergic tolerate penicillin on testing. Reactions may be IgE-mediated (type I), delayed T cell-mediated (type IV), or non-immunological (pseudoallergy, direct mast cell activation such as via MRGPRX2 for some drugs)

#### Anaphylaxis

**Anaphylaxis** is a serious, rapid-onset, systemic hypersensitivity reaction. It is most commonly IgE-mediated but can occur through other immunological pathways or non-immunological mast cell activation (**anaphylactoid** reaction is the older term).

| Aspect | Details |
| --- | --- |
| **Common triggers** | Foods (leading trigger in children), venoms, drugs (antibiotics, NSAIDs, perioperative agents), latex, exercise (sometimes with a food cofactor), idiopathic |
| **Clinical criteria** | Acute onset of skin or mucosal involvement with respiratory compromise or reduced blood pressure; or two or more organ systems involved after a likely allergen exposure; or hypotension after exposure to a known allergen (consensus criteria such as those from NIAID/FAAN are widely used) |
| **Features** | Urticaria, flushing, angioedema, stridor, wheeze, abdominal pain, vomiting, diarrhea, hypotension, tachycardia, collapse |
| **Biphasic reaction** | Recurrence of symptoms after apparent resolution, without further exposure (reported in a minority, roughly 5% in many series, with substantial uncertainty) |
| **Cofactors** | Exercise, alcohol, NSAIDs, infection, menstruation, and uncontrolled asthma can lower the threshold or increase severity |

**Epinephrine** (adrenaline) is the first-line treatment and should be given promptly (intramuscular, anterolateral thigh). It acts through α₁ (vasoconstriction, reducing edema), β₁ (increased cardiac output), and β₂ (bronchodilation, reduced mediator release). Delay in epinephrine is associated with worse outcomes. Adjunctive measures (airway management, positioning, intravenous fluids, oxygen, bronchodilators, antihistamines, and corticosteroids) are secondary and do not replace epinephrine. This summary is educational, and emergency management should follow current local clinical guidelines.

### Type II Hypersensitivity

Antibodies (IgG, IgM) bind antigens on cell surfaces or extracellular matrix, causing damage through several mechanisms:

| Mechanism | Description | Examples |
| --- | --- | --- |
| **Complement-mediated lysis** | Classical pathway activation and membrane attack complex | ABO-incompatible transfusion reaction, autoimmune hemolytic anemia (warm IgG, cold IgM) |
| **Opsonization and phagocytosis** | Antibody and C3b coat target cells, promoting clearance by macrophages (spleen, liver) | Immune thrombocytopenia, drug-induced hemolytic anemia |
| **Antibody-dependent cellular cytotoxicity (ADCC)** | NK cells (and others) kill antibody-coated targets via FcγRIII | Some antibody-mediated graft rejection and autoimmune conditions |
| **Inflammation at tissue sites** | Fc receptor and complement activation recruits neutrophils | Goodpasture syndrome (anti-α3(IV) collagen NC1 domain), pemphigus (together with acantholysis) |
| **Receptor modulation** | Stimulating or blocking antibodies change cell function without cell destruction | Graves disease (stimulating anti-TSHR), myasthenia gravis (anti-AChR) |

**Hemolytic disease of the fetus and newborn (HDFN):** maternal IgG against fetal red cell antigens (classically RhD in an RhD-negative mother sensitized by an RhD-positive fetus) crosses the placenta and causes fetal hemolysis. **Anti-D immunoglobulin** prophylaxis given to RhD-negative mothers prevents sensitization.

**Drug-induced type II reactions:** drugs act as haptens or alter membrane proteins (e.g., penicillin-induced hemolytic anemia, heparin-induced thrombocytopenia (HIT) through antibodies against platelet factor 4–heparin complexes causing platelet activation and thrombosis).

### Type III Hypersensitivity

Soluble antigen–antibody complexes form in circulation or locally and deposit in tissues (e.g., blood vessel walls, glomeruli, joints), where they activate complement (C3a, C5a anaphylatoxins) and engage Fc receptors on neutrophils and macrophages, producing inflammation.

| Factor | Role |
| --- | --- |
| **Antigen-to-antibody ratio** | Immune complexes of intermediate size at slight antigen excess tend to be pathogenic and poorly cleared; very large complexes are cleared by the mononuclear phagocyte system |
| **Vascular permeability and hemodynamics** | Sites of high pressure and filtration (glomeruli, joints, skin vessels) are prone to deposition |
| **Complement deficiency** | Early classical pathway deficiencies (C1q, C2, C4) impair clearance and are associated with lupus-like disease |
| **Fc receptor polymorphisms** | Influence severity of complex-mediated disease |

| Condition | Description |
| --- | --- |
| **Serum sickness** | Follows administration of foreign proteins (antivenom, antithymocyte globulin) or drugs. Symptoms (fever, rash, arthralgia, lymphadenopathy, proteinuria) appear around 1 to 2 weeks after exposure, as antibody formation coincides with persisting antigen |
| **Arthus reaction** | Local inflammation, edema, and hemorrhage after antigen injection in a previously sensitized individual with high IgG levels, peaking at 4–10 hours |
| **Post-infectious glomerulonephritis** | Immune complex deposition after streptococcal infection |
| **Hypersensitivity pneumonitis (extrinsic allergic alveolitis)** | Inhalation of organic dusts (e.g., farmer's lung from thermophilic actinomycetes, bird fancier's lung); involves immune complexes and T cell-mediated granulomatous inflammation (type III and IV features) |
| **Systemic lupus erythematosus** | An autoimmune disease with immune complex-mediated damage |

### Type IV Hypersensitivity

Type IV reactions are mediated by antigen-specific T cells rather than antibodies, and they typically take 24 to 72 hours or longer to develop.

| Subtype | Effector cells and cytokines | Features | Examples |
| --- | --- | --- | --- |
| **IVa** | Th1 cells, IFN-γ, macrophages | Macrophage activation, granuloma formation | Tuberculin skin test, granulomatous disease, contact dermatitis (partly) |
| **IVb** | Th2 cells, IL-4, IL-5, IL-13, eosinophils | Eosinophilic inflammation | Drug reaction with eosinophilia and systemic symptoms (DRESS), chronic asthma, atopic dermatitis (chronic phase) |
| **IVc** | Cytotoxic CD8⁺ T cells (and some CD4⁺), perforin, granzyme B, FasL | Direct cell killing | Stevens–Johnson syndrome/toxic epidermal necrolysis (SJS/TEN), allergic contact dermatitis (CD8⁺ role), fixed drug eruption |
| **IVd** | T cells with IL-8 (CXCL8), GM-CSF; neutrophil recruitment | Sterile neutrophilic inflammation | Acute generalized exanthematous pustulosis (AGEP) |

#### Allergic Contact Dermatitis

Small reactive molecules (**haptens**, e.g., nickel, urushiol from poison ivy, fragrances, rubber chemicals, hair dye components such as p-phenylenediamine) penetrate skin and covalently modify self proteins. Langerhans cells and dermal DCs present the modified peptides to T cells in the lymph node (sensitization, typically 10–14 days). On re-exposure, effector and memory T cells infiltrate the skin, producing eczematous lesions 24–72 hours later. Diagnosis uses **patch testing**, and management is avoidance of the hapten and topical therapy.

#### Tuberculin Reaction

Intradermal injection of purified protein derivative (PPD) in a person previously sensitized to mycobacterial antigens leads to induration at 48–72 hours, mediated by memory CD4⁺ T cells and macrophages. The test indicates T cell sensitization and does not distinguish latent infection from disease or from BCG vaccination effects, and **interferon-γ release assays (IGRAs)** can offer greater specificity in BCG-vaccinated individuals.

#### Severe Cutaneous Adverse Reactions (SCAR)

| Condition | Typical latency | Features | Notable HLA associations |
| --- | --- | --- | --- |
| **SJS/TEN** | 4–28 days | Mucocutaneous blistering and epidermal detachment (body surface area below 10% for SJS, above 30% for TEN) | HLA-B*15:02 with carbamazepine (in many Asian populations); HLA-B*58:01 with allopurinol |
| **DRESS** | 2–8 weeks | Fever, rash, eosinophilia, organ involvement, viral reactivation (HHV-6) | HLA-B*58:01 (allopurinol), others |
| **AGEP** | Days | Acute sterile pustules, fever, neutrophilia | Various |
| **Abacavir hypersensitivity** | Weeks | Multisystem hypersensitivity | HLA-B*57:01 (screening before use is standard practice) |

HLA screening before starting certain drugs reduces risk in the relevant populations, and the pre-test approach follows local regulatory guidance.

### Genetic and Environmental Determinants of Allergy

#### Genetic Factors

| Gene or locus | Role |
| --- | --- |
| *FLG* (filaggrin) | Skin barrier; loss-of-function variants raise atopic dermatitis risk and subsequent allergic disease risk |
| *IL4*, *IL13*, *IL4R* | Type 2 cytokine signaling |
| *IL33* and *IL1RL1* (ST2), *TSLP* | Epithelial alarmin pathway and asthma risk |
| *ORMDL3/GSDMB* (17q21) | Childhood-onset asthma |
| HLA class II | Allergen- and disease-specific associations |
| *CD14*, *TLR* genes | Innate sensing and response to microbial exposure |

Twin studies and GWAS show substantial heritability for atopic traits, and a parental history of atopy raises a child's risk. Genetic variants have modest effects individually.

#### Environmental and Lifestyle Factors

| Factor | Proposed effect |
| --- | --- |
| **Hygiene hypothesis and "old friends" concept** | Reduced early-life exposure to microbes and helminths impairs immune regulation (Treg and IL-10 pathways) and favors allergic disease; supporting evidence includes lower allergy rates in children raised on farms |
| **Microbiome** | Early-life gut and skin microbiota composition, antibiotic exposure, and delivery mode are associated with allergy risk (association, causality still being investigated) |
| **Dual-allergen-exposure hypothesis** | Early skin exposure to food allergens through a disrupted barrier promotes sensitization, whereas early oral exposure promotes tolerance |
| **Diet** | Associations with vitamin D, fatty acids, and diversity of diet are inconsistent |
| **Air pollution and tobacco smoke** | Worsen asthma and may promote sensitization |
| **Climate change** | Longer pollen seasons and higher pollen counts in several regions |
| **Obesity** | Associated with asthma risk and severity |
| **Urbanization** | Associated with higher prevalence in many regions |

[Inference] The relative contribution of each factor varies by individual and population, and the rise in allergic disease likely reflects interacting influences and not a single cause.

### Diagnosis of Allergy

#### Approach

Diagnosis rests on a detailed **clinical history** (timing, reproducibility, symptoms, route and dose of exposure, cofactors), followed by tests that demonstrate **sensitization**, and where needed, **challenge testing** to confirm clinical reactivity. Sensitization alone (a positive test) does not prove clinical allergy, since many sensitized individuals tolerate the allergen.

| Test | Principle | Notes |
| --- | --- | --- |
| **Skin prick test (SPT)** | Allergen introduced into the epidermis; wheal and flare measured at about 15–20 minutes | Fast and sensitive. A wheal at least 3 mm larger than the negative control is commonly used as positive; antihistamines must be withheld beforehand |
| **Intradermal test** | Small allergen volume injected intradermally | More sensitive and less specific than SPT; used for venom and drug testing (with higher systemic reaction risk) |
| **Serum specific IgE (sIgE)** | Immunoassay quantifying allergen-specific IgE | Useful when skin testing is not possible; reported in kU/L; correlates imperfectly with symptom severity |
| **Component-resolved diagnostics** | Measures IgE to individual allergen molecules | Distinguishes primary sensitization from cross-reactivity and predicts risk (e.g., Ara h 2 for peanut allergy; Bet v 1 versus profilins) |
| **Basophil activation test (BAT)** | Flow cytometric detection of CD63 or CD203c upregulation after allergen exposure | Functional test with good discrimination; limited availability |
| **Oral food challenge (OFC)** | Graded allergen ingestion under supervision | Reference standard for food allergy; double-blind, placebo-controlled version is the most rigorous |
| **Drug provocation test** | Graded drug challenge | Used to de-label unconfirmed drug allergy |
| **Patch test** | Allergen applied under occlusion for 48 hours with readings at 48 to 96 hours | Diagnoses allergic contact dermatitis (type IV) |
| **Spirometry, FeNO, bronchial challenge** | Airway function and inflammation | Asthma assessment |
| **Serum tryptase** | Mast cell mediator | Anaphylaxis and mast cell disorders |
| **Total IgE** | Screening for atopy or specific conditions (e.g., allergic bronchopulmonary aspergillosis) | Poor sensitivity and specificity for atopy overall |

#### Predictive Value and Prevalence

Because sensitization is common but clinical allergy is less so, the positive predictive value (PPV) of a test depends on the prevalence of true allergy in the tested population:

$$\text{PPV} = \frac{\text{Sensitivity} \times \text{Prevalence}}{\text{Sensitivity} \times \text{Prevalence} + (1 - \text{Specificity}) \times (1 - \text{Prevalence})}$$

**Example**

```python
def ppv(sens, spec, prev):
    tp = sens * prev
    fp = (1 - spec) * (1 - prev)
    return tp / (tp + fp)

sens, spec = 0.90, 0.60   # illustrative values for a sensitizing test against a food allergen

for prev in (0.02, 0.10, 0.30, 0.60):
    print(f"Prevalence {prev:>5.0%}: PPV = {ppv(sens, spec, prev):.2f}")
```

**Output**



```
Prevalence    2%: PPV = 0.04
Prevalence   10%: PPV = 0.20
Prevalence   30%: PPV = 0.49
Prevalence   60%: PPV = 0.82
```

The values are illustrative. They show why indiscriminate food allergy panels produce many false positives, and why testing should be guided by the history. Higher sIgE or larger wheal sizes increase the probability of true allergy for some foods (published decision points exist for cow's milk, egg, and peanut), but these cut-offs are population- and assay-specific.

### Management of Allergic Disease

#### General Principles

1. **Accurate diagnosis** (avoid unnecessary food or drug avoidance).
2. **Allergen avoidance** where feasible (dust mite encasements, pet exposure control, strict food avoidance with label reading, venom precautions).
3. **Pharmacotherapy** for symptom control.
4. **Allergen immunotherapy** or biologics for appropriate patients.
5. **Emergency preparedness** with a written action plan and epinephrine for those at risk of anaphylaxis.
6. **Education and follow-up.**

#### Pharmacological Agents

| Class | Examples | Mechanism | Typical use |
| --- | --- | --- | --- |
| **H1 antihistamines** | Cetirizine, loratadine, fexofenadine (second-generation); diphenhydramine (first-generation, more sedating) | Inverse agonists at H1 receptors | Rhinitis, urticaria, mild allergic reactions; not a substitute for epinephrine in anaphylaxis |
| **Intranasal corticosteroids** | Fluticasone, mometasone | Suppress local inflammation | First-line for persistent allergic rhinitis |
| **Inhaled corticosteroids** | Budesonide, fluticasone | Reduce airway inflammation | Asthma controller |
| **β₂-agonists** | Salbutamol/albuterol (short-acting), formoterol, salmeterol | Bronchodilation | Asthma relief and control (with ICS) |
| **Leukotriene receptor antagonists** | Montelukast | Block CysLT₁ receptor | Asthma and rhinitis (note safety communications on neuropsychiatric effects) |
| **Mast cell stabilizers** | Cromolyn | Inhibit degranulation | Limited use (ocular, nasal, GI) |
| **Systemic corticosteroids** | Prednisone | Broad anti-inflammatory | Severe exacerbations, short courses |
| **Epinephrine** | Auto-injectors, ampoules | α and β adrenergic agonist | First-line for anaphylaxis |
| **Calcineurin inhibitors, PDE4 and JAK inhibitors (topical)** | Tacrolimus, crisaborole, ruxolitinib cream | Reduce skin inflammation | Atopic dermatitis |

#### Biologic Therapies

| Target | Agent | Indications (varies by jurisdiction and age) |
| --- | --- | --- |
| **IgE** | Omalizumab | Allergic asthma, chronic spontaneous urticaria, nasal polyps, IgE-mediated food allergy (to reduce reaction risk after accidental exposure) |
| **IL-5** | Mepolizumab, reslizumab | Severe eosinophilic asthma, EGPA, hypereosinophilic syndrome, nasal polyps |
| **IL-5Rα** | Benralizumab | Severe eosinophilic asthma |
| **IL-4Rα** | Dupilumab | Atopic dermatitis, asthma, chronic rhinosinusitis with nasal polyps, eosinophilic esophagitis, prurigo nodularis, others |
| **IL-13** | Tralokinumab, lebrikizumab | Atopic dermatitis |
| **TSLP** | Tezepelumab | Severe asthma (phenotype-independent) |
| **JAK pathway** | Upadacitinib, abrocitinib, baricitinib | Atopic dermatitis and other conditions (with safety monitoring) |
| **C1 esterase and kallikrein pathway** | Lanadelumab, C1-INH concentrates | Hereditary angioedema prophylaxis |

#### Allergen Immunotherapy (AIT)

AIT is the only disease-modifying treatment for IgE-mediated allergy. Repeated administration of increasing doses of allergen (subcutaneous, SCIT; or sublingual, SLIT; oral for foods, OIT; epicutaneous) induces tolerance-associated changes.

| Mechanism | Details |
| --- | --- |
| **Desensitization of effector cells** | Early reduction in mast cell and basophil reactivity |
| **Regulatory cells** | Increases in allergen-specific Tregs and IL-10-producing Bregs |
| **Shift in T cell phenotype** | Th2 deviation toward Th1 or regulatory responses; reduction in Th2A cells |
| **Antibody changes** | Rise in allergen-specific **IgG4** and IgG1 ("blocking" antibodies that compete with IgE and inhibit facilitated antigen presentation); initial rise in IgE followed by gradual decline |
| **Tissue changes** | Reduced eosinophil and mast cell recruitment |

| Form | Typical features and cautions |
| --- | --- |
| **SCIT** | Injections in a clinic, build-up then maintenance for 3 to 5 years; risk of systemic reactions requires monitoring; effective for pollen, dust mite, venom, and animal dander |
| **SLIT** | Tablets or drops placed under the tongue at home after initial supervised dose; generally better safety profile; approved tablets exist for grass, ragweed, tree pollen, and dust mite |
| **OIT (food)** | Gradual dose escalation of food protein; can raise the reaction threshold ("desensitization") but not reliably produce permanent tolerance when stopped (sustained unresponsiveness is variable); risk of adverse reactions, including eosinophilic esophagitis in some patients |
| **Epicutaneous immunotherapy** | Skin patch delivery (investigated and approved in some jurisdictions for peanut) |
| **Venom immunotherapy** | Highly effective for preventing systemic sting reactions |

Immunotherapy should be provided by trained clinicians in settings equipped to manage anaphylaxis.

### Pseudoallergy and Related Conditions

| Condition | Mechanism | Notes |
| --- | --- | --- |
| **Direct mast cell activation (non-IgE)** | MRGPRX2 receptor activation by certain drugs (e.g., neuromuscular blockers, fluoroquinolones, opioids) | Can mimic IgE-mediated reactions, often on first exposure |
| **Aspirin-exacerbated respiratory disease (AERD)** | NSAID COX-1 inhibition shifts arachidonic acid metabolism toward leukotrienes in patients with asthma and nasal polyps | Not IgE-mediated; desensitization and leukotriene modifiers can help |
| **Radiocontrast reactions** | Combination of non-IgE and IgE mechanisms | Premedication strategies in selected cases |
| **Mastocytosis and mast cell activation syndrome** | Clonal mast cell proliferation (often *KIT* D816V) or episodic mast cell mediator release | Elevated baseline tryptase suggests mast cell disease; increased risk of severe reactions to venom |
| **Alpha-gal syndrome** | IgE against galactose-α-1,3-galactose after tick (e.g., lone star tick) bites; delayed reactions (3–6 hours) after mammalian meat | Notable example of a carbohydrate allergen with delayed presentation |
| **Food intolerances** | Non-immunological (e.g., lactose intolerance enzyme deficiency, histamine intolerance claims, FODMAP sensitivity) | Distinguish from allergy to avoid unnecessary restrictions |

### Experimental Models and Research Methods

| Method or model | Application |
| --- | --- |
| **Passive cutaneous anaphylaxis (PCA)** | Test IgE-dependent mast cell activation in vivo |
| **Ovalbumin and house dust mite sensitization in mice** | Allergic airway inflammation models |
| **Peanut-sensitized mouse models** | Food allergy |
| **Mast cell-deficient mice (Kit-mutant and Kit-independent strains)** | Dissect mast cell contribution |
| **Bone marrow-derived mast cells and RBL-2H3 cells** | β-hexosaminidase release assays for degranulation |
| **Basophil activation test** | Human functional assays |
| **Allergen microarrays and epitope mapping** | Define IgE epitopes and component profiles |
| **Single-cell RNA-seq of Th2 and ILC2 cells** | Define pathogenic subsets |
| **Humanized mouse models and organoids** | Study human-specific pathways |
| **Clinical trials with oral challenges** | Determine thresholds and treatment outcomes |

Degranulation is often quantified by measuring the percentage release of an enzyme such as β-hexosaminidase:

$$\%\ \text{Release} = \frac{\text{Supernatant activity} - \text{Spontaneous release}}{\text{Total lysate activity} - \text{Spontaneous release}} \times 100$$

**Example**

```python
supernatant = 0.62   # absorbance of stimulated supernatant
spontaneous = 0.10   # unstimulated supernatant
total = 1.30         # lysed cells

release = (supernatant - spontaneous) / (total - spontaneous) * 100
print(f"Degranulation: {release:.1f}%")
```

**Output**



```
Degranulation: 43.3%
```

### Comparison of the Four Types

| Feature | Type I | Type II | Type III | Type IV |
| --- | --- | --- | --- | --- |
| **Main mediator** | IgE, mast cells, basophils | IgG, IgM, complement | IgG, IgM complexes, complement | T cells |
| **Antigen** | Soluble environmental antigens | Cell-surface or matrix-bound | Soluble | Soluble or cell-associated, presented by APCs |
| **Time to onset** | Minutes | Minutes to hours | Hours to days | 24–72 hours or more |
| **Transferable with serum** | Yes | Yes | Yes | No (requires cells) |
| **Diagnostic tests** | SPT, sIgE, challenge | Coombs test, antibody detection | Immune complex detection, complement levels, biopsy | Patch test, tuberculin test, IGRA |
| **Examples** | Anaphylaxis, hay fever | Hemolytic reactions, Graves disease | Serum sickness, Arthus reaction | Contact dermatitis, SJS/TEN |
| **Key treatments** | Epinephrine, antihistamines, AIT, biologics | Remove trigger, immunosuppression, plasma exchange | Remove antigen, corticosteroids | Avoidance, corticosteroids, immunosuppression |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| A positive allergy test means the person is allergic | Sensitization is not the same as clinical allergy, and results must be interpreted with the history |
| Antihistamines treat anaphylaxis | Epinephrine is first-line, and antihistamines only relieve skin symptoms |
| Anaphylaxis always includes skin findings or low blood pressure | Skin signs are absent in a minority of cases, and presentations vary |
| Allergy is always an overreaction to a harmless substance | Allergy involves loss of tolerance, and some forms (venom, drugs) arise from substances with other biological activity |
| Food allergy and food intolerance are the same | They have different mechanisms and different risks |
| Avoiding allergenic foods early in life prevents allergy | Evidence for high-risk infants supports early introduction in many settings (guided by clinicians) |
| Penicillin allergy labels are almost always accurate | Most labeled patients are not allergic on formal evaluation |
| Immunotherapy only masks symptoms | AIT modifies the immune response and can provide sustained benefit after treatment ends in many patients |
| Allergy symptoms are always immediate | Late-phase and type IV reactions occur hours to days later |
| Hypersensitivity is distinct from normal immunity | It uses the same effector mechanisms, applied to an inappropriate target |

### Study Checklist

- Define hypersensitivity, allergy, atopy, sensitization, and anaphylaxis.
- Describe the four Gell and Coombs types with mechanism, timing, and examples.
- Explain Th2 differentiation, IgE class switching, and the roles of TSLP, IL-25, and IL-33.
- Describe FcεRI cross-linking signaling and the mediators released by mast cells.
- Distinguish early and late phase reactions.
- Explain the pathogenesis of allergic asthma, atopic dermatitis, food allergy, and urticaria.
- Describe how epinephrine acts and why it is the first-line treatment in anaphylaxis.
- Compare skin prick testing, specific IgE, component-resolved diagnostics, and oral challenge, and interpret PPV in light of prevalence.
- Explain the mechanisms and forms of allergen immunotherapy.
- List the biologic therapies and their targets.
- Describe type IV subtypes, patch testing, and HLA-associated drug hypersensitivity.

**Conclusion**

Hypersensitivity reactions arise when otherwise protective immune mechanisms are directed against harmless antigens, self-tissues, or are excessive in magnitude, and they are classified into four types by effector mechanism. Allergy, the best-known form, is type I and depends on allergen-specific IgE bound to FcεRI on mast cells and basophils, with Th2, ILC2, eosinophil, and epithelial alarmin pathways sustaining chronic disease. Types II, III, and IV reactions underlie blood transfusion reactions, serum sickness, contact dermatitis, and severe cutaneous drug reactions. Risk results from the interplay of genetic factors (barrier genes, type 2 cytokine pathways, HLA), environmental exposures, and microbial influences. Diagnosis combines clinical history with sensitization tests and challenges, and management ranges from avoidance and symptom control to allergen immunotherapy and targeted biologics, with prompt epinephrine as the cornerstone of anaphylaxis treatment.

**Related Topics**

- Mast cell biology and FcεRI signaling
- Th2 differentiation, ILC2s, and type 2 immunity
- IgE class switch recombination and B cell biology
- Epithelial barrier function and alarmins (TSLP, IL-25, IL-33)
- Asthma phenotypes and endotypes
- Atopic dermatitis and the skin microbiome
- Food allergy prevention and oral immunotherapy
- Anaphylaxis pathophysiology and emergency management
- Drug hypersensitivity and pharmacogenomics (HLA associations)
- Complement system and immune complex disease
- Eosinophil biology and eosinophilic disorders
- Biologic therapies targeting type 2 inflammation