## Blood Groups and Transfusion

### Overview

Blood group systems classify erythrocytes according to surface antigens, which determine compatibility for transfusion and are clinically significant in pregnancy (hemolytic disease of the fetus/newborn) and transplantation. The ABO and Rh systems are the most clinically significant, though over 40 minor blood group systems exist. Mismatched transfusion triggers antigen-antibody reactions ranging from mild to fatal hemolysis, making pretransfusion compatibility testing essential.

### The ABO System

**Key Points**

- Determined by the presence or absence of A and/or B carbohydrate antigens on the erythrocyte surface, synthesized by allele-specific glycosyltransferases acting on a common precursor (H antigen)
- Individuals produce naturally occurring IgM antibodies (isohemagglutinins) against ABO antigens they lack, without prior antigen exposure — thought to arise from cross-reactivity with structurally similar antigens on gut flora encountered in infancy
- These preformed antibodies make ABO mismatch a risk for immediate, severe intravascular hemolysis even on first exposure

| Blood Type | RBC Antigen(s) | Plasma Antibodies | Can Receive RBCs From | Can Donate RBCs To |
| --- | --- | --- | --- | --- |
| A | A | Anti-B | A, O | A, AB |
| B | B | Anti-A | B, O | B, AB |
| AB | A and B | None | A, B, AB, O (universal recipient) | AB only |
| O | Neither | Anti-A and Anti-B | O only | A, B, AB, O (universal donor) |

```mermaid
flowchart TD
    Precursor["H Antigen (precursor)"] -->|"Allele A: N-acetylgalactosamine transferase"| AAntigen["A Antigen"]
    Precursor -->|"Allele B: galactose transferase"| BAntigen["B Antigen"]
    Precursor -->|"Allele O: nonfunctional enzyme"| NoAntigen["No modification (O phenotype)"]
```

Type O is termed the "universal donor" for red cell products because O erythrocytes lack both A and B antigens and therefore cannot trigger ABO-mediated hemolysis in any recipient; type AB is the "universal recipient" because AB plasma lacks anti-A and anti-B antibodies. These designations apply specifically to red cell transfusion — for plasma transfusion, the logic reverses (AB plasma, containing no antibodies, is the universal plasma donor).

### The Rh System

The Rh system is defined by multiple antigens, of which **D antigen** is the most clinically significant. Individuals are classified Rh-positive (D antigen present) or Rh-negative (D antigen absent).

- Unlike ABO, anti-D antibodies are **not** naturally occurring; they form only after Rh-negative individuals are exposed to Rh-positive blood (via transfusion or fetomaternal hemorrhage), typically as an IgG response
- This means first-exposure Rh mismatch does not typically cause acute hemolysis, but sensitizes the immune system, creating substantial risk on subsequent exposure

### Hemolytic Disease of the Fetus and Newborn (HDFN)

```mermaid
flowchart TD
    A["Rh-negative mother carries Rh-positive fetus"] --> B["Fetomaternal hemorrhage<br/>(often at delivery, or earlier events)"]
    B --> C["Maternal exposure to fetal Rh-D antigen"]
    C --> D["Maternal anti-D IgG antibody formation<br/>(sensitization)"]
    D --> E["Subsequent Rh-positive pregnancy"]
    E --> F["Maternal IgG anti-D crosses placenta"]
    F --> G["Fetal RBC hemolysis<br/>(hemolytic disease of the newborn)"]
```

**Key Points**

- The first Rh-incompatible pregnancy is typically not affected, since sensitization usually occurs at or near delivery (after the fetus is no longer exposed)
- Subsequent Rh-positive pregnancies in a sensitized Rh-negative mother are at risk, since maternal IgG (unlike IgM) crosses the placenta
- **Rho(D) immune globulin (RhoGAM)** is administered to Rh-negative mothers at defined points in pregnancy (and after delivery, miscarriage, or any sensitizing event) to bind and clear fetal Rh-positive cells from maternal circulation before they can trigger maternal antibody formation — a prophylactic measure rather than a treatment for existing sensitization

[Inference — reflects the well-established mechanism of Rh alloimmunization, though the precise timing and volume of fetomaternal hemorrhage sufficient to sensitize can vary between pregnancies] Because sensitization risk correlates with the extent of fetomaternal hemorrhage, events involving greater placental disruption (e.g., abruption, invasive procedures) carry higher theoretical sensitization risk, which is part of the rationale for RhoGAM administration around such events.

### Compatibility Testing

| Test | Purpose |
| --- | --- |
| ABO/Rh typing (forward and reverse typing) | Determines patient's blood type by testing both RBC antigens and serum antibodies |
| Antibody screen | Detects clinically significant unexpected (non-ABO) antibodies in recipient serum |
| Crossmatch | Directly tests compatibility between donor RBCs and recipient serum before transfusion |

