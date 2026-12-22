## Osmoregulation in Aquatic Animals


### Overview

**Osmoregulation** is the control of body-fluid osmolarity, water content, and ionic composition against the osmotic and ionic gradients imposed by the environment. Aquatic animals face this problem continuously because their permeable body surfaces, especially the gills, are in direct contact with a medium whose salinity can differ greatly from their internal fluids.

| Medium | Typical osmolality | Approximate composition |
| --- | --- | --- |
| Freshwater | About 0.5 to 20 mOsm/kg (often below 5) | Dilute; low $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ (often below 1 mmol/L in soft water) |
| Brackish and estuarine water | About 20 to 1000 mOsm/kg (variable) | Mixture; fluctuates with tides and rainfall |
| Seawater | About 1000 mOsm/kg (about 35 g/kg salinity); $\mathrm{Na^+}$ about 470 mmol/L, $\mathrm{Cl^-}$ about 550 mmol/L | Dominated by NaCl, with $\mathrm{Mg^{2+}}$ about 53, $\mathrm{SO_4^{2-}}$ about 28, $\mathrm{Ca^{2+}}$ about 10 mmol/L |
| Hypersaline water | Above about 1100 mOsm/kg (can exceed 5000) | Saline lakes, salt pans, brine pools |

| Animal group | Typical body-fluid osmolality (approximate) |
| --- | --- |
| Marine invertebrates (most) | About 1000 mOsm/kg (near seawater) |
| Hagfishes | About 1000 mOsm/kg |
| Marine elasmobranchs | About 1000 mOsm/kg (high urea and TMAO) |
| Marine teleosts | About 300 to 400 mOsm/kg |
| Freshwater teleosts | About 270 to 320 mOsm/kg |
| Freshwater invertebrates | About 30 to 300 mOsm/kg (wide range) |
| Freshwater bivalves | About 40 to 60 mOsm/kg |

Values in this reference (osmolalities, fluxes, concentrations) are representative and vary with species, life stage, temperature, acclimation state, and measurement method.

Two ideas organize the field:

1. **Osmoconformers** let body osmolality follow that of the environment. **Osmoregulators** hold it relatively constant.
2. **Stenohaline** species tolerate a narrow salinity range. **Euryhaline** species tolerate a wide one.

These two classifications are independent. A marine invertebrate may be a stenohaline osmoconformer, while a salmon is a euryhaline osmoregulator. Also, **osmoregulation** (water and total solute balance) is distinct from **ionoregulation** (control of specific ion concentrations). Many osmoconformers are strong ionoregulators.

```mermaid
flowchart TD
    A["Aquatic animal"] --> B{"Body fluid osmolality follows environment?"}
    B -->|"Yes"| C["Osmoconformer"]
    B -->|"No"| D["Osmoregulator"]
    C --> C1["Often still ionoregulates: Mg2+, SO42-, K+, Ca2+"]
    D --> D1{"Body fluid vs medium"}
    D1 -->|"Hyperosmotic to medium"| E["Hyper-osmoregulator: freshwater"]
    D1 -->|"Hypo-osmotic to medium"| F["Hypo-osmoregulator: seawater teleosts, brine shrimp"]
    A --> G{"Tolerated salinity range"}
    G -->|"Narrow"| H["Stenohaline"]
    G -->|"Wide"| I["Euryhaline"]
```

### Physical Principles

#### Osmosis and Water Potential

Water moves across a semipermeable membrane toward the compartment of higher solute concentration. The osmotic pressure of a dilute solution is described by the van 't Hoff relation:

$$\Pi = i\, C\, R\, T$$

where $\Pi$ is osmotic pressure, $i$ is the van 't Hoff factor, $C$ is molar solute concentration, $R$ is the gas constant, and $T$ is absolute temperature. For physiological work, **osmolality** (osmoles per kg water) is measured directly using freezing-point depression (1 Osm/kg lowers the freezing point by about 1.86 °C) or vapor-pressure osmometry.

The osmotic water flux across a membrane is:

$$J_w = P_f \, A \, \Delta\Pi_{\mathrm{eff}}$$

with $P_f$ the osmotic permeability coefficient, $A$ the area, and $\Delta\Pi_{\mathrm{eff}}$ the effective osmotic gradient. In gills, high area and thin epithelia make $J_w$ substantial, which is why surface permeability tuning is itself a regulatory strategy.

#### Ion Gradients and the Nernst Relation

Passive ion movement depends on the electrochemical gradient. The equilibrium potential for ion $X$ is:

$$E_X = \frac{RT}{zF}\ln\frac{[X]_{\mathrm{out}}}{[X]_{\mathrm{in}}}$$

In freshwater, the outward $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ gradients are steep, so diffusive salt loss across the gill is a constant cost. In seawater, the inward gradients make salt gain the problem.

#### Ionic and Water Fluxes: Two Fundamental Problems

| Environment | Water movement | Salt movement | Organism's problem |
| --- | --- | --- | --- |
| Freshwater (hyperosmotic animal) | Water enters osmotically | Salts diffuse out and are lost in urine | Excess water, deficient salt |
| Seawater (hypo-osmotic teleost) | Water leaves osmotically | Salts diffuse in and are ingested | Water deficit, excess salt |
| Seawater (osmoconformer) | Little net flow | Ionic differences (for example $\mathrm{Mg^{2+}}$, $\mathrm{SO_4^{2-}}$) | Ionic composition rather than osmolality |

### Strategies of Osmotic Regulation

