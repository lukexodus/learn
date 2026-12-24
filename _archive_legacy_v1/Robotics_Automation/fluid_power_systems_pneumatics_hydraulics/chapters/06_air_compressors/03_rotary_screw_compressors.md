## Rotary Screw Compressors


### Overview

Rotary screw compressors are positive displacement compressors that use two meshing helical rotors to trap and progressively compress air as it moves along the rotor length. They have become the dominant technology for continuous-duty industrial compressed air supply, largely displacing reciprocating compressors in that role due to their smooth, pulsation-free output, compact size relative to capacity, lower vibration, and favorable duty-cycle tolerance for sustained operation.

### Basic Operating Principle

Two helical rotors — a male (lobe) rotor and a female (flute) rotor — are mounted on parallel shafts within a close-tolerance housing, meshing together similarly to a pair of helical gears but with a profile specifically designed to trap air pockets between the rotor lobes and the housing wall. As the rotors turn (the male rotor typically driven directly, the female rotor driven either by direct gear mesh or, in oil-free designs, by a separate synchronizing timing gear set to maintain precise clearance without rotor-to-rotor contact), air is drawn in at one end, progressively trapped in the diminishing space between the meshing rotor lobes as the meshing point advances along the rotor length, and discharged at the opposite end once the trapped volume has been sufficiently reduced.

```mermaid
flowchart LR
    A[Air Drawn In at Rotor Inlet End] --> B[Trapped in Pocket Between Male and Female Rotor Lobes]
    B --> C[Meshing Point Advances Along Rotor Length]
    C --> D[Trapped Volume Progressively Reduced]
    D --> E[Compressed Air Discharged at Rotor Outlet End]
```

### Oil-Injected (Lubricated) Screw Compressors

#### Operating Principle

In an oil-injected design, lubricating oil is injected directly into the compression chamber during the compression process, serving three simultaneous functions: lubricating the meshing rotor surfaces (eliminating the need for timing gears in most designs, since the oil film itself allows the male rotor to directly drive the female rotor without metal-to-metal contact), sealing the small clearances between rotors and housing to improve volumetric efficiency, and absorbing and removing a substantial portion of the heat of compression as it occurs, rather than only after discharge.

```mermaid
flowchart TD
    A[Air Intake] --> B[Compression Chamber: Oil Injected During Compression]
    B --> C[Oil-Air Mixture Discharged]
    C --> D[Oil Separator: Removes Bulk Oil from Air Stream]
    D --> E[Compressed Air to Aftercooler/Downstream]
    D --> F[Separated Oil Cooled and Recirculated to Injection Point]
```

#### Oil Separation

Because oil is deliberately injected into the air stream during compression, an oil separator (typically a combination of centrifugal separation and a coalescing separator element) downstream of the compression stage removes the bulk of this oil before the air proceeds further, reducing oil carryover to typically very low residual levels (though not zero — supplementary downstream coalescing filtration, as covered in air preparation topics, is still generally required to achieve the low oil classes specified in ISO 8573-1 for sensitive applications).

**Key Points**

- Oil injection during compression provides simultaneous lubrication, sealing, and cooling benefits, contributing to oil-injected screw compressors' generally favorable efficiency and mechanical simplicity (often eliminating the need for timing gears).
- Oil-injected screw compressors are the most common configuration for general industrial compressed air supply where some residual oil carryover is acceptable or can be adequately addressed by downstream filtration.
- The oil separator system is a critical maintenance component; a degraded separator element allows increased oil carryover into the discharge air stream.

### Oil-Free Screw Compressors

#### Operating Principle

Oil-free (dry) screw compressors maintain precise clearances between the two rotors, and between the rotors and housing, without allowing them to physically contact — since no oil film is present to permit direct rotor-to-rotor driving contact as in the oil-injected design. This requires external timing gears mounted outside the compression chamber to precisely synchronize male and female rotor rotation, ensuring the rotor lobes mesh without contact throughout the compression cycle. Because no oil is present in the compression chamber, oil-free screw compressors inherently produce compressed air without oil contamination from the compression process itself.

```mermaid
flowchart TD
    A[Male Rotor] --> B[External Timing Gears: Precise Synchronization]
    B --> C[Female Rotor]
    A --> D[Compression Chamber: No Oil Injected, Rotors Do Not Contact]
    C --> D
    D --> E[Discharge: Inherently Oil-Free Air from Compression Process]
```

#### Single-Stage vs. Two-Stage Oil-Free Designs

Because oil-free compression lacks the cooling benefit of injected oil absorbing heat during compression, oil-free screw compressors often use two-stage compression with intercooling between stages to manage discharge temperature and improve efficiency, similar in principle to multi-stage reciprocating compression, though single-stage oil-free designs also exist for lower pressure ratio applications.

**Key Points**

