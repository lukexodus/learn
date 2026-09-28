## Human-Machine Interface (HMI) Design Principles


### Overview

A Human-Machine Interface (HMI) is the visual and interactive layer through which operators monitor and control industrial processes managed by PLCs, SCADA systems, and distributed control systems. In Cyber-Physical Systems, the HMI is the critical junction where a human operator's situational awareness and decision-making meet the automated system's real-time state — poor HMI design directly degrades operator response time and error rates, while well-designed HMIs measurably improve abnormal-situation detection and response. HMI design is therefore treated as a distinct engineering discipline, not merely a graphics task, with established standards (notably ISA-101) governing its practice.

### Core Design Objectives

- **Situational awareness**: The operator should be able to determine process state, whether it is normal or abnormal, and what action (if any) is needed, within seconds of glancing at a screen.
- **Error reduction**: Interface layout and interaction design should minimize the likelihood of operator input errors, especially for safety-critical or high-consequence controls.
- **Alarm effectiveness**: Alarms should draw attention proportional to their actual urgency and never be so frequent or poorly prioritized that operators become desensitized (alarm fatigue).
- **Consistency**: Similar information and controls should look and behave identically across all screens in a system, reducing cognitive load from re-learning conventions screen-to-screen.

### High-Performance HMI Philosophy (ISA-101 Influence)

Traditional "high color, 3D, photorealistic" HMI design — often inherited from early SCADA graphics conventions — is now widely regarded within the ISA-101 standard and associated practitioner literature as counterproductive for abnormal-situation detection. The **high-performance HMI** philosophy, popularized by industrial automation practitioners such as Bill Hollifield and formalized in ISA-101, advocates:

- **Grayscale/muted base palette**: Using shades of gray for normal-state equipment and process graphics, reserving color exclusively to draw attention to abnormal conditions.
- **Minimalist 2D representation**: Avoiding 3D effects, gradients, drop shadows, and skeuomorphic details that add visual noise without conveying process information.
- **Situational, not decorative, use of graphics**: Every visual element should communicate process state; decorative elements are removed.

#### Comparison: Traditional vs. High-Performance HMI Philosophy

| Aspect | Traditional HMI | High-Performance HMI (ISA-101) |
| --- | --- | --- |
| **Base color palette** | Bright, saturated, high-contrast | Grayscale/muted, low-saturation |
| **Color usage** | Decorative, status-coded liberally | Reserved strictly for abnormal conditions |
| **Visual style** | 3D, skeuomorphic (realistic pipes, gauges) | Flat, minimalist 2D |
| **Data density** | Often low, spread across many screens | Higher, using trend sparklines and overview displays |
| **Alarm indication** | Often color alone (e.g., red text) | Shape + color + position, avoiding color-only coding |
| **Navigation philosophy** | Deep hierarchy, many clicks to detail | Hierarchical overview-to-detail per ISA-101 levels |

### ISA-101 Display Hierarchy Levels

ISA-101 defines a hierarchical navigation structure that structures how operators move from broad situational awareness to detailed diagnostic information:

- **Level 1 (Overview)**: A single, high-level summary screen showing overall plant/unit health, key performance indicators, and critical alarms — designed for at-a-glance situational awareness.
- **Level 2 (Process/Unit)**: Screens showing individual process units or areas in enough detail for routine operation and control.
- **Level 3 (Detail)**: Detailed screens for specific equipment, diagnostics, or troubleshooting, used less frequently.
- **Level 4 (Diagnostic/Support)**: Deep diagnostic, maintenance, or engineering-level screens, typically accessed by specialized personnel rather than routine operators.

```mermaid
flowchart TD
    A[Level 1: Overview<br/>Plant-wide status, KPIs, critical alarms] --> B[Level 2: Process/Unit<br/>Individual unit operation screens]
    B --> C[Level 3: Detail<br/>Equipment-specific diagnostics]
    C --> D[Level 4: Diagnostic/Support<br/>Engineering and maintenance screens]
    D -.drill up.-> C
    C -.drill up.-> B
    B -.drill up.-> A
```

### Alarm Management Design Principles

- **Alarm philosophy document**: A formal, site-specific document defining what constitutes an alarm, priority classification criteria, and rationalization rules — foundational to consistent alarm design across a facility, per ISA-18.2 guidance.
- **Priority-based visual/audible distinction**: Critical alarms should be visually and audibly distinct from low-priority alarms, avoiding a flat "everything looks the same" alarm list.
- **Avoiding alarm floods**: Well-designed systems suppress redundant or consequential alarms (alarms that are inevitable once a root-cause alarm has triggered) rather than presenting operators with dozens of simultaneous, unranked alarms during an upset condition.
- **Alarm shelving and suppression controls**: Providing operators a controlled, audited mechanism to temporarily suppress nuisance or known-faulty alarms, rather than having operators informally ignore them.

### Color and Coding Conventions

- **Reserve red for genuine emergency/critical alarm states only** — not for general "off" or routine status indications, which dilutes red's urgency signal.
- **Avoid color as the sole information channel**: Combine color with shape, position, and text to support colorblind operators and remain effective under poor lighting or degraded displays. This aligns with general accessibility principles applied to industrial contexts.
- **Consistent status color mapping**: A single, facility-wide convention (e.g., gray = normal/off, standard process color = running, yellow = warning, red = critical alarm) applied uniformly across all screens.

### Navigation and Interaction Design

- **Minimize clicks to critical information**: Operators should reach any Level 1 or Level 2 screen and its associated critical controls within a small, bounded number of interactions, particularly during abnormal situations when speed matters.
- **Consistent screen layout template**: Navigation menus, alarm banners, and system status indicators should occupy the same screen position across all displays, so operators build spatial muscle memory.
- **Confirmation for high-consequence actions**: Irreversible or safety-significant control actions (e.g., emergency shutdowns, high-energy equipment starts) should require deliberate confirmation steps to reduce accidental activation, balanced against not adding so much friction that operators bypass safety procedures during genuine emergencies.