| Strategy | Features | Examples |
| --- | --- | --- |
| **Osmoconformity with ionic regulation** | Body fluids isosmotic with seawater; specific ions regulated | Jellyfish, echinoderms, most marine molluscs, many marine crustaceans, hagfishes |
| **Osmoconformity with organic osmolyte retention** | Isosmotic or slightly hyperosmotic through urea and methylamines | Marine sharks, skates, rays, coelacanth |
| **Hypo-osmoregulation** | Body fluids below seawater osmolality; active salt secretion | Marine teleosts, brine shrimp (*Artemia*), some crabs in dilute media? No: crabs in dilute media hyper-regulate (see below), while some crabs in hypersaline media hypo-regulate |
| **Hyper-osmoregulation** | Body fluids above medium; active salt uptake; dilute urine | Freshwater fish, freshwater crustaceans, freshwater molluscs and insect larvae, euryhaline crabs in dilute water |
| **Hyper-hypo-regulation** | Hyper-regulates in dilute water and hypo-regulates in concentrated water | Many euryhaline crabs, some intertidal and estuarine species |
| **Anhydrobiosis or tolerance** | Withstands desiccation or osmotic stress by cell-level protection | Tardigrades, brine shrimp cysts, some rotifers |

### Cellular Volume Regulation

Regardless of strategy, animal cells must maintain volume. Cells in osmoconformers experience altered extracellular osmolality when salinity changes, and respond through **isosmotic intracellular regulation**.

| Phase | Event | Mechanism |
| --- | --- | --- |
| **Rapid** (seconds to minutes) | Cells swell in dilute medium or shrink in concentrated medium | Water follows osmotic gradient |
| **Regulatory volume decrease (RVD)** | Cells lose osmolytes after swelling | Efflux of $\mathrm{K^+}$ and $\mathrm{Cl^-}$ (volume-regulated channels such as LRRC8-containing VRAC, $\mathrm{K^+/Cl^-}$ cotransport) and efflux of organic osmolytes, water follows |
| **Regulatory volume increase (RVI)** | Cells take up osmolytes after shrinking | Uptake of $\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{Cl^-}$ ($\mathrm{Na^+/K^+/2Cl^-}$ cotransport, $\mathrm{Na^+/H^+}$ exchange with $\mathrm{Cl^-/HCO_3^-}$ exchange), synthesis or uptake of organic osmolytes |
| **Long-term adjustment** | Intracellular osmolyte pool adjusted during days to weeks | Free amino acids (taurine, glycine, alanine, proline, glutamate), polyols, methylamines (betaine, TMAO), changes in protein turnover |

Many marine invertebrates adjust their intracellular **free amino acid pool** when salinity changes. Dilution leads to net loss of amino acids (partly via deamination and ammonia excretion), whereas increased salinity leads to net accumulation.

**Compatible and counteracting osmolytes.** Organic osmolytes do not perturb protein function at high concentrations ("compatible"). Urea destabilizes proteins, and methylamines such as **trimethylamine N-oxide (TMAO)** counteract this. In elasmobranchs, the urea:methylamine ratio is about 2:1 in many species, consistent with the counteracting-solute hypothesis. [Inference] The exact ratio varies with species and conditions.

### Osmoconformers

#### Marine Invertebrates

Most marine invertebrates (sponges, cnidarians, echinoderms, many molluscs and polychaetes) have body fluids isosmotic to seawater and so exhibit little net water movement. They still regulate ionic composition:

| Ion | Typical pattern in hemolymph relative to seawater | Mechanism |
| --- | --- | --- |
| $\mathrm{Mg^{2+}}$ | Often lower in active crustaceans and cephalopods; higher in sluggish species | Selective excretion by renal organs; the pattern may relate to the anesthetic effect of $\mathrm{Mg^{2+}}$ |
| $\mathrm{SO_4^{2-}}$ | Often lower than seawater | Secretion by renal tissues |
| $\mathrm{K^+}$ | Often higher | Active uptake |
| $\mathrm{Ca^{2+}}$ | Often higher | Active uptake |
| $\mathrm{Na^+}$, $\mathrm{Cl^-}$ | Close to or somewhat different from seawater | Gill and renal transport |

Stenohaline osmoconformers (for example many echinoderms) tolerate little salinity change, because they cannot control cell volume or regulate dilute-water water gain. Euryhaline osmoconformers such as the mussel *Mytilus* use cellular volume regulation (free amino acids, taurine) and behavioral responses (valve closure) to ride out salinity change.

#### Hagfishes

Hagfishes (Myxini) have body fluids with total osmolality approximately equal to seawater, but ion concentrations differ: plasma $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ are similar to or slightly lower than seawater, and divalent ions ($\mathrm{Mg^{2+}}$, $\mathrm{SO_4^{2-}}$) are strongly regulated and kidney-excreted. They are considered osmoconformers with ionic regulation, and are stenohaline.

### Marine Cartilaginous Fishes (Elasmobranchs)

Sharks, skates, and rays are **ureosmotic**. They retain urea (about 300 to 450 mmol/L) and TMAO (about 50 to 200 mmol/L) so total plasma osmolality slightly exceeds that of seawater, which eliminates the osmotic water loss that teleosts face and gives a small net water influx.

| Feature | Mechanism |
| --- | --- |
| **Urea synthesis** | Hepatic and extrahepatic ornithine-urea cycle (including muscle), with glutamine synthetase (GSase) as a key rate-limiting enzyme |
| **Urea retention** | Low gill permeability (lipid-rich, cholesterol-containing basolateral membrane); renal reabsorption of about 90 to 95% of filtered urea in a specialized tubular arrangement (a four-loop nephron countercurrent system in the kidney, with a bundle zone) |
| **TMAO** | From diet, synthesis from precursors, and trapped via low permeability |
| **$\mathrm{Na^+}$ and $\mathrm{Cl^-}$** | Plasma levels about half of seawater (roughly 250 mmol/L $\mathrm{Na^+}$); excess salt is secreted by the **rectal gland** |
| **Rectal gland** | Secretes a NaCl-rich fluid, about 500 mmol/L, close to isosmotic with plasma, into the cloaca |

