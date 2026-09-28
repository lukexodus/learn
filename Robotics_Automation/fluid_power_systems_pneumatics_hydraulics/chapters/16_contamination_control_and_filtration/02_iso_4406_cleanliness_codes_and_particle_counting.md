## ISO 4406 Cleanliness Codes and Particle Counting

### Overview

ISO 4406 is the internationally standardized method for expressing hydraulic and lubricant fluid cleanliness levels based on particle counts at defined size ranges. It provides a common, quantitative language for specifying, measuring, and communicating fluid cleanliness targets across component manufacturers, system designers, and maintenance personnel, replacing subjective or inconsistent contamination descriptions with a standardized numerical code.

### The Three-Number Code Structure

#### Current ISO 4406:99 Format

The modern ISO 4406 code reports particle counts at three specific size thresholds, each converted to a standardized range number (scale number):

$$\text{ISO Code} = X/Y/Z$$

Where $X$, $Y$, and $Z$ correspond to the range numbers for particles greater than or equal to 4 microns, 6 microns, and 14 microns respectively, as measured by an automatic particle counter using the internationally recognized calibration standard.

**Key Points**

- Example: an ISO code of 18/16/13 indicates the range number 18 applies to particles ≥4 microns, 16 to particles ≥6 microns, and 13 to particles ≥14 microns.
- Each range number corresponds to a specific particle count range per milliliter of fluid, following a doubling scale: each increase of one range number represents roughly double the particle count of the previous number.
- The three-size-threshold format (4, 6, and 14 micron) reflects an evolution from the older two-number system, which historically reported only two size thresholds; the three-number system provides more granular information about the fluid's particle size distribution, particularly useful for assessing the presence of the smaller particles most damaging to precision servo/proportional components.

### Range Number Table

**Key Points**

- Range numbers correspond to specific particle count bands per milliliter; for example, a range number of 13 corresponds to particle counts in the range of 320 to 640 particles per milliliter at that size threshold, while a range number of 22 corresponds to roughly 80,000 to 160,000 particles per milliliter — the standard's full range number table should be referenced directly for precise count-to-code correlation across the entire scale.
- Because the scale follows a logarithmic doubling pattern, even small differences in range number represent substantial differences in actual particle count; a two-point improvement in range number corresponds to roughly a fourfold reduction in particle count at that size threshold.
- [Unverified] Exact particle count boundaries for each range number should always be verified against the current published ISO 4406 standard table rather than relied upon from memory or approximate figures, given the precision required for compliance and component warranty purposes.

### Particle Counting Methods

#### Automatic (Laser) Particle Counters

**Key Points**

- The standard, most common method for generating ISO 4406 codes, using laser light obscuration or laser light scattering technology to detect and size individual particles as a fluid sample flows through a sensing cell.
- Provides rapid, repeatable results and is the method referenced by the ISO 4406 standard's calibration basis, making it the preferred method for compliance verification, component acceptance testing, and routine fluid cleanliness monitoring.
- Sensitive to interference from entrained air bubbles (which can be misread as particles) and from free or emulsified water, requiring proper sample degassing and water-free samples for accurate results; samples with significant air or water contamination may require special handling or alternative testing methods.

#### Patch Test (Microscopic) Method

**Key Points**

- A fluid sample is passed through a membrane filter patch, which is then examined and particles counted under a microscope, historically used before automatic particle counters became widely available and still used in specific situations, such as when a fluid's properties (dark color, high viscosity) interfere with laser-based automatic counting.
- More labor-intensive and operator-dependent than automatic particle counting, but can provide useful supplementary information, such as visual characterization of particle type (metallic vs. fibrous vs. other) that a simple automatic count does not directly reveal.
- Correlation between patch test results and automatic particle counter results is not always precise, and results from the two methods should generally not be directly interchanged without appropriate correlation factors specific to the fluid and testing conditions. [Inference] Specific correlation accuracy depends on the fluid type, contamination characteristics, and adherence to standardized patch test procedures.

### Sample Extraction Best Practices

**Key Points**

