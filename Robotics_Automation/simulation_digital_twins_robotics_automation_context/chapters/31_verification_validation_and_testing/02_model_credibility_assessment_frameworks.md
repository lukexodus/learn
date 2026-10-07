## Model credibility assessment frameworks


### Conceptual Foundations

Model credibility assessment frameworks are structured methodologies for determining **how much verification, validation, and uncertainty quantification (VVUQ) a computational model needs** before its results can be trusted to inform a specific decision — and for documenting that determination in a traceable, defensible way. Credibility itself is commonly defined as *the quality that elicits belief or trust in the predictions of a computational model or simulation, within a specific context of use*. The critical insight distinguishing a credibility framework from ordinary V&V practice is that credibility is never assessed in the abstract: the same simulation model can be adequately credible for one decision (e.g., a coarse early-stage design comparison) and inadequately credible for another (e.g., a safety-critical certification claim), because the required rigor scales with the **risk** associated with the decision the model is being used to support.

This risk-scaling principle is the organizing idea behind essentially all major credibility frameworks: rather than prescribing a fixed, universal level of V&V rigor for every model, they prescribe a **process** for determining how much rigor is warranted given (a) the model's influence on the decision and (b) the consequence of that decision being wrong.

### Major Frameworks

**ASME V&V 40 — Assessing Credibility of Computational Modeling and Simulation Results through Verification and Validation.** Originally published in 2018 and developed specifically for medical devices (subsequently recognized by its own committee as general enough to extend to other disciplines), V&V 40 provides a **risk-based framework for establishing the credibility requirements of a computational model for a specific context of use (COU)**. Rather than prescribing *how* to perform verification and validation — which the standard explicitly treats as already established elsewhere — its central contribution is a framework for determining **how much** V&V is necessary to support a model's use in a given context. The credibility strategy under V&V 40 involves: assessing the pedigree of input data, verifying the software, verifying calculations, determining an appropriate comparator for validation, validating outcomes against that comparator, quantifying uncertainty, performing sensitivity analysis to establish robustness, and determining the model's predictive capability specifically for the stated context of use. V&V 40 organizes credibility evidence across **13 distinct credibility factors** spanning verification, validation, and model applicability, each of which is matched against the assessed level of model risk and the degree to which a design or safety decision relies on the simulation's results. Establishing these credibility requirements *before* executing the simulation is treated as good practice, since it bounds the necessary scope of simulation, physical testing, and documentation for a project in advance rather than justifying rigor retroactively.

**NASA-STD-7009 (current revision: NASA-STD-7009B, approved March 2024).** NASA's technical standard for models and simulations takes a related but distinct approach: rather than 13 credibility factors, it defines **43 mandatory requirements** governing the development, use, and credibility assessment of modeling and simulation across NASA activities, along with a risk-based tailoring framework and **concrete graded metrics** for evaluating both model capability and the quality of the model-development process. These metrics are expressed as discrete maturity levels — ranging from Level 0 ("insufficient evidence") up to Level 4, the highest level, where, for validation specifically, Level 4 requires that all model/simulation outputs compare favorably against real-world-system data across the *full* operational range in its real environment. A key structural difference from V&V 40 is that NASA-STD-7009 **prescribes a required V&V activity level for each assessed risk level** directly, reflecting NASA's institutional posture that an appropriate rigor-to-risk mapping should be standardized; V&V 40, by contrast, deliberately left that determination to the individual organization's own risk-assessment judgment, reflecting differing regulatory philosophies between the aerospace and medical-device domains from which the two standards originate.

**Sandia Predictive Capability Maturity Model (PCMM).** A complementary framework from Sandia National Laboratories that scores a model's maturity along multiple credibility-relevant dimensions (commonly including representation/geometric fidelity, physics/model form fidelity, code verification, solution verification, and validation), producing a structured maturity profile rather than a single pass/fail credibility judgment. PCMM is frequently referenced alongside V&V 40 and NASA-STD-7009 as a third major reference point in credibility-assessment literature, particularly for its explicit multi-dimensional maturity scoring approach.

### Comparison of Framework Approaches

| Framework | Origin Domain | Core Mechanism | Risk-to-Rigor Mapping |
| --- | --- | --- | --- |
| ASME V&V 40 | Medical devices (FDA-recognized) | 13 credibility factors across verification, validation, applicability | Organization determines and justifies its own risk-informed rigor requirements |
| NASA-STD-7009(B) | Aerospace | 43 mandatory requirements + graded capability/process metrics (Level 0–4) | Standard prescribes required V&V activity level per assessed risk level |
| Sandia PCMM | Defense/national labs (general computational science) | Multi-dimensional maturity scoring (representation, physics, verification, validation) | Maturity profile informs, rather than dictates, decision-maker risk tolerance |

[Inference] The consistent emphasis across all three frameworks on tying rigor to *context of use* rather than treating "credibility" as an intrinsic, portable property of a model reflects a broader shift in computational modeling governance: a model is never simply "validated" in the abstract, only validated *for a stated purpose, within a stated domain of applicability* — a distinction directly inherited from, and reinforcing, the verification-versus-validation conceptual split underlying all of these frameworks.

### Credibility Assessment Workflow