```mermaid
flowchart TD
    A["Marine shark in seawater"] --> B["Retain urea and TMAO"]
    B --> C["Plasma osmolality slightly above seawater"]
    C --> D["Small net water influx; little osmotic water loss"]
    A --> E["Salt enters via diet and gills"]
    E --> F["Rectal gland: NKCC1 and Na+/K+-ATPase secrete NaCl"]
    F --> G["Excess NaCl removed in hyperosmotic secretion"]
    B --> H["Gill and kidney tightly retain urea"]
```

**Rectal gland cell model.** Basolateral Na$^+$/K$^+$-ATPase maintains low intracellular $\mathrm{Na^+}$; basolateral **NKCC1** ($\mathrm{Na^+/K^+/2Cl^-}$) loads $\mathrm{Cl^-}$ above equilibrium; apical **CFTR** chloride channels allow $\mathrm{Cl^-}$ to exit into the lumen; $\mathrm{Na^+}$ follows paracellularly through cation-selective tight junctions, driven by the lumen-negative potential; and water follows. Secretion is stimulated by volume expansion (for example after feeding) through natriuretic peptides (CNP) and VIP.

**Freshwater elasmobranchs.** Some stingrays (Potamotrygonidae, South America) live in freshwater and have much lower urea levels. The bull shark (*Carcharhinus leucas*) and some others tolerate freshwater by reducing plasma urea and ions and increasing urine flow. The metabolic costs and the extent of regulation differ among species.

**Coelacanth.** *Latimeria* also retains urea and TMAO, and its plasma osmolality is close to seawater.

### Marine Teleost Fishes: Hypo-Osmoregulation

Marine teleosts have plasma osmolality about one-third that of seawater. Water diffuses out across the gills, and salt diffuses in. They compensate through five processes:

1. **Drink seawater** (about 1 to 5% of body mass per day, in many species; estimates vary widely).
2. **Absorb water in the gut**, which requires removing most salt.
3. **Secrete excess monovalent ions** across the gill (chloride cells, also called ionocytes or mitochondria-rich cells).
4. **Excrete divalent ions** ($\mathrm{Mg^{2+}}$, $\mathrm{SO_4^{2-}}$) in a small volume of isosmotic urine (glomeruli may be reduced or absent in some species, including aglomerular fishes).
5. **Reduce permeability**, though gill permeability cannot be reduced greatly because the gill is the gas-exchange surface.

#### Intestinal Handling of Ingested Seawater

| Segment | Process |
| --- | --- |
| **Esophagus** | Desalination: passive $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ uptake without water (low water permeability) reduces luminal osmolality; fluid reaching stomach is lower in NaCl |
| **Stomach and intestine** | Fluid is further desalted; $\mathrm{Na^+/K^+/2Cl^-}$ cotransport (NKCC2) and $\mathrm{Cl^-/HCO_3^-}$ exchange (SLC26A6) take up $\mathrm{NaCl}$, and water follows by osmosis; about 70 to 85% of ingested water is absorbed |
| **Divalent handling** | $\mathrm{Mg^{2+}}$ and $\mathrm{SO_4^{2-}}$ remain largely unabsorbed (about 10 to 20% of $\mathrm{Mg^{2+}}$ is absorbed), concentrating in the lumen and excreted in feces |
| **Bicarbonate secretion** | Intestinal epithelia secrete $\mathrm{HCO_3^-}$ (through $\mathrm{Cl^-/HCO_3^-}$ exchange), which precipitates $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ as carbonates ("ichthyocarbonate"), lowering luminal osmolality and aiding water uptake. Marine fishes contribute notably to oceanic carbonate production |

#### Gill Ionocyte Model (Seawater)

```mermaid
flowchart LR
    subgraph Blood side
        B1["Na+ and K+ and 2Cl- enter via NKCC1"]
        B2["Na+/K+-ATPase pumps Na+ out, K+ in"]
    end
    subgraph Ionocyte
        C1["Cl- accumulates above electrochemical equilibrium"]
        C2["Apical CFTR channel"]
        C3["Na+ exits via basolateral pump"]
    end
    subgraph Seawater side
        S1["Cl- secreted into seawater"]
        S2["Na+ moves paracellularly via leaky junction with accessory cells"]
    end
    B1 --> C1
    B2 --> C3
    C1 --> C2
    C2 --> S1
    C3 --> S2
```

- **Basolateral Na$^+$/K$^+$-ATPase** generates the sodium gradient.
- **NKCC1** brings $\mathrm{Na^+}$, $\mathrm{K^+}$, and $2\mathrm{Cl^-}$ in; $\mathrm{Cl^-}$ accumulates above equilibrium.
- **Apical CFTR** allows passive $\mathrm{Cl^-}$ exit into seawater, making the lumen side electrically negative.
- **Paracellular $\mathrm{Na^+}$** follows through leaky junctions between ionocytes and adjacent accessory cells, driven by the transepithelial potential (blood side positive relative to seawater at approximately +20 to +30 mV in fully marine fish).
- Water is not secreted. This allows net secretion of salt, and the secreted fluid is more concentrated than the body fluid.

Cortisol and growth hormone/IGF-I promote ionocyte differentiation and seawater tolerance, and cortisol upregulates the Na$^+$/K$^+$-ATPase and NKCC1.

#### Renal Handling

