## National Programs: Plattform Industrie 4.0, Industrial Internet Consortium, Made in China 2025, and Society 5.0


### Overview

Four programs dominate discussion of national and consortium-level responses to the digitalization of industry: Germany's **Plattform Industrie 4.0**, the **Industrial Internet Consortium (IIC)** originating in the United States, China's **Made in China 2025 (MIC 2025)**, and Japan's **Society 5.0**. They share a common technical substrate (Cyber-Physical Systems, the Industrial Internet of Things, data analytics, and networked automation) but differ in their governance model, primary objective, and the artifacts they produce.

A useful way to distinguish them:

| Dimension | Plattform Industrie 4.0 | IIC | Made in China 2025 | Society 5.0 |
| --- | --- | --- | --- | --- |
| Origin | Germany | United States | China | Japan |
| Governance | Government-industry-academia-labor platform | Industry-led, member-funded consortium | State Council industrial policy | Cabinet Office science and technology policy |
| Primary objective | Secure German leadership in smart manufacturing; interoperability | Accelerate industrial IoT adoption through testbeds and architectures | Upgrade Chinese manufacturing; raise domestic content and quality | Solve societal challenges via cyber-physical integration of society |
| Scope | Manufacturing and industrial value networks | Cross-vertical industrial IoT (energy, healthcare, transport, manufacturing, etc.) | Ten priority sectors and manufacturing base | Whole society (health, mobility, infrastructure, agriculture, disaster response) |
| Signature technical outputs | RAMI 4.0, Asset Administration Shell | IIRA, IISF, testbeds, IIVF | Sector roadmaps, national standard systems, industrial internet platforms | Data-driven social framework, human-centric design principles |

**Key Points**

- These programs are best understood as policy and coordination frameworks, not as single technologies; each produces its own artifacts (architectures, standards, roadmaps, funding programs).
- Their technical goals overlap heavily, but governance and success metrics differ: standards adoption (Germany), testbed outcomes (IIC), industrial upgrading indicators (China), and societal outcomes (Japan).
- Program details, membership, and organizational structures change over time. Statements below reflect commonly cited public sources; specifics such as current membership counts, budgets, or publication versions should be verified against official publications ([Unverified] where noted).

### Plattform Industrie 4.0 (Germany)

#### Origins and Mandate

The German Industrie 4.0 concept emerged from the federal High-Tech Strategy and was introduced publicly in 2011. Following the 2013 final recommendations of the Industrie 4.0 Working Group (chaired by Henning Kagermann and Siegfried Dais), the industry associations Bitkom, VDMA, and ZVEI established a joint platform. In 2015 the platform was restructured and broadened to include the federal ministries responsible for economic affairs and research, together with companies, research institutions, and trade unions. In later years its structure and name (Plattform Industrie 4.0) have remained, while working groups and priorities have been adapted; [Unverified] the exact internal organization at any given date should be checked against the platform's own publications.

**Strategic positioning:** the "dual strategy" from the 2013 report, in which Germany aims to be both a *lead user* (its own industry adopting the technology) and a *lead provider* (its machine builders and automation suppliers exporting smart manufacturing solutions).

#### Governance Structure

```mermaid
flowchart TD
    GOV[Federal Ministries<br/>Economic Affairs and Research] --> STEER[Steering Committee]
    IND[Industry Associations<br/>and Companies] --> STEER
    SCI[Science and Research<br/>Institutes] --> STEER
    LAB[Trade Unions] --> STEER
    STEER --> WG1[WG: Reference Architecture,<br/>Standards and Norms]
    STEER --> WG2[WG: Security of<br/>Networked Systems]
    STEER --> WG3[WG: Legal Framework]
    STEER --> WG4[WG: Work, Education<br/>and Training]
    STEER --> WG5[WG: Digital Business Models<br/>and Data Ecosystems]
    WG1 --> OUT1[RAMI 4.0, AAS,<br/>Interoperability Specs]
    WG2 --> OUT2[Security Guidance<br/>aligned to IEC 62443]
    WG5 --> OUT3[Data Spaces, Sovereignty,<br/>Catena-X and Gaia-X links]
```

#### Core Technical Artifacts

**RAMI 4.0 (Reference Architectural Model Industrie 4.0)**

