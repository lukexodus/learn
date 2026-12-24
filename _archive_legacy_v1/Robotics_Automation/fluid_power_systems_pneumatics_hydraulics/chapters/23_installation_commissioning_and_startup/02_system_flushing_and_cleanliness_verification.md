## System Flushing and Cleanliness Verification

### Overview

System flushing and cleanliness verification is the commissioning process by which a newly installed or newly modified hydraulic system is purged of installation-introduced contamination and confirmed, through quantitative measurement, to meet the fluid cleanliness level required for reliable long-term operation. Contamination introduced during manufacturing, transport, and installation is a leading root cause of premature component failure, and flushing is the primary defense against carrying that contamination forward into normal system operation.

### Why Flushing Is Necessary

**Key Points**

- New piping, even when reasonably clean, typically contains residual mill scale, welding slag, cutting swarf, and shop dust that cannot be fully removed by visual inspection or wiping alone.
- Component assembly, hose cutting, and fitting installation introduce additional particulate contamination directly into the fluid path.
- Precision hydraulic components — particularly servo valves, proportional valves, and pressure-compensated pumps — operate with extremely tight internal clearances and are disproportionately sensitive to particulate contamination; a level of contamination that a simple directional valve tolerates without issue can cause a servo valve to fail within hours.
- [Inference] Industry experience widely attributes a large proportion of hydraulic component failures to contamination-related wear rather than component defect, which is the primary justification for treating flushing as a mandatory commissioning step rather than an optional precaution.

### Target Cleanliness Standards

**Key Points**

- Fluid cleanliness is most commonly specified and measured using the **ISO 4406** cleanliness code, which reports particle counts at three size thresholds (commonly ≥4 μm, ≥6 μm, and ≥14 μm) as a three-part code (e.g., "18/16/13").
- Each number in the code represents a range on a standardized particle-count scale — lower numbers indicate cleaner fluid, and each single-step decrease represents roughly half the particle count of the step above it.
- Required cleanliness targets vary by component sensitivity: simple directional valves and cylinders may tolerate ISO 4406 codes around 20/18/15, standard proportional valves typically require approximately 18/16/13, and servo valves or high-pressure piston pumps often require 16/14/11 or cleaner.
- [Inference] Specific target codes for a given system should be obtained from the most contamination-sensitive component's manufacturer specification rather than assumed from general industry guidelines, since required cleanliness varies meaningfully between component types and manufacturers.

### Flushing Circuit Setup

**Key Points**