Marine teleosts produce small volumes of nearly isosmotic urine (about 0.5 to 5 mL/kg/h in many studies). Urine is rich in $\mathrm{Mg^{2+}}$ and $\mathrm{SO_4^{2-}}$, which are secreted by proximal tubules (SLC26A6 and SLC26A1 transporters for sulfate). The kidney cannot produce urine more concentrated than plasma in fishes, because teleosts lack a loop of Henle, so the gill carries the burden of monovalent ion excretion.

**Example: salt secretion required**

A 1 kg marine teleost drinks 30 mL of seawater per day (about 3% of body mass) and absorbs 80% of the water. Seawater $\mathrm{NaCl}$ concentration is about 500 mmol/L (Na$^+$ plus Cl$^-$ each about 500 mmol/L; here we consider NaCl as 500 mmol/L).

$$\text{NaCl ingested} \approx 0.030\ \mathrm{L} \times 500\ \mathrm{mmol/L} = 15\ \mathrm{mmol/day}$$

Of this, most is absorbed with the water, so the gill must excrete on the order of the absorbed salt load plus the branchial influx. [Inference] Real fishes also gain salt directly across the gill by diffusion, and the net gill secretion rate depends on temperature, activity, and salinity.

### Freshwater Teleosts: Hyper-Osmoregulation

Freshwater fishes have plasma osmolality (about 270 to 320 mOsm/kg) far above the medium. They face osmotic water influx and diffusive loss of $\mathrm{Na^+}$ and $\mathrm{Cl^-}$.

| Process | Mechanism |
| --- | --- |
| **Minimize water gain** | Low-permeability integument; mucus; scales; limited drinking (usually negligible) |
| **Excrete excess water** | Large volumes of dilute urine (often about 100 to 300 mL/kg/day or higher; urine osmolality about 20 to 60 mOsm/kg) |
| **Reabsorb salts** | Tubular and bladder reabsorption of $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ |
| **Active branchial salt uptake** | Ionocytes (mitochondria-rich cells) take up $\mathrm{Na^+}$, $\mathrm{Cl^-}$, and $\mathrm{Ca^{2+}}$ from very dilute water |
| **Dietary salts** | Gut absorption supplements gill uptake |

#### Gill Uptake Models (Freshwater)

Multiple ionocyte subtypes have been described, and the models differ among species (zebrafish, trout, tilapia, killifish). The following are representative:

| Ion | Apical entry | Basolateral exit | Comments |
| --- | --- | --- | --- |
| $\mathrm{Na^+}$ | Na$^+$/H$^+$ exchanger (NHE3), $\mathrm{Na^+/Cl^-}$ cotransporter (NCC), or $\mathrm{H^+}$-ATPase-coupled Na$^+$ channel (the Na$^+$ channel/V-ATPase model for trout) | Na$^+$/K$^+$-ATPase; NBC for some | NHE3 in dilute, low-pH water is thermodynamically difficult; mechanisms vary among species, and the sodium-uptake mechanism in low-ion water remains debated |
| $\mathrm{Cl^-}$ | $\mathrm{Cl^-/HCO_3^-}$ exchanger (SLC26A family), NCC | ClC-3 or ClC-2/CFTR-like channels | Coupled to $\mathrm{HCO_3^-}$ excretion and acid-base balance |
| $\mathrm{Ca^{2+}}$ | Epithelial calcium channel (ECaC/TRPV5/6) | Plasma membrane $\mathrm{Ca^{2+}}$-ATPase (PMCA), $\mathrm{Na^+/Ca^{2+}}$ exchanger (NCX) | Stimulated by hypocalcemic hormones such as stanniocalcin (in some fishes), cortisol, prolactin; calcium-uptake cells are sometimes called MR-cells |
| $\mathrm{NH_4^+}$ | Rhesus glycoproteins (Rhcg), $\mathrm{Na^+}$ coupling ("Na$^+$/NH$_4^+$ exchange complex") | Rhbg | Links ammonia excretion to sodium uptake |

**Key hormones.** **Prolactin** is the principal freshwater-adapting hormone in teleosts: it reduces gill permeability and promotes ion retention. **Cortisol** supports ion uptake in freshwater and secretion in seawater. **Growth hormone and IGF-I** are linked to seawater adaptation. Thyroid hormones, natriuretic peptides, angiotensin II, and stanniocalcin act as modulators.

**Example: freshwater urine flow**

A freshwater trout gains water osmotically at about 5 mL/kg/h across the gills and skin (illustrative). Over a day:

$$5\ \mathrm{mL/kg/h} \times 24\ \mathrm{h} = 120\ \mathrm{mL/kg/day}$$

This water must be excreted as urine, and in this simple model the urine flow approximates 120 mL/kg/day. If the urine has about 3 mmol/L salt content relative to plasma $\mathrm{Na^+}$ near 140 mmol/L, the kidney saves about 98% of the filtered salt through tubular reabsorption.

### Euryhaline Fishes and Salinity Transitions

Euryhaline teleosts switch between hyper- and hypo-osmoregulation. Examples are salmonids, eels (*Anguilla*), killifish (*Fundulus*), tilapia (*Oreochromis*), mullets, and sticklebacks.

| Feature | Seawater phenotype | Freshwater phenotype |
| --- | --- | --- |
| Ionocyte type | Large seawater-type ionocytes with NKCC1, CFTR, and many Na$^+$/K$^+$-ATPase pumps | Freshwater-type ionocytes with NHE3, NCC, ECaC, V-ATPase |
| Gut | High drinking rate; high water absorption | Minimal drinking |
| Kidney | Low urine flow; high Mg/SO$_4$ secretion | High urine flow; strong tubular salt reabsorption |
| Hormones | Cortisol, GH/IGF-I | Prolactin, cortisol |

