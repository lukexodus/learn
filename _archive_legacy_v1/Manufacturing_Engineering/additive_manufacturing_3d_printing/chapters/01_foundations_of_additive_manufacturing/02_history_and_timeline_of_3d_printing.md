## History and Timeline of 3D Printing


### Overview

The history of 3D printing (additive manufacturing, AM) is a story of converging enabling technologies: computer-aided design, computer numerical control, photochemistry, lasers, polymer and metallurgical science, and, later, open-source hardware and cloud software. The field moved from a niche "rapid prototyping" tool in the 1980s to a family of industrial production technologies in the 2010s and 2020s.

For context, **Additive Manufacturing (AM)** is the family of processes that builds parts from 3D model data by joining material, usually layer upon layer, in contrast to subtractive manufacturing (material removal) and formative manufacturing (molding, casting, forging). "3D printing" is the colloquial synonym, and "Rapid Prototyping (RP)" is the historical term for the earliest application.

**Key Points**

- The foundational patents of the 1980s established three lineages that still dominate today: vat photopolymerization (SLA), material extrusion (FDM), and powder bed fusion (SLS).
- Patent expiration was the single largest catalyst for the consumer and open-source boom of the 2000s and 2010s.
- Metal AM matured in the 2000s and 2010s, with aerospace and medical applications driving qualification and standardization.
- Terminology was formalized by ASTM F42 and ISO/TC 261, producing the seven process categories in ISO/ASTM 52900.

### Conceptual Precursors (Pre-1980)

Before the first commercial machines, several ideas anticipated layer-wise fabrication.

| Period | Development | Significance |
| --- | --- | --- |
| Late 19th century | Blanther (US patent, 1892): layered wax plates to form topographic relief molds | Early layer-wise approach to producing 3D forms |
| 1950s–60s | Photosculpture and topography techniques (for example, Munz, 1951: selective photo-curing of a photosensitive emulsion layer by layer) | Conceptual precursors of photopolymer-based fabrication |
| 1960s–70s | Development of numerically controlled machining and early CAD | Established digital geometry-to-machine workflows |
| 1971 | Ciraud (France) proposed depositing powder with an energy beam; Johannes Gottwald filed related "liquid metal recording" work | Early energy-beam-and-powder concepts |
| 1974 | Housholder / related layer-based concepts appear in patent literature | Additional groundwork for powder consolidation ideas |
| 1970s | Multiple photopolymer solidification ideas explored (for example, Swainson, Kodak researchers, and others) | Growing interest in laser-induced polymerization |

[Unverified: the precise dates, priority claims, and attribution of these pre-1980 concepts vary between historical sources; treat the table as a general timeline rather than a definitive priority record.]

### Timeline of Key Milestones

#### 1980s: Invention and Commercialization

| Year | Event |
| --- | --- |
| 1980 | Hideo Kodama (Nagoya Municipal Industrial Research Institute, Japan) publishes work on a layered photopolymer rapid prototyping approach; his patent application is reported not to have been completed due to funding and filing lapses |
| 1984 | Alain Le Méhauté, Olivier de Witte, and Jean-Claude André file a French patent for a stereolithography process; it is later abandoned (commonly attributed to a lack of commercial perspective) |
| 1984 | Charles (Chuck) Hull invents stereolithography (SLA) and files a patent (granted 1986) |
| 1986 | Hull co-founds **3D Systems**; the term "stereolithography" is popularized. The STL file format originates from this effort |
| 1987 | 3D Systems releases the SLA-1, the first commercial 3D printer |
| 1987–1989 | Carl Deckard (University of Texas at Austin) develops **Selective Laser Sintering (SLS)**, with patent filing in 1986 and grant in 1989; DTM Corporation is formed to commercialize it |
| 1988 | S. Scott Crump files a patent for **Fused Deposition Modeling (FDM)** (granted 1992) and co-founds **Stratasys** |
| 1989 | Emanuel Sachs and colleagues at MIT file **3D Printing (3DP)** patent (binder jetting on powder beds) |

