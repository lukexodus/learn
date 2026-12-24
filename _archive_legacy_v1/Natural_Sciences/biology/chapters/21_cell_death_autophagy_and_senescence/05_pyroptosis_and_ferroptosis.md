## Pyroptosis and Ferroptosis


### Overview

Pyroptosis and ferroptosis are molecularly distinct forms of regulated cell death, each mechanistically separate from apoptosis and necroptosis. **Pyroptosis** is an inflammatory, caspase-dependent death pathway executed through pore formation in the plasma membrane by **gasdermin** family proteins, typically triggered by inflammasome activation in response to pathogen or danger signals. **Ferroptosis** is a non-apoptotic death pathway driven by **iron-dependent lipid peroxidation**, occurring when cellular antioxidant defenses (centered on glutathione peroxidase 4, GPX4) are overwhelmed. Both pathways contribute to innate immunity, tissue injury, and, in dysregulated contexts, disease.

**Key Points**

- Pyroptosis is executed by **gasdermin D (GSDMD)** cleavage, generating a pore-forming N-terminal fragment; it is tightly linked to inflammasome-activated caspase-1 (canonical) or caspase-4/5/11 (non-canonical) signaling.
- Ferroptosis results from accumulation of lethal levels of lipid peroxides, normally detoxified by the selenoenzyme **GPX4** using glutathione as a cofactor.
- Both pathways are morphologically distinct from apoptosis (no chromatin condensation into apoptotic bodies) and, unlike apoptosis, are strongly pro-inflammatory or tissue-damaging.

---

### Pyroptosis

#### Inflammasome Activation

- **Inflammasomes** are multiprotein cytosolic complexes assembled in response to pathogen-associated molecular patterns (PAMPs) or danger-associated molecular patterns (DAMPs), sensed by pattern recognition receptors such as **NLRP3**, **NLRC4**, or **AIM2**.
- Upon activation, the sensor protein recruits the adaptor **ASC**, which in turn recruits and activates **procaspase-1** via CARD-CARD interactions, forming the assembled inflammasome complex.
- Active **caspase-1**:
  - Cleaves pro-IL-1β and pro-IL-18 into their mature, secreted inflammatory cytokine forms.
  - Cleaves **gasdermin D (GSDMD)**, separating its N-terminal pore-forming domain from its C-terminal inhibitory domain.

#### Gasdermin-Mediated Pore Formation

- The liberated **GSDMD N-terminal fragment** translocates to the plasma membrane, oligomerizes, and inserts into the lipid bilayer, forming large stable pores.
- These pores permit release of mature IL-1β and IL-18, and eventually lead to osmotic swelling and membrane rupture, releasing cellular contents including DAMPs (e.g., HMGB1, ATP).
- This combination of cytokine release and membrane rupture makes pyroptosis a highly inflammatory form of cell death, in deliberate contrast to the immunologically muted nature of apoptosis.

#### Canonical vs. Non-Canonical Pathways

| Pathway | Initiating Caspase | Trigger |
| --- | --- | --- |
| Canonical | Caspase-1 (via NLRP3, NLRC4, AIM2 inflammasomes) | PAMPs/DAMPs sensed by cytosolic pattern recognition receptors |
| Non-canonical | Caspase-4/5 (human), caspase-11 (mouse) | Direct cytosolic sensing of bacterial lipopolysaccharide (LPS) |

In the non-canonical pathway, caspase-4/5/11 directly cleave GSDMD independent of caspase-1, though downstream IL-1β/IL-18 maturation typically still requires caspase-1 (via a secondary NLRP3 inflammasome activation loop triggered by potassium efflux through GSDMD pores).

**Example**

A macrophage sensing intracellular LPS from a Gram-negative bacterial pathogen activates caspase-11 (non-canonical pathway) independent of the canonical NLRP3 inflammasome. Caspase-11 directly cleaves GSDMD, forming membrane pores. Potassium efflux through these pores then activates the canonical NLRP3 inflammasome, engaging caspase-1 to process IL-1β and IL-18 for secretion. The infected macrophage undergoes pyroptotic lysis, releasing both mature inflammatory cytokines and DAMPs, amplifying the local immune response against the pathogen — illustrating how the two pathways can operate sequentially rather than in isolation.

