## Design for Manufacturability in Modular Electronics


### Overview

Design for Manufacturability (DFM) is the discipline of designing a printed circuit board and its enclosure/interconnect system so that it can be fabricated, assembled, tested, and reworked reliably, at acceptable cost, using standard manufacturing processes. In modular robotic electronics — where a system is decomposed into discrete boards or subassemblies (e.g., a motor driver module, a sensor hub module, a compute module) connected via connectors or backplanes — DFM has an added dimension beyond single-board design: each module must be independently manufacturable, testable, and replaceable, while the interfaces between modules must be mechanically and electrically robust enough to survive repeated mating cycles and field service.

### Why DFM Matters More in Modular Systems

**Key Points**

- Each module is typically produced as its own PCB panel, so panelization efficiency, fixture design, and test coverage must be solved once per module type, not once for the whole robot.
- Modules are frequently mated and unmated during assembly, debugging, and field repair, so connector wear, keying, and insertion force become manufacturability concerns, not just electrical ones.
- A defect isolated to one module in a well-designed modular system only requires replacing that module, rather than scrapping an entire monolithic board — but this benefit only materializes if each module has adequate test access and clear pass/fail criteria on its own.
- Version mismatches between modules (e.g., Rev B compute module paired with Rev A power module) are a manufacturing and field-support risk unique to modular architectures and must be addressed through keying, labeling, and firmware/hardware compatibility checks.

### Core DFM Principles Applied to Modules

#### 1. Panelization and Fabrication Constraints

- Design each module's PCB outline to panelize efficiently (minimizing wasted board area) for the fabricator's standard panel sizes, typically using V-scoring or tab-routing with mouse bites for depanelization.
- Maintain minimum trace width/spacing, minimum drill size, and minimum annular ring per the fabricator's standard (non-premium) process capabilities wherever possible — premium/HDI processes increase cost and reduce the number of qualified vendors, which matters when a modular product line expects to reorder individual module PCBs independently over its lifetime.
- Keep a consistent layer count and stackup across module variants within the same family where feasible, so a single fabrication process setup can serve multiple module types.

#### 2. Component Selection for Assembly

**Key Points**

- Prefer components with standard package sizes and footprints already qualified in the assembly house's pick-and-place library; avoid uncommon or exotic packages unless functionally required.
- Avoid mixing extremely fine-pitch parts (e.g., 0.4 mm BGA) with large through-hole connectors on the same module unless the assembly process explicitly supports both SMT reflow and wave/selective solder steps.
- Standardize passive component values and packages across modules in the family (e.g., use 0402 or 0603 throughout) to reduce the number of unique reels/feeders the assembly line must stage.
- Where possible, choose components available from multiple approved manufacturers/distributors (second-sourcing) to reduce the risk that one module type in the lineup becomes unbuildable due to a single-vendor shortage.

#### 3. Connector and Interconnect DFM

- Use keyed or polarized connectors between modules to prevent incorrect mating orientation during assembly and field service; this is both a DFM and a reliability requirement in modular systems.
- Select connectors rated for the expected number of mate/unmate cycles — a board-to-board connector rated for 30 cycles is unsuitable for a module intended to be swapped repeatedly during bring-up and testing.
- Specify adequate connector-to-board clearance and strain relief for cable-connected modules so that assembly technicians can seat connectors fully without needing excessive force near fragile components.
- Where a module family has multiple hardware revisions, use physical keying (notches, different connector positions) or clear silkscreen/labeling to prevent an incompatible pairing from being physically assembled, or at minimum from passing initial visual inspection unnoticed.

#### 4. Test Access and Fixturing

**Example**

A typical DFM-compliant test access strategy for a modular sensor board:

- Bed-of-nails test points on every net (VCC rails, communication lines, reset, key GPIOs) placed on a uniform grid (commonly 100 mil / 2.54 mm spacing) to support standard ICT (In-Circuit Test) fixtures.
- Test points kept at least 0.125 in (≈3.2 mm) from tall components to avoid probe interference.
- A dedicated test/debug connector (e.g., a 10-pin JTAG/SWD header) present on every module for boundary-scan or firmware-level functional test, independent of the inter-module connector, so the module can be fully tested in isolation on the bench before final assembly.
- Fiducial markers (typically 3, non-symmetric placement) for automated optical inspection (AOI) and pick-and-place vision alignment.

#### 5. Design for Assembly (DFA) Sequencing