#### 1990s: Diversification and Industrial Adoption

| Year | Event |
| --- | --- |
| 1991 | Helisys introduces **Laminated Object Manufacturing (LOM)**; Cubital (Israel) commercializes **Solid Ground Curing (SGC)**; Stratasys ships the first FDM machine (3D Modeler, 1992 commercial release) |
| 1992 | DTM ships the first SLS machine; EOS (Germany) introduces its first stereolithography system (STEREOS) |
| 1993 | Z Corporation licenses MIT 3DP technology (early 1990s) for color binder jetting, with commercial launch later in the decade |
| 1995 | Fraunhofer ILT (Germany) develops **Selective Laser Melting (SLM)** research; the ExOne Company is later established for binder jetting of metals and sand |
| 1996 | Stratasys introduces the Genisys and later the Dimension line; Z Corp releases the Z402 |
| 1997 | Optomec founded, later commercializing **LENS** (Laser Engineered Net Shaping), a Directed Energy Deposition technology developed at Sandia National Laboratories |
| 1999 | Wake Forest Institute for Regenerative Medicine reports laboratory-grown bladders using 3D-printed synthetic scaffolds seeded with patient cells, an early milestone for medical AM |

**Key Points**

- The 1990s established the nomenclature of "Rapid Prototyping" and saw AM as primarily a design-validation tool.
- Commercial adoption concentrated in automotive, aerospace, and consumer product design departments.

```mermaid
timeline
    title Early Commercial AM Lineages (1984-1999)
    1984 : Hull files SLA patent
    1986 : 3D Systems founded
    1987 : SLA-1 released
    1988 : Crump files FDM patent
    1989 : Deckard SLS patent granted : MIT 3DP patent filed
    1991 : LOM and SGC introduced
    1992 : FDM and SLS machines commercialized
    1997 : LENS commercialized by Optomec
    1999 : Lab-grown bladder scaffolds
```

#### 2000s: Metals, Medical, and Foundations of the Open-Source Wave

| Year | Event |
| --- | --- |
| 2000 | Objet Geometries (later merged into Stratasys) advances **PolyJet**-style material jetting, with commercial systems appearing in the early 2000s |
| 2001 | Early commercial metal powder bed fusion systems (for example, from EOS and MCP/Realizer) mature toward direct metal parts |
| 2002 | Wake Forest researchers build a miniature functional kidney prototype using 3D printing technology |
| 2004 | **RepRap** project launched by Adrian Bowyer at the University of Bath, with the goal of a self-replicating, open-source 3D printer |
| 2005 | Z Corporation introduces the Spectrum Z510, the first high-definition color 3D printer |
| 2005–2008 | Arcam (Sweden) commercializes **Electron Beam Melting (EBM)**; dental and orthopedic implant applications accelerate |
| 2006 | Selective laser sintering patents begin to lapse; the first fully functional open-source SLS concept work appears in academic and hobbyist circles |
| 2008 | First RepRap "Darwin" machine self-replicates parts; the first 3D-printed prosthetic leg demonstrated; Shapeways-style service-bureau business models emerge around this era (Shapeways founded 2007) |
| 2009 | The core FDM patent expires, opening the way for low-cost extrusion printers; **MakerBot Industries** founded and sells early kit printers |

#### 2010s: Consumer Boom and Industrial Maturation

