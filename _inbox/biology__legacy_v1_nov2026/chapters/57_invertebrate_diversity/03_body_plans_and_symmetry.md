## Body Plans and Symmetry


### Overview

An animal **body plan** (German: *Bauplan*) is the set of structural and developmental features shared by members of a major group (usually a phylum): the symmetry of the body, the number of embryonic germ layers, the presence and type of body cavity, the pattern of embryonic development, the presence of segmentation, and the organization of the gut, skeleton, and circulation. Body plans are the main framework for organizing invertebrate diversity, because invertebrates make up more than 95% of described animal species and include nearly all major animal body plans.

Five questions classify an animal's body plan:

1. What is the **level of organization** (cells, tissues, organs, organ systems)?
2. What is the **symmetry** of the body (spherical, radial, biradial, bilateral, asymmetric)?
3. How many **germ layers** form during embryogenesis (two or three)?
4. What kind of **body cavity** is present (none, pseudocoelom, coelom, hemocoel)?
5. What is the **developmental mode** (protostome or deuterostome) and is the body **segmented**?

### Why Body Plans Matter: Physical Constraints

Body plans are shaped by physics as well as by ancestry. Oxygen, nutrients, and wastes move over short distances by **diffusion**, which becomes inefficient as distance grows. The mean time for a molecule to diffuse a distance $x$ in one dimension is approximately:

$$t \approx \frac{x^2}{2D}$$

where $D$ is the diffusion coefficient (about $2 \times 10^{-5}\ \text{cm}^2/\text{s}$ for O₂ in water near room temperature; the value varies with temperature and medium). Time grows with the *square* of distance, so a 10-fold increase in distance means a 100-fold increase in diffusion time.

The **surface area-to-volume ratio** (SA/V) falls as an animal grows. For a sphere of radius $r$:

$$\frac{SA}{V} = \frac{4\pi r^2}{\frac{4}{3}\pi r^3} = \frac{3}{r}$$

For a thin flat sheet of thickness $h$ (ignoring edges):

$$\frac{SA}{V} \approx \frac{2}{h}$$

A large, compact, solid body therefore has a poor SA/V ratio and long internal diffusion distances. Animals have evolved several solutions:

- **Staying small** (many rotifers, small nematodes, planktonic larvae).
- **Flattening the body** (flatworms) so that every cell is within a short diffusion distance of the surface.
- **Making the body mostly water** (jellyfish: a thin cellular layer around a large volume of acellular or sparsely cellular mesoglea).
- **Folding the surface** (sponge canal systems, gills, tracheae, lungs).
- **Adding internal transport systems** (gastrovascular cavities, circulatory systems, tracheal tubes).

**Example**

The following Python snippet quantifies SA/V and diffusion time for spheres of increasing size.

```python
D = 2.0e-5  # cm^2/s, approximate diffusion coefficient of O2 in water

for x_cm in [0.01, 0.1, 1.0, 10.0]:
    t = x_cm**2 / (2 * D)   # mean 1-D diffusion time in seconds
    sav = 3 / x_cm          # SA/V of a sphere of radius x_cm
    print(f"x = {x_cm} cm | SA/V = {sav:.2f} cm^-1 | t = {t:.1f} s ({t/3600:.2f} h)")
```

**Output**

```text
x = 0.01 cm | SA/V = 300.00 cm^-1 | t = 2.5 s (0.00 h)
x = 0.1 cm | SA/V = 30.00 cm^-1 | t = 250.0 s (0.07 h)
x = 1.0 cm | SA/V = 3.00 cm^-1 | t = 25000.0 s (6.94 h)
x = 10.0 cm | SA/V = 0.30 cm^-1 | t = 2500000.0 s (694.44 h)
```

Diffusion alone is adequate over about 0.1 mm to 1 mm but unworkable over centimeters. This is why larger animals need circulatory systems, coelomic fluid movement, or highly branched respiratory structures. Real organisms differ from this idealized sphere, and the numbers are order-of-magnitude estimates.

### Levels of Organization

| Grade | Description | Example groups |
| --- | --- | --- |
| Cellular | Cells are specialized but not organized into true tissues; cells can partially reaggregate after dissociation | Porifera (sponges) |
| Tissue | Cells form true tissues derived from germ layers; no discrete organs | Cnidaria, Ctenophora |
| Organ | Tissues combine into organs (for example, eyespots, gonads, pharynx) | Platyhelminthes, Nemertea |
| Organ-system | Organs combine into integrated systems (digestive, nervous, excretory, circulatory) | Most Bilateria: Annelida, Mollusca, Arthropoda, Echinodermata |

