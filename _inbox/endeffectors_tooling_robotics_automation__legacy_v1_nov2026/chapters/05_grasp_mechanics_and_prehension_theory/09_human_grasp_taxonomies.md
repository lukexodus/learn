## Human Grasp Taxonomies


A human grasp taxonomy is a structured classification of the distinct ways the hand can hold objects. Taxonomies give researchers, hand designers, and planners a shared vocabulary, a way to count and compare grasp types, and a basis for deciding which postures an artificial hand needs to reproduce. This reference covers classification perspectives, the historical lineage of the main taxonomies, the structure of the GRASP taxonomy, empirical usage data, and how taxonomies feed end-effector design, grasp planning, and human-to-robot grasp mapping.

---

### Purpose and Scope

Taxonomies serve several functions in End-Effectors and Tooling:

- **Common terminology:** unambiguous names and definitions for hand configurations, so studies and designs can be compared.
- **Design requirements:** identifying the grasp types a robotic or prosthetic hand must support, and which can be omitted.
- **Planning priors:** narrowing the grasp search space by selecting a grasp class from object and task properties before computing contact points.
- **Recognition and transfer:** labeling observed human grasps (for example, in demonstrations) and mapping them to robot grasps.
- **Evaluation:** benchmarking a hand by the fraction of taxonomy grasps it can realize.

---

### What Counts as a Grasp

Definitions differ between taxonomies, so each one's scope matters:

- **Static versus dynamic.** The GRASP taxonomy considers only static, stable grasps performed by a single hand. Taxonomies of in-hand movement (manipulation) are separate frameworks. [cvtisr](https://ersearch2.cvtisr.sk/vufind/SummonRecord/FETCH-LOGICAL-c364t-950b30a3ad89f6ff9af36cdf91956a3a1cd843a09cdee030ce6136fb0e49e8a03?lng=en)
- **Prehensile versus non-prehensile.** Prehensile grasps constrain the object with the hand, while non-prehensile interactions (pushing, hooking without enclosure, supporting on a palm) rely on other mechanisms.
- **Grasp versus manipulation.** A grasp is a posture. Manipulation describes how the object moves relative to the hand, in the hand, or with the arm.
- **Hand configuration versus object-dependent grasp.** The same hand posture can be applied to objects of different size, so some taxonomies distinguish grasps by object geometry and others by hand configuration alone.

---

### Classification Perspectives

| Perspective | Organizing question | Typical descriptors | Representative work |
| --- | --- | --- | --- |
| Object-centric | What shape is the object? | Cylindrical, spherical, tip, hook | Schlesinger (1919) |
| Function-centric | What does the grasp need to do? | Power, precision | Napier (1956) |
| Task-centric | What task requirements and object geometry dictate the grasp? | Force, dexterity, slenderness | Cutkosky (1989) |
| Hand-centric | How is the hand configured and where are the opposing surfaces? | Opposition type, virtual fingers, thumb position | Iberall; Feix et al. |
| Motion-centric | How does the object move relative to the hand? | Contact, prehension, within-hand motion | Elliott and Connolly (1984); Bullock et al. |

---

### Historical Development

| Year | Contribution | Key idea |
| --- | --- | --- |
| 1919 | Schlesinger | Six prehensile types defined mainly by the object |
| 1956 | Napier | Power and precision grips, driven by task requirements |
| 1962 | Landsmeer | Power grip versus precision handling as a functional distinction |
| 1980 | Kamakura et al. | Static prehension patterns observed in normal hands (14 patterns, grouped into classes) |
| 1984 | Elliott and Connolly | Classification of manipulative (in-hand) movements |
| 1987 to 1997 | Iberall and colleagues | Opposition spaces and virtual fingers |
| 1989 | Cutkosky | Taxonomy built from machinist grasps, plus a grasp-choice expert system |
| 2009 to 2016 | Feix et al. | The GRASP taxonomy synthesizing prior taxonomies |
| 2011 to 2013 | Bullock et al. | Hand-centric, motion-centric manipulation classification and grasp frequency studies |

```mermaid
flowchart LR
    A["Object-centric: Schlesinger 1919"] --> D["Function-centric: Napier 1956"]
    D --> E["Task-centric: Cutkosky 1989"]
    D --> F["Hand-centric: opposition spaces, virtual fingers"]
    E --> G["GRASP taxonomy: Feix et al."]
    F --> G
    H["Motion-centric: Elliott and Connolly 1984"] --> I["Hand-centric manipulation classes: Bullock et al."]
    G --> J["Robot hand design, planning, recognition, prosthetics"]
    I --> J
```

---

### Major Taxonomies in Detail

#### Schlesinger: Object-Shaped Types

Schlesinger's early classification named six types (cylindrical, tip, hook, palmar, spherical, and lateral), mostly defined by the object being held. This links shapes to grasps (a sphere suggests a spherical grip, a cylinder a wrap), but it cannot explain why a person grasps the same object differently for different tasks. [yale](https://www.eng.yale.edu/grablab/pubs/Dollar_STAR14.pdf)

#### Napier: Power and Precision

Napier (1956) reorganized prehension by function. In a *power grip*, the object is clamped between partly flexed fingers and the palm, while a *precision grip* pinches the object between the finger pads and the opposing thumb. This split remains the top-level division of most later taxonomies. Napier also described a hook grip for carrying loads.

#### Kamakura: Static Prehension Patterns

Kamakura and colleagues (1980) documented static prehension patterns in normal hands and grouped them into classes such as power, intermediate, and precision grips. [Unverified] The exact grouping labels vary in secondary descriptions, so consult the original publication when precise class membership matters.

#### Cutkosky: Task and Geometry

Cutkosky studied the grasps used by machinists in small-batch manufacturing, constructed a grasp taxonomy from the study, and developed an expert system to clarify the factors behind human grasp choice. The resulting tree runs from power grasps on the left to precision grasps on the right, and is refined by task and object-geometry detail lower in the tree. Grasps are mapped against task-related quantities (such as power) and object-related quantities (such as slenderness). Related work by Cutkosky and Howe shows that object geometry and task requirements, together with hand capabilities and tactile sensing, combine to dictate grasp choice. [DocumentCode : +3](https://manuscript.isc.ac/Inventory/49/1227120.htm)

A recurring illustration is opening a jar lid. A powerful grip that uses the palm provides torque while the lid is tight, and as the lid loosens, dexterity becomes more important than torque and the hand switches to a lighter grip. Grasp choice therefore changes during a single task. [harvard](https://biorobotics.harvard.edu/pubs/1990/human%20grasp%20choice.pdf)

#### Opposition Spaces and Virtual Fingers

Iberall's framework describes grasps independently of hand anatomy:

- A **virtual finger** is a group of real fingers (or palm regions) that act together as one functional contact surface.
- An **opposition space** is the pair of opposing virtual fingers and the axis along which they apply force:

| Opposition type | Force axis relative to the palm | Typical use |
| --- | --- | --- |
| Palm opposition | Perpendicular to the palm | Power wraps |
| Pad opposition | Roughly parallel to the palm | Precision pinches |
| Side opposition | Transverse to the palm | Lateral (key) pinch |

Because the description is hand-independent, it is a natural bridge between human grasps and robot grippers with different kinematics.

#### The GRASP Taxonomy

The GRASP taxonomy synthesizes existing human grasp taxonomies into a single taxonomy and finds 33 distinct grasp types. Grasps are arranged by opposition type, virtual finger assignment, type (power, precision, or intermediate), and thumb position. Because of how the classification is built, the 33 types can be reduced to 17 more general grasps if only hand configuration is considered, without object shape or size. Another paper reports that the first 17 types of the 33 coincide with grasps in Cutkosky's taxonomy. [The GRASP Taxonomy of Human Grasp Types | IEEE Journals & Magazine | IEEE Xplore +3](https://ieeexplore.ieee.org/document/7243327)

(SVG diagram of the four classification criteria:)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 170" width="660" height="170" role="img">
<title>GRASP Taxonomy Classification Criteria (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">GRASP Taxonomy Classification Criteria (svg_diagram)</text>
<rect x="10" y="45" width="140" height="80" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<text x="80" y="70" text-anchor="middle" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Opposition type</text>
<text x="80" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">palm / pad / side</text>
<rect x="180" y="45" width="140" height="80" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<text x="250" y="70" text-anchor="middle" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Virtual fingers</text>
<text x="250" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">digits forming each VF</text>
<rect x="350" y="45" width="140" height="80" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<text x="420" y="70" text-anchor="middle" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Grasp type</text>
<text x="420" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">power / intermediate / precision</text>
<rect x="520" y="45" width="130" height="80" rx="8" fill="currentColor" fill-opacity="0.08" stroke="currentColor" stroke-width="1.5" />
<text x="585" y="70" text-anchor="middle" font-size="13" font-weight="bold" font-family="sans-serif" fill="currentColor">Thumb position</text>
<text x="585" y="92" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">abducted / adducted</text>
<line x1="150" y1="85" x2="178" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="320" y1="85" x2="348" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="490" y1="85" x2="518" y2="85" stroke="currentColor" stroke-width="1.5" marker-end="url(#ar)" />
<text x="330" y="150" text-anchor="middle" font-size="11" font-family="sans-serif" fill="currentColor">Each grasp type is a combination of these four criteria</text>
</svg>

**Representative entries.** The table lists a subset of GRASP taxonomy grasps using the commonly cited layout. [Unverified] Treat the labels as a teaching summary and check the original publication for the full 33-entry layout and exact classifications.

| Grasp | Type | Opposition | Thumb |
| --- | --- | --- | --- |
| Large Diameter | Power | Palm | Abducted |
| Small Diameter | Power | Palm | Abducted |
| Adducted Thumb | Power | Palm | Adducted |
| Power Sphere | Power | Palm | Abducted |
| Lateral | Intermediate | Side | Adducted |
| Prismatic 2 Finger | Precision | Pad | Abducted |
| Tripod | Precision | Pad | Abducted |
| Tip Pinch | Precision | Pad | Abducted |

#### Manipulation-Oriented Taxonomies

Static grasp taxonomies do not describe motion inside the hand. Two lines of work address it:

- **Elliott and Connolly (1984)** classified manipulative hand movements, grouping them into simple synergies, reciprocal synergies, and sequential patterns.
- **Bullock and colleagues** proposed a hand-centric, motion-centric classification. It differentiates tasks by object contact, prehension, and the nature of object motion relative to the hand frame, and sub-classifies within-hand manipulation by the principal axis of object rotation or translation. It is intended as a common framework for dexterous manipulation across the human and robotic domains and for applications in robot hand analysis and engineering design. [yale](https://www.eng.yale.edu/grablab/pubs/Bullock_ICORR2011.pdf)[isc](https://manuscript.isc.ac/Inventory/49/40916.htm)

---

### Empirical Usage Data

Taxonomies list possible grasps, and usage studies show which ones matter in practice.

- In a head-camera study of four subjects (two housekeepers and two machinists, 7.45 hours of video each), housekeepers used just five grasps for 80 percent of the study duration, while machinists used 10. An earlier conference study of one maid and one machinist reported a similar result, with six and nine grasps covering nearly 80 percent of the time. [isc](https://manuscript.isc.ac/Inventory/49/742398.htm)[wf](https://conference.wf.pub/article:159_wfid%3AconferenceWFHYXW497716)
- An object-focused analysis found that 92 percent of grasped objects had a mass of 500 g or less, and 96 percent of grasp locations were 7 cm or less in width. These figures suggest modest payload and aperture targets for many everyday-manipulation hands. [isc](https://manuscript.isc.ac/Inventory/49/23447.htm)
- The same analysis suggests that grasping an object along its smallest axis could be a reliable default behavior for grasp planners. [yale](https://www.eng.yale.edu/grablab/pubs/Feix_TOH2014_1.pdf)

These samples are small and come from specific occupations, so the numbers should be treated as design guidance and not universal constants.

---

### Using Taxonomies in End-Effector Design and Planning

**Hand design requirements.** A designer can choose the grasp types a hand must realize, covering the most frequent ones first. The usage data above imply that a small set of well-chosen grasps covers most of the time in those tasks, though rarely used grasps can still be critical for specific jobs.

**Human-to-robot grasp mapping.** Opposition type and virtual-finger assignment let a human grasp be translated into a robot grasp with different kinematics by matching function (which surfaces oppose, with what force axis) instead of joint angles.

| End-effector | Realizable taxonomy classes (illustrative) | Limits |
| --- | --- | --- |
| Parallel-jaw gripper | Two-finger pad pinches, tip pinches, lateral-style grasps | No wrap or palm opposition |
| Three-finger adaptive gripper | Wraps, sphere and disk grasps, tripod-style pinches | Limited thumb abduction and in-hand dexterity |
| Anthropomorphic hand | Most taxonomy classes | Cost, control complexity, fragility |
| Soft or underactuated hand | Adaptive wraps and enveloping power grasps | Limited precision positioning |

**Grasp planning priors.** A planner can first pick a taxonomy class from task and object properties (for example, power for a heavy tool, pinch for a small part), and then optimize contact placement within that class. Grasp quality metrics then rank candidates within the chosen class.

**Recognition and demonstration.** Taxonomy labels provide the output classes for vision-based or glove-based grasp classifiers used in programming by demonstration and in analyzing human behavior.

**Prosthetics.** Taxonomies inform which preset grip patterns a prosthetic hand should offer and how a user or controller switches between them. [Inference] Preset sets in commercial devices are usually far smaller than 33 grasps, reflecting control and cost constraints.

---

### Worked Example: Encoding a Taxonomy for Grasp Selection

**Example:** Encode a small taxonomy subset as data, measure the distance between grasps, and rank feasible grasps for different end-effectors from a task's force and dexterity demands.

The distance between two grasps counts differing taxonomy axes:

$$d(a,b) = \sum_{k=1}^{4} \mathbb{1}\left[a_k \ne b_k\right]$$

For selection, each grasp type has a power index $\pi$ (power 1.0, intermediate 0.5, precision 0.0), and the task has a relative force demand $\rho = F/(F+D)$ for force need $F$ and dexterity need $D$. The score is

$$s(g) = 1 - \lvert \pi(g) - \rho \rvert$$

The scoring is an illustrative design heuristic and is not part of any published taxonomy. The gripper capability sets are likewise illustrative assumptions.

**Code:**

```python
from dataclasses import dataclass

POWER_INDEX = {"power": 1.0, "intermediate": 0.5, "precision": 0.0}

@dataclass(frozen=True)
class Grasp:
    name: str
    gtype: str        # power | intermediate | precision
    opposition: str   # palm | pad | side
    thumb: str        # abducted | adducted
    vf2_fingers: int  # fingers forming the second virtual finger (simplified)

# Simplified, illustrative encoding (verify exact labels against the original taxonomy)
CATALOG = [
    Grasp("Large Diameter",     "power",        "palm", "abducted", 4),
    Grasp("Small Diameter",     "power",        "palm", "abducted", 4),
    Grasp("Adducted Thumb",     "power",        "palm", "adducted", 4),
    Grasp("Power Sphere",       "power",        "palm", "abducted", 4),
    Grasp("Lateral",            "intermediate", "side", "adducted", 1),
    Grasp("Prismatic 2 Finger", "precision",    "pad",  "abducted", 2),
    Grasp("Tripod",             "precision",    "pad",  "abducted", 2),
    Grasp("Tip Pinch",          "precision",    "pad",  "abducted", 1),
]
BY_NAME = {g.name: g for g in CATALOG}

def distance(a: Grasp, b: Grasp) -> int:
    """Number of differing taxonomy axes (0 to 4)."""
    return sum([a.gtype != b.gtype, a.opposition != b.opposition,
                a.thumb != b.thumb, a.vf2_fingers != b.vf2_fingers])

GRIPPERS = {  # which catalog entries a gripper can realize (illustrative assumptions)
    "parallel-jaw":      {"Prismatic 2 Finger", "Tip Pinch", "Lateral"},
    "3-finger adaptive": {"Large Diameter", "Small Diameter", "Power Sphere",
                          "Tripod", "Prismatic 2 Finger"},
    "anthropomorphic":   {g.name for g in CATALOG},
}

def recommend(force_need: float, dexterity_need: float, gripper: str):
    target = force_need / max(force_need + dexterity_need, 1e-9)
    feasible = [BY_NAME[n] for n in GRIPPERS[gripper]]
    return sorted(((1 - abs(POWER_INDEX[g.gtype] - target), g.name) for g in feasible),
                  reverse=True)

for a, b in [("Large Diameter", "Small Diameter"), ("Large Diameter", "Tripod"),
             ("Tripod", "Tip Pinch"), ("Lateral", "Tripod")]:
    print(f"distance({a}, {b}) = {distance(BY_NAME[a], BY_NAME[b])}")

tasks = {"hammering (force 0.9, dexterity 0.1)": (0.9, 0.1),
         "pen writing (force 0.1, dexterity 0.9)": (0.1, 0.9),
         "turning a key (force 0.5, dexterity 0.5)": (0.5, 0.5)}
for tname, (f, d) in tasks.items():
    for grip in ["parallel-jaw", "anthropomorphic"]:
        top = recommend(f, d, grip)[:2]
        print(f"{tname:42s} {grip:16s} -> " + ", ".join(f"{n} ({s:.2f})" for s, n in top))
```

**Output:**

```text
distance(Large Diameter, Small Diameter) = 0
distance(Large Diameter, Tripod) = 3
distance(Tripod, Tip Pinch) = 1
distance(Lateral, Tripod) = 4

hammering (force 0.9, dexterity 0.1)       parallel-jaw     -> Lateral (0.60), Tip Pinch (0.10)
hammering (force 0.9, dexterity 0.1)       anthropomorphic  -> Small Diameter (0.90), Power Sphere (0.90)
pen writing (force 0.1, dexterity 0.9)     parallel-jaw     -> Tip Pinch (0.90), Prismatic 2 Finger (0.90)
pen writing (force 0.1, dexterity 0.9)     anthropomorphic  -> Tripod (0.90), Tip Pinch (0.90)
turning a key (force 0.5, dexterity 0.5)   parallel-jaw     -> Lateral (1.00), Tip Pinch (0.50)
turning a key (force 0.5, dexterity 0.5)   anthropomorphic  -> Lateral (1.00), Tripod (0.50)
```

Tie ordering between equal scores depends on set iteration order and may vary between runs.

**Interpretation:**

1. **Distance of zero between Large Diameter and Small Diameter.** The four axes in this encoding do not separate grasps that differ mainly by object size. This matches the idea that a smaller set of general hand configurations remains when object shape and size are ignored, and means size must be handled by an additional feature (for example, aperture) in a real planner.
2. **Hammering with a parallel-jaw gripper** yields a best score of only 0.60 because the gripper's feasible set contains no power grasps. A low top score is a useful signal that the end-effector is a poor match for the task.
3. **Pen writing** favors precision grasps for both end-effectors, as expected.
4. **Turning a key** selects the intermediate lateral grasp for both, illustrating the role of the intermediate category between the extremes.

---

### Comparing Taxonomies

| Taxonomy | Strengths | Weaknesses |
| --- | --- | --- |
| Schlesinger | Simple, object-linked | Ignores task and force requirements |
| Napier | Intuitive top-level split | Coarse, few categories |
| Cutkosky | Grounded in observed manufacturing tasks, links task and geometry | Occupation-specific origin |
| Opposition spaces | Hand-independent, supports robot mapping | Abstract, needs mapping rules per hand |
| GRASP taxonomy | Broad synthesis with explicit axes | Static grasps only |
| Manipulation classifications | Cover in-hand motion | Less direct for posture selection |

---

### Limitations and Pitfalls

- **Discrete bins versus a continuum.** Human grasps vary continuously, and assigning one label to a posture loses information, especially for hybrid power/precision grasps.
- **Object-size dependence.** Hand configuration alone does not capture aperture or object geometry, so taxonomies need geometric parameters for planning.
- **Static scope.** Most grasp taxonomies describe held postures, not transitions, regrasping, or in-hand motion.
- **Sampling bias.** Taxonomies and frequency studies come from particular populations, tasks, and environments, so frequency percentages may not transfer to other domains.
- **Direct transfer to robots.** A human grasp type cannot be copied onto a gripper with different kinematics. Mapping needs functional equivalence, such as the opposition type and virtual finger assignment, plus force-closure verification on the actual hand.
- **Label ambiguity.** Different papers may name or group the same posture differently, so cite the taxonomy and version in use.

---

**Key Points**

- Taxonomies classify grasps by object shape, function, task, hand configuration, or motion, and each perspective answers a different design question.
- The power versus precision split (Napier) is the common top-level division, usually extended with an intermediate class.
- The GRASP taxonomy organizes 33 static one-handed grasp types by opposition type, virtual finger assignment, grasp type, and thumb position, and reduces to 17 general grasps when object shape and size are ignored.
- Cutkosky's work links grasp choice to task requirements and object geometry, and grasp choice can change within a single task.
- Opposition spaces and virtual fingers provide a hand-independent description useful for mapping human grasps to robot end-effectors.
- Usage studies indicate that a handful of grasp types account for most hand-use time in the studied tasks, and that most grasped objects are light and narrow, which informs payload and aperture requirements.
- A taxonomy is a prior for planning, not a replacement for contact-level analysis, so selected grasps still need force-closure and quality checks.

**Related Topics**

- Power grasps and precision grasps
- Grasp quality metrics
- Opposition spaces and virtual finger theory
- In-hand manipulation taxonomies and within-hand motion
- Human-to-robot grasp mapping and retargeting
- Grasp recognition from vision and instrumented gloves
- Prosthetic hand grip patterns and control
- Underactuated hand design and postural synergies
- Task-oriented grasp planning
- Hand design requirements from human usage statistics