- Flushing is typically performed using a dedicated flushing pump/cart (either portable or the system's own pump, depending on flow rate requirements) circulating fluid through the piping system at a velocity sufficient to achieve turbulent flow, which dislodges particles from pipe walls more effectively than laminar flow.
- Sensitive components — servo valves, proportional valves, precision cylinders, and instrumentation — are typically bypassed during flushing using temporary jumper lines or flush plates, protecting them from exposure to the higher contamination levels present during the flushing process itself.
- Flushing typically proceeds section by section for complex systems, isolating and flushing each branch or subcircuit before reconnecting into the full system configuration.
- A flushing filter, generally finer than the system's normal operating filtration, is installed in the flushing circuit to capture dislodged contamination before it can recirculate.

### Flushing Velocity and Turbulent Flow

**Key Points**

- Effective flushing relies on achieving a Reynolds number sufficient for turbulent flow within the piping being flushed, since turbulent flow scours contamination from pipe walls far more effectively than laminar flow, which tends to leave a stagnant boundary layer along the wall where particles remain undisturbed.
- Reynolds number is calculated as:

$$Re = \frac{\rho v D}{\mu}$$

where $\rho$ is fluid density, $v$ is flow velocity, $D$ is pipe inside diameter, and $\mu$ is dynamic viscosity. A Reynolds number above approximately 4,000 is commonly cited as the threshold for reliably turbulent flow, though [Inference] the precise transition point varies with pipe roughness and specific fluid properties, and flushing procedures commonly specify a generous margin above this threshold to ensure robust turbulent conditions throughout the flush.

- Because required velocity for turbulence increases as pipe diameter increases (for constant flow rate, velocity decreases with larger diameter, working against turbulence), larger-diameter piping sections often require a higher-flow flushing pump than the system's normal operating pump can provide, which is a common reason dedicated flushing carts are used rather than the system's own pump.

### Flushing Temperature Considerations

**Key Points**

- Fluid viscosity decreases with increasing temperature; since higher viscosity increases the flow rate needed to achieve turbulence, some flushing procedures deliberately flush at reduced viscosity (elevated but controlled temperature, or use of a lower-viscosity flushing fluid) to make turbulent flow achievable at a practically attainable flow rate.
- Excessive flushing temperature must be avoided, as it can accelerate fluid oxidation or damage temperature-sensitive seals and components not yet protected by bypass isolation.

### Cleanliness Sampling and Measurement

**Key Points**

- Fluid samples are drawn from designated sample ports (or a clean, dedicated sampling valve) at defined intervals during and after flushing, avoiding sample contamination from an improperly cleaned sample port or container.
- **Particle counters** — typically laser-based automatic particle counters for routine work, though microscopic (patch test) counting remains a manual reference method — measure and report particle counts per unit volume at the relevant size thresholds, from which the ISO 4406 code is derived.
- Samples should be taken with the system running (not static) to ensure the sample reflects fluid actually in circulation rather than settled sediment in a stagnant sample point.
- Flushing continues, with periodic re-sampling, until the target ISO 4406 cleanliness code is achieved and sustained across consecutive samples — a single passing sample is generally not considered sufficient confirmation, since particle counts can show transient fluctuation.

### Flushing Process Workflow

```mermaid
flowchart TD
    A[Isolate and Bypass Sensitive Components] --> B[Install Flushing Pump and Fine Flushing Filter]
    B --> C[Circulate Fluid at Turbulent Flow Velocity]
    C --> D[Periodically Sample Fluid and Measure Particle Count]
    D --> E{ISO 4406 Target Met on Consecutive Samples?}
    E -->|No| F[Continue Flushing, Replace/Inspect Flushing Filter as Needed]
    F --> C
    E -->|Yes| G[Remove Flushing Bypass Jumpers]
    G --> H[Reconnect Sensitive Components]
    H --> I[Perform Final System-Wide Cleanliness Verification]
    I --> J[Document Results and Release System for Commissioning]
```

### Post-Flush Reconnection and Verification

**Key Points**

- After achieving target cleanliness, flushing bypass jumpers are removed and previously isolated sensitive components are reconnected into the circuit.
- A final cleanliness verification sample is typically taken after full system reconnection, since reconnection work itself can reintroduce a small amount of contamination that should be confirmed within acceptable limits before final commissioning sign-off.
- Flushing filters used during the process are generally inspected, and in many cases replaced, before final system startup, since they will have captured significant contamination during the flush and may be substantially loaded.

### Ongoing Contamination Control After Commissioning

**Key Points**

- Flushing establishes initial cleanliness, but ongoing contamination control during normal operation depends on correctly rated system filtration (supply, return, and/or off-line filtration depending on system design), properly sealed reservoir breathers, and disciplined maintenance practice during any future service work.
- Periodic fluid sampling and particle counting during normal operation (as part of a condition-based maintenance program) allows early detection of contamination ingress or internal component wear (which itself generates wear-debris contamination) before it progresses to component failure.
- Any future system modification or component replacement that opens the fluid circuit to atmosphere reintroduces contamination risk and may warrant a localized flush or verification sample before returning the system to full operation.

### Common Flushing Pitfalls

**Key Points**

- Flushing at insufficient velocity to achieve turbulent flow, resulting in incomplete removal of wall-adhered contamination despite extended flushing duration.
- Failing to bypass sensitive components, exposing them to elevated contamination levels present during flushing and causing the very damage flushing is intended to prevent.
- Declaring completion based on a single passing sample rather than sustained, consecutive passing results.
- Using a flushing filter no finer than (or coarser than) the system's normal operating filter, providing no meaningful cleanliness improvement over eventual normal-operation filtration.
- Contaminating a cleanliness sample through an improperly cleaned sample port, producing a falsely elevated particle count and triggering unnecessary continued flushing, or conversely a falsely clean result from a sample drawn from a stagnant, unrepresentative point.

### Conclusion

System flushing and cleanliness verification is a mandatory, quantitatively-verified commissioning step that protects contamination-sensitive hydraulic components from the particulate contamination inevitably introduced during manufacturing and installation. Achieving genuine turbulent flow, correctly bypassing sensitive components, and confirming results against an appropriate ISO 4406 target through sustained, repeated sampling together ensure that a newly commissioned system starts its operating life at the cleanliness level its most sensitive components require.

**Related Topics**

- ISO 4406 cleanliness code interpretation and component sensitivity guidelines
- Filtration system design: supply, return, and off-line filtration
- Piping and plumbing best practices
- Condition-based maintenance and fluid analysis programs
- Reservoir design and breather/contamination exclusion
- Component wear mechanisms related to particulate contamination