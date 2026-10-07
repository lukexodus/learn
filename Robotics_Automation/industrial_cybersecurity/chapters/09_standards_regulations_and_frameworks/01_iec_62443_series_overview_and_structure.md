## IEC 62443 Series Overview and Structure


### Overview

IEC 62443 is a series of international standards, technical specifications, and technical reports addressing cybersecurity for Industrial Automation and Control Systems (IACS), jointly developed and published by the International Society of Automation (ISA) and the International Electrotechnical Commission (IEC). Published concurrently as both ISA-62443-x-y and IEC 62443-x-y editions with identical technical content, the series has become the primary horizontal (cross-industry) international standard for OT/ICS cybersecurity, recognized by IEC as applicable across a broad range of industries beyond its original industrial process sector origins, and endorsed by the United Nations. In 2021, IEC formally recognized the series as a horizontal standard, reflecting its demonstrated applicability across more than 20 different industry verticals using operational technology.

### Foundational Philosophy

**Key Points**

- IEC 62443 takes a **risk-based approach** to cybersecurity, grounded in the premise that it is neither efficient nor sustainable to attempt to protect all assets within an industrial environment to an equal degree — the standard instead provides a structured methodology for differentiating protection levels based on assessed risk and consequence.
- The series addresses cybersecurity across the **full lifecycle** of an IACS, from initial design and development through integration, operation, maintenance, and eventual decommissioning — reflecting the long operational lifespans characteristic of industrial equipment discussed throughout ICS security literature.
- The standard explicitly addresses not only technology (the control systems themselves) but also work processes, organizational countermeasures, and personnel — reflecting a recognition, consistent with insider threat and organizational security literature, that technical controls alone are insufficient without accompanying process and people-focused security measures.
- A defining structural concept is the division of responsibility across **three distinct roles**: the **asset owner** (the organization operating the IACS), the **system integrator** (the organization designing and delivering an automation solution), and the **product supplier** (the vendor manufacturing components and systems) — with different parts of the series addressing the responsibilities and requirements specific to each role, meaning most practitioners need only a subset of the full series relevant to their particular role.

### The Four-Group Structure

**Key Points**

The IEC 62443 series is organized into four numbered groups, each identified by the first digit following "62443-":

- **62443-1-x (General)**: covers foundational terminology, concepts, and models used consistently throughout the rest of the series — providing the shared conceptual vocabulary (such as zones, conduits, and security levels) that the more detailed parts build upon.
- **62443-2-x (Policies and Procedures)**: addresses the asset owner's organizational Security Management System (SMS) — covering risk analysis, security policies, organizational roles and responsibilities, and ongoing security program management, functioning as the OT-specific counterpart to the general information security management standard ISO/IEC 27001, along with requirements for service providers delivering integration and maintenance services.
- **62443-3-x (System)**: addresses system-level security design, including the foundational **zones and conduits** model for segmenting an IACS into logical security groupings connected by defined communication channels, and the detailed system-level security requirements tied to specific target Security Levels.
- **62443-4-x (Component)**: addresses secure product development lifecycle practices and specific technical security requirements for individual IACS components (such as embedded devices, network components, host devices, and software applications).

### Series Structure Diagram

```mermaid
flowchart TD
    A[IEC 62443 Series] --> B["1-x: General<br/>Terminology, concepts, models"]
    A --> C["2-x: Policies and Procedures<br/>Asset owner Security Management System,<br/>service provider requirements"]
    A --> D["3-x: System<br/>Zones/conduits model,<br/>system security requirements by Security Level"]
    A --> E["4-x: Component<br/>Secure development lifecycle,<br/>technical component requirements"]
    B --> B1[Shared vocabulary and<br/>models used throughout series]
    C --> C1[Asset Owner role]
    D --> D1[System Integrator role]
    E --> E1[Product Supplier role]
```

### Most Frequently Referenced Individual Parts

**Key Points**

While the full series contains more than a dozen individual documents, practitioner engagement in practice typically centers on a small number of the most heavily referenced and cited parts:

