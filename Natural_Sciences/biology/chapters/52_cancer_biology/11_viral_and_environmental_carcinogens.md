## Viral and Environmental Carcinogens


### Definition and Scope

Carcinogenesis can be initiated or promoted by exogenous agents that damage DNA, disrupt cellular signaling, or induce chronic inflammation. This category encompasses oncogenic viruses, which contribute directly to malignant transformation through viral oncoproteins or insertional mutagenesis, and environmental/chemical carcinogens, which act primarily through direct genotoxic damage or epigenetic dysregulation.

**Key Points**

- Approximately 15-20% of cancers worldwide are attributable to infectious agents, predominantly oncogenic viruses [Inference — precise global attributable fraction estimates vary by study methodology, region, and time period]
- Environmental carcinogens act through diverse mechanisms: direct DNA adduct formation, reactive oxygen species generation, and epigenetic modification
- Both categories typically require additional cooperating genetic/epigenetic events for full malignant transformation, consistent with the multi-hit model of carcinogenesis

### Oncogenic Viruses: Mechanisms of Transformation

Oncoviruses transform host cells through several convergent mechanistic strategies:

1. **Direct oncoprotein expression**: viral genes encode proteins that directly inactivate tumor suppressors or activate oncogenic pathways
2. **Insertional mutagenesis**: viral genome integration disrupts or activates adjacent host genes
3. **Chronic inflammation**: persistent infection drives sustained tissue damage, regeneration, and inflammatory signaling that promotes mutagenesis and proliferation
4. **Immunosuppression**: some viruses (notably HIV) indirectly promote carcinogenesis by impairing immune surveillance of other oncogenic pathogens or transformed cells

```mermaid
flowchart TD
    A[Oncogenic Virus Infection] --> B{Mechanism}
    B --> C[Direct Oncoprotein Expression]
    B --> D[Insertional Mutagenesis]
    B --> E[Chronic Inflammation]
    C --> F[Tumor Suppressor Inactivation]
    C --> G[Oncogenic Pathway Activation]
    D --> H[Disruption of Host Gene Regulation]
    E --> I[Sustained Tissue Damage and Regeneration]
    F --> J[Malignant Transformation]
    G --> J
    H --> J
    I --> J
```

### Major Oncogenic Viruses

#### Human Papillomavirus (HPV)

High-risk HPV types (particularly HPV-16 and HPV-18) are causally linked to cervical, anal, oropharyngeal, and other anogenital cancers.

**Mechanism:**

- The viral E6 oncoprotein binds and promotes ubiquitin-mediated degradation of p53, abrogating DNA damage checkpoint and apoptotic responses
- The viral E7 oncoprotein binds and inactivates retinoblastoma protein (RB), releasing E2F transcription factors and driving uncontrolled cell cycle progression
- Combined E6/E7 activity effectively neutralizes the two principal tumor suppressor pathways (p53 and RB) within infected cells

$$\text{HPV E6} \dashv \text{p53} \quad ; \quad \text{HPV E7} \dashv \text{RB}$$

#### Hepatitis B and C Viruses (HBV, HCV)

Major causes of hepatocellular carcinoma (HCC) globally.

- **HBV**: partly insertional mutagenesis via viral DNA integration into the host genome; also encodes the HBx protein, which interferes with p53 function and various signaling pathways
- **HCV**: an RNA virus that does not integrate into the host genome; carcinogenesis is primarily driven indirectly through chronic inflammation, cirrhosis, and repeated hepatocyte injury/regeneration cycles, though direct effects of viral proteins (e.g., core protein) on host signaling have also been described

#### Epstein-Barr Virus (EBV)

Associated with Burkitt lymphoma, Hodgkin lymphoma, nasopharyngeal carcinoma, and a subset of gastric carcinomas.

- Establishes latent infection in B cells, expressing latency-associated proteins (e.g., LMP1, EBNA2) that mimic constitutive CD40 and B-cell receptor signaling, driving B-cell proliferation
- LMP1 activates NF-$\kappa$B signaling, promoting cell survival and proliferation
- In Burkitt lymphoma specifically, EBV infection cooperates with the characteristic MYC translocation t(8;14)

#### Human T-Lymphotropic Virus 1 (HTLV-1)

Causally associated with adult T-cell leukemia/lymphoma (ATLL).

- Encodes the Tax protein, which activates NF-$\kappa$B and CREB signaling pathways, promoting T-cell proliferation and inhibiting apoptosis
- Also implicated in promoting genomic instability

#### Kaposi Sarcoma-Associated Herpesvirus (KSHV/HHV-8)

Causally linked to Kaposi sarcoma, primary effusion lymphoma, and multicentric Castleman disease, with particular clinical significance in immunocompromised (especially HIV-positive) individuals.

- Encodes viral homologs of host cyclins and anti-apoptotic proteins, along with viral G-protein-coupled receptor (vGPCR) that constitutively activates angiogenic and proliferative signaling

#### Merkel Cell Polyomavirus (MCPyV)

Causally implicated in the majority of Merkel cell carcinoma cases, a rare but aggressive skin cancer.

- Clonal viral genome integration with characteristic truncating mutations in the viral large T antigen, which retains RB-inactivating capacity while losing helicase function required for viral replication

### Environmental and Chemical Carcinogens

#### Tobacco Smoke

The single largest preventable cause of cancer globally, containing over 70 identified carcinogenic compounds.

**Key carcinogenic constituents:**