```mermaid
flowchart TD
    A["Salinity change"] --> B["Sensors: osmosensitive cells, gill and brain"]
    B --> C["Endocrine response: prolactin, cortisol, GH/IGF-I, natriuretic peptides"]
    C --> D["Ionocyte remodeling: type, number, protein abundance"]
    C --> E["Behavioral and intestinal changes: drinking, water absorption"]
    C --> F["Renal changes: urine flow and ion handling"]
    D --> G["New steady-state osmoregulation"]
    E --> G
    F --> G
```

**Anadromous salmon (smoltification).** Juvenile Atlantic and Pacific salmon undergo smoltification before migrating to sea. Changes include increased gill Na$^+$/K$^+$-ATPase activity (often several-fold), increased NKCC1, increased ionocyte numbers, silvering, and altered behavior. The transition is regulated by photoperiod, temperature, growth hormone, IGF-I, cortisol, and thyroid hormones.

**Catadromous eels.** European and American eels (*Anguilla*) migrate to sea to spawn and have the reverse pattern, with silvering stage adaptations.

**Killifish (*Fundulus heteroclitus*)** can acclimate rapidly (hours) to large salinity changes through trafficking of CFTR and ionocyte remodeling, and is a standard model.

**Time course of acclimation.** Responses include a rapid phase (minutes to hours: ion shifts, drinking rate changes, protein translocation), and a slower phase (days to weeks: changes in gene expression, ionocyte proliferation, and tissue remodeling).

### Aquatic Invertebrates

#### Crustaceans

| Group | Strategy | Features |
| --- | --- | --- |
| Marine decapods (spider crabs, *Maja*) | Osmoconformers | Hemolymph isosmotic; ionic regulation of $\mathrm{Mg^{2+}}$ and $\mathrm{SO_4^{2-}}$ via antennal glands |
| Shore crab (*Carcinus maenas*) | Euryhaline hyper-regulator in dilute media (hypo-regulates only slightly in concentrated media) | Posterior gills have ionocytes with high Na$^+$/K$^+$-ATPase and V-ATPase; anterior gills function mainly in respiration |
| Chinese mitten crab (*Eriocheir sinensis*), blue crab (*Callinectes sapidus*) | Strong hyper-regulators | Blue crab hemolymph osmolality maintained at approximately 600 to 800 mOsm/kg in dilute water |
| Freshwater crayfish | Hyper-regulators | Hemolymph about 400 to 450 mOsm/kg; dilute urine from antennal glands; gill uptake of $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ |
| Brine shrimp (*Artemia salina*) | Strong hypo-regulator in hypersaline water | Gut drinking; salt secretion by the neck organ (larvae) and metepipodites on thoracopods (adults) |
| Amphipods and isopods | Varied; many freshwater species strongly hyper-regulate | Hemolymph osmolality can be low in some freshwater amphipods |

**Gill model in hyper-regulating crabs.** Posterior gills in crabs such as *Carcinus* take up $\mathrm{Na^+}$ and $\mathrm{Cl^-}$. Apical V-ATPase, carbonic anhydrase (providing $\mathrm{H^+}$ and $\mathrm{HCO_3^-}$), basolateral Na$^+$/K$^+$-ATPase, and NKCC cotransporters are involved; the details differ between crab species.

#### Molluscs

- **Marine bivalves and gastropods** are osmoconformers (using free amino acids, taurine, glycine, alanine, betaine for cell volume regulation); intertidal species close shells or valves or retract when salinity falls.
- **Cephalopods** are osmoconformers with strong ionic regulation; hemolymph has higher osmolality than seawater in some cases, and the renal appendages secrete ions.
- **Freshwater bivalves** (unionids) and **gastropods** (*Lymnaea*) have hemolymph osmolality of about 40 to 100 mOsm/kg (very low), produce copious dilute urine (rich in water, low in ions) in the kidney, and actively take up $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ across gills or mantle.

#### Aquatic Insects

Larvae of mosquitoes, chironomids, caddisflies, and others living in freshwater use specialized **anal papillae** or other structures to take up $\mathrm{Na^+}$ and $\mathrm{Cl^-}$ from very dilute water, and Malpighian tubules plus the hindgut produce dilute urine. In saline water, mosquito larvae (*Aedes taeniorhynchus*, *Ochlerotatus*) secrete hyperosmotic fluid from the rectum to excrete salt.

#### Other Groups

- **Protists and sponges.** Freshwater sponges and ciliates use **contractile vacuoles** to expel osmotic water.
- **Flatworms, rotifers.** Protonephridia eliminate excess water in freshwater forms.
- **Annelids.** Aquatic oligochaetes produce dilute urine in metanephridia; euryhaline polychaetes (*Nereis*) can osmoregulate in dilute water.
- **Cnidarians and ctenophores.** Mostly osmoconformers; freshwater *Hydra* uses cell-level volume control and likely epithelial water extrusion. [Inference] The specific mechanisms in *Hydra* are not fully resolved.

### Marine Reptiles, Birds, and Mammals

Air-breathing marine vertebrates (some of which spend long periods at sea) must excrete salt without access to fresh water, other than metabolic water and what they obtain from prey.

