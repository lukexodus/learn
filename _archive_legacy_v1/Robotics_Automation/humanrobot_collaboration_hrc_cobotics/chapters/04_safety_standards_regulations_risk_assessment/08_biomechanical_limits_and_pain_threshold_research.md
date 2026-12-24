## Biomechanical Limits and Pain Threshold Research

### Overview

Biomechanical limits for human-robot contact are the empirical foundation underlying power and force limiting (PFL): the maximum permissible force and pressure values, organized by body region, that a robot's contact with a human may not exceed. These limits are not derived from injury thresholds in the sense of tissue damage or fracture, but specifically from **pain onset** thresholds — the standard's governing principle is that any unintended human-robot contact must not cause biomechanical stress beyond the onset of pain, with injuries, even slight ones, considered unacceptable outright rather than merely undesirable. This item covers the research basis for these limits, their mathematical formalization, and known limitations in the underlying data that inform ongoing revision efforts.

### The Body-Region Table Structure

**Key Points**

- The originating biomechanical limits table (developed for ISO/TS 15066 and now normatively part of ISO 10218-2:2025) defines limits for 29 specific body areas, grouped into 12 broader body regions, reflecting the differing pain sensitivity and mechanical tolerance of different tissue types and anatomical structures.
- Each body region entry specifies both a maximum permissible contact force and a maximum permissible contact pressure, since a given force concentrated over a small contact area can produce pain or injury even when the same force spread over a larger area would not — both parameters must be checked independently for a given contact scenario.
- One part of the limits stems from a study with 100 human subjects (Melia et al., 2019), which specifically covered pressure-based limits for contact situations in which a semi-sharp piece of the robot clamps the human body, illustrating that even within the standard's own table, different entries trace back to different specific research studies and methodologies rather than a single uniform experimental protocol.

### Quasi-Static vs. Transient Contact Scaling

**Key Points**

- A physical robot-human collision typically occurs in two phases: an initial transient contact, corresponding to a brief impact governed by the robot's and human's reflected dynamics, followed by a quasi-static contact phase.
- Because human tissue tolerates short-duration loading better than sustained loading, the standard extends the quasi-static injury thresholds to transient, impulsive contacts by introducing a scaling factor that accounts for this increased tolerance — transient contacts are defined as lasting less than 0.5 seconds, for which the allowable force and pressure limits are set to at least twice the corresponding quasi-static values.
- In practical terms, quasi-static (clamping) thresholds are typically 40–65% of the transient values, because sustained compression causes tissue damage at lower forces than a brief, glancing impact of the same peak magnitude — this is the same quasi-static/transient distinction referenced in power and force limiting technique design, now traced to its underlying research rationale.

### The Spring-Tissue Model and Energy Transfer

**Key Points**

- ISO/TS 15066 models human tissue as a linear elastic spring, enabling a direct relationship to be derived between the pain-sensitive force/pressure thresholds and the maximum permissible energy transfer during a hypothetical human-robot contact.
- From the maximum force value for a given body region, the maximum permissible energy transfer can be calculated as:

$$E_{max} = \frac{f_{max}^2}{2k}$$

where $f_{max}$ is the maximum permissible contact force for that body region and $k$ is the effective spring stiffness assigned to that body region in the standard's model.

- This energy-based formulation is what ultimately translates a static biomechanical force limit into an operational constraint on robot motion — since kinetic energy at collision depends on effective mass and velocity, the energy limit derived from $E_{max}$ directly caps the permissible combination of robot speed and effective mass for a given body region contact scenario, linking this research directly back to the effective-mass concepts covered in lightweight materials design.
- Notably, the standard's assigned effective mass for a given body part does not always match its literal anatomical mass — for example, although the anatomical mass of the forearm is approximately 1.4 kg for a 50th-percentile male, ISO/TS 15066 assigns it an effective mass of 2 kg, since part of the upper arm and shoulder contributes to dynamic recoil during a real contact event, a modeling choice that reflects the coupled-body dynamics of an actual collision rather than treating the contacted body part in isolation.

### Research Methodologies Used to Derive and Validate the Limits

**Key Points**