### Example HMI Overview Screen Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 440" font-family="sans-serif">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold">High-Performance HMI Overview Screen Layout (svg_diagram)</text>

<rect x="30" y="45" width="620" height="35" fill="#e74c3c" stroke="black" stroke-width="1" />
<text x="340" y="67" text-anchor="middle" font-size="12" fill="white" font-weight="bold">Alarm Banner: 1 Critical, 3 Warning</text>

<rect x="30" y="90" width="620" height="30" fill="#797d7f" stroke="black" stroke-width="1" />
<text x="340" y="110" text-anchor="middle" font-size="11" fill="white">Overview | Unit A | Unit B | Trends | Diagnostics</text>

<rect x="30" y="130" width="380" height="230" fill="#ecf0f1" stroke="black" stroke-width="1.5" />
<text x="220" y="150" text-anchor="middle" font-size="11" font-weight="bold">Process Overview (Grayscale Base)</text>

<rect x="55" y="170" width="90" height="60" fill="#bdc3c7" stroke="#555" stroke-width="1" />
<text x="100" y="203" text-anchor="middle" font-size="10">Tank A</text>
<rect x="175" y="170" width="90" height="60" fill="#bdc3c7" stroke="#555" stroke-width="1" />
<text x="220" y="203" text-anchor="middle" font-size="10">Pump P-1</text>

<rect x="295" y="170" width="90" height="60" fill="#f39c12" stroke="black" stroke-width="2" />
<text x="340" y="198" text-anchor="middle" font-size="10" font-weight="bold">Valve V-3</text>
<text x="340" y="212" text-anchor="middle" font-size="9" font-weight="bold">WARNING</text>
<rect x="55" y="250" width="310" height="90" fill="#d5dbdb" stroke="#555" stroke-width="1" />
<text x="210" y="272" text-anchor="middle" font-size="10">Trend Sparklines (Key Process Variables)</text>
<polyline points="70,320 100,300 130,310 160,290 190,305 220,285 250,300 280,295 310,280 340,290" fill="none" stroke="#2c3e50" stroke-width="2" />

<rect x="430" y="130" width="220" height="230" fill="#ecf0f1" stroke="black" stroke-width="1.5" />
<text x="540" y="150" text-anchor="middle" font-size="11" font-weight="bold">Key Performance Indicators</text>
<text x="450" y="180" font-size="10">Throughput: 87%</text>
<text x="450" y="205" font-size="10">Efficiency: 92%</text>
<text x="450" y="230" font-size="10">Active Alarms: 4</text>
<text x="450" y="255" font-size="10">Uptime: 99.2%</text>
</svg>

### Key Points

- HMI design is governed by dedicated standards — **ISA-101** for HMI design philosophy and **ISA-18.2** for alarm management — that codify practices derived from decades of industrial operations experience and human-factors research.
- The shift toward grayscale, minimalist HMI design is a deliberate reaction against earlier "bright and busy" SCADA graphics conventions, based on the principle that reserving color for abnormal states makes deviations immediately perceptible rather than lost among constant visual noise.
- **Consistency across screens** (color conventions, navigation position, terminology) reduces operator cognitive load and error rates by allowing learned interaction patterns to transfer across the entire interface rather than requiring screen-specific relearning.
- Alarm philosophy and rationalization are treated as a governance process, not a one-time design task — alarm systems tend to accumulate nuisance alarms over a facility's operational life without periodic review and rationalization against the original alarm philosophy document.
- [Inference] The specific quantitative thresholds sometimes cited in high-performance HMI literature (e.g., recommended maximum alarms per operator per shift, per ISA-18.2 benchmarking guidance) are widely referenced industry benchmarks rather than universal physical laws, and appropriate targets vary by process complexity and criticality, so they should be adapted to the specific facility context rather than applied uniformly.
- Modern CPS/Industry 4.0 HMIs increasingly integrate with mobile and remote-access platforms, which raises additional design considerations around screen size adaptation, connectivity reliability, and cybersecurity for remote operator access — extending traditional fixed-control-room HMI design principles into new deployment contexts.

### Accessibility and Human Factors Considerations

- Text sizing and contrast should account for control-room viewing distances and lighting conditions, which often differ substantially from office computing environments.
- Redundant coding (shape plus color plus text label) supports operators with color vision deficiencies, a design practice recommended broadly in accessible-design guidance and directly applicable to safety-critical industrial displays.
- Fatigue and shift-length considerations influence design choices such as avoiding excessive small text, minimizing unnecessary navigation depth, and ensuring critical information is available without requiring sustained close visual scrutiny.

### Conclusion

HMI design in industrial CPS contexts is a human-factors-driven engineering discipline governed by standards such as ISA-101 and ISA-18.2, centered on maximizing operator situational awareness while minimizing error potential and alarm fatigue. The dominant modern philosophy favors grayscale, minimalist, hierarchically structured displays that reserve color and visual emphasis strictly for abnormal conditions, a deliberate departure from earlier decorative SCADA graphics conventions. Effective HMI design directly supports safe, efficient operation of the physical processes that CPS and Industry 4.0 systems control.

**Related Topics**

- ISA-18.2 alarm management lifecycle and rationalization
- ISA-101 HMI design standard in depth
- SCADA system architecture and the supervisory control layer
- Human factors engineering in industrial control rooms
- Mobile and remote HMI access security considerations
- Situational awareness models in operator performance research
- Alarm flood management and consequential alarm suppression