RAMI 4.0 is a three-dimensional model, specified in Germany as DIN SPEC 91345 (2016), that lets engineers locate any asset or function within a common frame.

- **Layers axis:** Asset, Integration, Communication, Information, Functional, Business
- **Life Cycle and Value Stream axis:** Type and Instance phases (development, maintenance/usage, production), based on IEC 62890
- **Hierarchy Levels axis:** Product, Field Device, Control Device, Station, Work Centers, Enterprise, Connected World (extending IEC 62264 / ISA-95 levels)

**Industry 4.0 Component and Asset Administration Shell (AAS)**

An *Industry 4.0 component* combines an asset (physical or logical thing of value) with its administration shell, a standardized digital representation exposing the asset's data and functions through **submodels** (for example nameplate, technical data, operational data). The AAS specification is now maintained largely in cooperation with the Industrial Digital Twin Association (IDTA), and international standardization is progressing under IEC 63278. [Unverified] Serialization formats, API details, and submodel templates have evolved across versions; consult the current IDTA specifications before implementing.

**Communication standard emphasis:** OPC UA (IEC 62541) is widely positioned as a primary interoperable communication and information-modeling technology within the platform's recommendations, with companion specifications for domains such as machinery.

**Security:** Guidance aligns with the IEC 62443 series for industrial automation and control system security.

**Example: locating a component in RAMI 4.0**

A pneumatic gripper on an assembly station can be classified as follows:

| RAMI 4.0 axis | Classification |
| --- | --- |
| Hierarchy level | Field Device |
| Life cycle phase | Instance, production |
| Layer of interest for a commissioning engineer | Communication (fieldbus/OPC UA interface) and Information (data model) |
| Layer of interest for a business analyst | Business (cost per cycle, warranty terms) |

#### Related Ecosystem Initiatives

- **Labs Network Industrie 4.0 (LNI 4.0):** a network of testbeds and application centers.
- **Catena-X and Gaia-X:** data-space initiatives concerned with sovereign data sharing across value chains (Catena-X for the automotive sector).
- **Manufacturing-X:** a broader initiative extending data-space concepts to other manufacturing sectors. [Unverified] Its exact scope and funding evolved after its announcement.

### Industrial Internet Consortium (United States)

#### Origins and Mandate

The IIC was founded in March 2014 by AT&T, Cisco, General Electric, IBM, and Intel as an open-membership, industry-led consortium managed by the Object Management Group (OMG). Its aim is to accelerate the adoption of the industrial internet by developing architectural frameworks, running testbeds, and influencing standards. The term "Industrial Internet" had been popularized by General Electric around 2012, emphasizing the combination of machines, big data analytics, and people, with a focus on operational outcomes such as reduced unplanned downtime.

In 2021 the IIC was integrated into OMG and continues under the name Industry IoT Consortium (IIoT Consortium). [Unverified] The organization's current program structure should be confirmed from its official site.

#### Governance and Working Model

The consortium is member-funded and organized around **working groups** (for example technology, security, business strategy, and liaison groups), with **testbeds** as the principal vehicle for validating ideas in practice. Unlike the German platform, it is not a government-convened body; its outputs are recommendations and reference documents rather than policy.

#### Core Technical Artifacts

**Industrial Internet Reference Architecture (IIRA)**

IIRA is a standards-based architectural template organized around four **viewpoints**, following the ISO/IEC/IEEE 42010 approach to architecture description:

| Viewpoint | Concern |
| --- | --- |
| Business | Stakeholders, vision, values, and objectives |
| Usage | Expected system usage: tasks, activities, and roles |
| Functional | Functional components, structure, and interrelationships (control, operations, information, application, and business domains) |
| Implementation | Technologies and system lifecycle procedures to realize the functions (including architecture patterns such as three-tier and gateway-mediated edge) |

The functional viewpoint's decomposition into **functional domains** is often cited:

- Control domain
- Operations domain
- Information domain
- Application domain
- Business domain