| Year | Event |
| --- | --- |
| 2010 | First 3D-printed car body (Urbee) concept demonstrated; Organovo announces first commercially available bioprinter |
| 2011 | First 3D-printed aircraft (University of Southampton SULSA UAV); i.materialise and Shapeways scale online printing services |
| 2012 | Formlabs announces the Form 1 via Kickstarter, popularizing desktop stereolithography; ASTM F42 publishes ASTM F2792 terminology, later superseded by ISO/ASTM 52900 |
| 2012 | Stratasys and Objet merge; the Prusa i3 design emerges from the RepRap lineage and becomes one of the most replicated open designs |
| 2013 | Consumer-facing hype peaks; Stratasys acquires MakerBot; first widely publicized 3D-printed firearm demonstrations prompt policy debate |
| 2014 | Key SLS patents have expired, enabling lower-cost SLS printers; Carbon (formerly Carbon3D) publicly introduces **CLIP** (Continuous Liquid Interface Production) in 2015 |
| 2015 | GE Aviation begins production of the **LEAP fuel nozzle** using metal powder bed fusion (a widely cited AM production milestone; commonly reported as a consolidation from many parts to one) |
| 2016 | HP announces **Multi Jet Fusion (MJF)**; GE acquires stakes in Arcam and Concept Laser (Concept Laser and Arcam acquisitions completed 2016–2017) |
| 2017 | Desktop metal and metal binder jetting startups (for example, Desktop Metal) gain visibility; ISO/ASTM 52900:2015 process categories become widely adopted in industry literature |
| 2018–2019 | Growth of large-format printing, construction 3D printing demonstrations, and increased interest in production-grade polymers and metals |

#### 2020s: Production, Sustainability, and Consolidation

| Period | Development |
| --- | --- |
| 2020 | Supply-chain disruptions during the COVID-19 pandemic spur distributed manufacturing of PPE, face-shield frames, and nasal swabs using AM |
| 2020–2022 | Market consolidation, SPAC-driven public listings for several AM companies, followed by valuation resets and restructuring [Inference: characterization of market dynamics may vary by source] |
| 2020s | Growth in high-speed extrusion consumer machines, multi-material toolchanger systems, and low-cost multi-laser metal systems |
| 2020s | Wider adoption of qualification frameworks in aerospace, space, defense, and medical devices; increased attention to in-situ process monitoring and closed-loop control |
| 2020s | Expanding use of AM in rocket propulsion components, dental aligners and models, orthopedic implants, and tooling |

[Unverified: specific corporate events, acquisition dates, and product launch years should be verified against primary company sources, since dates and details vary across secondary references.]

### Technology Lineage by Process Category

```mermaid
flowchart TD
    A[Early Layered Concepts<br/>Blanther, Kodama, Le Mehaute] --> B[Vat Photopolymerization<br/>SLA 1984-1987]
    A --> C[Powder Bed Fusion<br/>SLS 1986-1989]
    A --> D[Material Extrusion<br/>FDM 1988-1992]
    A --> E[Binder Jetting<br/>MIT 3DP 1989]
    A --> F[Sheet Lamination<br/>LOM 1991]
    B --> B1[DLP, LCD-MSLA, CLIP]
    C --> C1[SLM/LPBF, EBM, MJF]
    D --> D1[FFF / RepRap / Desktop]
    E --> E1[Sand and Metal Binder Jetting]
    A --> G[Directed Energy Deposition<br/>LENS 1990s]
    G --> G1[WAAM, EBAM]
    A --> H[Material Jetting<br/>PolyJet 2000s]
```

### Patent Expirations as a Catalyst

Patent lifetimes in many jurisdictions run about 20 years from filing. Because the foundational AM patents were filed in the mid-to-late 1980s, their expirations fell in the mid-2000s to early 2010s, and a rough calculation shows the timing:

$$t_{\text{expiry}} \approx t_{\text{filing}} + 20\ \text{years}$$

For example, a patent filed in 1988 would nominally lapse around 2008–2009 (subject to term adjustments and jurisdictional differences), which is consistent with the timing of the FDM-driven consumer printer boom.

| Technology | Approximate filing | Approximate expiry effect |
| --- | --- | --- |
| FDM | 1988 | Consumer extrusion printers (RepRap, MakerBot, Prusa) proliferate from ~2009 |
| SLS | 1986 | Lower-cost SLS machines emerge in the mid-2010s |
| SLA | 1984 | Desktop resin printers proliferate in the 2010s, aided by LCD-based approaches and other design variations |
| Metal PBF | Various | Increased competition and lower machine prices in the late 2010s–2020s |