---

### Ferroptosis

#### Core Mechanism: Iron-Dependent Lipid Peroxidation

- Polyunsaturated fatty acids (PUFAs) incorporated into membrane phospholipids are susceptible to **lipid peroxidation**, a radical chain reaction.
- **Iron** (via Fenton chemistry) catalyzes the generation of reactive oxygen species that initiate and propagate lipid peroxidation.
- Under normal conditions, **GPX4**, using **glutathione (GSH)** as a reducing cofactor, converts toxic lipid hydroperoxides into non-toxic lipid alcohols, preventing accumulation of peroxidized lipids.
- When GPX4 activity or glutathione availability is insufficient, lipid peroxides accumulate to lethal levels, compromising membrane integrity and driving ferroptotic cell death.

#### Regulatory Axis

| Component | Role |
| --- | --- |
| System $x_c^-$ (cystine/glutamate antiporter, SLC7A11) | Imports cystine, required for glutathione synthesis |
| Glutathione (GSH) | Essential cofactor for GPX4 enzymatic activity |
| GPX4 | Central enzyme detoxifying lipid peroxides |
| ACSL4 | Promotes incorporation of PUFAs into membrane phospholipids, increasing ferroptosis susceptibility |
| Labile iron pool | Catalyzes lipid peroxidation via Fenton chemistry |

- Inhibition of System $x_c^-$ (e.g., by the compound **erastin**) depletes intracellular cystine, reducing glutathione synthesis and thereby impairing GPX4 function.
- Direct GPX4 inhibition (e.g., by **RSL3**) similarly leads to lipid peroxide accumulation independent of glutathione status.
- Iron chelators can rescue cells from ferroptosis, consistent with the iron-dependence that gives the pathway its name.

**Example**

Certain cancer cells with high metabolic demand for cystine (due to elevated protein synthesis) are particularly dependent on System $x_c^-$ activity to maintain glutathione levels. Treatment with erastin, which inhibits System $x_c^-$, depletes glutathione, impairs GPX4 function, and permits unchecked lipid peroxidation, driving these cells into ferroptosis. Because this mechanism does not require caspase activity or BAX/BAK-mediated MOMP, cells that have become resistant to conventional apoptosis-inducing chemotherapy (e.g., through BCL-2 overexpression) may remain susceptible to ferroptosis-inducing agents, an important consideration in developing therapies for treatment-resistant cancers [Unverified: specific therapeutic strategies and clinical translational status should be confirmed against current oncology literature].

---

### Comparison: Pyroptosis vs. Ferroptosis vs. Apoptosis

| Feature | Pyroptosis | Ferroptosis | Apoptosis |
| --- | --- | --- | --- |
| Executioner | Gasdermin D pores | Lipid peroxidation | Caspases |
| Trigger | Inflammasome activation (PAMPs/DAMPs) | Iron-dependent oxidative lipid damage | Diverse intrinsic/extrinsic stimuli |
| Inflammation | Highly pro-inflammatory (IL-1β/IL-18 release) | Context-dependent; can release DAMPs | Minimal ("immunologically silent") |
| Membrane integrity | Ruptures (gasdermin pores) | Ruptures (peroxidative damage) | Preserved until late (apoptotic bodies) |
| Key inhibitable node | Caspase-1/4/5/11, GSDMD | GPX4, System $x_c^-$, iron chelation | BCL-2 family, caspases |

---

### Diagram: Pyroptosis and Ferroptosis Mechanisms (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="22" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Pyroptosis vs. Ferroptosis (svg_diagram)</text>

<text x="160" y="55" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Pyroptosis</text>

<rect x="60" y="70" width="200" height="40" rx="6" fill="`#4a90d9`" />

<text x="160" y="95" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Inflammasome (NLRP3)</text>

<line x1="160" y1="110" x2="160" y2="140" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="60" y="140" width="200" height="40" rx="6" fill="#7ac36a" />
<text x="160" y="165" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Caspase-1 active</text>
<line x1="160" y1="180" x2="160" y2="210" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="60" y="210" width="200" height="40" rx="6" fill="#e8a33d" />
<text x="160" y="235" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">GSDMD cleaved</text>
<line x1="160" y1="250" x2="160" y2="280" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="60" y="280" width="200" height="40" rx="6" fill="#c94f4f" />
<text x="160" y="305" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Membrane pores, lysis</text>

