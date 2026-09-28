## Risk Standards: ISO 31000, ISO 28000, and Related Frameworks

### Definition and Scope

Supply chain risk standards are internationally recognized frameworks that codify principles, structures, and processes for identifying, assessing, treating, and monitoring risk. Unlike prescriptive regulations, most of these standards (notably ISO 31000) are guidance documents rather than certifiable requirements, while others (notably ISO 28000) are management system standards against which an organization can be formally certified by an accredited body.

Understanding the distinction between guidance standards and certifiable management system standards is essential, since it determines whether conformance is an internal maturity exercise or an externally auditable credential.

### ISO 31000: Risk Management Guidelines

**Key Points**

- ISO 31000 provides principles and generic guidelines for risk management applicable to any organization, industry, or risk type — it is not supply-chain-specific and not certifiable
- Structured around three components: principles, framework, and process
- Positions risk management as an integrated part of governance and decision-making, not a standalone compliance function
- Latest major revision was published in 2018 (ISO 31000:2018), which simplified the process model and emphasized value creation and protection over pure loss avoidance

**ISO 31000 Core Structure**

1. **Principles**: Risk management should be integrated, structured, customized, inclusive, dynamic, based on best available information, and consider human/cultural factors, and should be continually improved.
2. **Framework**: Leadership and commitment, integration into organizational structure, design, implementation, evaluation, and improvement — a Plan-Do-Check-Act style cycle applied to the risk management system itself.
3. **Process**: Communication and consultation, scope/context/criteria establishment, risk assessment (identification, analysis, evaluation), risk treatment, monitoring and review, and recording/reporting.

```mermaid
flowchart TD
    A[Establish Scope, Context, Criteria] --> B[Risk Identification]
    B --> C[Risk Analysis]
    C --> D[Risk Evaluation]
    D --> E{Treatment Required?}
    E -- Yes --> F[Risk Treatment]
    E -- No --> G[Monitor and Review]
    F --> G
    G --> H[Record and Report]
    H --> I[Communication and Consultation]
    I --> A
```

[Inference] Because ISO 31000 is deliberately generic and non-certifiable, organizations typically use it as the conceptual backbone for their internal risk policy documents while adopting a certifiable, domain-specific standard (such as ISO 28000) to demonstrate external conformance to customers or regulators.

### ISO 28000: Security Management Systems for the Supply Chain

**Key Points**

- ISO 28000 specifies requirements for a security management system, including aspects relevant to assuring security of the supply chain against threats such as terrorism, fraud, and piracy
- Unlike ISO 31000, ISO 28000 is a certifiable management system standard following the same high-level structure (Annex SL) shared with ISO 9001 and ISO 14001, enabling integrated management system audits
- Focuses specifically on security threat management rather than general operational or financial risk
- Commonly adopted by logistics providers, ports, freight forwarders, and manufacturers with significant physical goods movement

**ISO 28000 Family**

| Standard | Focus |
| --- | --- |
| ISO 28000 | Core security management system requirements |
| ISO 28001 | Best practices for supply chain security, assessments, and plans |
| ISO 28004 | Guidelines for implementing ISO 28000 |
| ISO 28005 | Electronic port clearance (customs data exchange) |

**Example: ISO 28000 Certification Pathway**

A logistics provider seeking ISO 28000 certification for a regional distribution network would: (1) conduct a security threat assessment across facilities and transport routes, (2) establish security objectives and a security management plan addressing physical access control, cargo integrity, and personnel vetting, (3) implement operational controls (seal verification, GPS tracking of high-value shipments, background checks), (4) conduct internal audits against the standard's clauses, and (5) undergo a third-party certification audit by an accredited body, with periodic surveillance audits (typically annual) to maintain certification.

### Related and Complementary Frameworks

**ISO 9001 — Quality Management Systems**

While not a risk standard per se, the 2015 revision embedded risk-based thinking as a core requirement, mandating that organizations identify risks and opportunities affecting conformity of products/services. This creates natural integration points with supply chain risk governance for quality-related supplier risk.

**ISO 22301 — Business Continuity Management Systems**

A certifiable standard specifying requirements for planning, establishing, implementing, and improving a management system to protect against, reduce likelihood of, and ensure recovery from disruptive incidents. Directly complements EWS and continuous monitoring outputs by defining the formal response and recovery structure once a risk event materializes.

**ISO/IEC 27001 — Information Security Management**

Relevant where supply chain risk includes cyber-physical dependencies — e.g., a supplier's ERP breach exposing shared logistics data. Increasingly integrated into supply chain risk assessments as digital supply chain attack surfaces grow.

**NIST Cybersecurity Framework and NIST SP 800-161**

NIST SP 800-161 ("Cybersecurity Supply Chain Risk Management Practices") is a U.S. government-oriented but widely referenced framework specifically addressing cyber supply chain risk, often used alongside ISO 27001 for organizations with U.S. federal supply chain exposure.

**COSO ERM Framework**