```mermaid
flowchart TD
    A[Define Context of Use - COU] --> B[Assess Model Risk: Influence x Consequence]
    B --> C{Select or Apply Framework}
    C --> D[ASME V&V 40: 13 Credibility Factors]
    C --> E[NASA-STD-7009: Graded Requirements Level 0-4]
    C --> F[Sandia PCMM: Multi-Dimensional Maturity Scoring]
    D --> G[Determine Required V&V and UQ Rigor]
    E --> G
    F --> G
    G --> H[Execute Verification Activities]
    G --> I[Execute Validation Activities]
    G --> J[Perform Uncertainty Quantification and Sensitivity Analysis]
    H --> K[Assemble Credibility Evidence Package]
    I --> K
    J --> K
    K --> L{Evidence Meets Required Rigor for COU?}
    L -->|Yes| M[Model Accredited for Stated Context of Use]
    L -->|No| N[Increase Rigor or Narrow Context of Use]
    N --> G
```

### Application to Robotics and Digital-Twin Simulation

Although all three major frameworks originate outside robotics (medical devices, aerospace, general computational science), their core structure transfers directly to simulation-based robotics development, particularly wherever simulation results inform a safety- or investment-significant decision:

- **Context-of-use definition**: a robot perception simulator used for early-stage algorithm prototyping has a fundamentally lower required credibility bar than the same simulator used to generate the sole evidence supporting a safety case for a deployed collaborative robot cell — the model may be identical, but its credibility *requirement* differs by context of use.
- **Risk-informed rigor scaling**: a digital twin used only for non-safety-critical throughput optimization can tolerate lower validated fidelity than one used to certify compliance with a speed-and-separation-monitoring safety strategy, mirroring V&V 40's core premise that rigor should scale with decision consequence rather than being applied uniformly.
- **Credibility factor documentation**: applying a V&V-40-style factor breakdown to a robotics simulator means separately documenting input-data pedigree (e.g., where sensor-noise parameters came from), code verification status, an explicit validation comparator (e.g., a specific physical test rig or motion-capture dataset), and a stated domain of applicability (e.g., payload range, surface friction range, lighting conditions) rather than making a single undifferentiated "the simulator is accurate" claim.
- **Graded maturity reporting**: a NASA-STD-7009-style Level 0–4 grading is directly applicable to reporting, for instance, how thoroughly a simulated sensor model has been validated against real hardware — Level 0 indicating essentially no comparison evidence exists, up through a top level indicating favorable comparison across the full intended operational envelope.

### Practical Example — Structuring a Risk-Informed Credibility Requirement

```python
# Illustrative structure for determining required V&V rigor from
# model risk, following the risk-informed credibility logic common
# to ASME V&V 40-style frameworks (not the standard's exact scoring
# method, which is proprietary/standardized and not reproduced here).

def assess_model_risk(model_influence: str, decision_consequence: str) -> str:
    """
    model_influence: 'low' | 'medium' | 'high' -- how much this model's
        output drives the eventual decision versus other evidence
    decision_consequence: 'low' | 'medium' | 'high' -- severity if the
        decision, informed by this model, turns out to be wrong
    """
    risk_matrix = {
        ("low", "low"): "minimal",
        ("low", "high"): "moderate",
        ("high", "low"): "moderate",
        ("high", "high"): "high",
    }
    key = (model_influence, decision_consequence)
    return risk_matrix.get(key, "moderate")

def required_credibility_activities(risk_level: str) -> list:
    if risk_level == "minimal":
        return ["face_validation", "basic_code_verification"]
    elif risk_level == "moderate":
        return [
            "code_verification", "solution_verification",
            "quantitative_validation_vs_reference_data",
            "sensitivity_analysis",
        ]
    else:  # high risk
        return [
            "full_code_verification", "solution_verification",
            "quantitative_validation_across_full_operational_envelope",
            "uncertainty_quantification", "sensitivity_analysis",
            "independent_third_party_review",
        ]

# Example: a collaborative-robot contact-force simulation directly
# informing a PFL safety threshold is high-influence, high-consequence
risk = assess_model_risk("high", "high")
activities = required_credibility_activities(risk)
```

This pattern — scoring risk from influence and consequence, then mapping that risk score to a required activity set — is the operational core shared across risk-based credibility frameworks, even though the specific scoring mechanics, terminology, and required-activity granularity differ meaningfully between ASME V&V 40, NASA-STD-7009, and PCMM.

### Credibility Information Management

A recognized practical challenge in applying these frameworks at scale is that credibility evidence must be **recorded, defined, and kept traceable** across a model's lifecycle, not merely produced once during an initial assessment. Research building on NASA-STD-7009 has proposed dedicated credibility-information management approaches that extract and track three categories of evidence — modeling credibility information, data credibility information, and development-process credibility information — specifically to address the core traceability problem of demonstrating, potentially long after initial assessment, whether stated credibility requirements continue to be met as a model or its usage context evolves.

[Unverified] The degree to which any given organization formally adopts one of these named frameworks versus an informal internally-developed equivalent varies considerably by industry and regulatory exposure; robotics organizations without direct regulatory reporting obligations (e.g., FDA submissions or NASA program requirements) may apply the underlying risk-informed logic of these frameworks without formally certifying against the named standard itself.

**Related Topics:**

- Verification versus validation as the conceptual foundation credibility frameworks build upon
- Uncertainty quantification (UQ) methods for computational models
- Sensitivity analysis techniques for identifying dominant uncertain parameters
- Regulatory acceptance of simulation evidence (FDA CM&S submissions as a case study)
- Digital twin lifecycle credibility maintenance and re-validation triggers
- Independent review and third-party audit processes for high-consequence simulation claims