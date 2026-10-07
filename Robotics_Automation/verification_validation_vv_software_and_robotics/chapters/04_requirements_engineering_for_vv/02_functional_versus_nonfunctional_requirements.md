## Functional versus Non-Functional Requirements


### Core Definitions

**Functional requirements** specify *what* a system shall do — the discrete behaviors, capabilities, and transformations of input to output that the system must exhibit. A functional requirement can typically be verified by observing a specific system action in response to a specific stimulus and checking it against an expected result.

**Non-functional requirements (NFRs)** specify *how well*, *under what constraints*, or *with what qualities* the system must perform its functions — properties that characterize the system's behavior across its functions rather than any single discrete action. Non-functional requirements are also commonly called **quality attributes** or, in the ISO/IEC 25010 standard, **quality characteristics**.

The distinction matters for V&V specifically because the two categories generally require structurally different verification techniques: functional requirements are typically verified through discrete test cases with clear pass/fail input-output pairs, while non-functional requirements frequently require verification through measurement against a threshold, statistical analysis across many trials, or specialized test types (load testing, stress testing, longevity testing) that have no direct analog in functional test-case design.

### The ISO/IEC 25010 Quality Characteristic Taxonomy

ISO/IEC 25010 (Systems and Software Quality Requirements and Evaluation — SQuaRE) provides the standard reference taxonomy for non-functional requirement categories:

```mermaid
flowchart TD
    A["Product Quality<br/>(ISO/IEC 25010)"]
    A --> B["Functional Suitability<br/>(completeness, correctness, appropriateness)"]
    A --> C["Performance Efficiency<br/>(time behavior, resource use, capacity)"]
    A --> D["Compatibility<br/>(co-existence, interoperability)"]
    A --> E["Usability<br/>(learnability, operability, accessibility)"]
    A --> F["Reliability<br/>(maturity, availability, fault tolerance, recoverability)"]
    A --> G["Security<br/>(confidentiality, integrity, authenticity)"]
    A --> H["Maintainability<br/>(modularity, testability, analyzability)"]
    A --> I["Portability<br/>(adaptability, installability)"]
```

Notably, ISO/IEC 25010 places **Functional Suitability** itself within the overall quality model as one characteristic among several — a reminder that functional correctness is one dimension of overall system quality, not a separate category entirely outside the quality framework; the functional/non-functional split used throughout requirements engineering practice is a practical requirements-authoring distinction more than a claim that functional requirements are unrelated to "quality" in the broader sense.

### Verification Technique Differences

**Key Points**

| Aspect | Functional Requirements | Non-Functional Requirements |
| --- | --- | --- |
| Typical verification method | Discrete test case (given input, expect specific output) | Measurement against threshold, often across many trials |
| Pass/fail clarity | Usually binary — behavior matches expected or does not | Often requires a defined acceptable range or statistical criterion (e.g., 95th percentile latency) |
| Test type | Unit, integration, system functional test | Load test, stress test, longevity/soak test, security penetration test, usability study |
| Environment sensitivity | Generally testable in a controlled/simulated environment | Frequently sensitive to realistic load, concurrency, or environmental conditions that a minimal test environment may not reproduce |
| Common testability failure mode | Ambiguous expected behavior | Missing or unquantified threshold ("shall be fast," "shall be reliable") |

A functional requirement failure mode ("the button doesn't do what it's supposed to") is usually unambiguous once observed. A non-functional requirement failure mode is frequently a matter of degree — a system that responds in 550ms against a 500ms requirement has failed, but by how much, under what load, and how consistently are all questions a single discrete test case cannot answer; this is why NFR verification disproportionately relies on statistical/distributional analysis (percentile latencies, mean time between failures, availability percentages) rather than single pass/fail observations.

### Non-Functional Requirement Categories Especially Relevant to Safety-Critical and Robotics V&V

**Reliability and availability**: Frequently specified as a quantified metric (e.g., Mean Time Between Failures, or availability as a percentage of operational time) rather than a discrete behavior — verification requires either extended-duration testing (longevity/soak testing) or statistical/analytical methods (reliability modeling, historical field data extrapolation) rather than a single test execution, since a single successful run provides essentially no evidence about a claimed MTBF measured in thousands of hours.

**Performance/timing**: Especially consequential in robotics and real-time control contexts, where a control loop's required execution frequency or a sensor-to-actuator response latency is frequently safety-relevant — verification requires timing analysis (worst-case execution time analysis, schedulability analysis) in addition to or instead of simple measured-average timing, since average-case timing can mask rare worst-case violations that a statistically-oriented test campaign might not reliably capture. [Inference] The specific timing-verification technique required (measured testing vs. static worst-case execution time analysis vs. formal schedulability proof) generally scales with integrity level per the rigor-allocation principles discussed earlier in this curriculum, with the most rigorous techniques reserved for the highest-criticality real-time functions; exact required techniques vary by applicable standard and should be confirmed against the specific governing document rather than assumed generically.