The placozoan *Trichoplax* is a flat, millimeter-scale animal with few cell types and no organs or fixed body axes. It is often placed at the tissue grade with a very simple organization.

### Symmetry

**Symmetry** describes whether the body can be divided by one or more planes into mirror-image (or repeating) parts. Symmetry is determined mainly by lifestyle and ancestry.

#### Types of Symmetry

- **Asymmetry**: No plane divides the body into equivalent halves. Most sponges are asymmetric, and so are *Trichoplax* and many colonial or encrusting forms.
- **Spherical symmetry**: Any plane through the center produces mirror halves. It is rare in animals and found mainly in some planktonic protists (radiolarians, *Volvox* colonies), not in adult animals.
- **Radial symmetry**: Body parts are arranged around a central oral-aboral axis; any plane containing that axis gives mirror halves. There is a top (oral side, containing the mouth) and a bottom (aboral side) but no anterior, posterior, left, or right. Examples are hydras, sea anemones' polyps, and jellyfish medusae.
- **Biradial symmetry**: A modified radial form in which only two planes (or a small number of planes) yield mirror halves, because some structures occur in pairs or have a defined orientation. Ctenophores (two tentacles, eight comb-plate rows arranged in a pattern) are the classic example. Sea anemones and other anthozoan cnidarians are often described as biradial or even bilateral because of a **siphonoglyph** (a ciliated groove on one side of the pharynx) and the arrangement of internal mesenteries.
- **Bilateral symmetry**: A single plane (the **midsagittal plane**) divides the body into left and right mirror halves. This defines anterior-posterior, dorsal-ventral, and left-right axes. Most animals have this body plan (the clade **Bilateria**): flatworms, annelids, molluscs, arthropods, nematodes, and others.
- **Pentaradial symmetry**: A five-part radial arrangement characteristic of adult echinoderms (sea stars, brittle stars, sea urchins, sea lilies). It is a *secondary* condition: echinoderm larvae are bilaterally symmetric and the adult radial body forms during metamorphosis. Evidence from larval structure and phylogeny indicates that echinoderms descend from bilateral ancestors.
- **Secondary asymmetry within bilateral lineages**: Many bilateral animals show derived asymmetry. Gastropod molluscs undergo **torsion** (a 180° rotation of the visceral mass relative to the head and foot during development), then often develop a coiled shell and lose some paired organs on one side. Fiddler crabs have one dramatically enlarged claw, and hermit crabs have an asymmetric coiled abdomen.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" role="img" aria-label="Symmetry types in animals (svg_diagram)">
<title>Symmetry Types in Animals (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">Symmetry Types in Animals (svg_diagram)</text>

<path d="M50 120 C42 85 80 68 108 82 C140 92 146 125 126 145 C102 166 58 160 50 120 Z" fill="#8ecae6" fill-opacity="0.5" stroke="currentColor" stroke-width="2" />
<circle cx="85" cy="105" r="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="110" cy="120" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="75" cy="135" r="3" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="90" y="225" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Asymmetry</text>
<text x="90" y="243" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">(many sponges)</text>

<circle cx="270" cy="120" r="45" fill="#ffb703" fill-opacity="0.4" stroke="currentColor" stroke-width="2" />
<circle cx="270" cy="120" r="8" fill="currentColor" />
<g stroke="currentColor" stroke-width="2">
<line x1="315" y1="120" x2="332" y2="120" />
<line x1="225" y1="120" x2="208" y2="120" />
<line x1="270" y1="75" x2="270" y2="58" />
<line x1="270" y1="165" x2="270" y2="182" />
<line x1="301.8" y1="88.2" x2="313.8" y2="76.2" />
<line x1="238.2" y1="88.2" x2="226.2" y2="76.2" />
<line x1="301.8" y1="151.8" x2="313.8" y2="163.8" />
<line x1="238.2" y1="151.8" x2="226.2" y2="163.8" />
</g>
<g stroke="#d62828" stroke-width="1.5" stroke-dasharray="5 4">
<line x1="195" y1="120" x2="345" y2="120" />
<line x1="270" y1="45" x2="270" y2="195" />
<line x1="217" y1="67" x2="323" y2="173" />
<line x1="217" y1="173" x2="323" y2="67" />
</g>
<text x="270" y="225" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Radial</text>
<text x="270" y="243" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">(hydra, jellyfish)</text>

<ellipse cx="450" cy="120" rx="62" ry="38" fill="#90be6d" fill-opacity="0.45" stroke="currentColor" stroke-width="2" />
<circle cx="450" cy="120" r="6" fill="currentColor" />
<g stroke="#d62828" stroke-width="1.5" stroke-dasharray="5 4">
<line x1="375" y1="120" x2="525" y2="120" />
<line x1="450" y1="70" x2="450" y2="170" />
</g>
<text x="450" y="225" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Biradial</text>
<text x="450" y="243" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">(ctenophore)</text>

<ellipse cx="630" cy="125" rx="26" ry="52" fill="#cdb4db" fill-opacity="0.55" stroke="currentColor" stroke-width="2" />
<circle cx="630" cy="62" r="15" fill="#cdb4db" fill-opacity="0.75" stroke="currentColor" stroke-width="2" />
<circle cx="623" cy="58" r="2.5" fill="currentColor" />
<circle cx="637" cy="58" r="2.5" fill="currentColor" />
<line x1="630" y1="46" x2="630" y2="192" stroke="#d62828" stroke-width="1.5" stroke-dasharray="5 4" />
<text x="630" y="40" text-anchor="middle" font-size="11" fill="currentColor" font-family="sans-serif">Anterior</text>
<text x="630" y="206" text-anchor="middle" font-size="11" fill="currentColor" font-family="sans-serif">Posterior</text>
<text x="630" y="225" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Bilateral</text>
<text x="630" y="243" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">(flatworm, insect)</text>

<text x="360" y="262" text-anchor="middle" font-size="11" fill="currentColor" font-family="sans-serif">Dashed lines mark planes that divide the body into mirror-image halves</text>

</svg>

#### Anatomical Terminology

| Term | Meaning | Applies to |
| --- | --- | --- |
| Anterior (cranial) | Head end | Bilateral animals |
| Posterior (caudal) | Tail end | Bilateral animals |
| Dorsal | Back side | Bilateral animals |
| Ventral | Belly side | Bilateral animals |
| Lateral | Toward the sides, away from the midline | Bilateral animals |
| Medial | Toward the midline | Bilateral animals |
| Proximal / distal | Closer to / farther from the point of attachment | Appendages |
| Oral | Side bearing the mouth | Radial animals |
| Aboral | Side opposite the mouth | Radial animals |
| Midsagittal plane | Vertical longitudinal plane through the midline, producing left and right halves | Bilateral animals |
| Frontal (coronal) plane | Plane separating dorsal from ventral portions | Bilateral animals |
| Transverse (cross) plane | Plane perpendicular to the long axis, separating anterior from posterior portions | Bilateral animals |

#### Symmetry and Lifestyle

- **Radial symmetry** suits **sessile** (attached) and **drifting** animals. They meet their environment equally from all directions, so food, prey, and predators can arrive from any side. Polyps such as hydras and anemones, and medusae such as jellyfish, illustrate this.
- **Bilateral symmetry** is associated with **directed locomotion**. Forward movement favors concentrating sensory structures and feeding structures at the leading end, and streamlines the body.
- Exceptions are common. Sea stars move yet are radial; many sessile bilateral animals (barnacles as adults, tube-dwelling polychaetes) retain bilateral organization. Symmetry reflects both ecology and evolutionary history, so ecological explanations are generalizations and not absolute rules.

#### Cephalization

**Cephalization** is the concentration of sensory organs, feeding structures, and neural tissue (ganglia, brain) at the anterior end. It is a hallmark of bilateral animals that move headfirst. The degree varies widely:

- Flatworms (planarians): paired anterior ganglia ("cerebral ganglia") and eyespots.
- Annelids: a cerebral ganglion plus a ventral nerve cord with segmental ganglia.
- Arthropods: a fused brain with specialized regions and compound eyes.
- Cephalopod molluscs (octopuses, squids): a large, complex brain among the most elaborate in invertebrates.
- Radial animals: no head; sensory cells are distributed around the body, often as nerve nets with concentrations at tentacle bases or margins (for example, rhopalia of box jellyfish and some medusae).

### Germ Layers and Tissue Grade

During gastrulation, embryonic cells are organized into **germ layers**, which give rise to all adult tissues.

- **Ectoderm**: outer layer; forms the epidermis, and in most animals the nervous system.
- **Endoderm**: inner layer; forms the lining of the digestive tract and associated glands.
- **Mesoderm**: middle layer (present only in triploblasts); forms muscles, circulatory structures, the excretory system in many groups, connective tissue, and the lining of the coelom (peritoneum).

| Feature | Diploblastic | Triploblastic |
| --- | --- | --- |
| Germ layers | Ectoderm and endoderm | Ectoderm, endoderm, and mesoderm |
| Middle layer | Mesoglea (acellular or with scattered cells) | Cellular mesoderm |
| Symmetry | Radial or biradial | Bilateral (secondarily radial in adult echinoderms) |
| Organ systems | Absent (tissue grade) | Present (organ and organ-system grade) |
| Groups | Cnidaria, Ctenophora | All Bilateria |

Sponges do not form discrete, true germ layers in the same sense; their cell layers are not considered homologous to the germ layers of other animals in the conventional treatment. Some researchers have argued that the mesoglea of ctenophores contains muscle-like cells of mesodermal character, and the classification of ctenophores as strictly diploblastic is debated.

### Body Cavities

A **body cavity** between the gut and body wall allows organs to be suspended, supported, and moved independently of the body wall. Triploblastic animals are classified by the type of cavity.

- **Acoelomate**: No fluid-filled cavity. The space between the body wall and the gut is filled with a solid mesodermal tissue called **parenchyma**. Examples: Platyhelminthes, Nemertea.
- **Pseudocoelomate**: A fluid-filled body cavity between the mesoderm (lining the body wall only) and the endoderm (gut). There is no mesodermal lining around the gut, and no mesenteries. Examples: Nematoda, Rotifera.
- **Coelomate (eucoelomate)**: A fluid-filled cavity entirely lined by mesoderm-derived **peritoneum**, with the gut suspended by mesenteries. Examples: Annelida, Echinodermata, Chordata. In molluscs, the coelom is reduced to small cavities (pericardial cavity, gonad, nephridial structures).
- **Hemocoel**: A body cavity that is a mixing chamber of blood and coelomic fluid, derived from a reduced coelom plus the embryonic blastocoel. It is typical of arthropods and most molluscs, which have open circulatory systems.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 295" width="720" height="295" role="img" aria-label="Body cavity types in cross-section (svg_diagram)">
<title>Body Cavity Types in Cross-Section (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">Body Cavity Types in Cross-Section (svg_diagram)</text>

<circle cx="120" cy="130" r="55" fill="#e63946" fill-opacity="0.3" />
<circle cx="120" cy="130" r="58" fill="none" stroke="#1d6fb8" stroke-width="6" />
<circle cx="120" cy="130" r="16" fill="none" stroke="#f77f00" stroke-width="5" />
<text x="120" y="215" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Acoelomate</text>
<text x="120" y="232" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Solid tissue between gut and wall</text>
<text x="120" y="248" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">e.g., flatworms</text>

<circle cx="360" cy="130" r="58" fill="none" stroke="#1d6fb8" stroke-width="6" />
<circle cx="360" cy="130" r="51" fill="none" stroke="#e63946" stroke-width="5" />
<circle cx="360" cy="130" r="16" fill="none" stroke="#f77f00" stroke-width="5" />
<text x="360" y="215" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Pseudocoelomate</text>
<text x="360" y="232" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Cavity lined by mesoderm on outside only</text>
<text x="360" y="248" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">e.g., roundworms, rotifers</text>

<circle cx="600" cy="130" r="58" fill="none" stroke="#1d6fb8" stroke-width="6" />
<circle cx="600" cy="130" r="51" fill="none" stroke="#e63946" stroke-width="5" />
<circle cx="600" cy="130" r="18" fill="none" stroke="#f77f00" stroke-width="5" />
<circle cx="600" cy="130" r="24" fill="none" stroke="#e63946" stroke-width="4" />
<line x1="600" y1="106" x2="600" y2="82" stroke="#e63946" stroke-width="3" />
<line x1="600" y1="154" x2="600" y2="178" stroke="#e63946" stroke-width="3" />
<text x="600" y="215" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Coelomate</text>
<text x="600" y="232" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Cavity fully lined by mesoderm</text>
<text x="600" y="248" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">e.g., earthworms, vertebrates</text>

<rect x="190" y="266" width="12" height="12" fill="#1d6fb8" />
<text x="208" y="277" font-size="12" fill="currentColor" font-family="sans-serif">Ectoderm-derived</text>
<rect x="320" y="266" width="12" height="12" fill="#e63946" />
<text x="338" y="277" font-size="12" fill="currentColor" font-family="sans-serif">Mesoderm-derived</text>
<rect x="460" y="266" width="12" height="12" fill="#f77f00" />
<text x="478" y="277" font-size="12" fill="currentColor" font-family="sans-serif">Endoderm-derived (gut)</text>
</svg>

#### Functions of a Coelom

- Acts as a **hydrostatic skeleton**, allowing burrowing and peristaltic movement (earthworms).
- Lets the gut and body wall move **independently**, so gut peristalsis does not depend on body-wall contraction.
- Provides space for **organ growth and specialization**.
- Cushions organs and circulates fluid, nutrients, and gametes.

The term "pseudocoelomate" describes a *grade*, not a clade. Modern molecular phylogenies place nematodes and rotifers in different major lineages, so the pseudocoelom is not a unique shared inheritance. Whether the acoelomate state is ancestral or secondarily simplified in some lineages is debated [Inference].

### Protostome and Deuterostome Development

Bilaterian animals have traditionally been divided into two groups based on embryonic development:

- **Protostomia** ("first mouth"): the blastopore (opening of the gastrula) typically gives rise to the mouth.
- **Deuterostomia** ("second mouth"): the blastopore typically becomes the anus, and the mouth forms secondarily.

| Feature | Protostomes | Deuterostomes |
| --- | --- | --- |
| Cleavage pattern | Typically spiral | Typically radial |
| Cell fate | Often determinate (mosaic) | Often indeterminate (regulative) |
| Blastopore fate | Mouth (in many groups) | Anus |
| Coelom formation | Often **schizocoely** (mesoderm splits to form the cavity) | Often **enterocoely** (coelom pockets bud from the archenteron) |
| Typical larva | Trochophore (annelids, molluscs, others) | Dipleurula-type larvae (echinoderms, hemichordates) |
| Representative phyla | Annelida, Mollusca, Arthropoda, Nematoda, Platyhelminthes | Echinodermata, Hemichordata, Chordata |

Developmental traits vary among taxa, and many exceptions exist (for example, arthropods have derived cleavage patterns and some protostomes have indeterminate cleavage). The protostome and deuterostome division is better supported by molecular phylogeny than by any single developmental trait.

**Protostomes** are further divided into two major clades:

- **Ecdysozoa**: animals that molt a cuticle (ecdysis): arthropods, nematodes, tardigrades, onychophorans, priapulids.
- **Spiralia (including Lophotrochozoa)**: spiral-cleaving groups and relatives: annelids, molluscs, flatworms, nemerteans, rotifers, and others. The name Lophotrochozoa refers to lophophore feeding structures and trochophore larvae.

### Segmentation and Tagmatization

**Segmentation (metamerism)** is the serial repetition of body units along the anterior-posterior axis, each containing repeated sets of organs (muscles, nephridia, ganglia, appendages).

- **Annelids**: segments separated by internal septa; each segment has coelomic compartments, nephridia, a ganglion pair, and typically chaetae.
- **Arthropods**: segments externally evident; **tagmatization** is the fusion and specialization of segments into functional regions (**tagmata**), such as head, thorax, and abdomen in insects, or cephalothorax and abdomen in spiders.
- **Chordates** (including invertebrate chordates such as lancelets): segmental muscle blocks (myomeres) and vertebral structures.

**Advantages of segmentation**: redundancy of organ systems, localized muscle control that allows complex locomotion, and a developmental module that can be modified (for example, appendage specialization in arthropods). **Pseudosegmentation** (repetition of parts without full organ-system repeats, as in the proglottids of tapeworms) is distinct from true metamerism.

Segment formation in arthropods involves conserved gene families (**segment-polarity genes** such as *engrailed*, *wingless/Wnt*, and *hedgehog*). Whether segmentation evolved once in a common bilaterian ancestor or multiple times independently in annelids, arthropods, and chordates is unresolved [Inference]; shared gene use does not by itself prove homology of the structures.

### Other Body Plan Features

#### Skeletons

- **Hydrostatic skeleton**: fluid-filled cavity (coelom, gastrovascular cavity) against which muscles act. Examples: cnidarians, earthworms.
- **Exoskeleton**: external hard covering. Arthropods have a chitin-protein cuticle that is molted; molluscs have a secreted calcium carbonate shell.
- **Endoskeleton**: internal support. Echinoderms have a mesodermal skeleton of calcium carbonate ossicles (stereom) beneath the epidermis; sponges have spicules or spongin fibers.

#### Digestive Tracts

- **Incomplete (blind) gut**: a single opening serves as mouth and anus. Examples: cnidarians, flatworms (a gastrovascular cavity).
- **Complete gut**: a one-way tube with a mouth and a separate anus, which allows regional specialization (ingestion, digestion, absorption, elimination). Examples: nematodes, annelids, arthropods, molluscs, echinoderms.

#### Circulatory Systems

- **None**: diffusion suffices (sponges, cnidarians, flatworms, nematodes).
- **Open**: hemolymph bathes tissues in a hemocoel (arthropods, most molluscs).
- **Closed**: blood remains in vessels (annelids, cephalopod molluscs, nemerteans, vertebrates).

### Major Invertebrate Body Plans

| Phylum / group | Symmetry | Germ layers | Body cavity | Gut | Segmentation | Development |
| --- | --- | --- | --- | --- | --- | --- |
| Porifera | Asymmetric or radial | No true germ layers | None | Intracellular digestion; water canal system | No | N/A |
| Placozoa | None fixed | Two cell layers | None | None | No | N/A |
| Ctenophora | Biradial | Diploblastic | None (gastrovascular canals) | Gut with anal pores | No | N/A |
| Cnidaria | Radial / biradial | Diploblastic | None | Incomplete | No | N/A |
| Platyhelminthes | Bilateral | Triploblastic | Acoelomate | Incomplete (absent in some) | No | Spiralian |
| Nemertea | Bilateral | Triploblastic | Acoelomate (with rhynchocoel) | Complete | No | Spiralian |
| Rotifera | Bilateral | Triploblastic | Pseudocoelomate | Complete | No | Spiralian |
| Mollusca | Bilateral (often secondarily asymmetric) | Triploblastic | Reduced coelom + hemocoel | Complete | No (typically) | Spiralian (trochophore) |
| Annelida | Bilateral | Triploblastic | Coelomate | Complete | Yes | Spiralian (trochophore) |
| Nematoda | Bilateral | Triploblastic | Pseudocoelomate | Complete | No | Ecdysozoan |
| Arthropoda | Bilateral | Triploblastic | Hemocoel | Complete | Yes (tagmata) | Ecdysozoan |
| Echinodermata | Adult pentaradial; larva bilateral | Triploblastic | Coelomate | Complete or incomplete | No | Deuterostome |
| Hemichordata | Bilateral | Triploblastic | Coelomate | Complete | Partial (three body regions) | Deuterostome |
| Invertebrate Chordata (tunicates, lancelets) | Bilateral | Triploblastic | Coelomate | Complete | Yes in lancelets | Deuterostome |

#### Notes on Selected Plans

- **Porifera**: Water flows through pores (ostia) into a spongocoel or canal system and out through an osculum; **choanocytes** (collar cells) generate current and capture food, **pinacocytes** form the outer layer, and **archaeocytes** are totipotent amoeboid cells. Three canal organizations (asconoid, syconoid, leuconoid) increase surface area as size increases.
- **Cnidaria**: Two body forms occur: the sessile **polyp** and the free-swimming **medusa**. The gastrovascular cavity has a single opening, and **cnidocytes** (stinging cells) are characteristic. The middle layer is **mesoglea**.
- **Platyhelminthes**: Dorsoventrally flattened, with a branched gastrovascular cavity and protonephridia (flame cells) for osmoregulation. The flat shape solves the diffusion problem without a circulatory system.
- **Mollusca**: The generalized body plan has a muscular **foot**, a **visceral mass**, a **mantle** that secretes the shell, and a feeding **radula** (absent in bivalves). The coelom is reduced.
- **Annelida**: Segmentation lets earthworms and polychaetes use the coelom as a hydrostatic skeleton with independent segmental control.
- **Arthropoda**: Chitinous exoskeleton, jointed appendages, tagmata, and periodic molting. Growth requires ecdysis.
- **Echinodermata**: A **water vascular system** (a coelom-derived hydraulic network) powers tube feet used in locomotion and feeding. The adult has no head.

### Phylogenetic Context

The distribution of body-plan features across animals is interpreted using phylogenetic trees. Relationships at the base of the animal tree (whether sponges or ctenophores are the sister group to all other animals) and the position of some groups (for example, Xenacoelomorpha) are actively debated, so this diagram is a simplified summary.

```mermaid
flowchart TD
    M["Metazoa (animals)"] --> P["Porifera: asymmetric or radial, no true tissues"]
    M --> C["Ctenophora: biradial, diploblastic"]
    M --> PL["Placozoa: flattened, no fixed axes"]
    M --> CN["Cnidaria: radial or biradial, diploblastic"]
    M --> B["Bilateria: bilateral, triploblastic"]
    B --> X["Xenacoelomorpha (placement debated)"]
    B --> D["Deuterostomia"]
    B --> PR["Protostomia"]
    D --> E["Echinodermata: adult pentaradial"]
    D --> H["Hemichordata"]
    D --> CH["Chordata (incl. tunicates, lancelets)"]
    PR --> EC["Ecdysozoa"]
    PR --> SP["Spiralia (incl. Lophotrochozoa)"]
    EC --> N["Nematoda"]
    EC --> A["Arthropoda"]
    EC --> O["Tardigrada, Onychophora, Priapulida, others"]
    SP --> AN["Annelida"]
    SP --> MO["Mollusca"]
    SP --> PF["Platyhelminthes"]
    SP --> R["Rotifera, Nemertea, others"]
```

### Developmental Genetics of Body Plans

Body plans arise from conserved genetic toolkits deployed differently across lineages.

- **Hox genes** encode homeodomain transcription factors that specify regional identity along the anterior-posterior axis in Bilateria. In many bilaterians, Hox genes are arranged in clusters, and their order along the chromosome often correlates with their order of expression along the body axis (**colinearity**), though the clusters are broken up or reorganized in some lineages. Cnidarians have Hox-like and ParaHox-like genes, but their expression and function relative to the bilaterian axis are still under study. Sponges lack a canonical Hox cluster.
- **BMP/Chordin dorsal-ventral patterning**: In bilaterians, a gradient of BMP signaling (Dpp in *Drosophila*, BMP2/4 in vertebrates) opposed by an antagonist (Sog in flies, Chordin in vertebrates) patterns the dorsal-ventral axis. The BMP gradient is inverted relative to the body orientation between arthropods and vertebrates, which underlies the **dorsoventral inversion hypothesis** (a contested interpretation) [Inference].
- **Directive axis in anthozoan cnidarians**: In the sea anemone *Nematostella vectensis*, asymmetric BMP signaling establishes a secondary axis (the "directive axis") that makes the radially arranged body bilaterally symmetric internally. This indicates that bilateral-like patterning exists in non-bilaterian animals, which complicates the simple "radial versus bilateral" dichotomy.
- **Wnt/β-catenin signaling** specifies the oral pole in cnidarians and the posterior end in many bilaterians. Whether these correspond homologously is discussed in terms of the blastopore, but the homology is not settled [Inference].
- **Segment-polarity genes** (for example, *engrailed*, *hedgehog*, *wingless*) maintain segment boundaries in arthropods, and some are expressed in segmented patterns in annelids.

### Evolutionary Origins

- **Radial before bilateral?** Phylogenetic placement of cnidarians and ctenophores outside Bilateria suggests that radial or biradial forms preceded the bilateral body plan, but the polarity of this change is not certain, since a radial body plan could also have evolved secondarily from a bilateral ancestor [Inference].
- **Last common bilaterian ancestor ("Urbilaterian")**: Inferred (not observed) to have had bilateral symmetry, an anterior-posterior axis, a through gut, and triploblasty. The extent of its segmentation, coelom, and sensory organs is speculative [Speculation].
- **Competing hypotheses for the origin of Bilateria**: One hypothesis derives bilaterians from a planula-like, creeping ancestor (planuloid-acoeloid hypothesis); another from a gastrula-like ancestor (Haeckel's gastraea). Neither is conclusively established [Speculation].
- **Fossil record**: Soft-bodied Ediacaran fossils (about 571-539 million years ago) include forms with bilateral or glide-reflection symmetry (*Dickinsonia*) and radial or fractal-branched forms (*Charnia*). Many Ediacaran organisms have uncertain affinities to living animals. The Cambrian explosion (beginning about 539 million years ago) records the rapid appearance of most major bilaterian body plans in the fossil record, though molecular clocks suggest earlier divergences.

### Worked Classification Example

The following decision flow classifies an animal by body plan characters.

```mermaid
flowchart TD
    S["Observe adult animal"] --> T{"True tissues present?"}
    T -- "No" --> PO["Porifera (cellular grade)"]
    T -- "Yes" --> Y{"Symmetry"}
    Y -- "Radial or biradial" --> G1{"Third germ layer?"}
    G1 -- "No: mesoglea only" --> CT["Cnidaria or Ctenophora"]
    G1 -- "Yes, pentaradial adult" --> EH["Echinodermata"]
    Y -- "Bilateral" --> CV{"Body cavity"}
    CV -- "None, solid" --> AC["Acoelomate: Platyhelminthes, Nemertea"]
    CV -- "Pseudocoelom" --> PS["Nematoda, Rotifera"]
    CV -- "Coelom or hemocoel" --> SEG{"Segmented with jointed appendages?"}
    SEG -- "Yes" --> AR["Arthropoda"]
    SEG -- "Segmented, no jointed appendages" --> ANN["Annelida"]
    SEG -- "Unsegmented: foot, mantle, visceral mass" --> MOL["Mollusca"]
```

**Example**

Classify an earthworm and a planarian using the characters above.

| Character | Earthworm | Planarian |
| --- | --- | --- |
| Tissues | Present, organ-system grade | Present, organ grade |
| Symmetry | Bilateral | Bilateral |
| Germ layers | Triploblastic | Triploblastic |
| Body cavity | Coelom (schizocoelous) | None (acoelomate) |
| Gut | Complete | Incomplete |
| Segmentation | Yes | No |
| Circulation | Closed | None |
| Phylum | Annelida | Platyhelminthes |

Both are bilateral, triploblastic protostomes, but the presence of a coelom, a complete gut, segmentation, and a circulatory system separates the annelid from the flatworm. The planarian's flat shape (SA/V approximately $2/h$ for thickness $h$) allows diffusion to serve in place of a circulatory system.

### Common Misconceptions and Exceptions

- **"All animals are either radial or bilateral."** Sponges and *Trichoplax* are asymmetric, and many groups are biradial. Adult echinoderms are secondarily radial, and gastropods are secondarily asymmetric.
- **"Radial animals have no organ systems."** Diploblastic radial animals lack true organ systems but have tissues, nerve nets, muscles, and sensory structures. Echinoderms are radial *and* triploblastic with well-developed organ systems.
- **"The pseudocoelomate condition defines a natural group."** It is a grade shared by animals that are not each other's closest relatives.
- **"Protostome and deuterostome characters always co-occur."** Cleavage, blastopore fate, and coelom formation vary, with many exceptions inside both groups.
- **"Segmentation is the same in all segmented animals."** Annelid, arthropod, and chordate segmentation differ in development and anatomy, and common ancestry of segmentation remains debated.
- **"Bilateral animals always have a head."** Cephalization varies from highly developed (cephalopods, arthropods) to minimal or absent (bivalve molluscs, which lack a distinct head as adults).

**Key Points**

- A body plan combines symmetry, germ layers, body cavity type, developmental pattern, segmentation, and organ-system organization.
- Physical constraints (SA/V ratio and diffusion time, $t \approx x^2/2D$) strongly shape body forms, which is why animals are small, flat, or equipped with transport systems.
- Radial and biradial symmetry are typical of sessile and drifting animals; bilateral symmetry is associated with directional movement and cephalization.
- Diploblastic animals have two germ layers and no true mesoderm; triploblastic animals have three, enabling complex organ systems.
- Body cavities include acoelomate, pseudocoelomate, coelomate, and hemocoel conditions; each has different mechanical and physiological consequences.
- Protostomes (Ecdysozoa and Spiralia) and deuterostomes differ in typical embryonic development, but exceptions are frequent and molecular phylogeny is the primary basis for grouping.
- Segmentation, tagmatization, and specialized skeletons add to body plan diversity, particularly in annelids and arthropods.
- Conserved gene families (Hox, BMP/Chordin, Wnt, segment-polarity genes) underlie body plan formation, and their deployment differs among lineages. Interpretations of homology between distant groups remain debated.
- Phylogenetic relationships at the base of the animal tree are unresolved in some places, which affects hypotheses about the origin of bilateral symmetry.

**Conclusion**

Body plans and symmetry provide the primary organizing framework for invertebrate diversity. Symmetry, germ-layer number, body cavity type, developmental mode, and segmentation combine into a small set of characteristic architectures, and those architectures determine how an animal feeds, moves, exchanges gases, and responds to its environment. Understanding these features is necessary for interpreting the phylogeny, anatomy, physiology, and ecology of each invertebrate phylum.

**Related Topics**

- Phylum Porifera: cell types, canal systems, and filter feeding
- Phyla Cnidaria and Ctenophora: polyp-medusa life cycles and cnidocytes
- Platyhelminthes and parasitic flatworm life cycles
- Mollusca: shell, mantle, torsion, and class diversity
- Annelida: segmentation, setae, and class diversity
- Arthropoda: exoskeleton, molting, tagmata, and appendage evolution
- Nematoda and Ecdysozoa: cuticle and molting
- Echinodermata: water vascular system and pentaradial metamorphosis
- Larval forms and indirect development (trochophore, veliger, nauplius, pluteus)
- Hox genes and evolutionary developmental biology (evo-devo)
- Animal phylogeny: molecular systematics and the Cambrian explosion
- Respiratory, circulatory, and excretory adaptations in invertebrates