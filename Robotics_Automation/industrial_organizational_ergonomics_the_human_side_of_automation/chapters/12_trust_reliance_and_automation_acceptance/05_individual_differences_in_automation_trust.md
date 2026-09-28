## Individual Differences in Automation Trust

### Definition

Individual differences in automation trust refer to the systematic variation across operators in their baseline propensity to trust automated systems, their rate and pattern of trust development through experience, and their sensitivity to specific trust-relevant factors such as automation failures or transparency. Rather than treating trust as a uniform function of system properties alone (reliability, transparency, predictability), this area of research examines how stable individual characteristics — including personality traits, prior experience, expertise, age, and cultural background — moderate the trust formation and calibration process, producing meaningfully different trust trajectories and reliance behaviors among operators exposed to the identical automated system under identical conditions.

### Key Points

- **Dispositional trust is a documented individual-difference construct.** Distinct from trust in any specific system, dispositional trust in automation refers to a relatively stable individual tendency to trust automated systems in general, analogous to dispositional trust in interpersonal relationships. This construct is generally treated as one of several layers contributing to overall trust, alongside situational and learned (system-specific, experience-based) trust, per integrative frameworks such as Hoff and Bashir's three-layer model.
- **Prior experience and domain expertise shape trust calibration ability, not just trust level.** Operators with greater domain expertise may not simply trust automation more or less, but may show better calibration — a more accurate match between trust and actual system reliability — because expertise supports better evaluation of when automation outputs are plausible versus questionable. [Inference — this calibration-focused framing is a reasonable extension of the general finding that expertise affects trust judgments, though direct empirical isolation of "calibration ability" as distinct from raw trust level is less commonly measured directly in the literature.]
- **Age-related differences in automation trust are documented but complex.** Some studies report older adults showing higher initial trust in automation combined with less willingness to adjust that trust following errors, while other studies find the opposite pattern or no significant age effect, suggesting age-related differences are likely moderated by factors such as prior technology experience and domain familiarity rather than reflecting a simple linear relationship with age. [Unverified — findings in this specific area are mixed across studies and should not be treated as a settled or uniform pattern.]
- **Personality traits show modest but documented associations with automation trust.** Traits related to general dispositional trust, risk tolerance, and need for control have been examined as predictors of automation trust and reliance patterns, generally with modest effect sizes relative to system-level factors such as demonstrated reliability. [Inference — personality-trust associations in this literature are generally reported as statistically detectable but modest in magnitude relative to experience- and system-based factors.]
- **Cultural background may influence baseline trust and reliance norms.** Some cross-cultural research has examined differences in automation trust and acceptance across national or cultural groups, though findings in this area are less extensive and more mixed than research on individual psychological differences within a single cultural context. [Unverified — cross-cultural automation trust research is a comparatively less mature area of the literature; specific findings should be treated cautiously pending broader replication.]
- **Individual differences interact with, rather than replace, system-level trust drivers.** The prevailing view in the literature is that individual differences shape the *rate*, *starting point*, and *sensitivity* of trust calibration, but system-level properties (reliability, transparency, predictability) remain the dominant determinants of eventual calibrated trust with sufficient experience — individual differences matter most during initial trust formation and in ambiguous or low-information situations.

### Contributing Factors and Constructs

#### Dispositional Trust Propensity

A relatively stable individual trait reflecting general willingness to trust automated systems prior to system-specific experience, generally measured via self-report scales assessing attitudes toward automation and technology in general. This construct primarily shapes *initial* trust before direct experience with a specific system accumulates, per the layered trust models discussed in the broader trust-in-automation literature.

#### Domain and Automation Expertise

Operators with greater relevant domain expertise (e.g., experienced pilots versus novice pilots evaluating flight automation) may bring more accurate prior expectations about automation capability and limitations, potentially supporting faster and more accurate trust calibration. Conversely, some research suggests that high domain expertise can occasionally be associated with *lower* trust in automation performing tasks the expert believes they could perform better manually, an effect sometimes discussed under the broader heading of algorithm aversion.

#### Algorithm Aversion

A specifically documented individual-difference-relevant phenomenon wherein individuals, having observed an algorithm err (even minimally), lose confidence in the algorithm more than they would in a human making an equivalent error, and this effect has been found to vary across individuals based on prior experience with algorithmic decision-making and domain expertise. [Inference — algorithm aversion research (associated with Dietvorst, Simmons, and Massey) demonstrates the general phenomenon; the degree of individual variation in susceptibility to it is an active area of ongoing research.]

#### Risk Tolerance and Need for Control

Individual variation in general risk tolerance and psychological need for control over outcomes has been examined as a predictor of reliance willingness independent of trust per se — an operator may trust an automated system's competence yet still prefer manual control due to a general disposition toward maintaining personal control over consequential outcomes.

### Empirical Findings