- **IEC 62443-2-1**: specifies requirements for establishing, implementing, and maintaining the asset owner's Security Management System (SMS) — covering risk analysis, security policies, organizational roles, and ongoing program management; this is the primary asset-owner-facing standard for organizational security program structure.
- **IEC 62443-2-4**: specifies requirements for security-related processes that IACS service providers and system integrators can offer to the asset owner during integration and maintenance activities of an automation solution, functioning as the primary reference for what a system integrator should be delivering from a security-process perspective.
- **IEC 62443-3-2**: addresses security risk assessment for system design, including the methodology for partitioning an IACS into zones and conduits based on risk assessment — this is where the zones-and-conduits segmentation model, referenced throughout the series, is formally defined and applied at the system design level.
- **IEC 62443-3-3**: specifies detailed system security requirements and associated Security Levels (SLs) for an IACS — this is one of the two most frequently cited parts in the entire series because it is the part against which system-level conformance is most commonly assessed, and to which a specific target Security Level is formally attached.
- **IEC 62443-4-1**: specifies secure product development lifecycle requirements for IACS component and system suppliers — covering the process by which a vendor should design, develop, test, and maintain products securely, independent of any specific product's technical requirements.
- **IEC 62443-4-2**: specifies detailed technical security requirements for individual IACS components — this is the second of the two most frequently cited parts in the series, providing granular component-level technical requirements (such as authentication, cryptographic use, and logging capabilities) tied to specific Security Levels.

### Security Levels (SL) Concept

**Key Points**

- The series defines **Security Levels (SL 0 through SL 4)** as a graduated scale representing increasing resistance to increasingly capable and resourced adversary classes, ranging from no specific protection required (SL 0) up to protection against sophisticated actors with extensive resources and specialized ICS/OT skills, motivation, and means (SL 4).
- A Security Level can be expressed in three related but distinct forms: the **Target SL** (the level a system or component should achieve, typically derived from a risk assessment), the **Achieved SL** (the level a system or component has actually demonstrated, typically through assessment or testing), and the **Capability SL** (the level a component is inherently capable of supporting when configured and integrated appropriately) — distinguishing between what is desired, what is verified, and what is technically possible.
- This graduated, adversary-capability-tied structure directly reflects the risk-based philosophy underlying the series: rather than applying a single uniform security bar across an entire facility, different zones (as defined via the zones-and-conduits methodology in 62443-3-2) can be assigned different target Security Levels based on the specific consequence and risk profile of the assets within that zone.

### Maturity Levels (ML) — A Related but Distinct Concept

**Key Points**

- Separately from Security Levels, IEC 62443-4-1 introduces **Maturity Levels (ML)**, which measure how disciplined and repeatable a product supplier's own secure development process is — this is a process-maturity measure applied to the vendor's development practices, distinct from the technical Security Level measures applied to a product's actual security capabilities.
- Most product suppliers pursuing IEC 62443-4-1 conformity begin their certification journey at the initial maturity level, with higher maturity levels reflecting a more formalized, consistently repeated, and continuously improved secure development lifecycle process across the supplier's organization.
- This distinction between Maturity Levels (process discipline, 4-1) and Security Levels (technical capability, 3-3 and 4-2) is a frequent source of confusion for newcomers to the standard, since both use a similarly graduated numeric scale but measure fundamentally different things — one about how a product was built, the other about what threat capability a system or product can resist.

### Recent Structural Additions (as of 2025–2026)

**Key Points**

- The series has continued to evolve with new parts added to address previously uncovered topics; a document addressing the Industrial Internet of Things (IIoT) — providing guidance for asset owners and service providers on applying the 62443 series to IIoT environments, including new communication channels and distributed architectures — was published as **IEC 62443-1-6** (a Publicly Available Specification, or PAS) around 2025. [Note: PAS-designated documents are automatically withdrawn after a defined period, in this case an assessed four-year term, unless formally converted to a full standard; treat the exact publication and withdrawal timeline as subject to verification against the current IEC webstore listing, since PAS status and timelines can change.]
- A conformity assessment and evaluation methodology document, **IEC 62443-6-2**, was introduced to specify a repeatable, reproducible evaluation methodology for assessing IACS components against the technical requirements of IEC 62443-4-2 — providing auditors and conformity assessment bodies a standardized evaluation approach, and giving suppliers clarity on the specific criteria against which their 4-2 conformity claims will be evaluated.
- A companion evaluation guide, **IEC 62443-6-1**, provides third-party assessors an evaluation guide specifically for examining organizational compliance to IEC 62443-2-4 (the service provider security process requirements).
- Some sources report continued confusion in the field regarding specific edition dates and publication status for frequently-cited parts such as 62443-4-2, given the pace of ongoing revision activity across the series. [Unverified: given the actively evolving nature of specific edition dates, revision status, and part numbering additions across this series, practitioners should verify the current edition and status of any specific part directly against the official IEC or ISA publication listing at the time of use, rather than relying on a fixed snapshot.]