<text x="480" y="55" font-size="13" text-anchor="middle" fill="#333" font-weight="bold">Ferroptosis</text>

<rect x="380" y="70" width="200" height="40" rx="6" fill="`#4a90d9`" />

<text x="480" y="95" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">GPX4 inhibited/depleted</text>

<line x1="480" y1="110" x2="480" y2="140" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="380" y="140" width="200" height="40" rx="6" fill="#7ac36a" />
<text x="480" y="165" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Glutathione insufficient</text>
<line x1="480" y1="180" x2="480" y2="210" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="380" y="210" width="200" height="40" rx="6" fill="#e8a33d" />
<text x="480" y="235" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Fe-catalyzed lipid ROS</text>
<line x1="480" y1="250" x2="480" y2="280" stroke="#333" stroke-width="2" marker-end="url(#p1)" />
<rect x="380" y="280" width="200" height="40" rx="6" fill="#c94f4f" />
<text x="480" y="305" font-size="11" text-anchor="middle" fill="#fff" font-weight="bold">Membrane peroxidation, lysis</text>
</svg>

---

### Diagram: Combined Pathway Logic

```mermaid
flowchart TD
    subgraph Pyroptosis
    PAMP[PAMP/DAMP sensed] --> Inflammasome[Inflammasome assembly: NLRP3/NLRC4/AIM2 + ASC]
    Inflammasome --> Casp1[Caspase-1 activated]
    LPS[Cytosolic LPS] --> Casp45[Caspase-4/5/11 activated - non-canonical]
    Casp1 --> GSDMD[GSDMD cleaved]
    Casp45 --> GSDMD
    Casp1 --> Cytokines[IL-1b, IL-18 matured]
    GSDMD --> Pore[N-terminal fragment forms pores]
    Pore --> Kefflux[K+ efflux]
    Kefflux -.amplifies.-> Inflammasome
    Pore --> PyroLysis[Pyroptotic lysis + DAMP release]
    Cytokines --> Inflammation[Inflammation]
    end

    subgraph Ferroptosis
    Cystine[System xc- imports cystine] --> GSH[Glutathione synthesized]
    GSH --> GPX4active[GPX4 active]
    GPX4active --> Detox[Lipid peroxides detoxified]
    Iron[Labile iron pool] --> Fenton[Fenton reaction generates ROS]
    PUFA[PUFA-phospholipids via ACSL4] --> Peroxidation[Lipid peroxidation]
    Fenton --> Peroxidation
    Detox -.prevents.-> Peroxidation
    Peroxidation -->|GPX4 insufficient| FerroLysis[Membrane damage, ferroptotic death]
    end
```

---

### Clinical / Applied Relevance

- **NLRP3 inflammasome inhibitors** are under investigation for inflammatory diseases where excessive pyroptosis and IL-1β release contribute to pathology (e.g., gout, certain autoinflammatory syndromes) [Unverified: specific compounds and current clinical development status should be confirmed against recent literature].
- Ferroptosis has been implicated in ischemia-reperfusion injury, neurodegeneration, and as a potential vulnerability in certain treatment-resistant cancers, particularly those with mesenchymal or drug-tolerant persister states [Unverified: mechanistic and clinical significance vary by context and should be confirmed against current primary literature].
- Gasdermin family proteins beyond GSDMD (e.g., GSDME) have been implicated in secondary pyroptotic-like death downstream of caspase-3 in certain contexts, linking apoptotic and pyroptotic machinery in some cell types [Inference: the generality and physiological significance of this crosstalk remains an active research area].

---

**Related Topics**

- Inflammasome Biology: NLRP3, NLRC4, and AIM2 Sensors
- Gasdermin Family Proteins and Pore-Forming Mechanisms
- Iron Metabolism and the Labile Iron Pool
- Lipid Peroxidation Chemistry and Antioxidant Defense Systems
- Regulated Cell Death in Cancer Therapy Resistance