The Committee of Sponsoring Organizations' Enterprise Risk Management framework is a widely used U.S.-originated alternative/complement to ISO 31000, structured around strategy and performance integration; frequently referenced in enterprise risk committees alongside ISO 31000 principles.

### Comparative Summary

| Standard | Certifiable | Primary Focus | Typical Adopter |
| --- | --- | --- | --- |
| ISO 31000 | No | General risk management guidance | Any organization, as policy foundation |
| ISO 28000 | Yes | Supply chain security management | Logistics, ports, freight, manufacturing |
| ISO 22301 | Yes | Business continuity management | Any organization needing disruption resilience |
| ISO/IEC 27001 | Yes | Information security management | Organizations with significant digital/data exposure |
| NIST SP 800-161 | No (compliance framework) | Cyber supply chain risk | U.S. federal contractors and suppliers |
| COSO ERM | No | Enterprise-wide risk and strategy alignment | Enterprises, often for financial reporting alignment |

### Integration Model

Mature organizations typically layer these standards rather than choosing one exclusively: ISO 31000 principles inform the overarching risk policy; ISO 28000 and/or ISO 22301 provide certifiable management system structures for specific domains (security, continuity); and domain frameworks like NIST SP 800-161 address specialized risk vectors (cyber) within that structure.

```mermaid
flowchart TB
    A[ISO 31000: Risk Principles and Framework] --> B[Organizational Risk Policy]
    B --> C[ISO 28000: Supply Chain Security Management System]
    B --> D[ISO 22301: Business Continuity Management System]
    B --> E[ISO/IEC 27001: Information Security Management]
    C --> F[Certification Audit]
    D --> F
    E --> F
    F --> G[Integrated Management System Certificate]
```

### Illustration: Standards Layering by Certifiability (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 300">
\<style\>
.boxGuide { fill: #eaf2f8; stroke: #2874a6; stroke-width: 1.5; }
.boxCert { fill: #eafaf1; stroke: #1e8449; stroke-width: 1.5; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1c2833; text-anchor: middle; }
.lbl { font-family: Arial, sans-serif; font-size: 11px; fill: #566573; text-anchor: middle; }
\</style\>
<text x="425" y="24" class="lbl" font-size="14" font-weight="bold">Standards Layering by Certifiability (svg_diagram)</text>
<rect x="250" y="50" width="350" height="55" class="boxGuide" rx="6" />
<text x="425" y="72" class="txt">ISO 31000</text>
<text x="425" y="90" class="txt">Guidance — Not Certifiable</text>
<rect x="60" y="150" width="220" height="55" class="boxCert" rx="6" />
<text x="170" y="172" class="txt">ISO 28000</text>
<text x="170" y="190" class="txt">Security — Certifiable</text>
<rect x="315" y="150" width="220" height="55" class="boxCert" rx="6" />
<text x="425" y="172" class="txt">ISO 22301</text>
<text x="425" y="190" class="txt">Continuity — Certifiable</text>
<rect x="570" y="150" width="220" height="55" class="boxCert" rx="6" />
<text x="680" y="172" class="txt">ISO/IEC 27001</text>
<text x="680" y="190" class="txt">InfoSec — Certifiable</text>
<path d="M300,105 L170,150" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
<path d="M425,105 L425,150" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
<path d="M550,105 L680,150" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
<rect x="250" y="240" width="350" height="45" class="boxGuide" rx="6" />
<text x="425" y="267" class="txt">Third-Party Accredited Certification Audit</text>
<path d="M170,205 L350,240" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
<path d="M425,205 L425,240" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
<path d="M680,205 L500,240" stroke="#34495e" stroke-width="1.5" fill="none" marker-end="url(#arrowhead3)" />
</svg>

### Common Pitfalls

- **Conflating guidance with certification**: treating ISO 31000 as something an organization can be "ISO 31000 certified" in is a frequent misconception — no certification scheme exists for it, since it is a guidance standard by design.
- **Siloed standard adoption**: implementing ISO 28000 for security without connecting it to the broader ISO 31000-based enterprise risk policy creates fragmented, duplicative risk registers.
- **Treating certification as a proxy for actual risk reduction**: certification audits verify conformance to a management system's documented processes, not the effectiveness of those processes in preventing a specific disruption; audits should not be over-relied on as sole risk assurance evidence.
- **Ignoring cyber-physical convergence**: organizations that maintain ISO 28000 (physical security) and ISO/IEC 27001 (information security) as fully separate programs may miss risks at the intersection, such as a compromised IoT tracking device enabling both a data breach and cargo theft.

[Unverified] Specific clause numbering, certification cycle lengths, and accreditation body requirements vary by version and by national accreditation authority; organizations pursuing certification should confirm current requirements directly with ISO or their chosen accredited certification body rather than relying on a generalized summary.

### Related Topics

- Supplier Audit and Certification Verification Processes
- Business Continuity Planning and Disruption Response Playbooks
- Cybersecurity Risk in Digital Supply Chain Systems
- Enterprise Risk Management (COSO) Integration with Supply Chain Functions
- Regulatory Compliance Frameworks (CTPAT, AEO) and Their Relationship to ISO 28000