**Reverse typing** confirms forward typing results by testing patient serum against known A and B reagent cells — expected to show antibodies complementary to the patient's antigen type (e.g., type A patients should show anti-B in serum), providing an internal consistency check.

### Transfusion Reactions

| Reaction Type | Mechanism | Onset | Key Features |
| --- | --- | --- | --- |
| Acute hemolytic transfusion reaction | ABO incompatibility; IgM-mediated intravascular hemolysis, complement activation | Minutes to hours | Fever, flank pain, hemoglobinuria, hypotension, potential DIC/renal failure |
| Febrile non-hemolytic reaction | Recipient antibodies against donor leukocyte antigens or accumulated cytokines in stored product | During or shortly after transfusion | Fever, chills, without hemolysis |
| Allergic/anaphylactic reaction | Recipient antibodies (e.g., anti-IgA in IgA-deficient recipients) against donor plasma proteins | Minutes | Urticaria to anaphylaxis |
| Delayed hemolytic transfusion reaction | Anamnestic response to a minor antigen from prior sensitization (extravascular hemolysis) | Days to weeks | Often subclinical; unexplained Hgb drop, mild jaundice |
| Transfusion-related acute lung injury (TRALI) | Donor antibodies against recipient leukocyte antigens, triggering pulmonary neutrophil activation | Within 6 hours | Acute respiratory distress, non-cardiogenic pulmonary edema |
| Transfusion-associated circulatory overload (TACO) | Volume overload from transfusion rate/volume exceeding cardiovascular capacity | During or soon after transfusion | Dyspnea, hypertension, signs of fluid overload |

Behavioral presentation and severity of transfusion reactions can vary substantially with the underlying mechanism, transfused volume, and patient cardiopulmonary reserve, and clinical management requires distinguishing between these mechanistically distinct entities rather than treating "transfusion reaction" as a single category.

### Minor Blood Group Systems (Brief Overview)

Beyond ABO and Rh, other clinically relevant systems include Kell, Duffy, Kidd, and MNS, among others. These are typically less immunogenic than ABO/Rh but can become clinically significant after sensitization through transfusion or pregnancy, and are detected via antibody screening — the basis for delayed hemolytic transfusion reactions and for some cases of HDFN not attributable to Rh-D.

### SVG: ABO Antigen-Antibody Compatibility Logic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<rect width="700" height="380" fill="#ffffff" />
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">ABO Antigen-Antibody Relationships (svg_diagram)</text>

<circle cx="120" cy="100" r="45" fill="#fef2f2" stroke="#c01c28" stroke-width="2" />
<text x="120" y="95" font-size="14" font-weight="bold" text-anchor="middle" fill="#c01c28">Type A</text>
<text x="120" y="112" font-size="10" text-anchor="middle" fill="#333">Antigen: A</text>
<text x="120" y="126" font-size="10" text-anchor="middle" fill="#333">Antibody: anti-B</text>

<circle cx="350" cy="100" r="45" fill="#eff6ff" stroke="#1a5fb4" stroke-width="2" />
<text x="350" y="95" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a5fb4">Type B</text>
<text x="350" y="112" font-size="10" text-anchor="middle" fill="#333">Antigen: B</text>
<text x="350" y="126" font-size="10" text-anchor="middle" fill="#333">Antibody: anti-A</text>

<circle cx="580" cy="100" r="45" fill="#f5f3ff" stroke="#9141ac" stroke-width="2" />
<text x="580" y="95" font-size="14" font-weight="bold" text-anchor="middle" fill="#9141ac">Type AB</text>
<text x="580" y="112" font-size="10" text-anchor="middle" fill="#333">Antigens: A + B</text>
<text x="580" y="126" font-size="10" text-anchor="middle" fill="#333">Antibody: none</text>

<circle cx="350" cy="260" r="45" fill="#f0fdf4" stroke="#2ec27e" stroke-width="2" />
<text x="350" y="255" font-size="14" font-weight="bold" text-anchor="middle" fill="#2ec27e">Type O</text>
<text x="350" y="272" font-size="10" text-anchor="middle" fill="#333">Antigens: none</text>
<text x="350" y="286" font-size="10" text-anchor="middle" fill="#333">Antibodies: anti-A + anti-B</text>

<text x="350" y="340" font-size="11" text-anchor="middle" fill="#555">O = universal RBC donor · AB = universal RBC recipient</text>

</svg>

### Related Topics

- Hemostasis and Blood Clotting
- Blood Composition and Hematopoiesis
- Immunology: innate vs. adaptive immune recognition of antigens
- Complement system activation pathways
- Hemolytic anemias: mechanisms of RBC destruction
- Neonatal physiology and pathologic jaundice