with cross-cutting functions covering system characteristics such as safety, security, resilience, reliability, and privacy (the IIC's "trustworthiness" characteristics).

**Industrial Internet Security Framework (IISF)**

The IISF describes a structured way to address security across functional building blocks (endpoint protection, communications and connectivity protection, security monitoring and analysis, security configuration management, and data protection), in coordination with the trustworthiness concerns above.

**Industrial Internet Vocabulary and Testbeds**

- A common vocabulary document harmonizes terminology across industries.
- **Testbeds** are proposed by members, validated against IIC guidance, and used to demonstrate solutions such as condition monitoring, asset tracking, and smart-factory scenarios. Outcomes are fed back into the architecture and requirements work.

**Example: mapping a predictive maintenance solution to IIRA**

| IIRA viewpoint | Content for a compressor condition-monitoring solution |
| --- | --- |
| Business | Reduce unplanned downtime; service-contract revenue model |
| Usage | Maintenance engineer reviews alerts; remote analyst refines models |
| Functional | Control domain (local sensing), information domain (analytics), operations domain (maintenance scheduling), application and business domains (dashboards, contracts) |
| Implementation | Edge gateway with secure connectivity to a cloud analytics service; certificate-based device identity |

#### Collaboration with Plattform Industrie 4.0

The IIC and Plattform Industrie 4.0 have published joint work mapping IIRA and RAMI 4.0, recognizing that they provide different but complementary viewpoints. IIRA is a viewpoint-based *architecture framework* (a way to describe architectures), whereas RAMI 4.0 is a *reference model* that classifies assets and functions in a shared space. This distinction matters when comparing them.

### Made in China 2025 (China)

#### Origins and Mandate

*Made in China 2025* was issued by China's State Council in 2015 as the first step in a three-stage, 30-year plan to move China from a manufacturing "big country" toward a manufacturing "strong country." It is commonly described as a ten-year action plan covering to 2025, with subsequent milestones targeted around 2035 and the centenary of the People's Republic in 2049. It is widely reported to have been influenced in part by German Industrie 4.0, but its aims are broader, combining industrial upgrading, innovation capability, and quality improvement.

#### Guiding Principles and Goals

Commonly cited guiding principles include innovation-driven development, quality over quantity, green development, structural optimization, and talent-based development. The plan set quantitative targets for indicators such as R&D intensity, labor productivity, and energy and resource intensity. [Unverified] Individual target values and their attainment are discussed in varying ways in the literature and should be checked against primary sources.

**Nine strategic tasks** (as commonly summarized):

1. Improve manufacturing innovation capability
2. Integrate information technology with industry (informatization and industrialization)
3. Strengthen the industrial base
4. Foster Chinese brands and quality
5. Advance green manufacturing
6. Promote breakthroughs in ten key sectors
7. Advance restructuring of the manufacturing sector
8. Promote service-oriented manufacturing and producer services
9. Internationalize manufacturing

#### Ten Priority Sectors

| # | Priority sector |
| --- | --- |
| 1 | Next-generation information technology |
| 2 | High-end numerically controlled machine tools and robotics |
| 3 | Aerospace and aviation equipment |
| 4 | Maritime engineering equipment and high-tech ships |
| 5 | Advanced rail transportation equipment |
| 6 | Energy-saving and new energy vehicles |
| 7 | Electrical equipment (power generation and transmission) |
| 8 | Agricultural machinery and equipment |
| 9 | New materials |
| 10 | Biopharmaceuticals and high-performance medical devices |

#### Supporting Mechanisms

- **Manufacturing innovation centers:** national and provincial centers intended to bridge research and industrialization.
- **"Five major projects":** commonly listed as manufacturing innovation centers, intelligent manufacturing, industrial-base strengthening, green manufacturing, and high-end equipment innovation.
- **Smart manufacturing pilots:** demonstration projects promoting intelligent factories and digital workshops.
- **Standards system:** national roadmaps for smart manufacturing standards (including a national smart manufacturing standard system construction guide) to align domestic and international standards.
- **Related policies:** *Internet Plus* (2015), integrating internet technologies with traditional industries, and subsequent industrial internet action plans, including the 2017 State Council guidance on deepening "Internet Plus advanced manufacturing" and later plans targeting industrial internet platforms and identification-and-resolution infrastructure.
- **Alliance of Industrial Internet (AII):** an industry alliance established in 2016 to coordinate industrial internet standards, testbeds, and ecosystem building.

#### Technical Relevance to CPS

Within the CPS and Industry 4.0 context, MIC 2025 is most relevant through its **intelligent manufacturing** and **industrial internet** strands: national platforms aggregating device data, identification-and-resolution systems (giving industrial objects resolvable identifiers, conceptually similar to a DNS for industrial assets), and sector-specific smart factory reference models.

#### Debate and Evolution

- The plan attracted international attention and trade-policy debate, particularly concerning industrial subsidies, technology transfer, and market access. [Speculation] Characterizations range from ordinary national industrial policy to strategic competition, and interpretations differ by observer.
- Chinese official communications reduced the prominence of the "Made in China 2025" branding in later years, while the underlying goals continued in subsequent five-year plans and policies. [Unverified] Precise details of this shift should be checked against current official and reputable secondary sources.

### Society 5.0 (Japan)

#### Origins and Mandate

Society 5.0 was introduced in Japan's **5th Science and Technology Basic Plan** (adopted by Cabinet decision in January 2016) and championed by the Cabinet Office. It frames human history as five societal stages: hunter-gatherer (Society 1.0), agrarian (2.0), industrial (3.0), information (4.0), and the proposed **super-smart society** (5.0). Japanese business federation Keidanren has also promoted the concept, and it has been linked to alignment with the United Nations Sustainable Development Goals (SDGs). The concept was subsequently carried into the 6th Science, Technology and Innovation Basic Plan (from 2021), which emphasizes it as a societal transformation goal.

#### Core Idea: Cyber-Physical Integration at Societal Scale

Where Industry 4.0 concentrates on the factory and value network, Society 5.0 applies the same CPS logic to society as a whole:

1. **Physical space** sensors and devices collect data on people and things.
2. **Cyberspace** aggregates this data as big data and applies AI analytics.
3. **Results are fed back** to physical space as services, products, and decisions that improve people's lives.

```mermaid
flowchart LR
    PHY[Physical Space<br/>People, Devices, Infrastructure] -->|Sensing, IoT| CYB[Cyberspace<br/>Big Data, AI Analytics]
    CYB -->|Services, Optimization,<br/>Robotics, Automation| PHY
    CYB --> SOC[Societal Value:<br/>Health, Mobility, Agriculture,<br/>Disaster Resilience, Energy]
    SOC --> PHY
```

#### Target Domains

| Domain | Illustrative Society 5.0 application |
| --- | --- |
| Healthcare and aging | Remote monitoring, personalized care, robotic assistance |
| Mobility | Autonomous transport, on-demand mobility in rural areas |
| Infrastructure | Sensor-based monitoring of bridges, tunnels, and utilities |
| Agriculture | Precision farming, automated machinery, supply-chain traceability |
| Disaster response | Data-driven early warning, resilient logistics |
| Manufacturing | Connected Industries (2017 METI concept), flexible and human-centered production |

#### Related Japanese Initiatives

- **Connected Industries (METI, 2017):** the manufacturing and industry-facing counterpart, emphasizing connections among people, machines, data, and technologies, and cross-company data use.
- **Industrial Value Chain Initiative (IVI, founded 2015):** a forum promoting "loosely defined standards" and connected manufacturing across companies, with the Industrial Value Chain Reference Architecture (IVRA) built around the **Smart Manufacturing Unit (SMU)** concept.
- **Robot Revolution Initiative (RRI, 2015):** promotes robotics integration with IoT and AI.

**Human-centric orientation:** Society 5.0 explicitly emphasizes human well-being as the goal, and it is frequently cited as a conceptual influence on European discussions of **Industry 5.0** (human-centricity, sustainability, resilience).

### Comparative Analysis

#### Governance and Funding Model

```mermaid
flowchart LR
    subgraph DE["Germany: Plattform Industrie 4.0"]
        DE1[Government + Industry + Academia + Labor] --> DE2[Consensus recommendations and standards work]
    end
    subgraph US["USA: IIC"]
        US1[Member companies] --> US2[Testbeds, reference architecture, liaison to standards bodies]
    end
    subgraph CN["China: MIC 2025"]
        CN1[State Council policy] --> CN2[Sector plans, innovation centers, national platforms and standards]
    end
    subgraph JP["Japan: Society 5.0"]
        JP1[Cabinet Office S and T plans + Keidanren] --> JP2[Societal challenge framing, cross-sector data use]
    end
```

#### Strengths and Limitations (Summarized)

| Program | Commonly cited strengths | Commonly cited limitations or criticisms |
| --- | --- | --- |
| Plattform Industrie 4.0 | Strong engineering standards culture; concrete artifacts (RAMI 4.0, AAS); broad stakeholder inclusion including labor | Complexity of models for SMEs; slower consensus-driven process; adoption uneven [Unverified] |
| IIC | Cross-industry scope; pragmatic testbeds; flexible, industry-driven | Non-binding outputs; membership-driven priorities; no direct government mandate |
| Made in China 2025 | Scale of resources; coordinated national push; strong platform ecosystem development | International trade tensions; debate over efficiency of state-directed investment; reduced official branding over time |
| Society 5.0 | Human-centric societal framing; links technology to SDGs | Abstract and broad, making measurable outcomes harder to define; privacy and data governance questions at societal scale |

#### Technical Interoperability Across Programs

Although the programs are distinct, they converge on several technical building blocks:

- **Semantic interoperability:** information models such as AAS (Germany), IIRA-aligned data models (IIC), and IVRA's SMU descriptions (Japan).
- **Communication:** OPC UA and MQTT are widely referenced; time-sensitive networking (TSN) is discussed for deterministic Ethernet.
- **Security:** IEC 62443 concepts recur across German and IIC guidance.
- **Identification:** resolvable identifiers for assets (a strong theme in Chinese industrial internet identification systems and German AAS identifiers).

### Practical Exercise: Positioning a Smart Factory Project

**Example**

A consulting team must position a proposed smart-factory pilot (condition monitoring plus flexible assembly) in a proposal addressed to stakeholders from four regions. A plausible mapping of program vocabularies to project elements:

| Stakeholder audience | Program vocabulary | Project element |
| --- | --- | --- |
| German customer | RAMI 4.0, AAS, OPC UA | Describe each machine as an Industry 4.0 component with an AAS exposing nameplate and operational data submodels |
| US customer | IIRA viewpoints, IISF | Present the solution as business, usage, functional, and implementation viewpoints, with security mapped to IISF building blocks |
| Chinese partner | Intelligent manufacturing pilot, industrial internet platform, identifier resolution | Register asset identifiers and integrate with a national or provincial industrial internet platform where required |
| Japanese partner | Connected Industries, IVRA SMU, Society 5.0 human-centric framing | Model the assembly cell as a smart manufacturing unit and emphasize worker assistance and quality outcomes |

The following sketch illustrates how one asset record could carry multiple program-specific identifier and classification fields in an internal integration layer. It is a design illustration, not a normative schema from any of the programs.

```python
from dataclasses import dataclass, field
from typing import Dict

@dataclass
class AssetRecord:
    local_id: str
    # RAMI 4.0 classification
    rami_hierarchy_level: str          # e.g. "Field Device"
    rami_lifecycle_phase: str          # e.g. "Instance/Production"
    # Program-specific external identifiers (example keys only)
    external_ids: Dict[str, str] = field(default_factory=dict)
    # IIRA functional domain the asset primarily serves
    iira_functional_domain: str = "Control"

    def as_summary(self) -> str:
        ids = ", ".join(f"{k}={v}" for k, v in self.external_ids.items()) or "none"
        return (f"{self.local_id}: {self.rami_hierarchy_level} / "
                f"{self.rami_lifecycle_phase}; IIRA domain={self.iira_functional_domain}; "
                f"external ids: {ids}")

gripper = AssetRecord(
    local_id="GRP-0042",
    rami_hierarchy_level="Field Device",
    rami_lifecycle_phase="Instance/Production",
    external_ids={"aas_global_asset_id": "https://example.com/assets/grp-0042"},
)
print(gripper.as_summary())
```

**Output**



```
GRP-0042: Field Device / Instance/Production; IIRA domain=Control; external ids: aas_global_asset_id=https://example.com/assets/grp-0042
```

### Summary Timeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" width="960" height="300" font-family="Arial, Helvetica, sans-serif">
<title>National and Consortium Programs Timeline (svg_diagram)</title>
<rect x="0" y="0" width="960" height="300" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">National and Consortium Programs Timeline (svg_diagram)</text>
<line x1="40" y1="150" x2="920" y2="150" stroke="#444" stroke-width="3" />
<polygon points="920,143 936,150 920,157" fill="#444" />
<circle cx="130" cy="150" r="7" fill="#1e88e5" />
<circle cx="300" cy="150" r="7" fill="#f9a825" />
<circle cx="470" cy="150" r="7" fill="#e53935" />
<circle cx="640" cy="150" r="7" fill="#8e24aa" />
<circle cx="810" cy="150" r="7" fill="#43a047" />
<rect x="60" y="60" width="140" height="66" rx="6" fill="#e3f2fd" stroke="#1e88e5" />
<text x="130" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="#0d47a1">2011-2013</text>
<text x="130" y="100" text-anchor="middle" font-size="11" fill="#0d47a1">Industrie 4.0 concept</text>
<text x="130" y="116" text-anchor="middle" font-size="11" fill="#0d47a1">and 2013 report (DE)</text>
<rect x="230" y="176" width="140" height="66" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="300" y="198" text-anchor="middle" font-size="12" font-weight="bold" fill="#4e342e">2014</text>
<text x="300" y="216" text-anchor="middle" font-size="11" fill="#4e342e">IIC founded (US)</text>
<text x="300" y="232" text-anchor="middle" font-size="11" fill="#4e342e">Managed by OMG</text>
<rect x="400" y="60" width="140" height="66" rx="6" fill="#ffebee" stroke="#e53935" />
<text x="470" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="#b71c1c">2015</text>
<text x="470" y="100" text-anchor="middle" font-size="11" fill="#b71c1c">Made in China 2025</text>
<text x="470" y="116" text-anchor="middle" font-size="11" fill="#b71c1c">Platform I4.0 restructured</text>
<rect x="570" y="176" width="140" height="66" rx="6" fill="#f3e5f5" stroke="#8e24aa" />
<text x="640" y="198" text-anchor="middle" font-size="12" font-weight="bold" fill="#4a148c">2016</text>
<text x="640" y="216" text-anchor="middle" font-size="11" fill="#4a148c">Society 5.0 (JP)</text>
<text x="640" y="232" text-anchor="middle" font-size="11" fill="#4a148c">RAMI 4.0 DIN SPEC 91345</text>
<rect x="740" y="60" width="140" height="66" rx="6" fill="#e8f5e9" stroke="#43a047" />
<text x="810" y="82" text-anchor="middle" font-size="12" font-weight="bold" fill="#1b5e20">2017-2021</text>
<text x="810" y="100" text-anchor="middle" font-size="11" fill="#1b5e20">Connected Industries (JP)</text>
<text x="810" y="116" text-anchor="middle" font-size="11" fill="#1b5e20">IIC joins OMG (2021)</text>

<text x="480" y="278" text-anchor="middle" font-size="12" fill="#555">Dates reflect commonly cited milestones; verify against official sources.</text>

</svg>

**Conclusion**

Plattform Industrie 4.0, the Industrial Internet Consortium, Made in China 2025, and Society 5.0 represent four distinct governance models for a shared technical agenda: a multi-stakeholder platform producing interoperability standards (Germany), a member-driven consortium producing architectures and testbeds (United States), a state-directed industrial upgrading plan (China), and a society-wide human-centric vision (Japan). For CPS engineers, the practical takeaway is to design systems around open information models, standardized communications, and security frameworks that can be expressed in the vocabulary of multiple programs, since a single product or plant will often need to satisfy stakeholders aligned with more than one of them.

**Related Topics**

- RAMI 4.0 layers, life cycle axis, and hierarchy levels in detail
- Asset Administration Shell metamodel, submodels, and IDTA templates
- IIRA viewpoints and the IIC Industrial Internet Security Framework
- OPC UA companion specifications and information modeling
- Industrial internet platforms and identifier resolution systems in China
- Connected Industries, IVI, and the Smart Manufacturing Unit concept
- Society 5.0 and Industry 5.0: human-centric, sustainable, resilient industry
- Data spaces and sovereignty: Gaia-X, Catena-X, Manufacturing-X, and the International Data Spaces architecture
- Smart manufacturing maturity models (SIRI, acatech Industrie 4.0 Maturity Index)