- Clinical trials with human volunteers have been used to measure pain initiation thresholds specifically in pinching (quasi-static clamping) situations, providing direct human-subject data for the quasi-static portion of the standard's limits.
- For impact (transient) situations, researchers have conducted collision experiments using porcine skin tissue, chosen for its mechanical properties similar to human skin, to identify the propensity for injury based on mechanical parameters such as effective mass, impact velocity, and contact geometry, since ethical constraints limit the ability to conduct genuinely injurious impact experiments on human subjects directly.
- Subsequent studies have also analyzed subcutaneous tissue injured by collisions to determine energy density (energy transferred per unit contact area) as an alternative or complementary metric to the force/pressure pair used in the standard's primary formulation.
- A retrospective review noted that most of the limits in ISO/TS 15066 are preliminary, since they are based on unverified data drawn from a literature survey rather than from a single unified, purpose-built experimental study — this has motivated a body of subsequent research aimed at experimentally verifying and refining the original limits.

### Known Limitations of the Existing Research Base

**Key Points**

- The body locations for which experimentally verified limits exist trace back to the specific body locations already listed in ISO/TS 15066, which itself only covers a small part of the human body — meaning newer experimental verification work has generally validated (or revised) existing table entries rather than substantially expanding anatomical coverage.
- How reliably these region-specific limits reflect the mechanical tolerance of entire body regions (as opposed to the specific tested location within that region) remains uncertain, since pain sensitivity and tissue mechanical properties can vary meaningfully even within a single named body region.
- The force-over-time behavior in some pinching-contact studies does not show an exposed maximum and instead remains at a constant value once the robot has stopped — a data characteristic relevant to how researchers define and measure the actual peak versus sustained force in a quasi-static clamping scenario, since these can differ in practice even though the standard's table treats them as a single limiting value.
- A specific NIST-referenced review of the state of the art found relatively few impact studies meeting rigorous inclusion criteria (studies limited to slight stress such as maximum bruising, conducted with human volunteers, and having ethical approval), with the most frequent research focus being the body's general response to impact rather than a precise, universally agreed specification of the referenced stress limit — indicating that the transient/impact side of the biomechanical limit table rests on a comparatively thinner and less standardized experimental base than the quasi-static/pinching side.

### Illustration: From Pain-Threshold Research to Operational Robot Speed Limit (svg_diagram)

<svg viewBox="0 0 700 300" xmlns="http://www.w3.org/2000/svg">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">From Pain-Threshold Research to Operational Robot Speed Limit (svg_diagram)</text>
<rect x="30" y="80" width="140" height="60" fill="#f472b6" stroke="#1f2937" stroke-width="2"/>
<text x="100" y="105" text-anchor="middle" font-size="10" fill="white">Human Subject /</text>
<text x="100" y="120" text-anchor="middle" font-size="10" fill="white">Porcine Tissue Study</text>
<rect x="200" y="80" width="140" height="60" fill="#9ca3af" stroke="#1f2937" stroke-width="2"/>
<text x="270" y="105" text-anchor="middle" font-size="10" fill="black">Pain Onset Force</text>
<text x="270" y="120" text-anchor="middle" font-size="10" fill="black">f_max per region</text>
<rect x="370" y="80" width="140" height="60" fill="#f59e0b" stroke="#1f2937" stroke-width="2"/>
<text x="440" y="105" text-anchor="middle" font-size="10" fill="black">Spring Model</text>
<text x="440" y="120" text-anchor="middle" font-size="9" fill="black">E_max = f_max² / 2k</text>
<rect x="540" y="80" width="140" height="60" fill="#3b82f6" stroke="#1f2937" stroke-width="2"/>
<text x="610" y="105" text-anchor="middle" font-size="10" fill="white">Max Permissible</text>
<text x="610" y="120" text-anchor="middle" font-size="10" fill="white">Speed x Eff. Mass</text>
<path d="M 170 110 L 200 110" stroke="#1f2937" stroke-width="2" marker-end="url(#a13)"/>
<path d="M 340 110 L 370 110" stroke="#1f2937" stroke-width="2" marker-end="url(#a13)"/>
<path d="M 510 110 L 540 110" stroke="#1f2937" stroke-width="2" marker-end="url(#a13)"/>

<text x="350" y="190" text-anchor="middle" font-size="10" fill="`#374151`">Quasi-static / transient scaling factor applied at this stage</text>

<text x="350" y="210" text-anchor="middle" font-size="10" fill="`#374151`">based on contact duration (< 0.5 s = transient)</text>