- Order component placement and reflow profile requirements so that components are grouped by process step (e.g., all SMT-reflow parts on the DFM-preferred side first, then through-hole/hand-solder parts).
- Avoid tall components that would prevent a module from lying flat during reflow or that would create shadowing for adjacent parts' solder joint inspection.
- Keep mounting hole patterns for module-to-chassis attachment consistent across the modular family, allowing shared fixtures, thermal pads, and standoffs across product variants.

#### 6. Design for Testability (DFT) at Module Level

$$Y_{system} = \prod_{i=1}^{n} Y_i$$

where $Y_i$ is the yield of module $i$ and $n$ is the number of modules in the system. This relationship is the core manufacturability argument for modularity: if each module is independently tested and only known-good modules ("golden units") are integrated, the effective system yield can approach $Y_{system}$ closer to 1 even when individual module yields are imperfect, because defective modules are screened out before final integration rather than causing a full-system failure.

**[Inference]** In practice this benefit is only fully realized when module-level test coverage is high enough to catch latent defects before integration; if a module's test suite misses a marginal fault, the yield benefit of modularity is reduced because the fault surfaces later during system-level integration testing, which is more costly to diagnose.

### DFM Checklist for Modular PCB Design

| Category | Check |
| --- | --- |
| Fabrication | Trace/space and drill sizes within standard fab capability |
| Fabrication | Panelization efficiency reviewed with fabricator |
| Assembly | Component packages match assembly house library |
| Assembly | Passive values/packages standardized across module family |
| Assembly | No conflicting reflow profiles on one board (unless justified) |
| Interconnect | Connectors keyed/polarized against mis-mating |
| Interconnect | Connector cycle-life rating exceeds expected use |
| Test | Test points on uniform grid, clear of tall components |
| Test | Dedicated debug/programming header present per module |
| Test | Fiducials placed for AOI/pick-and-place alignment |
| Labeling | Module type, revision, and serial number silkscreened or labeled |
| Mechanical | Mounting hole pattern consistent across module family |

### Illustration: Module-Level Yield Screening Flow

```mermaid
flowchart TD
    A[Bare PCB fabricated per module] --> B[SMT assembly per module]
    B --> C[AOI inspection]
    C --> D{Pass AOI?}
    D -- No --> E[Rework or scrap module]
    D -- Yes --> F[In-circuit test / functional test via debug header]
    F --> G{Pass module-level test?}
    G -- No --> E
    G -- Yes --> H[Module marked as golden unit]
    H --> I[System integration: mate modules via keyed connectors]
    I --> J[System-level functional test]
    J --> K{Pass?}
    K -- Yes --> L[Ship / deploy]
    K -- No --> M[Isolate faulty module via boundary test]
    M --> A
```

### Illustration: Test Point Grid and Keying Layout Example (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Module Test Access and Keyed Connector (svg_diagram)</text>
<rect x="40" y="50" width="300" height="170" fill="none" stroke="black" stroke-width="2" />
<text x="190" y="45" text-anchor="middle" font-size="12">Module PCB</text>
<circle cx="70" cy="80" r="4" fill="black" />
<circle cx="110" cy="80" r="4" fill="black" />
<circle cx="150" cy="80" r="4" fill="black" />
<circle cx="190" cy="80" r="4" fill="black" />
<circle cx="230" cy="80" r="4" fill="black" />
<circle cx="70" cy="120" r="4" fill="black" />
<circle cx="110" cy="120" r="4" fill="black" />
<circle cx="150" cy="120" r="4" fill="black" />
<text x="190" y="105" text-anchor="middle" font-size="9">Bed-of-nails test points (2.54mm grid)</text>
<rect x="60" y="160" width="30" height="20" fill="lightgray" stroke="black" />
<text x="75" y="195" text-anchor="middle" font-size="9">Debug/SWD header</text>
<polygon points="300,60 310,50 320,60 320,80 300,80" fill="none" stroke="black" />
<text x="310" y="45" text-anchor="middle" font-size="8">Fiducial</text>
<rect x="340" y="120" width="20" height="40" fill="darkgray" stroke="black" />
<path d="M 340 130 L 335 135 L 340 140 Z" fill="red" />
<text x="390" y="130" font-size="9">Keyed board-to-board</text>
<text x="390" y="145" font-size="9">connector (notch = key)</text>
</svg>

**Next Steps**

- Connector selection and mating-cycle reliability standards for modular interconnects
- Boundary-scan and JTAG-based module-level functional test strategies
- Version control and hardware compatibility keying across module revisions
- Statistical process control (SPC) for panelized module fabrication yield
- Design for repairability and field-serviceable module replacement procedures