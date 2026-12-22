## Viral Pathogenesis


Viral pathogenesis is the study of how viruses cause disease in a host. It covers the full chain of events from first contact with the body to the clinical outcome: entry into the host, replication at the primary site, spread to target organs, damage to cells and tissues, the immune response, and the end result (clearance, persistence, latency, cancer or death). Disease is not an inevitable result of infection. Many infections are **subclinical** (no symptoms), and the same virus can cause no disease in one person and severe disease in another. Disease arises from the interaction of three variables: **viral factors** (genome, protein functions, dose, strain), **host factors** (age, genetics, immune status, nutrition, co-infections) and **environmental factors** (route of exposure, temperature, vectors, social conditions).

**Key Points**

- Pathogenesis has distinct stages: entry, primary replication, spread, tissue tropism and injury, immune response, shedding and transmission, and outcome.
- **Tissue tropism** (which cells a virus infects) depends mainly on receptor distribution, but also on proteases, transcription factors, innate-immune state and cell-cycle status.
- Tissue injury arises from **direct cytopathic effects** (virus-induced) and from **immunopathology** (damage caused by the host's own immune response). In many diseases immunopathology dominates.
- **Virulence** (the capacity to cause severe disease) and **transmissibility** are separate properties, and they do not always trade off against each other.
- Viruses use countermeasures against interferon signaling, antigen presentation, complement, apoptosis and antibodies, which shape the course and persistence of infection.
- Infection outcomes include acute self-limiting infection, chronic persistent infection, latent infection with reactivation, slow progressive disease, and transformation.
- Quantitative values (incubation periods, infectious doses, case fatality rates) vary by virus, strain, host population and period, so figures given here are representative.

### Terminology

| Term | Definition |
| --- | --- |
| Infection | Entry and replication of a virus in a host. It does not always cause disease. |
| Disease | Clinical illness resulting from infection |
| Pathogenicity | The ability of a virus species to cause disease |
| Virulence | The degree of damage caused by a particular strain in a host. Measured by indices such as lethal dose and case fatality rate. |
| Attenuation | Reduction of virulence (the basis of live-attenuated vaccines) |
| Tropism | The range of cell types, tissues and hosts that a virus can infect |
| Permissive cell | A cell that supports a complete replication cycle |
| Non-permissive cell | A cell that blocks replication, so either no infection or an abortive one occurs |
| Incubation period | Time from exposure to first symptoms |
| Viremia | Virus present in the bloodstream |
| Primary and secondary viremia | Primary is the initial seeding of blood from the entry site. Secondary follows replication in organs such as the liver, spleen and lymph nodes, and it has higher virus levels. |
| Cytopathic effect (CPE) | Visible virus-induced changes in cultured or infected cells |
| ID50 and LD50 | Dose that infects (or kills) 50% of exposed hosts |
| Case fatality rate (CFR) | Deaths divided by diagnosed cases |
| Infection fatality rate (IFR) | Deaths divided by all infections, including undiagnosed ones |

### Stages of Pathogenesis

```mermaid
flowchart TD
    A["Exposure and entry at portal"] --> B["Primary replication at entry site"]
    B --> C["Local spread to neighboring cells"]
    C --> D{"Spread beyond entry site?"}
    D -->|"No"| E["Localized infection: shedding, recovery"]
    D -->|"Yes"| F["Spread via lymph, blood, or nerves"]
    F --> G["Secondary replication in target organs"]
    G --> H["Tissue injury: direct cytopathology and immunopathology"]
    H --> I["Shedding and transmission to new hosts"]
    H --> J{"Outcome"}
    J --> K["Clearance and immunity"]
    J --> L["Persistent or chronic infection"]
    J --> M["Latency and reactivation"]
    J --> N["Transformation or death"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" font-family="Arial, sans-serif" font-size="13">
<title>Timeline of an Acute Systemic Viral Infection (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#888">Timeline of an Acute Systemic Viral Infection (svg_diagram)</text>
<line x1="60" y1="270" x2="760" y2="270" stroke="#444" stroke-width="2" marker-end="url(#arrp)" />
<text x="410" y="304" text-anchor="middle" fill="#111">Time after exposure</text>
<line x1="60" y1="270" x2="60" y2="50" stroke="#444" stroke-width="2" marker-end="url(#arrp)" />
<text x="20" y="160" text-anchor="middle" fill="#111" transform="rotate(-90 20 160)">Relative level</text>
<rect x="60" y="60" width="200" height="30" fill="#e0f2fe" stroke="#0369a1" stroke-width="1" />
<text x="160" y="80" text-anchor="middle" fill="#111">Incubation</text>
<rect x="260" y="60" width="260" height="30" fill="#fee2e2" stroke="#b91c1c" stroke-width="1" />
<text x="390" y="80" text-anchor="middle" fill="#111">Symptomatic illness</text>
<rect x="520" y="60" width="240" height="30" fill="#dcfce7" stroke="#15803d" stroke-width="1" />
<text x="640" y="80" text-anchor="middle" fill="#111">Convalescence</text>
<path d="M60,265 C140,262 180,220 250,150 S330,110 380,140 S460,230 520,262 L760,266" fill="none" stroke="#b91c1c" stroke-width="3" />
<text x="300" y="118" fill="#b91c1c">Virus titer</text>
<path d="M60,266 C200,265 260,262 320,230 S420,150 520,130 S650,125 760,128" fill="none" stroke="#15803d" stroke-width="3" />
<text x="610" y="118" fill="#15803d">Antibody (IgG)</text>
<path d="M60,266 C160,264 220,250 290,195 S350,150 400,190 S470,255 540,264 L760,266" fill="none" stroke="#a16207" stroke-width="3" stroke-dasharray="6,4" />
<text x="404" y="192" fill="#a16207">Interferon / innate</text>
</svg>

### Entry into the Host

Viruses enter through a limited set of **portals of entry**. Each portal has defenses that the virus must overcome.

| Portal | Examples | Barriers | Typical viruses |
| --- | --- | --- | --- |
| Respiratory tract | Inhaled droplets and aerosols | Mucociliary clearance, mucus, IgA, alveolar macrophages | Influenza, SARS-CoV-2, rhinovirus, measles, RSV |
| Gastrointestinal tract | Ingestion | Stomach acid, bile, proteases, gut microbiota, IgA | Poliovirus, rotavirus, norovirus, hepatitis A, many enteroviruses |
| Skin | Abrasions, bites, injection | Keratinized epidermis | HPV, HSV, vaccinia, rabies (bites), arboviruses (insect bites) |
| Mucous membranes | Conjunctiva, oropharynx, genital tract | Epithelium, mucus | HSV, HIV, HPV, adenovirus (eye) |
| Blood | Transfusion, needles, vectors | None initially | HBV, HCV, HIV, Zika, dengue |
| Placenta (vertical) | Transplacental transmission | Placental trophoblast | CMV, rubella, Zika, parvovirus B19 |
| Birth and breastfeeding | Perinatal exposure | Varies | HSV, HBV, HIV |

Entry requires specific interactions between viral surface proteins and host receptors (see **Tropism**). The **infectious dose** differs by virus and route. For example, a small number of norovirus particles can cause gastroenteritis, whereas other viruses need larger doses, and infection through the respiratory tract can need far fewer particles than ingestion for the same virus.

### Primary Replication and Spread

After entry, viruses replicate at the entry site. Many remain there (**localized infection**) and cause disease confined to the surface epithelium, such as the common cold (rhinovirus in the upper airway), influenza (respiratory epithelium) and rotavirus (enterocytes of the small intestine). Other viruses spread, producing **systemic infection**.

#### Routes of Spread

| Route | Mechanism | Examples |
| --- | --- | --- |
| Local cell-to-cell spread | Direct transfer through junctions, syncytia or virological synapses, which avoids exposure to antibodies | HSV, measles, HIV, vaccinia (actin tails) |
| Lymphatic system | Drainage to regional lymph nodes, where virus encounters lymphocytes and macrophages | Most systemic viruses, including measles and HIV |
| Bloodstream (viremia) | Free virus in plasma, or virus carried in infected leukocytes, platelets or red blood cells | Poliovirus (free), HIV and CMV (cell-associated), dengue |
| Neural spread | Travel along peripheral nerves by retrograde axonal transport (toward the neuron cell body) or anterograde transport | Rabies, HSV, VZV, poliovirus (in part) |
| Hematogenous crossing of barriers | Passage through the blood–brain barrier, placenta or other barriers via infected cells ("Trojan horse"), endothelial infection or barrier disruption | West Nile virus, Zika, HIV, CMV |

**Rabies** is a classic neural example. Virus enters through a bite, replicates locally in muscle, enters peripheral nerve endings (it binds nicotinic acetylcholine receptors and other molecules), and travels up the axon to the central nervous system. The incubation period varies from weeks to months depending on the bite location, and the disease is almost always fatal once symptoms begin, whereas prompt post-exposure vaccination and immunoglobulin during the incubation period can prevent disease.

#### Primary and Secondary Viremia

Replication at the entry site and in regional lymph nodes seeds a low-level **primary viremia**. Virus is then taken up by macrophages in the liver, spleen and bone marrow, where more replication gives a much higher-titer **secondary viremia** that delivers virus to target organs. The sequence matches the long incubation period of many systemic viral diseases and explains why symptoms often follow exposure by days to weeks.

**Example: Measles**

1. Aerosolized virus infects alveolar macrophages and dendritic cells in the respiratory tract, using SLAMF1 (CD150) on immune cells.
2. Infected cells carry virus to local lymph nodes, where virus spreads among lymphocytes (primary viremia).
3. Replication in lymphoid tissue throughout the body causes secondary viremia, typically with fever, cough and conjunctivitis around 10 days after exposure.
4. Virus spreads to epithelial cells through nectin-4, which is expressed on the basolateral side of epithelial cells, and breaks out to the airway surface, which allows the high transmissibility.
5. The rash about 14 days after exposure is generally attributed to the T-cell response against infected cells in the skin.
6. Infection of immune cells causes transient but profound **immune suppression** that persists for weeks and may increase susceptibility to secondary infections. Some evidence suggests longer-term loss of immune memory, though the extent is still debated [Unverified].

### Tropism

Tissue and host range depend on several layers of compatibility.

| Determinant | Description | Example |
| --- | --- | --- |
| Receptor and co-receptor expression | The viral attachment protein must bind a cell-surface molecule | HIV (CD4 plus CCR5/CXCR4), SARS-CoV-2 (ACE2), HBV (NTCP), poliovirus (CD155) |
| Proteases that activate fusion | Host proteases must cleave the viral fusion protein | Influenza HA (trypsin-like proteases in airway), SARS-CoV-2 spike (TMPRSS2, furin, cathepsins) |
| Intracellular factors | Cell type must provide transcription factors, splicing factors, and replication cofactors | Hepatitis B virus enhancers need liver-enriched transcription factors; JC virus replication in oligodendrocytes |
| Innate immune competence | Cells with strong interferon responses restrict many viruses | Type I interferon response differences between cell types |
| Cell-cycle state | Some viruses replicate only in dividing cells | Parvovirus B19 (erythroid progenitors in S phase) |
| Physical access and temperature | Virus must reach the tissue, and local temperature must be permissive | Rhinoviruses grow best at about 33 °C, the temperature of the nasal passages, which partly explains the upper airway restriction |
| Species barriers | Receptor compatibility and host restriction factors determine host range | Avian influenza viruses prefer α2,3-linked sialic acid, human viruses prefer α2,6-linked |

Examples of virus-specific organ tropism in disease:

| Virus | Primary target | Resulting syndrome |
| --- | --- | --- |
| Poliovirus | Anterior horn motor neurons | Paralytic poliomyelitis (in a small minority of infections) |
| Hepatitis viruses | Hepatocytes | Hepatitis |
| Rotavirus | Mature enterocytes of small intestine villi | Watery diarrhea |
| HIV | CD4+ T cells, macrophages | Immunodeficiency |
| Epstein–Barr virus | B cells and epithelial cells | Mononucleosis, certain cancers |
| Dengue virus | Monocytes, macrophages, dendritic cells, hepatocytes | Dengue fever, severe dengue |
| Zika virus | Neural progenitor cells, placental cells | Congenital Zika syndrome |

### Mechanisms of Cell and Tissue Injury

#### Direct Cytopathic Effects

Viruses damage cells in several ways:

- **Shutoff of host macromolecular synthesis.** Poliovirus protease 2A cleaves eIF4G (blocking cap-dependent host translation), herpes simplex virus vhs protein degrades host mRNA, and coronavirus nsp1 blocks host translation.
- **Depletion of cell resources.** Massive virus production diverts nucleotides, amino acids and energy.
- **Membrane damage.** Viral fusion proteins on infected cells can fuse them with neighbors, producing **syncytia** (measles, RSV, HSV, VZV, HIV). Viroporins, small viral proteins that form ion channels, alter membrane permeability.
- **Cytoskeletal and structural disruption.** Viral proteins alter actin and microtubules and disrupt organelles.
- **Cell lysis.** Many non-enveloped viruses exit by lysis (poliovirus, adenovirus).
- **Induction of apoptosis, necroptosis and pyroptosis.** Viral proteins and the cell's own sensing systems trigger programmed cell death. Cells may undergo apoptosis to limit spread, and viruses have often evolved to block or time cell death, as described under immune evasion.
- **Inclusion bodies and morphological changes.** Cells may show diagnostic structures, for example CMV "owl's eye" nuclear inclusions, rabies Negri bodies in neurons, Cowdry type A inclusions in herpesvirus infection, and HPV koilocytes (cells with a perinuclear halo).

#### Immunopathology

The host response can cause as much damage as the virus itself, or more.

| Mechanism | Description | Example |
| --- | --- | --- |
| Cytotoxic T lymphocyte (CTL) killing | CD8+ T cells destroy infected cells | Hepatocyte injury in hepatitis B (the virus itself is not strongly cytopathic), lymphocytic choriomeningitis virus (LCMV) in mice |
| Cytokine storm and hyperinflammation | Excess release of IL-6, TNF-α, IL-1β, IFN-γ and others causes vascular leak, organ damage, shock | Severe influenza, severe COVID-19, Ebola, dengue shock syndrome |
| Antibody-dependent enhancement (ADE) | Non-neutralizing or sub-neutralizing antibodies promote uptake of virus into Fc-receptor-bearing cells, increasing infection | Severe dengue on secondary infection with a different serotype |
| Immune complex disease | Antibody–antigen complexes deposit in vessels, kidneys, joints, and activate complement | Chronic hepatitis B (vasculitis, glomerulonephritis), parvovirus B19 arthropathy |
| Autoimmunity | Molecular mimicry or bystander activation breaks self-tolerance | Postinfectious conditions such as Guillain–Barré syndrome after some infections (including Zika) [associations established, mechanisms not fully defined] |
| Complement activation | Excessive complement activity worsens damage | Documented in severe coronavirus disease, among others |
| Coagulation and endothelial dysfunction | Viral and cytokine effects on endothelium promote bleeding or clotting | Viral hemorrhagic fevers (Ebola, Lassa, dengue) |

Immune-mediated injury explains why symptoms often appear as the immune response peaks. In **dengue**, severe disease tends to occur around the time fever falls and viremia is declining, which is consistent with an immune-mediated component.

**Example: Interplay of Viral and Immune Damage**

In **hepatitis B**, HBV itself is largely non-cytopathic in hepatocytes. Liver damage is mostly caused by CD8+ T cells attacking infected hepatocytes. A weak or ineffective T cell response permits **persistent infection** with limited liver damage in some people (for example, those infected at birth), whereas a vigorous response can cause acute hepatitis and, rarely, fulminant liver failure.

### Neuropathogenesis

Neurotropic viruses reach the nervous system by peripheral nerves, blood-borne spread across the blood–brain barrier, or the olfactory route.

| Syndrome | Description | Examples |
| --- | --- | --- |
| Aseptic (viral) meningitis | Inflammation of meninges, usually self-limiting | Enteroviruses, mumps, HSV-2 |
| Encephalitis | Infection and inflammation of brain parenchyma | HSV-1, arboviruses (West Nile, Japanese encephalitis, eastern equine), rabies |
| Myelitis (poliomyelitis) | Motor neuron destruction in the spinal cord | Poliovirus, enterovirus D68 and A71 |
| Progressive multifocal leukoencephalopathy (PML) | Lytic infection of oligodendrocytes after JC polyomavirus reactivation in immunosuppression | JC virus |
| Subacute sclerosing panencephalitis (SSPE) | Rare, fatal, progressive disease years after measles infection, associated with persistent defective measles virus in neurons | Measles virus |
| Congenital neuropathology | Fetal brain infection | Zika (microcephaly), CMV, rubella |

**Herpes simplex virus (HSV-1)** infects mucosal epithelium, enters sensory nerve terminals, travels by retrograde transport to the trigeminal ganglion, and establishes latency in neurons. Reactivation sends virus back down the axon to cause cold sores. HSV-1 can also rarely cause encephalitis, most often in the temporal lobes.

### Persistent Infections

Persistence allows continued transmission and long-term disease. Several patterns exist.

| Pattern | Features | Examples |
| --- | --- | --- |
| **Chronic (productive) infection** | Infectious virus continually detected, often at low or moderate levels | HBV, HCV, HIV |
| **Latent infection** | Viral genome is retained with little or no gene expression and no infectious virus between episodes. Reactivation causes recurrent disease. | HSV-1 (sensory neurons), VZV (dorsal root ganglia), EBV (memory B cells), CMV (myeloid cells) |
| **Slow infection** | A very long incubation period followed by progressive disease | HIV (years), SSPE (years after measles), JC virus PML |
| **Transforming infection** | Viral genes or integration alter the cell's growth control | HPV, HTLV-1, EBV, KSHV, HBV, Merkel cell polyomavirus |

#### Strategies that Enable Persistence

- **Antigenic variation.** Rapid mutation of immunodominant epitopes (HIV, HCV).
- **Infection of immune-privileged sites.** Neurons, testes and eyes express low MHC class I and have limited immune surveillance.
- **Latency.** The viral genome is silent, which gives the immune system no target. Epigenetic silencing, circular episomes and limited expression of non-coding RNAs maintain the state.
- **Down-regulation of MHC class I and class II.** Prevents CD8+ and CD4+ T cell recognition.
- **Immunosuppression and T cell exhaustion.** Chronic antigen exposure drives inhibitory receptors (PD-1, among others) on T cells and weakens their function (HCV, HBV, HIV, LCMV clone 13 in mice).
- **Integration.** Retroviruses insert provirus DNA into the host genome. HIV persists in a **latent reservoir** of resting memory CD4+ T cells.
- **Cell-to-cell spread.** Avoids neutralizing antibodies.
- **Viral mimicry of host immune molecules.** Poxviruses and herpesviruses encode cytokine, chemokine and complement homologs and decoy receptors.

### Viral Evasion of Innate and Adaptive Immunity

```mermaid
flowchart LR
    A["Infected cell senses viral nucleic acid"] --> B["Sensors: RIG-I, MDA5, cGAS, TLRs"]
    B --> C["Signaling: MAVS, STING, IRF3, NF-kB"]
    C --> D["Interferon and cytokine production"]
    D --> E["Interferon-stimulated genes: antiviral state"]
    V1["Viral antagonists block sensing"] -.-> B
    V2["Viral antagonists block signaling"] -.-> C
    V3["Viral antagonists block ISG action"] -.-> E
```

| Immune component | Evasion mechanism | Example |
| --- | --- | --- |
| Nucleic acid sensing | Hiding dsRNA in membrane compartments, capping RNA, degrading sensors | Coronavirus double-membrane vesicles, nsp14/nsp16 capping and 2′-O-methylation |
| Interferon induction | Cleavage or degradation of sensors and signaling proteins | Hepatitis C NS3/4A protease cleaves MAVS, influenza NS1 inhibits RIG-I activation |
| Interferon signaling | Block JAK–STAT signaling | Paramyxovirus V proteins target STAT proteins, dengue NS5 targets STAT2 |
| Interferon-stimulated genes | Direct counter to effector proteins | HIV Vif degrades APOBEC3G, Vpu counters tetherin |
| Antigen presentation | Block MHC class I loading and surface expression | HSV ICP47 inhibits TAP, CMV US2 and US11 degrade MHC I, HIV Nef reduces MHC I |
| NK cells | Express MHC class I decoys | CMV UL18 mimics MHC I |
| Complement | Encode inhibitors or recruit host regulators | Vaccinia complement control protein, HSV gC |
| Apoptosis | Viral Bcl-2 homologs, caspase inhibitors | Adenovirus E1B-19K, poxvirus CrmA, KSHV vBcl-2 |
| Antibodies | Glycan shielding, rapid antigenic change, cell-to-cell spread, Fc receptor homologs | HIV Env, influenza HA drift, HSV gE/gI as Fc receptor |

### Genetic Determinants of Viral Virulence

Virulence depends on specific viral genes and on the viral population.

- **Receptor-binding changes.** A small number of amino acid changes in influenza HA can alter receptor specificity.
- **Cleavage site changes.** Highly pathogenic avian influenza viruses have a multibasic cleavage site in HA that allows cleavage by ubiquitous furin-like proteases, enabling systemic spread in poultry. SARS-CoV-2 has a furin cleavage site at the S1/S2 junction that contributes to its entry properties.
- **Polymerase adaptation.** Mutations in influenza PB2 (for example, E627K) increase polymerase activity at the lower temperature of mammalian upper airways.
- **Loss of interferon antagonists.** Viruses lacking antagonist proteins are often attenuated, which is used to design vaccines.
- **Attenuation by serial passage.** The Sabin oral poliovirus strains are attenuated by mutations (notably in the 5′ untranslated region IRES) that reduce neurovirulence. Rarely, these viruses revert and cause **vaccine-derived poliovirus**.
- **Segment reassortment.** Exchange of segments between segmented viruses can produce new virulence patterns (influenza pandemics in 1957, 1968 and 2009 involve reassortment).

#### Virulence–Transmissibility Relationship

The old idea that viruses inevitably evolve toward harmlessness is not supported. The evolution of virulence depends on whether virulence is linked to transmission. A simple trade-off model uses the basic reproduction number:

$$R_0 = \frac{\beta N}{\alpha + \gamma + \mu}$$

where $\beta$ is the transmission rate per contact, $N$ is the susceptible population, $\alpha$ is disease-induced mortality (virulence), $\gamma$ is the recovery rate and $\mu$ is the natural death rate. If higher replication raises both $\beta$ and $\alpha$, selection favors an intermediate virulence that maximizes $R_0$. If transmission occurs before severe illness (as with presymptomatic spread), or if vectors transmit from sick hosts, high virulence need not reduce transmission.

### Host Factors Influencing Outcome

| Factor | Effect | Examples |
| --- | --- | --- |
| Age | Severity differs with age. Some viruses are worse in infancy or in the elderly, and some in older children and adults. | Rotavirus and RSV (infants), influenza and SARS-CoV-2 (elderly), polio, EBV mononucleosis and varicella (usually more severe when first acquired by adults) |
| Immune status | Impaired immunity enables reactivation and severe disease | PML (JC virus) and CMV disease after transplant or with advanced HIV |
| Genetics | Host polymorphisms alter receptor expression or immune function | *CCR5*Δ32 homozygosity gives strong resistance to R5-tropic HIV-1; *FUT2* non-secretor status gives resistance to some noroviruses; inborn errors of interferon pathways predispose to severe infection (for example, in HSV encephalitis, severe influenza and COVID-19) |
| Sex and hormones | Differences in immune responses and clinical outcomes | Pregnancy increases the severity of some infections (influenza, hepatitis E) |
| Nutrition | Deficiency worsens outcomes | Vitamin A deficiency and measles mortality |
| Co-infection and microbiome | Bacterial superinfection after viral damage and viral interference | Secondary bacterial pneumonia after influenza |
| Prior immunity | Protective, or in the case of ADE, potentially harmful | Dengue |
| Inoculum and route | Dose and entry site influence severity | Variolation (deliberate skin inoculation of smallpox material) usually gave milder disease than natural respiratory infection |

### Pathogenesis of Selected Viral Diseases

#### Influenza

Virus infects ciliated epithelial cells of the respiratory tract, which are shed, impairing mucociliary clearance. Spread to the lower tract can cause viral pneumonia, and injury to the epithelium predisposes to bacterial superinfection (*Streptococcus pneumoniae*, *Staphylococcus aureus*). Severe cases involve strong cytokine responses and acute respiratory distress syndrome.

#### HIV and AIDS

HIV infects CD4+ T cells, macrophages and dendritic cells. Mucosal transmission leads to rapid spread to gut-associated lymphoid tissue, where massive CD4+ T cell depletion occurs early. Acute viremia peaks within weeks and declines as the immune response develops, leading to a **set point** of viral load that predicts progression. Chronic immune activation, loss of CD4+ T cells through direct and indirect mechanisms, and gradual immune exhaustion lead to **acquired immunodeficiency syndrome (AIDS)** if untreated, with opportunistic infections and cancers. Proviral DNA persists in long-lived reservoirs even in effective antiretroviral therapy.

#### SARS-CoV-2

Virus enters through ACE2, mainly on nasal and airway epithelium, with TMPRSS2-dependent entry at the surface. Most infections stay in the upper airway. In some people it spreads to the lower respiratory tract and causes diffuse alveolar damage. Severe disease is associated with delayed or impaired type I interferon responses, excess inflammation, endothelial injury and coagulopathy. Risk factors include older age, obesity and several comorbidities, and some severe cases are linked to inborn errors or autoantibodies affecting interferon pathways. Vaccination and prior infection reduce severity, and this is also affected by variant evolution. Persistent symptoms after infection ("long COVID") have been described, and the underlying mechanisms are under active investigation [Unverified for specific mechanisms].

#### Dengue

Virus is injected by *Aedes* mosquitoes, infects skin dendritic cells and Langerhans cells, and spreads through lymph to monocytes and macrophages, producing viremia. Most infections are mild or asymptomatic. Severe dengue (plasma leakage, hemorrhage, shock) is more common with a secondary infection by a different serotype, consistent with ADE and cross-reactive T cell responses, and it correlates with high viral load, the NS1 protein's effects on endothelial barrier integrity, and cytokine release.

#### Viral Hemorrhagic Fevers (Ebola)

Ebola virus infects macrophages and dendritic cells early, impairs the interferon response (VP35 and VP24), and spreads to the liver, spleen, adrenal glands and endothelium. Massive cytokine release, loss of lymphocytes by bystander apoptosis, vascular leak, coagulation disorders and multi-organ failure follow. Case fatality in past outbreaks has ranged widely, from about 25% to 90%, depending on the outbreak and the quality of supportive care.

#### Hepatitis Viruses

Hepatitis A virus and hepatitis E virus are transmitted by the fecal–oral route and cause acute disease. HBV and HCV are bloodborne and can persist. Immune-mediated liver injury is the primary pathology. Chronic HBV and HCV can lead to fibrosis, cirrhosis and hepatocellular carcinoma over decades.

#### Congenital Infections

Rubella, CMV and Zika cross the placenta and infect the fetus. The timing matters. Rubella in the first trimester carries the highest risk of congenital rubella syndrome (heart defects, cataracts, deafness). CMV is the most common congenital viral infection and a leading infectious cause of non-genetic hearing loss in children.

### Viral Oncogenesis

About 12–15% of human cancers worldwide are estimated to be linked to infections, with viruses accounting for a large part of them (figures vary by estimate and period).

| Virus | Cancer | Main mechanisms |
| --- | --- | --- |
| High-risk HPV (16, 18) | Cervical, anal, oropharyngeal | E6 targets p53 for degradation and E7 inactivates Rb. Integration deregulates E6 and E7. |
| HBV | Hepatocellular carcinoma | Chronic inflammation and regeneration, integration, HBx protein, cirrhosis |
| HCV | Hepatocellular carcinoma | Chronic inflammation and fibrosis (RNA virus, no integration) |
| EBV | Burkitt lymphoma, nasopharyngeal carcinoma, Hodgkin lymphoma | LMP1 mimics CD40 signaling, EBNA proteins drive B cell proliferation, *MYC* translocation in Burkitt lymphoma |
| KSHV (HHV-8) | Kaposi sarcoma, primary effusion lymphoma | Viral cyclin, GPCR, IL-6 homologs, LANA |
| HTLV-1 | Adult T-cell leukemia/lymphoma | Tax and HBZ proteins |
| Merkel cell polyomavirus | Merkel cell carcinoma | Clonal integration, truncated large T antigen |

Tumor formation is rare after infection, develops over years to decades and usually needs cofactors (immune suppression, smoking, aflatoxin, malaria for Burkitt lymphoma).

### Modeling and Measuring Pathogenesis

#### Experimental Approaches

| Approach | Use |
| --- | --- |
| Cell culture | Replication kinetics, tropism, CPE, receptor identification |
| Organoids and primary cell cultures | More physiologic models (airway epithelium at the air–liquid interface, intestinal and brain organoids) |
| Animal models | Mice (including humanized, transgenic receptor-expressing and knockout lines), ferrets for influenza, hamsters and non-human primates for SARS-CoV-2 and others. Models often reproduce only part of human disease. |
| Reverse genetics | Mutating infectious clones to test the role of specific genes or residues |
| Clinical and epidemiological studies | Natural history, viral load kinetics, risk factors, immune correlates |

#### Quantification

**Median infectious and lethal doses.** Using serial dilutions in groups of animals or cell cultures, the **Reed–Muench** method estimates the dilution at which 50% of units are infected. The proportionate distance is

$$PD = \frac{\%\ \text{above } 50\% - 50\%}{\%\ \text{above } 50\% - \%\ \text{below } 50\%}$$

and the log of the 50% endpoint dilution is the log of the dilution just above 50% plus $PD$ multiplied by the log of the dilution factor.

**Viral load kinetics.** During the early exponential phase, viral load $V$ rises as

$$V(t) = V_0 e^{rt}$$

and the doubling time is $t_d = \frac{\ln 2}{r}$.

**Case fatality rate and infection fatality rate.**

$$\text{CFR} = \frac{D}{C} \times 100\%$$

where $D$ is deaths among confirmed cases and $C$ is confirmed cases. IFR uses the estimated number of all infections in the denominator, so IFR is always no greater than CFR when many infections go undiagnosed.

**Incubation period distribution.** Incubation times are often modeled with a log-normal distribution, so the median and a high percentile (for example, the 95th) are used for quarantine decisions.

**Example**

This script computes a Reed–Muench endpoint, a doubling time, and CFR versus IFR.

```python
import math

# Reed-Muench: 10-fold dilutions, 5 replicates each
log_dilutions = [-1, -2, -3, -4, -5]
infected = [5, 5, 4, 1, 0]
n = 5

uninfected = [n - i for i in infected]
cum_inf, cum_uninf = [], []
for i in range(len(infected)):
    cum_inf.append(sum(infected[i:]))
    cum_uninf.append(sum(uninfected[: i + 1]))

pct = [ci / (ci + cu) * 100 for ci, cu in zip(cum_inf, cum_uninf)]
idx = max(i for i, p in enumerate(pct) if p >= 50)
pd = (pct[idx] - 50) / (pct[idx] - pct[idx + 1])
log_endpoint = log_dilutions[idx] - pd * 1  # step of 1 log unit

print("Cumulative % infected:", [round(p, 1) for p in pct])
print(f"Proportionate distance: {pd:.3f}")
print(f"log10 of 50% endpoint dilution: {log_endpoint:.2f}")

r = 1.2
print(f"Doubling time (r={r}/day): {math.log(2) / r:.2f} days")

deaths, confirmed, est_infections = 120, 4000, 20000
print(f"CFR = {deaths / confirmed * 100:.1f}%")
print(f"IFR = {deaths / est_infections * 100:.2f}%")
```

**Output**

```plaintext
Cumulative % infected: [100.0, 100.0, 90.9, 27.3, 0.0]
Proportionate distance: 0.714
log10 of 50% endpoint dilution: -3.71
Doubling time (r=1.2/day): 0.58 days
CFR = 3.0%
IFR = 0.60%
```

The endpoint of about $10^{-3.71}$ means that the dilution infecting 50% of replicates is roughly 1 in 5,100. The contrast between CFR and IFR shows how undetected infections change the apparent lethality. The numbers here are hypothetical and illustrate the calculation.

### Prevention, Intervention and Pathogenesis-Based Therapy

Knowledge of pathogenesis points to when to intervene.

| Stage targeted | Intervention | Examples |
| --- | --- | --- |
| Before exposure | Vaccines inducing neutralizing antibodies and T cells | Measles, polio, HPV, hepatitis B, influenza, COVID-19 vaccines |
| Entry | Neutralizing monoclonal antibodies, entry inhibitors | Palivizumab and nirsevimab (RSV), maraviroc (HIV) |
| Replication | Direct-acting antivirals | Acyclovir (HSV), oseltamivir (influenza), sofosbuvir (HCV), nirmatrelvir (SARS-CoV-2), antiretrovirals |
| After exposure | Post-exposure prophylaxis | Rabies vaccine plus immunoglobulin, hepatitis B immunoglobulin for newborns |
| Immunopathology | Immunomodulators in severe disease | Corticosteroids and IL-6 pathway inhibitors in severe COVID-19 (timing and patient selection matter) |
| Transmission | Hygiene, vector control, isolation, barrier methods, masks, ventilation | Mosquito control for dengue, handwashing for enteric viruses |
| Persistence | Long-term suppression, therapeutic vaccines (limited) | Antiretroviral therapy, nucleoside analogs for HBV |

Timing is often critical: antivirals usually work best when started early, while viral replication drives disease, whereas late in the course the damage is largely driven by the host response. Current treatment guidance changes over time and should be taken from up-to-date clinical sources.

### Common Misconceptions

- **"Infection always causes disease."** Many infections, including those with poliovirus, EBV and dengue, are mostly asymptomatic.
- **"Symptoms are caused only by the virus killing cells."** Fever, rash, vascular leak and organ damage often come from the immune response.
- **"Viruses evolve to be mild."** Evolution of virulence depends on the link between virulence and transmission, with no universal direction.
- **"A strong immune response is always protective."** Excessive or misdirected responses cause immunopathology, as in cytokine storms and ADE.
- **"Latent virus is dead."** Latent genomes remain and can reactivate.
- **"Viremia means the virus is in every organ."** Tropism determines which tissues are infected.
- **"Case fatality rate is the same as the chance of dying if infected."** The CFR depends on who is tested and counted, whereas the IFR counts all infections.
- **"Cancer-causing viruses make everyone infected develop cancer."** Cancer is a rare, late outcome that requires additional factors.

**Conclusion**

Viral pathogenesis integrates virus biology with host biology. Entry portal, replication at the primary site, routes of spread and receptor-defined tropism determine which tissues are infected. Disease then comes from direct cell damage and from the host response, and the balance between them differs from one virus to another. Viral countermeasures against innate and adaptive immunity make persistence, latency and sometimes cancer possible. Understanding each stage guides vaccine design, antiviral timing, diagnosis, infection control and the development of animal and cell models.

**Related Topics**

- Animal virus replication cycle
- Innate immunity and interferon signaling
- Adaptive immunity to viruses: antibodies and T cells
- Viral latency and reactivation (herpesviruses, HIV)
- Viral oncogenesis and tumor suppressors p53 and Rb
- Antiviral immune evasion
- Emerging and zoonotic viral diseases
- Virus epidemiology: basic reproduction number and transmission
- Vaccines and antiviral drugs
- Prions and slow neurodegenerative diseases