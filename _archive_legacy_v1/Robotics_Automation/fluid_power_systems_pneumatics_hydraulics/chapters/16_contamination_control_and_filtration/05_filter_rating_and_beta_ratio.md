## Filter Rating and Beta Ratio

### Overview

Filter rating and beta ratio together provide the quantitative specification framework for describing a hydraulic or pneumatic filter's particle removal performance. While older, less precise rating conventions (nominal and absolute ratings) are still occasionally referenced, the beta ratio system, derived from standardized multi-pass testing, has become the modern, internationally recognized method for characterizing filter efficiency at specific particle sizes, directly supporting ISO 4406 cleanliness code targets.

### Historical Rating Conventions

#### Nominal Rating

**Key Points**

- Nominal rating historically referred to a filter's ability to remove a stated (often arbitrary, manufacturer-defined) percentage of particles at a given micron size, commonly cited as removing "85% to 98%" of particles at the stated size, though the exact percentage and test methodology varied significantly between manufacturers.
- Lacked standardization: two filters both labeled with the same nominal micron rating from different manufacturers could exhibit substantially different actual filtration performance, since no universally consistent test method or percentage threshold defined the term.
- Largely superseded by beta ratio specification in modern filter selection and specification practice, though the term is still occasionally encountered in older documentation or less rigorously specified applications.

#### Absolute Rating

**Key Points**

- Absolute rating historically referred to the largest spherical particle size that would pass through the filter media under specified test conditions, intended to represent a hard size cutoff.
- Also suffered from test methodology inconsistency between manufacturers and did not provide information about the filter's efficiency at removing particles smaller than the stated absolute size, limiting its usefulness for comprehensive performance comparison.
- Like nominal rating, largely superseded by the standardized beta ratio system, which provides quantitative efficiency information across a range of particle sizes rather than a single size threshold claim.

### The Beta Ratio System

#### Multi-Pass Test Methodology

Beta ratio is determined through standardized multi-pass testing (commonly referenced against ISO multi-pass test standards), in which a test fluid with a controlled, continuously monitored contamination level is circulated through the filter under test while upstream and downstream particle counts are measured in real time across multiple particle size channels.

$$\beta_x = \frac{N_{upstream,\geq x}}{N_{downstream,\geq x}}$$

Where $N_{upstream,\geq x}$ is the number of particles greater than or equal to size $x$ (in microns) counted upstream of the filter, and $N_{downstream,\geq x}$ is the corresponding count downstream, both measured over the same test interval under standardized multi-pass test conditions.

**Key Points**

- Beta ratio is always reported at a specific particle size, denoted by the subscript (e.g., $\beta_{10}$, $\beta_{4}$), since a single filter exhibits different beta ratios at different particle sizes — typically higher beta ratios (better efficiency) at larger particle sizes and lower beta ratios at smaller sizes.
- The multi-pass test accounts for the dynamic, real-world condition of continuous contaminant loading and progressive filter cake buildup, providing a more representative efficiency measurement than a simple single-pass test would offer.
- Because the test is standardized, beta ratios reported by different manufacturers for filters tested under the same standard are directly comparable, addressing the primary limitation of the older nominal/absolute rating conventions.

### Converting Beta Ratio to Filtration Efficiency

#### The Efficiency Relationship

Filtration efficiency at a given particle size, expressed as a percentage, is derived directly from the beta ratio at that size:

$$E_x(\%) = \left(1-\frac{1}{\beta_x}\right)\times 100$$

**Key Points**

- A $\beta_x=2$ corresponds to 50% efficiency at size $x$ (half the particles at that size are captured, half pass through).
- A $\beta_x=20$ corresponds to 95% efficiency.
- A $\beta_x=75$ corresponds to approximately 98.7% efficiency, a commonly cited benchmark rating for many general-purpose fine hydraulic filters.
- A $\beta_x=200$ corresponds to 99.5% efficiency, often associated with high-efficiency filtration used in demanding servo/proportional valve protection applications.
- Because the relationship between beta ratio and efficiency is nonlinear (approaching but never reaching 100% as beta ratio increases toward infinity), very high beta ratios represent progressively smaller absolute efficiency gains per unit increase in beta ratio, though even small efficiency percentage differences at high efficiency levels can represent meaningful practical differences in actual particle count reduction.

### Interpreting a Filter's Full Beta Ratio Curve