### Conformity Assessment and Certification

**Key Points**

- Beyond the standards themselves, formal conformity assessment programs exist to independently verify that a product, system, or organizational process has actually been implemented in accordance with specific IEC 62443 requirements — the **IECEE Industrial Cyber Security Programme** is one such recognized certification body that tests and certifies conformity to standards within the series.
- Being "certified to" a specific IEC 62443 part means an independent third party has formally verified conformance to that part's specific requirements — this is distinct from an organization's own internal, uncertified claim of alignment with the standard's general principles.
- Certificates issued against component- and supplier-facing parts (such as 4-1 and 4-2) carry a defined scope — typically tied to a specific named development organization, product family, or firmware version range — meaning there is no single, universal "IEC 62443 certified" status covering an entire organization or product line uniformly; each certificate applies to its specific certified scope only.

### Navigating the Series by Role

| If your role is... | Primary parts to reference |
| --- | --- |
| Asset owner (facility operator) | 62443-2-1 (Security Management System), 62443-3-2 (zones/conduits risk assessment), 62443-3-3 (system security requirements/Security Levels) |
| System integrator (delivering an automation solution) | 62443-2-4 (service provider security processes), 62443-3-2, 62443-3-3 |
| Product supplier (component/system vendor) | 62443-4-1 (secure development lifecycle/Maturity Levels), 62443-4-2 (component technical requirements/Security Levels) |
| Conformity assessor/auditor | 62443-6-1 (evaluation guide for 2-4), 62443-6-2 (evaluation methodology for 4-2) |

### Implications for OT Security Programs

**Key Points**

- **Role clarity simplifies engagement with the series**: because the full series can appear overwhelming as a single body of documents, identifying one's specific role (asset owner, system integrator, or product supplier) is the most effective first step to narrowing engagement down to the small number of genuinely relevant parts, rather than attempting to absorb the entire series uniformly.
- **Zones and conduits as the practical starting point for architecture**: the zones-and-conduits methodology formalized in 62443-3-2 provides a standards-based, risk-driven complement to the Purdue Model's level-based segmentation approach — both concepts address network segmentation, but the zones-and-conduits model ties segmentation decisions explicitly to a documented risk assessment and target Security Level, rather than to a fixed hierarchical level structure alone.
- **Security Levels provide a structured way to express consequence-based prioritization**: the graduated SL 0–4 scale offers a standardized vocabulary for expressing the kind of consequence-driven prioritization discussed in consequence-based attack path analysis methodologies, allowing a facility's highest-consequence zones to be assigned correspondingly higher target Security Levels rather than uniform protection across the entire environment.
- **Certification scope verification matters in vendor selection**: because certificates against supplier-facing parts carry a specific, limited scope, asset owners and system integrators evaluating vendor security claims should verify the precise certified scope (which product family, which firmware version) rather than assuming a vendor's certification against one part or product line extends uniformly across their entire portfolio.

**Next Steps**

**Related Topics**

- Zones and conduits methodology and risk-based system segmentation (IEC 62443-3-2)
- Security Levels (SL 0-4) versus Maturity Levels (ML): distinguishing technical capability from process discipline
- Purdue Enterprise Reference Architecture compared to the IEC 62443 zones and conduits model
- Asset owner Security Management System requirements (IEC 62443-2-1) and organizational program design
- Secure product development lifecycle requirements for suppliers (IEC 62443-4-1)
- Conformity assessment and certification scope verification for IACS vendors
- IIoT-specific security guidance under IEC 62443-1-6 and distributed architecture considerations