- Oil-free screw compressors require external timing gears to maintain precise non-contact rotor clearances, adding mechanical complexity compared to oil-injected designs.
- Without oil's cooling contribution during compression, oil-free designs generally run hotter per compression stage than oil-injected equivalents at the same pressure ratio, making multi-staging with intercooling more commonly employed to manage this.
- Oil-free screw compressors are selected specifically for applications requiring certified oil-free compressed air (food, pharmaceutical, electronics manufacturing) where the inherent absence of oil in the compression chamber, rather than downstream filtration alone, provides the required assurance against oil contamination.
- ISO 8573-1 Class 0 oil specifications, when applied to compressor selection, typically point toward oil-free compressor technology combined with a documented, quantified purity claim, as covered under compressed air quality classification.

### Rotor Profile and Design Considerations

Modern screw compressor rotor profiles are the product of extensive aerodynamic and thermodynamic optimization (lobe count combinations such as 4/6 or 5/6 male/female lobes are common, though specific proprietary profiles vary by manufacturer), balancing internal leakage minimization, mechanical efficiency, and manufacturability. [Inference — specific rotor profile geometry and lobe count selection are proprietary to individual manufacturers and optimized for their specific product lines; general lobe-count patterns are described here as illustrative rather than universal.]

### Comparative Summary: Oil-Injected vs. Oil-Free

| Characteristic | Oil-Injected | Oil-Free |
| --- | --- | --- |
| Lubrication/sealing mechanism | Injected oil film | External timing gears, precision clearances |
| Discharge air oil content (pre-filtration) | Low but present, requires downstream filtration for sensitive applications | Inherently oil-free from compression process |
| Cooling during compression | Injected oil absorbs significant heat of compression | Relies on housing/intercooler cooling only |
| Typical staging | Often single-stage for moderate pressure | Often two-stage for efficiency/temperature management |
| Mechanical complexity | Generally simpler (may not require timing gears) | More complex (requires precision timing gears) |
| Relative capital cost | Generally lower | Generally higher |
| Typical applications | General industrial compressed air | Food, pharmaceutical, electronics, other certified oil-free requirements |

### Compressor Package Components

A complete rotary screw compressor package typically integrates several subsystems beyond the compression element itself:

```mermaid
flowchart TD
    A[Air Intake Filter] --> B[Compression Element: Rotor Pair]
    B --> C{Oil-Injected or Oil-Free}
    C -->|Oil-Injected| D[Oil Separator]
    C -->|Oil-Free| E[Direct to Cooling]
    D --> F[Aftercooler]
    E --> F
    F --> G[Moisture Separator]
    G --> H[Compressed Air Outlet]
    I[Control System] -.Monitors and Controls.-> B
    J[Cooling System: Air or Water] -.Cools.-> B
```

**Key Points**

- A packaged rotary screw compressor typically integrates intake filtration, the compression element, oil separation (if applicable), aftercooling, moisture separation, and an integrated control system within a single enclosed unit.
- Package-level design and component quality (separator efficiency, cooler sizing, control sophistication) significantly affect delivered air quality and overall system efficiency, beyond the compression element's inherent performance alone.

### Capacity Control Strategies

Rotary screw compressors commonly employ one of several methods to match output to varying demand, each with different efficiency characteristics at partial load:

- **Load/unload control**: The compressor runs at full output when loaded, and fully unloads (typically closing the inlet valve and often opening a blowdown valve) when system pressure reaches a set maximum, cycling between these states to average out to the required demand; relatively simple but less efficient at partial load than continuously modulating alternatives, since the motor typically continues running (at reduced but non-zero power draw) even while unloaded.
- **Modulation (inlet throttling)**: The inlet valve partially closes to reduce intake airflow and therefore output, allowing continuous partial-load operation without full unload cycling, at some efficiency penalty compared to full-load operation.
- **Variable speed drive (VSD)**: An electronically controlled variable frequency drive adjusts motor (and therefore rotor) speed continuously to match output precisely to demand, generally offering the best partial-load efficiency among common control strategies, since power draw scales down more proportionally with reduced output than load/unload or modulation control typically achieve.

**Key Points**

- Capacity control strategy significantly affects overall system energy efficiency, particularly in applications with substantial demand variability; VSD control generally offers the best partial-load efficiency among common strategies.
- Selecting a capacity control strategy should be informed by the facility's actual demand profile — a relatively constant, high-duty-cycle demand may not realize significant efficiency benefit from VSD control compared to simpler load/unload control, while a highly variable demand profile typically benefits substantially from VSD's proportional response.

### Related Topics

- Positive displacement versus dynamic compressors
- Reciprocating compressors
- Compressed air quality classes per ISO 8573-1
- Multi-stage compression and intercooling
- Moisture, humidity, and dew point in compressed air
- Compressor sizing and selection for variable demand systems