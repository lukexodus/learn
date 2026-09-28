## Rare Earths and Magnet Supply Chains


### Definitions and Material Scope

Rare earth elements (REEs) comprise 17 elements: the 15 lanthanides (atomic numbers 57-71) plus scandium and yttrium, which share similar chemical properties due to their electron configuration. They are conventionally split into two groups for supply-chain purposes:

- **Light rare earth elements (LREEs)**: lanthanum, cerium, praseodymium, neodymium, samarium — generally more abundant and less concentrated in supply.
- **Heavy rare earth elements (HREEs)**: europium, terbium, dysprosium, yttrium, and others from gadolinium through lutetium — lower natural abundance, more supply-concentrated, and disproportionately critical for high-performance magnet applications.

The magnet-relevant subset is narrower still: neodymium (Nd) and praseodymium (Pr) form the base of NdFeB (neodymium-iron-boron) permanent magnets, while dysprosium (Dy) and terbium (Tb) are added in smaller quantities to preserve magnetic performance at elevated operating temperatures.

### Supply Chain Tier Structure

```mermaid
flowchart TD
    A[Mining: Ore Extraction] --> B[Beneficiation: Physical Concentration]
    B --> C[Cracking/Leaching: Chemical Digestion]
    C --> D[Solvent Extraction: Individual Element Separation]
    D --> E[Oxide/Metal Production]
    E --> F[Alloying: NdFeB Strip Casting]
    F --> G[Magnet Powder Production]
    G --> H[Sintering & Magnetization]
    H --> I[Finished Permanent Magnets]
    I --> J[OEM Integration: Motors, Wind Turbines, Electronics]
```

**Key Points**

- Tier separation (solvent extraction) is the single most capacity-constrained and geographically concentrated step in the entire chain, more so than mining itself.
- A country can hold significant mined-ore reserves (Tier 1) while having negligible separation capacity (Tier 2-3), meaning raw ore is frequently exported for processing elsewhere.

### Geographic Concentration

**Key Points**

- China accounts for the large majority of global rare earth mining output and an even larger share of separation and refining capacity, giving it structural leverage over the midstream processing bottleneck rather than only the upstream resource base. [Inference: exact percentage figures shift year to year with new mine ramp-ups; treat specific percentages as time-sensitive rather than fixed]
- Outside China, notable mining operations include Mountain Pass (United States, Lanthanide concentrate) and Mount Weld / Lynas operations (Australia, with separation facilities in Malaysia).
- Myanmar has been a significant source of heavy rare earth ore (particularly ionic clay deposits rich in dysprosium and terbium) feeding into Chinese separation capacity, representing a supply chain node with elevated governance and traceability concerns.

### Extraction and Processing Chemistry

**Ore types and mining methods**

- **Hard rock deposits** (e.g., bastnäsite at Mountain Pass, Mount Weld): conventional open-pit mining and flotation beneficiation.
- **Ion-adsorption clay deposits** (predominantly southern China, also found in Myanmar): REEs are loosely adsorbed onto clay particles and can be extracted via in-situ leaching with ammonium sulfate solutions, a lower-capital but higher environmental-risk method associated with soil and groundwater contamination.

**Separation process**

Individual REEs have nearly identical chemical properties, making separation exceptionally difficult relative to most other metals. The dominant industrial method is countercurrent solvent extraction, in which ore digestate is repeatedly partitioned between aqueous and organic solvent phases across hundreds of stages to incrementally purify individual elements. This process is capital-intensive, requires substantial process engineering expertise accumulated over decades, and is a major contributor to why separation capacity has not diversified as quickly as mining capacity outside China. [Unverified: precise stage counts vary by facility and target purity]

### Magnet Manufacturing Process

**Key Points**

