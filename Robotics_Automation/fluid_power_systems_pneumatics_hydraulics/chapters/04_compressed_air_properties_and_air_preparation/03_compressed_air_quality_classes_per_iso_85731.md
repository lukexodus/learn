## Compressed Air Quality Classes per ISO 8573-1

### Overview

ISO 8573-1 is the international standard that classifies compressed air purity with respect to three primary contaminant categories: solid particles, water, and total oil. It is the reference document used industry-wide to specify required air quality at a point of use, to define the delivered air quality from purification equipment, or to classify measured air quality at a sample point. The current edition in general use is ISO 8573-1:2010, though earlier editions (1991, 2001) remain referenced in legacy specifications.

### Standard Structure and Related Parts

ISO 8573 is a nine-part standard family:

| Part | Scope |
| --- | --- |
| ISO 8573-1 | Contaminants and purity classes (the classification table) |
| ISO 8573-2 | Test method for oil aerosol content |
| ISO 8573-3 | Test method for measurement of humidity |
| ISO 8573-4 | Test method for particle content |
| ISO 8573-5 | Test method for oil vapor and organic solvent content |
| ISO 8573-6 | Test method for gaseous contaminant content |
| ISO 8573-7 | Test method for viable microbiological contaminant content |
| ISO 8573-8 | Test method for solid particle content by mass concentration |
| ISO 8573-9 | Test method for liquid water content |

**Key Points**

- ISO 8573-1 defines *what* purity is required; Parts 2-9 define *how* to measure each contaminant.
- Related but separate standards govern purification equipment performance verification: ISO 12500 (filters) and ISO 7183 (dryers).

### The Purity Class Designation System

Air quality is specified using the format:

$$\text{ISO 8573-1:2010 [A:B:C]}$$

Where:

- **A** = Particle class
- **B** = Water (humidity/liquid) class
- **C** = Total oil class (aerosol, liquid, and vapor combined)

For example, a specification of **Class 1:2:1** means Class 1 for particles, Class 2 for water, and Class 1 for total oil. Each contaminant is classified independently, and the year of the edition (e.g., "2010") must always be stated explicitly, since thresholds differ between the 1991, 2001, and 2010 editions.

### ISO 8573-1:2010 Purity Classification Table

| Class | Particles 0.1-0.5 µm (per m³) | Particles 0.5-1 µm (per m³) | Particles 1-5 µm (per m³) | Water: Pressure Dew Point | Water: Liquid (g/m³) | Total Oil (mg/m³) |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | As specified by user/supplier, more stringent than Class 1 |  |  |  |  |  |
| 1 | ≤ 20,000 | ≤ 400 | ≤ 10 | ≤ -70°C | — | ≤ 0.01 |
| 2 | ≤ 400,000 | ≤ 6,000 | ≤ 100 | ≤ -40°C | — | ≤ 0.1 |
| 3 | — | ≤ 90,000 | ≤ 1,000 | ≤ -20°C | — | ≤ 1 |
| 4 | — | — | ≤ 10,000 | ≤ +3°C | — | ≤ 5 |
| 5 | — | — | ≤ 100,000 | ≤ +7°C | — | — |
| 6 | — | — | — | ≤ +10°C | — | — |
| 7 | — | — | — | — | 5-10 | — |
| 8 | — | — | — | — | — | — |
| 9 | — | — | — | — | — | — |
| X | — | — | — | worse than Class 6 | — | > 10 |

**Notes on the table**: Classes 6-9 in the original standard apply differently across the three contaminant tables (they primarily extend the water classification into liquid water concentration ranges and represent the least stringent allowances); the exact upper-class figures for liquid water content vary by source formatting and should be confirmed directly against the ISO 8573-1:2010 document for a given class combination in critical applications. [Unverified — full numeric detail for classes 6-9 across all three tables was not independently confirmed in this response and should be checked against the primary standard text before use in a formal specification.]

**Key Points**

- Lower class numbers always mean cleaner (more stringent) air; the numbering runs from cleanest (0/1) to dirtiest (X, meaning "exceeds Class 6" or "greater than the stated limit").
- The particle, water, and oil classifications are independent of one another — an air stream can have excellent particle control (Class 1) but poor oil control (Class 4), for instance.
- The three contaminants are technically published as three separate tables in the standard; the combined single-table format is an industry convention adopted for practical ease of reference.

### Understanding Class 0