- Samples must be taken from a live, flowing (not static/stagnant) system location using a proper sampling valve or minimessage-style sampling point, since particles can settle out of stagnant fluid, producing an unrepresentative sample.
- Sample containers must themselves be pre-cleaned to a known cleanliness level (certified clean sample bottles) to avoid introducing contamination during the sampling process itself, which would falsely elevate the measured particle count and misrepresent actual system cleanliness.
- Sampling location should be selected consistently for trending purposes (e.g., always downstream of the same filter, or always at a designated system test point), since particle counts can vary significantly at different points in a circuit depending on proximity to filtration, contamination sources, or component wear locations.
- Bottles should be rinsed with a small quantity of the system fluid itself immediately before final sample collection, and the sampling valve should be flushed briefly before sample collection to clear any stagnant fluid or residue from the valve's own internal passages.

### Target Cleanliness Levels by Component Type

**Key Points**

- Different hydraulic component types have different target ISO cleanliness codes based on their internal clearances and contamination sensitivity: servo valves and high-precision proportional valves typically require the cleanest fluid (lowest/tightest ISO codes), while simple cylinders and directional control valves can generally tolerate comparatively higher (coarser) ISO codes.
- Component manufacturers typically publish recommended target ISO cleanliness codes for their specific products, and these manufacturer recommendations should take precedence over generic industry rules of thumb when specifying or verifying system cleanliness targets. [Unverified] — specific target values vary significantly by manufacturer, component design, and application criticality, and should always be confirmed against current manufacturer documentation rather than generic guidelines.
- System-wide target cleanliness is generally driven by the most contamination-sensitive component in the circuit, since fluid cleanliness is a shared circuit-wide property rather than something that can be selectively maintained for only certain components within a common fluid system.

### Using ISO Codes for Filtration System Design and Monitoring

**Key Points**

- ISO 4406 codes provide the quantitative basis for selecting appropriate filter micron ratings and beta ratios (filtration efficiency) needed to achieve and maintain a target cleanliness level, connecting contamination control theory directly to practical filter specification.
- Routine periodic particle counting (via scheduled fluid sampling and laboratory or in-line analysis) allows trending of cleanliness levels over time, supporting both proactive maintenance (detecting a developing contamination ingress problem before component damage occurs) and filter maintenance scheduling (identifying when filter elements require replacement based on measured performance rather than solely on elapsed time or differential pressure indication).
- A sudden increase in measured ISO code (worsening cleanliness) between routine samples can indicate a new contamination ingress event, filter bypass condition, or the onset of accelerated internal component wear generating self-contamination, warranting investigation.

### Common Pitfalls in Cleanliness Code Interpretation

**Key Points**

- Confusing the direction of the scale is a common misunderstanding: a lower ISO code number indicates cleaner fluid (fewer particles), while a higher number indicates dirtier fluid (more particles) — the opposite of some other quality rating conventions where higher numbers indicate better quality.
- Comparing ISO codes generated by different measurement methods (automatic particle counter vs. patch test) without accounting for their potential lack of direct correlation can lead to incorrect conclusions about actual fluid cleanliness trends.
- Taking samples from static or stagnant sampling points, or using improperly cleaned sample containers, produces results that do not accurately reflect true in-service fluid cleanliness, potentially masking a real contamination problem or, conversely, indicating a false contamination event.
- Applying a single, generic target ISO code across an entire facility's diverse equipment without considering each system's specific component sensitivity can result in either unnecessarily costly over-filtration for tolerant systems or inadequate protection for highly sensitive precision equipment.

### Conclusion

ISO 4406 provides the standardized quantitative framework for expressing hydraulic fluid cleanliness through a three-number code representing particle counts at 4, 6, and 14 micron size thresholds. Correct application requires understanding the logarithmic range number scale, using appropriate particle counting methodology (predominantly automatic laser counters), following proper sample extraction practices, and matching target cleanliness codes to the specific sensitivity requirements of the most demanding components within a given hydraulic system.

**Related Topics**

- Contamination sources and ingress points
- Filtration methods and filter types
- Filter beta ratio and filtration efficiency
- Fluid sampling procedures and laboratory analysis
- Filter maintenance scheduling and differential pressure monitoring
- Servo valve and proportional valve contamination sensitivity requirements