<defs>
<marker id="a13" markerWidth="8" markerHeight="8" refX="6" refY="3" orient="auto">
<path d="M0,0 L6,3 L0,6 Z" fill="#1f2937"/>
</marker>
</defs>
</svg>

### Applying Biomechanical Limits in Practice

```mermaid
flowchart TD
    A[Identify Body Region(s) Exposed to Contact] --> B[Look Up f_max and p_max for That Region]
    B --> C{Contact Duration Estimate}
    C -- Less Than 0.5s: Transient --> D[Apply Scaling Factor to Base Quasi-Static Limits]
    C -- Sustained: Quasi-Static --> E[Use Base Limits Directly, No Scaling]
    D --> F[Compute E_max via Spring-Tissue Model]
    E --> F
    F --> G[Derive Maximum Permissible Speed for Given Effective Mass]
    G --> H[Validate via Physical Measurement with Certified Test Device]
    H --> I{Measured Force/Pressure Within Table Limits?}
    I -- No --> J[Reduce Speed or Effective Mass Further]
    J --> H
    I -- Yes --> K[Document as Validated Against Biomechanical Limits]
```

### Practical Example: Deriving Maximum Speed from a Body-Region Force Limit

Consider a forearm contact scenario, using the standard's example effective mass assignment of 2 kg for the forearm (reflecting shoulder/upper-arm dynamic recoil contribution rather than the forearm's literal anatomical mass of approximately 1.4 kg), an assumed effective contact stiffness of $k = 75{,}000$ N/m, and an assumed transient force limit of 190 N (illustrative value for this calculation).

Using the energy transfer relationship:

$$E_{max} = \frac{f_{max}^2}{2k} = \frac{190^2}{2 \times 75{,}000} = \frac{36{,}100}{150{,}000} \approx 0.241\ \text{J}$}

Since kinetic energy at contact is $E = \frac{1}{2} m_{eff} v^2$, the maximum permissible velocity is:

$$v_{max} = \sqrt{\frac{2 E_{max}}{m_{eff}}} = \sqrt{\frac{2 \times 0.241}{2}} = \sqrt{0.241} \approx 0.49\ \text{m/s}$$

This illustrates how the chain from pain-onset force research through the spring-tissue energy model ultimately produces a concrete, enforceable speed limit for the robot at that specific effective mass — the entire PFL compliance argument for a given contact scenario rests on correctly propagating values through exactly this chain. [Inference: the specific stiffness and force-limit values used are illustrative constants for demonstrating the calculation; a real compliance determination requires the actual current table values from the applicable standard edition and physical validation, not values reconstructed from memory.]

### Trade-offs and Constraints

**Key Points**

- **Conservatism vs. throughput:** Because pain onset (not injury onset) is the governing threshold, and because the underlying research base for transient/impact scenarios is comparatively thin per the NIST-referenced review, the resulting operational limits tend toward conservatism — directly trading against the speed and throughput achievable under PFL-mode operation.
- **Anatomical coverage gaps:** Since experimentally verified limits generally trace back to the same limited set of body locations originally listed in the standard, applications involving contact with body regions outside this established table face greater uncertainty in establishing a defensible force/pressure limit, requiring either conservative extrapolation or additional targeted research.
- **Ethical constraints on research methodology:** The reliance on porcine tissue for transient impact studies, rather than direct human-subject impact testing, is a direct consequence of the ethical impossibility of deliberately injuring human volunteers — a methodological necessity that introduces its own translation uncertainty between animal tissue response and human tissue response.
- **Preliminary vs. verified data status:** Because much of the original table was derived from a literature survey rather than unified, purpose-built experiments, ongoing verification research may continue to revise specific table values over time, meaning practitioners should treat the current published table as the authoritative reference rather than relying on previously memorized or cached values, particularly given the standard's own 2025 revision cycle.

### Related Topics / Next Steps

- Power and Force Limiting (PFL) Techniques (operational application of these limits)
- Transition from ISO/TS 15066:2016 to Integrated Collaborative Requirements
- Effective Mass and Lightweight Materials and Structural Design for Safety
- Certified Contact Force Measurement Devices for PFL Validation
- Statistical Methods for Deriving Biomechanical Limits from Human-Subject Studies
- Porcine Tissue Models in Impact Biomechanics Research
- ISO 10218-2:2025 Normative Text Incorporating Body-Region Force and Pressure Tables