Class 0 does not mean zero contamination. It is a **user- or supplier-defined class** that must be more stringent than Class 1 for the stated contaminant, and it must always be accompanied by an explicit numeric specification and a statement of which contaminant it refers to (particulate, water, or total oil). A common misconception in marketing literature is that "Class 0" inherently means "oil-free" — this is inaccurate; Class 0 can apply to any of the three contaminant categories and always requires a stated, quantified limit to be valid under the standard.

**Example**

A correctly written Class 0 specification (per manufacturer literature): "Delivered air quality in accordance with ISO 8573-1:2010 Class 0 (≤ 0.003 mg/m³) for total oil (oil aerosol and oil vapor)." Simply stating "Class 0" without the accompanying numeric value and contaminant type is not a valid specification under the standard.

### Applying Purity Classes to Real Applications

Different industries and processes require different combinations of the three classes, and specifying air "cleaner than necessary" increases capital and energy costs without benefit. Representative examples (illustrative, not exhaustive):

| Application | Typical Specification | Rationale |
| --- | --- | --- |
| General workshop tools, tire inflation | Class 2:5:2 (approx.) | Minimal risk from moderate particulate/moisture/oil |
| Plant automation, general pneumatics | Class 1:2:2 or 1:3:2 | Protects valves/cylinders from wear and corrosion |
| Food/beverage direct contact | Class 1:2:0 | Oil-free required for product safety |
| Pharmaceutical critical/sterile applications | Class 1:2:0 (with added microbiological control) | Strictest combined requirement |
| Electronics manufacturing, CDA systems | Class 1:1:0 or similar oil-free, low-dewpoint spec | Prevents contamination of sensitive processes |

**Key Points**

- Selecting a purity class should be driven by the specific application's sensitivity to each contaminant type, not a blanket "cleanest possible" default.
- Direct-contact food, beverage, and pharmaceutical applications virtually always require Class 0 or Class 1 for oil, since even trace oil contamination is unacceptable in product-contact air.
- Breathing air quality requirements are explicitly **not** covered by ISO 8573; breathing air must be specified per separate national/regional breathing air standards.

### Selecting Purification Equipment to Meet a Class

```mermaid
flowchart TD
    A[Define Required ISO 8573-1:2010 Class per A:B:C] --> B[Select Filtration for Particle Class A]
    A --> C[Select Dryer Type for Water Class B]
    A --> D[Select Coalescing/Adsorption Filters for Oil Class C]
    B --> E[Verify Combined System Meets Full A:B:C Spec]
    C --> E
    D --> E
    E --> F[Validate via ISO 8573 Parts 2-9 Test Methods]
```

General equipment correlation (illustrative, per manufacturer guidance):

- **Particle removal**: Progressively finer coalescing and particulate filters as the particle class number decreases.
- **Water/dew point control**: Refrigerant dryers typically achieve pressure dew points down to approximately +3°C (Class 4); desiccant/adsorption dryers are required to reach -40°C (Class 2) or -70°C (Class 1).
- **Oil removal**: Coalescing filters address liquid and aerosol oil; activated carbon or adsorption-based filters (oil vapor removal stages) are required to reach the lowest oil classes (Class 1 or Class 0), since coalescing filters alone cannot remove vapor-phase oil.

**Key Points**

- Meeting a stringent class for one contaminant (e.g., water) has no bearing on meeting a stringent class for another (e.g., oil); each requires its own dedicated treatment stage.
- Reaching Class 1 or 0 for oil specifically requires vapor-phase removal (activated carbon/adsorption), not just aerosol coalescing filtration.
- Verification that installed equipment actually delivers the specified class should reference the relevant ISO 8573 test method part (2-9) and, for filters specifically, ISO 12500-1 performance testing.

### Historical Context: Edition Differences

The standard has been revised twice since its original 1991 publication, with thresholds tightening in some classes between editions. Legacy systems specified under the 1991 or 2001 editions may require different purification equipment to achieve a numerically identical class under the 2010 edition, so the edition year must always be explicitly stated in any specification, contract, or compliance document to avoid ambiguity.

**Key Points**

- Always write the full designation including the edition year (e.g., "ISO 8573-1:2010") rather than referencing "ISO 8573-1" alone.
- Comparing air quality specifications across different projects or legacy equipment requires confirming which edition each was specified against.

### Related Topics

- ISO 8573 Parts 2-9: contaminant-specific test methods
- Refrigerant vs. desiccant (adsorption) dryer selection and pressure dew point
- Coalescing filter grades and oil vapor/activated carbon adsorption
- ISO 12500 filter performance testing and ISO 7183 dryer performance testing
- FRL (Filter-Regulator-Lubricator) unit selection and air preparation system design
- Point-of-use vs. centralized air treatment system architecture