- Studies using dispositional trust scales (e.g., the Merritt and Ilgen Propensity to Trust Machines scale, or similar instruments) have found that measured dispositional trust predicts initial trust and reliance behavior with new automated systems, with this predictive relationship generally weakening as direct system-specific experience accumulates. [Unverified — specific instrument names and predictive relationships should be checked against primary sources if precise citation is required.]
- Dietvorst and colleagues' algorithm aversion research found that participants who observed an algorithm make a forecasting error subsequently chose to rely on the algorithm significantly less than participants who observed an equivalent human forecasting error, despite the algorithm's superior average performance — with this effect shown to vary based on whether participants had a choice in exposure to the error and their initial expectations of algorithmic infallibility. [Unverified — specific effect sizes should be checked against the primary published studies if precise figures are required.]
- Meta-analytic work synthesizing individual-difference predictors of automation trust (e.g., Hoff and Bashir's review) has generally found that system performance (reliability) remains the strongest predictor of trust across studies, with individual-difference factors (dispositional trust, personality, expertise) accounting for meaningful but comparatively smaller portions of variance in trust outcomes. [Inference — this relative-magnitude characterization reflects the general pattern reported across reviews in this literature, though exact proportions of variance explained vary by study and are not uniformly reported.]

### Example

**Scenario:** Two equally trained operators are introduced to the same new automated diagnostic support system in a clinical setting, with identical system reliability and interface design.

- **Operator A** has high general dispositional trust in technology, limited prior experience with automated diagnostic tools specifically, and moderate domain expertise. Operator A's initial trust in the new system is relatively high even before direct experience, and trust develops smoothly with continued reliable performance, consistent with dispositional trust dominating in the absence of system-specific experience.
- **Operator B** has lower general dispositional trust in automated systems, extensive domain expertise, and has previously observed an automated tool err in a related clinical context. Operator B's initial trust is lower, and following even a minor error from the new system, Operator B's trust and reliance drop more sharply than would be predicted by the system's actual statistical reliability alone — consistent with both lower dispositional trust and a documented algorithm aversion effect potentially heightened by relevant domain expertise and prior negative exposure.

Despite identical system performance, the two operators arrive at meaningfully different trust levels and reliance behaviors, illustrating how individual differences shape trust trajectories even when system-level factors are held constant. [Inference — illustrative composite scenario synthesizing documented individual-difference constructs, not a specific documented case.]

### Design and Organizational Implications

- **Tailor onboarding and initial exposure to individual trust propensity:** providing more extensive demonstration of system reliability and capability for operators with lower dispositional trust or prior negative experience with similar automation, rather than assuming uniform onboarding will produce uniform trust calibration.
- **Account for algorithm aversion in error disclosure and framing:** given that even minor observed errors can disproportionately damage trust relative to equivalent human errors, providing context about relative error rates (algorithm versus human baseline) when disclosing automation errors, to support calibration rather than allowing algorithm aversion to produce systematic undertrust.
- **Leverage domain expertise in transparency design:** since expert operators may be particularly sensitive to whether automation reasoning aligns with their own domain knowledge, providing sufficiently detailed explanations to allow expert verification, rather than only high-level summaries suited to novice users.
- **Avoid one-size-fits-all trust-building strategies:** recognizing that dispositional trust, prior experience, and domain expertise all moderate trust formation, organizational training and system introduction strategies may benefit from being adapted to known individual-difference factors where operationally feasible, rather than assuming a uniform trust-building protocol suits all operators equally.
- **Monitor for persistent miscalibration linked to individual factors:** since individual differences can produce persistent overtrust or undertrust independent of system reliability, incorporating individualized calibration monitoring (where feasible) rather than assuming population-level calibration data adequately describes every operator.

### Related Concepts

| Concept | Relationship to Individual Differences in Automation Trust |
| --- | --- |
| Theoretical models of trust in automation | Individual differences are generally incorporated as dispositional and situational trust layers within broader trust frameworks (e.g., Hoff and Bashir) |
| Calibrated trust, overtrust, and undertrust | Individual differences shape susceptibility to each direction of miscalibration, independent of system-level factors |
| Reliability, transparency, and predictability as trust drivers | Individual differences moderate the *effectiveness* of these system-level drivers rather than replacing their importance |
| Algorithm aversion | A specific, well-documented individual-difference-relevant phenomenon within the broader trust literature |
| Training and simulation for automation-related skills | Individual-difference-informed training design is a direct practical application of this research area |

### Diagram: Layers Contributing to Individual Trust Outcomes (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" font-family="Helvetica, Arial, sans-serif">
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Layers Contributing to Individual Trust Outcomes (svg_diagram)</text>

<rect x="60" y="60" width="680" height="70" rx="10" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="400" y="88" text-anchor="middle" font-size="13" font-weight="bold" fill="#581c87">Dispositional Trust</text>
<text x="400" y="106" text-anchor="middle" font-size="11" fill="#581c87">General propensity to trust automation; personality; risk tolerance</text>

<line x1="400" y1="130" x2="400" y2="155" stroke="#374151" stroke-width="2" marker-end="url(#arrow5)" />

<rect x="60" y="160" width="680" height="70" rx="10" fill="#fef3c7" stroke="#d97706" stroke-width="2" />
<text x="400" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#78350f">Situational Trust</text>
<text x="400" y="206" text-anchor="middle" font-size="11" fill="#78350f">Domain expertise, perceived risk, workload in the current context</text>
<line x1="400" y1="230" x2="400" y2="255" stroke="#374151" stroke-width="2" marker-end="url(#arrow5)" />

<rect x="60" y="260" width="680" height="70" rx="10" fill="#dbeafe" stroke="#2563eb" stroke-width="2" />
<text x="400" y="288" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Learned Trust</text>
<text x="400" y="306" text-anchor="middle" font-size="11" fill="#1e3a8a">System-specific experience; observed reliability, transparency, predictability</text>
<line x1="400" y1="330" x2="400" y2="350" stroke="#374151" stroke-width="2" marker-end="url(#arrow5)" />

<text x="400" y="375" text-anchor="middle" font-size="14" font-weight="bold" fill="`#1a1a1a`">Individual Trust and Reliance Outcome</text>

</svg>

### Related Topics

- Theoretical models of trust in automation
- Calibrated trust, overtrust, and undertrust
- Reliability, transparency, and predictability as trust drivers
- Algorithm aversion
- Training and simulation for automation-related skills
- Explainable AI and interpretability