**Safety** (as a distinct NFR category from Security in ISO/IEC 25010's broader taxonomy, though closely related): Often expressed as freedom from unacceptable risk of harm — verified predominantly through the hazard analysis, integrity-level rigor allocation, and structural coverage techniques covered extensively elsewhere in this curriculum, rather than through conventional functional test cases alone.

**Environmental robustness**: For robotics specifically, non-functional requirements addressing operation across temperature ranges, vibration, ingress protection (dust/water resistance per IEC 60529), and electromagnetic compatibility — verified through specialized environmental test chambers and standardized test procedures (e.g., MIL-STD-810 for environmental testing) rather than functional test cases, since these properties characterize the system's behavior across physical operating conditions rather than any single logical function.

### Specifying Non-Functional Requirements to Be Verifiable

A recurring theme connecting this item to Requirements-Phase Verification Activities: non-functional requirements are disproportionately prone to the testability defect (vague, unquantified qualitative language) precisely because quality attributes are inherently harder to state as a concrete input-output pair than functional behaviors are. Well-specified non-functional requirements generally require, at minimum:

- **A quantified metric** (response time in milliseconds, not "fast"; availability as a percentage, not "reliable")
- **An explicit measurement method** (95th percentile over what sample size/duration; measured under what load condition)
- **Explicit operating conditions** under which the requirement applies (the requirement may differ under nominal vs. degraded conditions — a robot's obstacle-detection latency requirement may reasonably differ between well-lit and low-light conditions, and a single unqualified latency requirement risks either being unverifiable as written or silently assuming only the easier condition)

**Example — before and after specification**:

Poorly specified: *"The robot's path-planning algorithm shall execute quickly."*

Well-specified: *"Under nominal operating conditions (map size ≤ 500m², obstacle count ≤ 50), the path-planning algorithm shall compute a valid path within 200ms at the 99th percentile, measured over a minimum of 1000 planning invocations on the target embedded compute platform."*

The corrected version specifies the metric (execution time), the statistical criterion (99th percentile, not merely average), the sample size for statistical validity, the operating envelope (map size and obstacle count bounds within which the requirement applies), and the measurement platform (target embedded hardware, not a development workstation, since timing NFRs are frequently platform-dependent in ways functional requirements typically are not).

### Functional and Non-Functional Requirement Interaction

**Key Points**

- **NFRs frequently constrain functional design space**: A functional requirement to detect obstacles combined with a non-functional latency requirement jointly constrain the feasible design space (sensor selection, algorithm choice) more tightly than either would alone — this is why design-phase feasibility verification (covered under Requirements-Phase Verification Activities) must consider functional and non-functional requirements jointly, not as independent checklists.
- **NFR verification often requires the integrated system, not isolated units**: Many non-functional properties (end-to-end latency, system-level reliability, resource contention under concurrent load) are emergent properties of the integrated system and cannot be meaningfully verified at the unit level — this is a direct consequence of the V-Model's level correspondence (see The V-Model of Development and Verification): NFRs are frequently allocated and verified predominantly at the System Testing or Acceptance Testing level, even when the underlying functional requirements they modify are unit-level.
- **Conflicting NFRs require explicit trade-off resolution during specification**: Performance and security NFRs frequently trade off against each other (additional cryptographic verification adds latency); a specification that states both an aggressive latency NFR and a stringent security NFR without acknowledging the trade-off risks specifying an infeasible combination that will only be caught, expensively, during feasibility or design verification rather than at specification time.

### Example: Functional vs. Non-Functional Requirement Pair for a Robotics Function

**Scenario**: A warehouse robot's package-detection capability.

**Functional requirement**: *"When the robot's camera captures an image containing a package within its designated pick zone, the system shall classify the object as 'package' or 'non-package' and report the classification result with bounding-box coordinates."*

**Verification technique**: Discrete test cases — present a defined set of test images (containing packages, non-package objects, and ambiguous edge cases) and verify the classification output matches expected labels, a standard functional test approach.

**Associated non-functional requirements**:

- *(Performance)* "The classification shall complete within 150ms per image at the 95th percentile, measured on the target embedded inference hardware."
- *(Reliability)* "The classification accuracy shall exceed 98% (true positive + true negative rate) when measured against a validation dataset of at least 10,000 representative warehouse images."
- *(Robustness)* "Classification accuracy shall not degrade by more than 5 percentage points under warehouse lighting conditions ranging from 200 to 1500 lux."

**Verification technique for the non-functional set**: Statistical evaluation against a held-out validation dataset (for accuracy), timing measurement across a representative sample under target-hardware conditions (for performance), and controlled-lighting-condition testing across the specified lux range (for robustness) — three structurally distinct verification approaches, none of which is a simple discrete pass/fail test case, illustrating why non-functional requirement verification generally demands a broader and more specialized technique set than functional verification alone.

### Related Topics

- Requirements-Phase Verification Activities
- Requirements Elicitation and Specification Quality
- ISO/IEC 25010 Quality Characteristics in Depth
- Timing Analysis and Worst-Case Execution Time Verification
- Statistical and Distributional Test Analysis (Percentile-Based Verification)
- Reliability Engineering and Mean Time Between Failures Estimation
- Environmental and Robustness Testing for Robotics Hardware/Software