- Polycyclic aromatic hydrocarbons (PAHs, e.g., benzo[a]pyrene): metabolically activated to diol epoxides that form bulky DNA adducts, particularly at guanine residues
- Nitrosamines (e.g., NNK): tobacco-specific, form DNA adducts and are strongly associated with lung carcinogenesis
- Produces a characteristic mutational signature dominated by G>T transversions, reflecting the specific DNA adduct chemistry of PAH metabolites

#### Ultraviolet (UV) Radiation

Principal environmental cause of skin cancers (basal cell carcinoma, squamous cell carcinoma, melanoma).

- UV-B directly induces cyclobutane pyrimidine dimers (CPDs) and 6-4 photoproducts at adjacent pyrimidine bases
- Produces a highly characteristic "UV signature" mutation pattern: C>T transitions at dipyrimidine sites (and occasionally CC>TT tandem mutations), used as a forensic mutational signature in tumor sequencing
- Repaired primarily via nucleotide excision repair (NER); germline NER deficiency (xeroderma pigmentosum) produces extreme UV-induced cancer susceptibility

#### Ionizing Radiation

Damages DNA both directly (via energy deposition causing strand breaks) and indirectly (via generation of reactive oxygen species from water radiolysis).

- Produces predominantly double-strand breaks, which if misrepaired can generate chromosomal translocations and deletions
- Dose-dependent carcinogenic risk, well-characterized from occupational, medical, and historical exposure cohort studies (e.g., atomic bomb survivor cohorts)
- Particularly associated with leukemia and thyroid cancer following exposure, among other malignancies

#### Aflatoxin B1

A mycotoxin produced by *Aspergillus* fungal species contaminating improperly stored food crops (particularly grains and nuts), strongly associated with hepatocellular carcinoma, especially in regions with concurrent high HBV prevalence (synergistic carcinogenic interaction).

- Metabolically activated to a reactive epoxide that forms DNA adducts
- Produces a highly characteristic mutational signature: a specific G>T transversion hotspot at codon 249 of the TP53 gene (R249S mutation)

#### Asbestos

Fibrous silicate mineral strongly associated with malignant mesothelioma and lung cancer, particularly with occupational exposure.

- Mechanism involves chronic inflammation from frustrated phagocytosis (fibers too large for complete macrophage engulfment), generating sustained reactive oxygen and nitrogen species
- Also exerts direct mechanical/genotoxic effects on mitotic spindle apparatus, contributing to aneuploidy

#### Alcohol

Classified as a Group 1 carcinogen, associated with cancers of the oral cavity, pharynx, esophagus, liver, breast, and colorectum.

- Primary carcinogenic mechanism involves metabolism to acetaldehyde, a reactive and genotoxic compound that forms DNA adducts
- Individuals with reduced-activity variants of aldehyde dehydrogenase (ALDH2, common in East Asian populations) accumulate higher acetaldehyde levels and demonstrate correspondingly elevated cancer risk with alcohol consumption

### Mutational Signatures as Carcinogen Fingerprints

**Key Points**

- Different carcinogenic exposures produce characteristic, often distinguishable patterns of somatic mutation across the genome, termed "mutational signatures"
- Large-scale pan-cancer genomic analyses (e.g., COSMIC mutational signature catalog) have cataloged dozens of distinct signatures, many attributable to specific exogenous exposures or endogenous mutagenic processes
- This approach enables retrospective inference of carcinogen exposure history directly from tumor genomic sequencing data, independent of clinical exposure history

**Example**

A lung adenocarcinoma genomic sequencing report demonstrating a predominance of G>T transversions with strand bias consistent with a smoking-associated mutational signature provides molecular corroboration of tobacco exposure as a contributing etiologic factor, even without direct historical documentation.

### Interaction Between Viral and Environmental Factors

Carcinogenesis frequently results from synergistic interaction between infectious and environmental/chemical factors rather than either acting entirely in isolation:

- HBV infection combined with aflatoxin B1 exposure produces markedly elevated hepatocellular carcinoma risk compared to either factor alone, reflecting multiplicative rather than merely additive interaction
- Chronic inflammation, whether virally or chemically driven, provides a shared downstream mechanistic convergence point: sustained tissue damage, compensatory proliferation, and a mutagenic local microenvironment rich in reactive oxygen and nitrogen species

### Clinical and Public Health Implications

**Prevention strategies informed by carcinogen identification:**

- **Vaccination**: HPV and HBV vaccines represent highly effective primary cancer prevention strategies, directly reducing incidence of associated malignancies
- **Screening**: HCV screening and treatment reduces downstream hepatocellular carcinoma risk
- **Exposure reduction**: tobacco control policy, occupational asbestos regulation, food storage practices to limit aflatoxin exposure, UV protection measures
- **Chemoprevention and surveillance**: enhanced surveillance in populations with known high-risk exposures

### Conclusion

Viral and environmental carcinogens contribute to malignant transformation through mechanistically diverse but often convergent pathways: direct oncoprotein-mediated tumor suppressor inactivation, DNA adduct formation and genotoxic damage, insertional mutagenesis, and chronic inflammation-driven mutagenesis. Characteristic mutational signatures left by many of these agents provide a genomic record of carcinogenic exposure, while identification of causal agents has directly enabled major public health interventions, including vaccination and exposure-reduction strategies, representing some of the most successful primary cancer prevention measures currently available.

**Related Topics**

- Multi-Hit Model of Carcinogenesis
- Tumor Suppressor Genes: p53 and RB Pathways
- DNA Damage Repair Pathways and Genomic Instability
- Chronic Inflammation and Cancer
- Mutational Signatures and Cancer Genomics
- Cancer Epidemiology and Prevention Strategies