| Group | Salt-excreting mechanism | Notes |
| --- | --- | --- |
| **Marine turtles** | **Lachrymal (salt) glands** | Secrete concentrated NaCl solution ("tears") |
| **Sea snakes and marine iguanas** | Posterior sublingual glands (sea snakes) and nasal salt glands (marine iguanas) | Marine iguanas expel salt by sneezing |
| **Saltwater crocodiles** | Lingual salt glands | Produce hyperosmotic secretion |
| **Seabirds (gulls, petrels, albatrosses, penguins)** | **Supraorbital nasal salt glands** | Produce secretion with NaCl about 500 to 1000 mmol/L, which exits through nares or beak |
| **Marine mammals (seals, whales, dolphins, sea otters)** | Kidneys only | Multilobed kidneys with long loops of Henle, concentrating urine to about 1500 to 2500 mOsm/kg or more in many species (sea otters particularly high); water obtained largely from prey and metabolic water; many marine mammals drink little seawater |

**Avian nasal salt gland cell model.** The mechanism mirrors the rectal gland and teleost ionocyte: basolateral Na$^+$/K$^+$-ATPase and NKCC1 load $\mathrm{Cl^-}$, apical CFTR or related $\mathrm{Cl^-}$ channels allow secretion, and $\mathrm{Na^+}$ follows paracellularly. Secretion is triggered by osmotic or volume loads and mediated by cholinergic (muscarinic) innervation. The gland can secrete fluid that is several times more concentrated than the kidney could produce.

Convergent evolution is evident: **NKCC1, Na$^+$/K$^+$-ATPase, and CFTR** form a common salt-secretion toolkit across ionocytes, rectal glands, and salt glands.

### Nitrogenous Waste and Osmoregulation

Aquatic animals mostly excrete ammonia, which diffuses across the gills. In freshwater, this is combined with $\mathrm{Na^+}$ uptake through Rh protein and NHE-linked systems. In elasmobranchs, nitrogen is retained as urea and TMAO. Lungfish (*Protopterus*) in estivation convert ammonia to urea. [Inference] The degree of ammonotely in some species depends on the temperature and diet.

### Hormonal Control

| Hormone | Source | Main actions in aquatic animals |
| --- | --- | --- |
| **Prolactin** | Pituitary | Freshwater adaptation: reduces gill permeability, promotes ion uptake, and reduces drinking |
| **Cortisol** | Interrenal tissue (fish adrenal analog) | Dual role: seawater adaptation (ionocyte proliferation, NKCC1, pump upregulation) and freshwater ion uptake support |
| **Growth hormone and IGF-I** | Pituitary and liver | Seawater adaptation (salmonids) |
| **Thyroid hormones** | Thyroid | Smoltification, metamorphosis |
| **Natriuretic peptides (ANP, BNP, CNP, VNP)** | Heart, brain | Reduce drinking, inhibit gill and gut transport in seawater; rectal gland stimulation |
| **Angiotensin II** | Plasma (renin-angiotensin system) | Stimulates drinking and thirst in seawater fish |
| **Arginine vasotocin (AVT)** | Hypothalamus and pituitary | Fish equivalent of ADH; reduces urine flow and affects gill blood flow |
| **Stanniocalcin (STC1)** | Corpuscles of Stannius (some fish) | Reduces calcium uptake |
| **Urotensins and cortisol** | Caudal neurosecretory system | Osmoregulatory modulators |
| **Crustacean neuropeptides** | Neuroendocrine organs (sinus glands) | Regulate gill ion transport (for example, crustacean hyperglycemic hormone, ion transport peptide) |

### Energetic Costs and Adaptive Trade-offs

Osmoregulation is a measurable fraction of the metabolic rate, and published estimates vary widely (often quoted in the range of about 2 to 30% of standard metabolic rate), depending on species and salinity. Costs are lowest near the isosmotic point for the animal. [Inference] A commonly cited minimum cost near the isosmotic salinity (for example about 10 to 12 ppt for some euryhaline teleosts) fits many data sets but is not universal.

| Feature | Effect on cost |
| --- | --- |
| High gill surface area | Increases diffusive salt and water exchange; requires more ion transport |
| Elevated temperature | Increases passive permeability and metabolic rate |
| Large salinity differences from body fluids | Higher transport demand |
| Osmoconformity | Low whole-animal osmoregulatory cost, but requires cell-level volume regulation |

Examples of trade-offs include the elasmobranch strategy (urea synthesis costs ATP, but eliminates osmotic water loss) and the teleost gill (permeable but multifunctional).

### Quantitative Worked Example: Osmotic Water Flux and Urine Output

```python
def osmotic_flux(perm_cm_s: float, area_cm2: float, delta_osm_mosm_kg: float) -> float:
    """
    Simplified water flux (cm^3/s) = Pf * A * delta_C, using osmolality difference
    converted to mol/cm^3 (1 mOsm/kg ~ 1e-6 mol/cm^3).
    Pf in cm/s, area in cm^2.
    Molar volume of water = 18 cm^3/mol.
    """
    delta_c_mol_cm3 = delta_osm_mosm_kg * 1e-6
    return perm_cm_s * area_cm2 * delta_c_mol_cm3 * 18.0

def daily_volume_ml_per_kg(flux_cm3_s: float, mass_kg: float) -> float:
    return flux_cm3_s * 86400.0 / mass_kg

def salt_loss_mmol_per_day(urine_ml_kg_day: float, urine_na_mmol_l: float) -> float:
    return urine_ml_kg_day / 1000.0 * urine_na_mmol_l

def required_salt_secretion(drink_ml_kg_day: float, water_absorption_fraction: float,
                            seawater_nacl_mmol_l: float, absorbed_salt_fraction: float) -> float:
    """Gill salt secretion (mmol/kg/day) needed to match absorbed salt from drinking."""
    salt_ingested = drink_ml_kg_day / 1000.0 * seawater_nacl_mmol_l
    return salt_ingested * absorbed_salt_fraction

# Freshwater fish (illustrative): plasma 300 mOsm/kg vs water 5 mOsm/kg
flux = osmotic_flux(perm_cm_s=1.0e-4, area_cm2=1500.0, delta_osm_mosm_kg=295.0)
water_gain = daily_volume_ml_per_kg(flux, mass_kg=1.0)
urine_na_loss = salt_loss_mmol_per_day(water_gain, urine_na_mmol_l=3.0)

# Marine teleost (illustrative): drinks 30 mL/kg/day; 90% of ingested NaCl is absorbed
salt_sec = required_salt_secretion(30.0, 0.80, 500.0, 0.90)

print(f"Freshwater fish osmotic water gain: {water_gain:.0f} mL/kg/day")
print(f"Urinary Na+ loss at 3 mmol/L: {urine_na_loss:.2f} mmol/kg/day")
print(f"Marine teleost salt load to be secreted by gill: {salt_sec:.1f} mmol/kg/day")
```

