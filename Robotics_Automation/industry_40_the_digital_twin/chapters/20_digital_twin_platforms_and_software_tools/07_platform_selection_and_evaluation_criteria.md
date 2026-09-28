## Platform selection and evaluation criteria


### Purpose and Scope

Selecting a Digital Twin platform is rarely a single-vendor, single-product decision. As established across the preceding platform categories in this chapter — Industrial IoT application-enablement platforms, cloud-native digital twin graph services, physics-based twin-builder and simulation suites, real-time 3D rendering and scene composition engines, infrastructure and built-world twin platforms, and comprehensive PLM-integrated twin suites — a functioning Digital Twin architecture typically spans **multiple layers**, each with different vendor candidates, evaluation criteria, and trade-offs. This entry provides the structured decision framework for evaluating and selecting among these platform categories, rather than repeating the vendor-specific detail already covered.

### The Foundational Question: What Layer Is Actually Missing?

Before evaluating specific vendors, the first and most consequential evaluation step is determining **which layer(s) of the Digital Twin stack the organization already owns** versus which are genuinely absent. Given that most organizations already own three or four layers of the six-layer stack before they start shopping, treating a platform search as "buy one comprehensive Digital Twin platform" rather than "fill the specific missing layer(s)" is a common and costly framing error.

**The six-layer reference stack** (as established across this chapter's platform entries):

| Layer | Function | Representative categories/platforms covered |
| --- | --- | --- |
| Ingestion and connectors | Device connection, protocol handling, telemetry into the cloud | Industrial IoT application-enablement platforms |
| Model and graph | Entity relationships, ontology, current state | Cloud-native digital twin graph services |
| Application platform | Operational apps, alerting, workflow | Often bundled within IIoT AEPs or PLM suites |
| Simulation | Physics-backed prediction against live state | Physics-based twin-builder and simulation suites |
| Real-time 3D rendering | Scene generation and visualization | Real-time 3D rendering and scene composition engines |
| (Cross-cutting) Lifecycle governance | Design-to-operations continuity, digital thread | Comprehensive PLM-integrated twin suites; infrastructure/built-world twin platforms for civil assets |

$$\text{Platform gap} = \text{Required capability set} - \text{Currently owned capability set}$$

Evaluating a candidate platform against the *full* six-layer stack when the organization only lacks one or two layers leads to over-scoped, expensive, slow procurement processes and increases the risk of selecting an unnecessarily comprehensive (and comprehensively locked-in) suite when a narrower, best-of-breed addition would have sufficed.

### Core Evaluation Dimensions

Drawing on the evaluation criteria established across this chapter's platform-specific entries, four dimensions recur consistently and should structure any platform evaluation regardless of which layer is being filled:

**1. Architecture fit** — cloud-native, edge-first, hybrid, or on-premises deployment. This determines feasibility before any feature comparison is meaningful: a cloud-only IIoT AEP is disqualified outright for a site with mandated data-sovereignty or connectivity constraints, regardless of its feature depth.

**2. Protocol, connectivity, and data-format depth** — for ingestion-layer platforms, this means native OT protocol coverage (OPC UA, Modbus, MQTT/Sparkplug B, Ethernet/IP, S7); for 3D/geometry-layer platforms, this means native support for open standards (OpenUSD, glTF) versus proprietary-only formats; for PLM-integrated suites, this means breadth of file-format ingestion (Bentley's iTwin, for example, ingests over 50 file formats) and openness to third-party CAD/GIS tools.

**3. Security and governance controls** — device/application authentication, role-based access control, and for regulated or public-sector contexts specifically, full data lineage and change-control history (a factor that favored PLM-integrated suites' selection for defense/government engineering data management, per the previous entry in this chapter).

**4. Scalability from pilot to enterprise rollout** — whether the platform's licensing, data model, and architecture extend cleanly from a single-line or single-building pilot to a multi-site, enterprise-wide deployment without requiring re-architecture. A platform that performs well in a proof-of-concept but requires a fundamentally different deployment pattern at scale represents hidden long-term risk that pilot-stage evaluation alone will not surface.

### Standards-Based Interoperability as a Fifth, Cross-Cutting Criterion

Beyond the four operational criteria above, this chapter's coverage of standards (Asset Administration Shell, OPC UA information modeling, the IEC/ISO/consortium standards landscape, ontologies, and open 3D/scene-description standards) establishes a fifth evaluation dimension that cuts across every platform category: **the degree to which a candidate platform natively speaks open standards versus requiring proprietary modeling languages.**

This distinction has direct, material consequences:

- Cloud digital twin graph services (AWS IoT TwinMaker's Component Types, Azure Digital Twins' DTDL) use proprietary modeling languages rather than a vendor-neutral standard like AAS, meaning migrating a modeled graph between cloud providers, or exporting it into a standards-based representation, typically requires custom translation work.
- 3D scene-description standards (OpenUSD, glTF) are genuinely open and increasingly coordinated between governing bodies (AOUSD, Khronos Group), reducing this specific lock-in risk relative to proprietary 3D formats.
- IIoT application-enablement platforms' contextualization layers "often need an explicit mapping or export step" to align with standards-based information models like AAS or OPC UA, rather than natively emitting them.
- PLM-integrated twin suites' comprehensive lifecycle continuity is inherently a trade-off against multi-vendor flexibility — the same single-source-of-truth advantage that eliminates translation gaps also deepens platform commitment.

An organization prioritizing long-term, multi-decade interoperability (common in infrastructure, aerospace, and defense contexts) should weight this criterion more heavily than an organization optimizing for fastest time-to-value on a bounded, single-site pilot.

### Decision Framework: Category Selection by Primary Need

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 580">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">Digital Twin Platform Selection Decision Framework (svg_diagram)</text>
<rect x="330" y="55" width="240" height="55" rx="8" fill="#fdf6e3" stroke="#b58900" stroke-width="2" />
<text x="450" y="78" text-anchor="middle" font-size="11" font-weight="bold" fill="#7a5c00">What layer(s) are missing?</text>
<text x="450" y="95" text-anchor="middle" font-size="9" fill="#7a5c00">(audit existing stack first)</text>

<line x1="380" y1="110" x2="150" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="30" y="155" width="240" height="90" rx="6" fill="#e0e8f7" stroke="#2a4d8a" stroke-width="1.5" />
<text x="150" y="175" text-anchor="middle" font-size="10" font-weight="bold" fill="#12264d">Missing: device connectivity,</text>
<text x="150" y="190" text-anchor="middle" font-size="10" font-weight="bold" fill="#12264d">telemetry ingestion</text>
<text x="150" y="210" text-anchor="middle" font-size="9" fill="#12264d">→ Industrial IoT</text>
<text x="150" y="225" text-anchor="middle" font-size="9" fill="#12264d">Application-Enablement Platform</text>
<text x="150" y="240" text-anchor="middle" font-size="9" fill="#12264d">Key criterion: protocol depth</text>

<line x1="420" y1="110" x2="300" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="300" y="155" width="240" height="90" rx="6" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="1.5" />
<text x="420" y="175" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d1226">Missing: entity relationships,</text>
<text x="420" y="190" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d1226">contextualization</text>
<text x="420" y="210" text-anchor="middle" font-size="9" fill="#4d1226">→ Cloud-Native Digital Twin</text>
<text x="420" y="225" text-anchor="middle" font-size="9" fill="#4d1226">Graph Service</text>
<text x="420" y="240" text-anchor="middle" font-size="9" fill="#4d1226">Key criterion: standards openness</text>

<line x1="480" y1="110" x2="600" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="570" y="155" width="240" height="90" rx="6" fill="#e0f2e9" stroke="#2a7a52" stroke-width="1.5" />
<text x="690" y="175" text-anchor="middle" font-size="10" font-weight="bold" fill="#1a4d33">Missing: predictive,</text>
<text x="690" y="190" text-anchor="middle" font-size="10" font-weight="bold" fill="#1a4d33">physics-backed forecasting</text>
<text x="690" y="210" text-anchor="middle" font-size="9" fill="#1a4d33">→ Physics-Based Twin-Builder</text>
<text x="690" y="225" text-anchor="middle" font-size="9" fill="#1a4d33">/ Simulation Suite</text>
<text x="690" y="240" text-anchor="middle" font-size="9" fill="#1a4d33">Key criterion: ROM/co-sim depth</text>

<line x1="450" y1="110" x2="150" y2="310" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="30" y="315" width="240" height="90" rx="6" fill="#fff3cd" stroke="#8a6d00" stroke-width="1.5" />
<text x="150" y="335" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d3a00">Missing: interactive</text>
<text x="150" y="350" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d3a00">visualization / AR-VR</text>
<text x="150" y="370" text-anchor="middle" font-size="9" fill="#4d3a00">→ Real-Time 3D Rendering</text>
<text x="150" y="385" text-anchor="middle" font-size="9" fill="#4d3a00">Engine</text>
<text x="150" y="400" text-anchor="middle" font-size="9" fill="#4d3a00">Key criterion: GPU infra, fidelity</text>

<line x1="450" y1="110" x2="420" y2="310" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="300" y="315" width="240" height="90" rx="6" fill="#dbe6fa" stroke="#2a4d8a" stroke-width="1.5" />
<text x="420" y="335" text-anchor="middle" font-size="10" font-weight="bold" fill="#12264d">Missing: BIM/GIS convergence,</text>
<text x="420" y="350" text-anchor="middle" font-size="10" font-weight="bold" fill="#12264d">reality capture (civil assets)</text>
<text x="420" y="370" text-anchor="middle" font-size="9" fill="#12264d">→ Infrastructure / Built-World</text>
<text x="420" y="385" text-anchor="middle" font-size="9" fill="#12264d">Twin Platform</text>
<text x="420" y="400" text-anchor="middle" font-size="9" fill="#12264d">Key criterion: format ingestion breadth</text>

<line x1="450" y1="110" x2="690" y2="310" stroke="#333" stroke-width="1.5" marker-end="url(#pf)" />
<rect x="570" y="315" width="240" height="90" rx="6" fill="#d1ead9" stroke="#1a4d33" stroke-width="1.5" />
<text x="690" y="335" text-anchor="middle" font-size="10" font-weight="bold" fill="#0d2618">Missing: design-to-ops</text>
<text x="690" y="350" text-anchor="middle" font-size="10" font-weight="bold" fill="#0d2618">continuity, digital thread</text>
<text x="690" y="370" text-anchor="middle" font-size="9" fill="#0d2618">→ Comprehensive PLM-</text>
<text x="690" y="385" text-anchor="middle" font-size="9" fill="#0d2618">Integrated Twin Suite</text>
<text x="690" y="400" text-anchor="middle" font-size="9" fill="#0d2618">Key criterion: vendor lock-in tolerance</text>

<rect x="150" y="440" width="600" height="110" rx="8" fill="#fdf6e3" stroke="#b58900" stroke-width="2.5" />
<text x="450" y="465" text-anchor="middle" font-size="12" font-weight="bold" fill="#7a5c00">Apply cross-cutting criteria to shortlisted candidates:</text>
<text x="450" y="488" text-anchor="middle" font-size="9" fill="#4d3a00">Architecture fit · Security/governance · Scale from pilot to enterprise ·</text>
<text x="450" y="505" text-anchor="middle" font-size="9" fill="#4d3a00">Standards-based interoperability (AAS/OPC UA/OpenUSD alignment) ·</text>
<text x="450" y="522" text-anchor="middle" font-size="9" fill="#4d3a00">Total cost of ownership · CMMS/ERP/enterprise-system integration depth</text>
<line x1="150" y1="245" x2="300" y2="440" stroke="#555" stroke-width="1" stroke-dasharray="3,3" />
<line x1="420" y1="245" x2="420" y2="440" stroke="#555" stroke-width="1" stroke-dasharray="3,3" />
<line x1="690" y1="245" x2="600" y2="440" stroke="#555" stroke-width="1" stroke-dasharray="3,3" />
</svg>

### Total Cost of Ownership Considerations

Consumption-based and pilot-friendly pricing models (as seen with several IIoT AEPs and cloud graph services) can be attractive for initial evaluation but require careful cost modeling at scale, since query volume, data-source diversity, and telemetry throughput directly drive spend in ways that are difficult to forecast from small-scale pilot usage. Conversely, quote-based enterprise licensing (typical of comprehensive PLM-integrated suites and deep physics-simulation platforms) shifts cost uncertainty from usage-metering unpredictability to procurement-negotiation complexity — ROI in these cases depends heavily on deployment scope and the organization's ability to realize the platform's full breadth of capability rather than adopting it for a narrow subset of features.

**Practical implication**: A cost evaluation should model at least three scenarios — pilot scale, expected steady-state operational scale, and a stress-case multi-site enterprise rollout — rather than relying on pilot-phase pricing alone, since the cost structures of consumption-based and license-based platforms can invert in relative attractiveness as scale increases.

### Integration Depth as a Deciding Factor for Operational Use Cases

For platforms intended to support maintenance, reliability, or operational decision-making specifically (as opposed to pure engineering/design use cases), integration depth with existing enterprise systems is frequently the deciding factor beyond raw platform capability: how easily an Industrial IoT platform integrates with a CMMS to close the loop between condition-monitoring data and maintenance work execution determines whether Digital Twin insights translate into actioned outcomes rather than remaining passive dashboards. This same principle generalizes across platform categories — a physics-based twin-builder's predictive output is only operationally valuable if it can trigger a real maintenance workflow; a PLM-integrated suite's design-history depth is only valuable if the organization's actual engineering processes route through that same system rather than working around it informally.

### Evaluation Process Flow

```mermaid
flowchart TD
    A["Audit existing stack:
    which of the 6 layers are already owned?"] --> B["Define primary gap(s)
    and outcome the twin must deliver"]
    B --> C["Shortlist candidate platforms
    per identified layer/category"]
    C --> D["Apply core criteria:
    architecture fit, protocol depth,
    security/governance, scalability"]
    D --> E["Apply standards-interoperability
    criterion: proprietary vs. open
    (AAS, OPC UA, OpenUSD, glTF)"]
    E --> F["Model TCO across pilot,
    steady-state, and enterprise scale"]
    F --> G["Assess integration depth with
    existing enterprise systems
    (CMMS, ERP, PLM)"]
    G --> H["Pilot on representative
    subset before full commitment"]
    H --> I{"Pilot validates
    architecture fit?"}
    I -->|Yes| J["Scale to multi-site
    enterprise rollout"]
    I -->|No| C
```

### Common Evaluation Pitfalls

- **Evaluating a single platform against the entire six-layer stack** when only one or two layers are genuinely missing, leading to over-scoped procurement and unnecessary comprehensive-suite lock-in.
- **Treating pilot-stage pricing as representative of steady-state or enterprise-scale cost**, particularly for consumption-based models where query volume and data diversity are the primary cost drivers.
- **Underweighting standards-based interoperability** for organizations with long asset lifecycles (infrastructure, aerospace, heavy industry) where multi-decade vendor independence materially reduces long-term risk, even at some short-term integration-convenience cost.
- **Overweighting standards-based interoperability** for organizations with a genuine, durable single-vendor commitment (already standardized on one PLM or automation ecosystem), where the translation-gap risk that open standards mitigate is largely moot in practice.
- **Neglecting integration depth with existing operational systems** (CMMS, ERP, MES) in favor of evaluating a platform's standalone feature richness — a technically superior platform that cannot close the loop into actual maintenance or business workflows delivers materially less operational value than a more modest platform with strong existing-system integration.
- **Skipping a representative pilot before full commitment** — architecture-fit assumptions (particularly around connectivity, latency, and data-sovereignty constraints) are difficult to validate purely through vendor documentation or feature comparison and benefit from direct, scaled-down operational testing.

**Key Points**

- Platform selection should begin with an honest audit of which of the six Digital Twin stack layers (ingestion, model/graph, application, simulation, rendering, and cross-cutting lifecycle governance) the organization already owns, rather than defaulting to a comprehensive single-platform search.
- Four core evaluation dimensions recur across all platform categories: architecture fit, protocol/format depth, security and governance, and scalability from pilot to enterprise.
- Standards-based interoperability (AAS, OPC UA, OpenUSD/glTF alignment versus proprietary modeling languages) is a fifth, cross-cutting criterion whose importance scales with the organization's tolerance for long-term vendor lock-in and the expected lifespan of the assets being twinned.
- Total cost of ownership modeling should span pilot, steady-state, and enterprise-scale scenarios, since consumption-based and license-based pricing models can invert in relative attractiveness as deployment scale changes.
- Integration depth with existing operational systems (CMMS, ERP, PLM) is frequently the deciding factor for whether a technically capable platform actually delivers operational value, independent of the platform's standalone feature richness.

**Related Topics**

- Industrial IoT application-enablement platforms — detailed connectivity-layer evaluation criteria
- Cloud-native digital twin graph services — detailed contextualization-layer evaluation criteria
- Physics-based twin-builder and simulation suites — detailed simulation-layer evaluation criteria
- Real-time 3D rendering and scene composition engines — detailed visualization-layer evaluation criteria
- Infrastructure and built-world twin platforms — detailed civil/infrastructure-specific evaluation criteria
- Comprehensive PLM-integrated twin suites — detailed lifecycle-governance evaluation criteria
- IEC, ISO, and industry consortium standards landscape — the standards backdrop against which interoperability criteria should be assessed
- Total cost of ownership modeling methodologies for enterprise software procurement