**Key Points**

- A complete filter specification includes beta ratios at multiple particle sizes (e.g., $\beta_4=2$, $\beta_6=20$, $\beta_{14}=200$), collectively describing the filter's efficiency profile across the size range relevant to ISO 4406 cleanliness reporting (4, 6, and 14 micron thresholds).
- A filter's "rated" micron size in casual usage often refers informally to the particle size at which the filter achieves a specific high beta ratio (commonly $\beta_x\geq75$ or $\beta_x\geq200$, depending on the convention used by the specific manufacturer or industry segment), though this shorthand usage should be verified against the filter's actual published beta ratio curve rather than assumed. [Unverified] — the specific beta ratio threshold associated with a manufacturer's stated "micron rating" varies and should be confirmed from that manufacturer's technical documentation.
- Comparing two filters by micron rating alone, without reference to their respective beta ratios at that size, does not reliably indicate which filter provides superior actual filtration performance, since one filter's "10 micron" rating might correspond to a much higher beta ratio (and thus higher efficiency) than another's nominally identical rating.

### Beta Ratio and Dirt-Holding Capacity Trade-Off

**Key Points**

- Higher beta ratio (finer, more efficient) filter media at a given micron size generally correlates with somewhat reduced dirt-holding capacity compared to a coarser or lower-efficiency media of similar construction, since finer, tighter media structures tend to reach a differential-pressure-limited replacement point more quickly under equivalent contamination loading.
- Filter element selection therefore often involves balancing the desired filtration efficiency (beta ratio) against acceptable element service life (dirt-holding capacity) and replacement frequency, particularly in applications with high contamination generation rates.
- Modern graded-density depth media designs are specifically engineered to mitigate this trade-off, using progressively finer media layers to combine reasonable dirt-holding capacity with high efficiency at the target particle size.

### Selecting Filter Rating and Beta Ratio for an Application

#### Working Backward from ISO Cleanliness Targets

**Key Points**

- Filter beta ratio selection should be driven by the target ISO 4406 cleanliness code required by the most contamination-sensitive component in the system, working backward from that target to identify the beta ratio (and corresponding micron size) needed to achieve and maintain it under the system's actual contamination generation and ingress rate.
- Servo valve and high-precision proportional valve manufacturers typically specify minimum required beta ratios (often high values, such as $\beta_4\geq 200$ or similar) directly in their component documentation, and these manufacturer requirements should take precedence over generic filtration guidelines when specifying protective filtration for those components.
- System-wide filtration should generally be sized to protect the most sensitive component in the circuit, since fluid cleanliness is a shared property across a common hydraulic fluid system rather than something achievable selectively for individual components.

### Common Pitfalls in Filter Rating Interpretation

**Key Points**

- Selecting a filter based solely on a stated micron number without checking its beta ratio at that size can result in inadequate actual filtration performance, since micron rating alone (particularly under older nominal/absolute conventions) does not reliably indicate efficiency.
- Assuming all manufacturers apply beta ratio testing and reporting consistently without verifying the specific standard and test conditions referenced can lead to inappropriate comparison between products, though the standardized multi-pass test methodology has substantially reduced this risk compared to the historical nominal/absolute rating era.
- Selecting an excessively high beta ratio filter without considering the resulting dirt-holding capacity and replacement frequency trade-off can lead to unexpectedly frequent element replacement and associated maintenance cost in applications with significant contamination generation rates.
- Overlooking manufacturer-specified minimum beta ratio requirements for sensitive components (servo valves, proportional valves) in favor of generic filtration practice can result in inadequate protection and premature component wear or failure.

### Conclusion

Beta ratio, derived from standardized multi-pass testing, provides the modern, quantitatively meaningful method for specifying and comparing hydraulic filter performance, superseding the inconsistent nominal and absolute rating conventions of earlier filtration practice. Correct filter selection requires understanding the beta ratio to efficiency relationship, considering the trade-off between efficiency and dirt-holding capacity, and working backward from target ISO 4406 cleanliness codes and manufacturer-specified component protection requirements to select an appropriately rated filter element.

**Related Topics**

- ISO 4406 cleanliness codes and particle counting
- Surface versus depth filter media
- Filter placement: suction, pressure, return line
- Filter differential pressure indicators and bypass valves
- Servo valve and proportional valve contamination sensitivity requirements
- Off-line (kidney-loop) filtration system design