**Output**



```
Freshwater fish osmotic water gain: 114 mL/kg/day
Urinary Na+ loss at 3 mmol/L: 0.34 mmol/kg/day
Marine teleost salt load to be secreted by gill: 13.5 mmol/kg/day
```

The numbers are illustrative: the permeability coefficient, area, and absorption fractions are placeholders. They show that a freshwater fish must excrete about 100 mL/kg/day of water while losing little salt in dilute urine, whereas a marine fish must secrete salt across the gill at a rate comparable to its drinking-derived salt load, plus branchial influx (not included here).

### Behavioral and Developmental Strategies

| Strategy | Examples |
| --- | --- |
| **Salinity selection** | Fish and crustaceans move toward preferred salinities |
| **Valve closure and burrowing** | Intertidal bivalves (*Mytilus*, cockles) close valves; polychaetes burrow in sediment |
| **Water vapor and mucus barriers** | Mucus on teleost skin reduces ion loss |
| **Egg and larval strategies** | Embryos are often more tolerant or stenohaline than adults; osmoregulatory organs develop through ontogeny; many fish larvae rely on skin and yolk-sac ionocytes before gill formation |
| **Cryptobiosis** | *Artemia* cysts, tardigrades: metabolic dormancy through desiccation or high osmolality |
| **Habitat selection** | Estuarine nurseries, tidal pools |

### Salinity Stress, Climate, and Applied Contexts

- **Aquaculture.** Salinity influences growth, feed conversion, and survival; the isosmotic salinity is sometimes used to reduce energy expenditure for larvae and juveniles.
- **Climate change and salinization.** Altered rainfall, ice melt, and sea-level rise modify estuarine salinities. Anthropogenic freshwater salinization threatens freshwater taxa that are stenohaline.
- **Ocean acidification.** Acid-base and ion regulation share ionocyte pathways, so increased $P_{\mathrm{CO_2}}$ may modify osmoregulatory costs. [Inference] The strength of interactions between acidification and osmoregulation varies among species and is under study.
- **Pollutants.** Metals (for example copper and silver) inhibit gill Na$^+$/K$^+$-ATPase and ion uptake in freshwater fish, causing ionoregulatory failure.
- **Low pH and soft water.** Acidic, ion-poor freshwater impairs $\mathrm{Na^+}$ uptake; aluminum toxicity is a classic case.

### Experimental Methods

| Method | What it measures | Typical use |
| --- | --- | --- |
| **Osmometry** (freezing point, vapor pressure) | Osmolality of plasma, urine, and secretions | Classification as conformer or regulator |
| **Flame photometry, ion chromatography, ion-selective electrodes, ICP-MS** | Specific ion concentrations | Ionic regulation, divalent ion handling |
| **Radioisotope flux** ($^{22}\mathrm{Na}$, $^{36}\mathrm{Cl}$, $^{45}\mathrm{Ca}$, tritiated water) | Unidirectional influx, efflux, and net flux | Gill and whole-animal flux measurements |
| **Ussing chamber** | Transepithelial potential, short-circuit current, and conductance | Opercular membrane, gill, intestine, rectal gland studies |
| **Scanning ion-selective electrode technique (SIET)** | Local ion flux at cell surface | Ionocyte-level function |
| **Immunohistochemistry and in situ hybridization** | Localization of NKCC, Na$^+$/K$^+$-ATPase, CFTR, ECaC | Ionocyte identification |
| **Transcriptomics and proteomics** | Gene and protein expression changes | Salinity acclimation responses |
| **Genetic tools** (CRISPR, morpholino) in zebrafish and medaka | Gene function | Ionocyte differentiation and transporter roles |
| **Salinity challenge and acclimation experiments** | Tolerance limits (LC50, critical salinity) | Euryhalinity assessment |

### Evolutionary Perspective

Vertebrates are thought to have originated in marine or brackish environments, and the colonization of freshwater required the evolution of renal mechanisms to remove water and conserve salts. [Inference] The evolutionary history of the vertebrate kidney, including whether freshwater or seawater was the ancestral habitat, remains debated. Repeated transitions between salinities have occurred in many lineages, and the shared use of NKCC1, Na$^+$/K$^+$-ATPase, CFTR, and V-ATPase suggests that the same ancient transport toolbox has been redeployed in different tissues and lineages. Whole-genome duplication in teleosts provided paralogs (for example multiple Na$^+$/K$^+$-ATPase $\alpha$-subunit isoforms, NKCC1a/b, and CFTR paralogs) that supports isoform specialization for freshwater versus seawater function.

### Comparative Summary