[Inference: the causal weight of patent expiry versus other factors (open-source communities, electronics cost reductions, crowdfunding) is debated and cannot be precisely quantified.]

### Terminology Evolution

| Era | Dominant term | Rationale |
| --- | --- | --- |
| 1980s–1990s | Rapid Prototyping (RP), Solid Freeform Fabrication (SFF) | Emphasis on speed of prototype creation and tool-less fabrication |
| 2000s | Layered Manufacturing, Direct Digital Manufacturing (DDM) | Recognition of end-use part potential |
| 2009 onward | Additive Manufacturing (AM), 3D Printing | ASTM F42 formation (2009) and formal standardization; consumer media popularized "3D printing" |
| 2015 onward | ISO/ASTM 52900 vocabulary | Seven process categories and unified terminology |

### Worked Example: Reading a Timeline to Infer Technology Maturity

**Question:** How long did it take for laser powder bed fusion of metals to move from research to a widely cited production part?

1. Research origin: Fraunhofer ILT work in the mid-1990s (SLM concept).
2. Commercial systems: early 2000s.
3. Widely cited high-volume production milestone: GE LEAP fuel nozzle, production reported from about 2015.

Approximate elapsed time from research origin to that production milestone:

$$\Delta t \approx 2015 - 1995 = 20\ \text{years}$$

**Conclusion:** A roughly two-decade research-to-production interval is typical for industrial AM processes, driven by needs for material characterization, process control, qualification, and standards. Results vary by process, sector, and regulatory environment.

### Historical Themes and Lessons

- **Technology push, then market pull**: early machines were solutions searching for problems, and applications (dental, aerospace, tooling) later defined market growth.
- **Open-source acceleration**: the RepRap movement demonstrated how community iteration can reduce cost dramatically.
- **Standardization as maturity signal**: the formation of ASTM F42 (2009) and ISO/TC 261 (2011) marked a shift from experimentation toward industrial adoption.
- **Hype cycles**: the 2012–2014 consumer hype peak was followed by market corrections, while industrial and medical applications continued to grow steadily. [Inference: characterizations of the hype cycle are interpretive.]
- **Materials and process control as the limiting factor**: many historical constraints (accuracy, repeatability, mechanical properties) were addressed via materials science and monitoring rather than by geometry capabilities alone.

### Key Figures

| Person | Contribution |
| --- | --- |
| Hideo Kodama | Early published layered photopolymer prototyping method (1980) |
| Alain Le Méhauté, Olivier de Witte, Jean-Claude André | French stereolithography patent filing (1984) |
| Chuck Hull | Invented SLA; co-founded 3D Systems; STL format |
| Carl Deckard | Developed SLS at UT Austin |
| S. Scott Crump | Invented FDM; co-founded Stratasys |
| Emanuel Sachs | MIT 3D Printing (binder jetting) |
| Adrian Bowyer | Founded RepRap |
| Anthony Atala | Pioneering tissue engineering and bioprinting research |

**Conclusion**

The history of 3D printing spans from speculative layered-fabrication concepts to a mature industrial toolset. Its trajectory was shaped by foundational patents, the expiration of those patents, open-source communities, metal and polymer materials development, and the formalization of standards. Understanding this timeline provides context for the technology's process categories, terminology, economics, and current limitations.

**Related Topics**

- Definition, scope, and terminology of additive manufacturing
- ISO/ASTM 52900 process categories in depth
- Vat photopolymerization (SLA, DLP, LCD) fundamentals
- Material extrusion (FDM/FFF) fundamentals
- Powder bed fusion (SLS, LPBF, EBM, MJF) fundamentals
- RepRap and the open-source 3D printing movement
- Metal additive manufacturing and qualification
- Bioprinting and medical applications
- AM standards bodies and certification (ASTM F42, ISO/TC 261)
- Market evolution and industry structure