- NdFeB magnet production: alloy strip casting → hydrogen decrepitation (embrittlement for milling) → jet milling to micron-scale powder → magnetic-field alignment and pressing → vacuum sintering → precision grinding → surface coating (corrosion protection, since NdFeB is highly oxidation-prone) → magnetization.
- Dysprosium and terbium are typically introduced via grain-boundary diffusion, a process that deposits heavy rare earth material at grain boundaries rather than throughout the bulk magnet, achieving thermal-stability improvement with lower heavy-REE consumption than bulk alloying.
- Samarium-cobalt (SmCo) magnets are a smaller-volume alternative with superior high-temperature stability and corrosion resistance but lower maximum energy product than NdFeB, used in aerospace and defense applications where operating temperature or corrosion environment outweighs field-strength priority.

### Demand Drivers

| Application | Magnet Role | Demand Trend Driver |
| --- | --- | --- |
| EV traction motors | Permanent-magnet synchronous motor (PMSM) rotors | EV adoption growth |
| Wind turbines (direct-drive) | Generator field magnets | Offshore wind buildout (direct-drive designs are more magnet-intensive than geared alternatives) |
| Consumer electronics | Miniature actuators, speakers, drive motors | Volume-stable, lower per-unit intensity |
| Defense systems | Guidance, precision actuators, radar | Policy-driven strategic stockpiling |
| Industrial motors/robotics | High-efficiency motor drives | Industrial automation growth |

**Key Points**

- EV traction motors and wind turbine generators are the two demand segments driving most projected medium-term growth in magnet-grade REE consumption, and both compete for the same dysprosium/terbium-containing high-performance magnet grades.
- Motor designers can trade off magnet intensity against efficiency and size: induction motors and switched-reluctance motors avoid rare earth magnets entirely but generally at a cost of power density or efficiency, giving OEMs a substitution lever under supply stress. [Inference: substitution decisions are engineering trade-offs made per-application, not a uniform industry shift]

### Diversification and Substitution Strategies

**Non-Chinese supply chain development**

- MP Materials (Mountain Pass, US) has been vertically integrating from mining into separation and magnet manufacturing domestically, illustrated by government and private investment aimed at closing the midstream gap.
- Lynas Rare Earths operates separation capacity in Malaysia outside the Chinese-dominant midstream, with additional facilities under development in the US.
- Government policy instruments (e.g., US Defense Production Act invocations, EU Critical Raw Materials Act designations) have directed funding toward non-Chinese separation and magnet-manufacturing capacity specifically because separation, not mining, is the identified chokepoint.

**Substitution and demand-reduction approaches**

- Reduced-heavy-REE and heavy-REE-free NdFeB formulations, using alternative grain-boundary engineering or compositional adjustments, are an active materials-science area aimed at reducing dysprosium/terbium dependency.
- Ferrite magnets (no rare earth content) substitute in lower-performance-requirement applications where reduced energy density is acceptable.
- Recycled/secondary magnet material (magnet-to-magnet recycling, direct reuse of recovered NdFeB scrap) is a supply-diversification lever, though industrial-scale recovery infrastructure remains less mature than for base metals.

### Worked Example: EV Motor Magnet Sourcing Decision

**Example**

An EV OEM designing a traction motor selects between a PMSM using high-Dy NdFeB magnets (higher efficiency and power density, higher rare-earth supply risk and cost exposure) versus an induction motor (no rare earth magnets, lower efficiency and power density, but supply-chain risk essentially eliminated for this component). The decision typically weighs vehicle range/efficiency targets against magnet supply security and cost volatility, and some OEMs have adopted lower-Dy or Dy-free NdFeB grades as an intermediate position, accepting a smaller efficiency penalty than switching motor topology entirely while reducing heavy-REE exposure. [Inference: specific OEM sourcing decisions are proprietary and vary by manufacturer and model generation]

**Next Steps**

- Solvent Extraction Process Engineering for Rare Earth Separation
- Ion-Adsorption Clay Deposits and Environmental Governance
- Critical Raw Materials Act and Domestic Content Policy Frameworks
- Recycled Content and Secondary Supply (magnet-to-magnet recycling detail)
- Motor Topology Selection: PMSM vs. Induction vs. Switched-Reluctance
- Grain-Boundary Diffusion Process for Heavy REE Reduction