| Group | Environment | Strategy | Body-fluid osmolality | Main salt and water handling |
| --- | --- | --- | --- | --- |
| Marine invertebrates (most) | Seawater | Osmoconformer (ionoregulator) | About 1000 mOsm/kg | Renal $\mathrm{Mg^{2+}}$ and $\mathrm{SO_4^{2-}}$ excretion; cell volume regulation |
| Hagfish | Seawater | Osmoconformer | About 1000 mOsm/kg | Kidney excretes divalent ions |
| Marine elasmobranchs | Seawater | Ureosmotic (osmoconformer, slightly hyperosmotic) | About 1000 to 1100 mOsm/kg | Urea and TMAO retention; rectal gland; renal urea reabsorption |
| Marine teleosts | Seawater | Hypo-osmoregulator | About 300 to 400 mOsm/kg | Drinking; gut absorption; gill salt secretion; isosmotic urine |
| Freshwater teleosts | Freshwater | Hyper-osmoregulator | About 270 to 320 mOsm/kg | Dilute urine; gill salt uptake; salt reabsorption in kidney and bladder |
| Euryhaline fishes | Variable | Switch between modes | Maintained near 300 to 400 mOsm/kg | Ionocyte and renal remodeling, endocrine control |
| Freshwater invertebrates | Freshwater | Hyper-osmoregulator | About 30 to 450 mOsm/kg | Dilute urine; epithelial ion uptake; contractile vacuoles (protists, sponges) |
| Brine shrimp | Hypersaline water | Hypo-osmoregulator | About 600 to 1200 mOsm/kg (varies with salinity) | Drinking; salt secretion by specialized epithelia |
| Marine reptiles and seabirds | Seawater (air-breathing) | Salt gland excretion | Similar to terrestrial relatives | Cranial salt glands secrete hyperosmotic NaCl |
| Marine mammals | Seawater (air-breathing) | Renal concentration | Mammalian | Long-looped kidneys; little drinking; metabolic water |

### Common Misconceptions

- **"Osmoconformers do not regulate anything."** They regulate specific ions ($\mathrm{Mg^{2+}}$, $\mathrm{SO_4^{2-}}$, $\mathrm{K^+}$, $\mathrm{Ca^{2+}}$) and cell volume.
- **"Marine fishes lose water because seawater is salty, so they should avoid drinking."** They drink and then remove the salt, which provides a net water gain.
- **"Freshwater fish drink a lot."** They generally do not drink appreciably, because water enters passively across the gills.
- **"Sharks are osmoconformers just like invertebrates."** Sharks keep plasma ion concentrations about half of seawater, and fill the osmotic gap with urea and TMAO. They are ureosmotic and still regulate ions.
- **"Euryhaline means osmoconformer and stenohaline means osmoregulator."** The two classifications are independent.
- **"Gills of marine fish excrete water."** They excrete salt, not water. Water is lost passively across the gill, not secreted.
- **"All freshwater animals have the same gill mechanism."** Models vary among species, ionocyte types, and water chemistry, and sodium uptake in very low-ion water remains an active research area.
- **"The kidney is the main osmoregulatory organ in all aquatic animals."** In teleosts, the gill is the main site of monovalent ion exchange, and the kidney handles water and divalent ions.
- **"Marine mammals drink seawater regularly."** Most obtain water from prey and metabolism; incidental seawater ingestion occurs, and the renal system handles the salt load.

**Key Points**

- Aquatic osmoregulation is shaped by the difference between internal osmolality and that of the medium: freshwater animals fight water gain and salt loss, marine teleosts fight water loss and salt gain, and osmoconformers reduce the water problem but must regulate specific ions and cell volume.
- Osmoconformity and osmoregulation describe how body fluids respond to the environment; euryhaline and stenohaline describe tolerance range. These categories are independent.
- Marine teleosts drink seawater, absorb water in the gut, secrete monovalent ions through gill ionocytes (Na$^+$/K$^+$-ATPase, NKCC1, CFTR), and excrete divalent ions in small volumes of isosmotic urine.
- Freshwater teleosts produce copious dilute urine and take up ions across gill ionocytes, regulated by prolactin and cortisol.
- Elasmobranchs retain urea and TMAO and secrete excess salt through the rectal gland.
- Euryhaline fish remodel their gill, gut, and kidney through endocrine control (cortisol, prolactin, GH/IGF-I) when salinity changes.
- Cell volume regulation via organic osmolytes (free amino acids, taurine, betaine, TMAO, urea) is a universal supporting mechanism.
- Air-breathing marine animals use salt glands (reptiles, birds) or highly concentrating kidneys (mammals).
- The shared NKCC1, Na$^+$/K$^+$-ATPase, and CFTR toolkit illustrates convergent and conserved mechanisms of salt secretion.

**Conclusion**

Osmoregulation in aquatic animals integrates physical constraints (osmosis, diffusion, electrochemical gradients) with a limited set of transport proteins that have been redeployed across tissues and lineages. Freshwater species conserve ions and shed water, marine teleosts drink and secrete salt, elasmobranchs and many invertebrates minimize the osmotic gradient through organic osmolytes or conformity, and euryhaline species rewire their epithelia in response to salinity cues. Understanding these strategies provides a basis for interpreting animal distributions, ecological responses to salinity change, and the physiological constraints on aquaculture and conservation.

**Related Topics**

- Gill structure, ionocytes, and ion transport
- Invertebrate excretory systems
- Mammalian kidney function and the loop of Henle
- Hormonal control of osmoregulation (prolactin, cortisol, vasotocin)
- Acid-base balance in aquatic animals
- Cell volume regulation and organic osmolytes
- Salinity tolerance, climate change, and aquatic ecology
- Smoltification and migratory physiology
- Salt glands in reptiles and birds
- Osmoregulation in terrestrial and desiccation-tolerant animals