## Disinformation, Misinformation, and Malinformation: Definitional Precision and the DIMM Taxonomy

### Conceptual Foundation

Recall that platform transparency infrastructure (the CrowdTangle-to-Meta-Content-Library transition and the DSA Article 40 regulatory framework) determines what empirical data is available to study information disorders, and that recommendation-system architecture and structural virality determine how such content propagates once present. This item establishes the **definitional layer** that must precede any of that empirical or technical analysis: a piece of information's classification as disinformation, misinformation, or malinformation is analytically prior to questions of *how* it spreads, and conflating these categories — a common failure in both popular discourse and some policy documents — produces measurably poor analytical and policy outcomes, because the correct intervention differs substantially depending on which category a given piece of content falls into.

### Origin and Formal Definitions

The tripartite framework addressed in this item — often abbreviated **DIMM** (Disinformation, Misinformation, Malinformation) in the literature, though the acronym itself is used inconsistently across sources — was substantially formalized in the widely cited 2017 Council of Europe report by Claire Wardle and Hossein Derakhshan, *Information Disorder: Toward an Interdisciplinary Framework for Research and Policy Making*. Wardle and Derakhshan's central contribution was establishing that information disorder should be analyzed along **two orthogonal dimensions** rather than a single "true/false" axis: (1) the **veracity** of the information (is it false, or accurate but harmful), and (2) the **intent** of the person or actor creating or spreading it (is there deliberate intent to cause harm, or not).

**Misinformation**, defined precisely: false information that is spread without intent to cause harm — the person sharing it believes it to be true, or is unaware of its inaccuracy. The defining feature is the *absence* of deliberate deceptive intent at the point of sharing, even though the information itself is factually incorrect. A person forwarding a false health claim to family members because they genuinely believe it is accurate and want to help is engaged in misinformation, regardless of the claim's actual falsity or potential harm.

**Disinformation**, defined precisely: false information that is deliberately created or spread with the intent to deceive or cause harm. The defining feature is *deliberate intent* combined with *factual falsity* — both conditions must hold. This is the category most directly relevant to state-sponsored and coordinated influence operations, because it requires an identifiable originating actor with deceptive intent, as distinct from organic, good-faith (if mistaken) sharing.

**Malinformation**, defined precisely: information that is based on reality but is used, shared, or framed with intent to cause harm — often by moving information that was originally private into the public domain, or by deliberately distorting context, timing, or framing around genuinely accurate facts. Examples include deliberately leaked private communications intended to damage a target, or the deliberate resurfacing of an old, factually accurate but context-strippped photograph or statement timed to cause maximal reputational or political harm. The defining feature distinguishing malinformation from disinformation is that **the underlying factual content is true**; the harm derives entirely from intent, context manipulation, or inappropriate disclosure, not from fabrication.

### The Two-Dimensional Framework, Formalized

Wardle and Derakhshan's framework is most precisely represented as a 2×2 matrix along the veracity and intent axes, which clarifies why a strictly binary true/false classification scheme is analytically insufficient for policy or platform-moderation purposes:

|  | Intent to harm: absent | Intent to harm: present |
| --- | --- | --- |
| **Information is false** | Misinformation | Disinformation |
| **Information is true** | (Ordinary true information; not a disorder category) | Malinformation |

[Inference] This matrix structure makes explicit a point frequently lost in popular usage: the term "misinformation" is very often used loosely by media and commentators to cover what should more precisely be termed disinformation (implying deliberate intent) or vice versa, and this imprecision has direct downstream consequences for policy design, since — as elaborated below — interventions targeting deliberate bad-faith actors (disinformation) are structurally different from interventions targeting good-faith but mistaken sharers (misinformation), and neither is well-matched to malinformation, which requires no correction of factual content at all.

### Why the Distinction Matters: Divergent Intervention Logic

This is the analytically load-bearing payload of the definitional framework, and it connects directly to material established elsewhere in this chapter. Recall that engagement-optimized ranking amplifies emotionally intense and divisive content regardless of its truth value, and that information-cascade theory explains how individuals rationally (if sometimes mistakenly) imitate prior visible sharing behavior. These propagation mechanisms operate largely **independent of which DIMM category a piece of content falls into** — a false claim spread with hostile intent (disinformation) and the same false claim spread by a well-meaning relative (misinformation) can propagate through structurally identical cascade and ranking dynamics. But the correct *intervention* diverges sharply by category:

**For misinformation**: because the sharer lacks deceptive intent, correction-oriented interventions — fact-checking labels, accuracy-nudge interventions (behavioral-science research, notably work by Gordon Pennycook and David Rand, has found that simply prompting users to consider accuracy before sharing measurably reduces misinformation-sharing intent, since much sharing in this category results from inattention to accuracy rather than deliberate indifference to it), and media-literacy education are structurally well-matched, because they address the actual causal mechanism (mistaken belief, inattention) rather than an adversarial one.

**For disinformation**: because the originating actor has deliberate harmful intent, correction-oriented interventions targeting individual pieces of content are necessary but insufficient, since a motivated adversarial actor will simply generate replacement content once a given piece is corrected or removed — recall the cross-platform migration dynamic established in the platform-affordances item, where content restricted in one regime shifts to a lower-friction regime rather than disappearing. Disinformation-focused intervention accordingly requires **source- and network-level analysis** (identifying and disrupting the originating actor or coordinated network, the domain covered under coordinated inauthentic behavior) rather than purely content-level correction.

**For malinformation**: because the underlying factual content is true, standard fact-checking is structurally inapplicable — there is no false claim to correct. [Inference] This is a frequently under-appreciated point: platform content-moderation systems built primarily around fact-checking and accuracy-verification pipelines are poorly matched to malinformation by design, since such systems are built to answer "is this true or false," and malinformation's harm is orthogonal to that question entirely. Appropriate intervention instead concerns context restoration (providing the missing context that reframes the technically true information accurately), platform policies on non-consensual disclosure of private information, and, for the leaked-communication subtype, distinct legal and platform frameworks governing privacy violation rather than falsity.

### A Precision Note: The Intent-Verification Problem

[Inference] It is important to flag a genuine methodological difficulty rather than presenting the DIMM taxonomy as cleanly and easily operationalized in practice: **intent is frequently unobservable from content alone.** Unlike veracity, which can in principle be externally verified against evidence, an originating actor's subjective intent to deceive is a mental state that must typically be inferred from indirect evidence — patterns of coordinated behavior, prior actor history, funding linkages, or the actor's own subsequent statements — rather than directly observed. This creates a genuine classification difficulty at the boundary between misinformation and disinformation that does not have a clean technical solution: the same piece of false content, discovered on a platform, cannot always be confidently classified into one category or the other based on the content itself, and researchers and platforms frequently resort to network-level and behavioral signals (recall coordinated inauthentic behavior's definitional reliance on masked coordination, itself a proxy for inferred intent) as an operationalizable substitute for directly unobservable individual intent.

**Secondary-sharer intent complicates the picture further.** [Inference] A single piece of disinformation, once released by its originating disinforming actor, is very frequently subsequently shared by large numbers of secondary sharers who are themselves engaged in misinformation (they believe the false claim and share it without deceptive intent), even though the content's origin was disinformation. This means DIMM classification is more precisely a property of a specific *sharing act* by a specific actor with a specific intent state, not solely an immutable property of the content itself — the same false claim can simultaneously be disinformation (as created and initially spread by its originator) and misinformation (as subsequently shared by a downstream, unwitting audience member), a distinction with direct consequences for who should be the target of any given intervention.

### Diagram: DIMM Classification and Divergent Intervention Pathways

```mermaid
flowchart TD
    A["Piece of information encountered"] --> B{"Is the information false?"}
    B -->|Yes| C{"Was it created/shared with intent to harm?"}
    B -->|No, information is true| D{"Is it used/framed with intent to harm?"}

    C -->|No intent to harm| E["Misinformation"]
    C -->|Intent to harm present| F["Disinformation"]
    D -->|No harmful intent| G["Ordinary true information, not a disorder category"]
    D -->|Harmful intent present| H["Malinformation"]

    E --> E1["Intervention: fact-checking, accuracy-nudge prompts, media literacy"]
    F --> F1["Intervention: source/network-level disruption, coordinated inauthentic behavior detection"]
    H --> H1["Intervention: context restoration, privacy/disclosure policy, not fact-checking"]

    F -.subsequent downstream sharing by unwitting audience.-> E
```

### Documented Cases

- **COVID-19 vaccine misinformation versus disinformation**: extensively studied case illustrating the category distinction directly — the same false claims about vaccine safety circulated simultaneously through good-faith sharing by concerned but mistaken individuals (misinformation) and through documented coordinated influence-operation content from state-linked and other actors with identifiable strategic intent (disinformation), with platform and public-health responses needing to differentiate the two for effective intervention design.
- **The "Hunter Biden laptop" story (2020)**: frequently cited in media-literacy and platform-policy literature as an illustrative (and contested) case at the disinformation/malinformation boundary — analysis has focused on whether specific elements constituted the deliberate release of technically authentic material with harm-intent framing (malinformation) as distinct from fabricated content (disinformation), illustrating the practical difficulty of clean real-time classification during an active news cycle.
- **Wardle and Derakhshan's own framework rollout (2017 Council of Europe report)**: itself a documented case of definitional standardization efforts subsequently being only partially adopted — the report's own terminology has been inconsistently applied across the EU's own subsequent policy documents (some of which use "disinformation" as an umbrella term covering what Wardle and Derakhshan would classify separately), illustrating that formal taxonomic precision, once published, does not automatically propagate into consistent downstream policy usage.

### Practical Application

**Example.** A platform trust-and-safety team or a public-diplomacy strategic-communication unit encountering a rapidly spreading false claim about a foreign government's policy should resist the impulse to apply a single, undifferentiated "this is disinformation" label and instead attempt provisional classification using the available behavioral signals: if the spread pattern shows coordinated, near-simultaneous posting from previously dormant or newly created accounts (a coordinated-inauthentic-behavior signature), disinformation-style network-level intervention is warranted. If the spread pattern instead shows organic, staggered sharing concentrated within homophilous clusters (recall the homophily and community-detection material), with no identifiable coordinated origin, treating the bulk of the propagation as misinformation and deploying correction-oriented and accuracy-nudge interventions is the better-matched response — even if the claim's ultimate origin, upstream, was a deliberate disinformation operation, since the operative population for most of the observed cascade may consist of unwitting secondary sharers rather than the original disinforming actor.

### **Key Points**

- The DIMM taxonomy (Wardle and Derakhshan, 2017) classifies information disorder along two orthogonal axes — veracity (true/false) and intent (harmful/non-harmful) — rather than a single true/false axis, yielding three distinct disorder categories: misinformation (false, no harmful intent), disinformation (false, harmful intent), and malinformation (true, harmful intent/framing).
- The categories require structurally different interventions: misinformation responds to correction and accuracy-nudge interventions; disinformation requires source- and network-level disruption because content-level correction alone does not deter a motivated adversarial originator; malinformation is largely immune to fact-checking since the underlying content is factually true, requiring context-restoration and privacy-policy responses instead.
- Intent is frequently unobservable directly from content alone, creating a genuine classification difficulty at the misinformation/disinformation boundary that researchers and platforms address using indirect behavioral and network signals rather than a clean technical test.
- A single piece of content can simultaneously be disinformation at its point of origin and misinformation at the point of downstream, unwitting secondary sharing, meaning DIMM classification is more precisely a property of a specific sharing act by a specific actor than an immutable property of the content itself.
- Despite formal definitional standardization since 2017, terminology remains inconsistently applied across subsequent policy documents, with "disinformation" frequently used as an imprecise umbrella term in practice.

### **Related Topics**

- Coordinated inauthentic behavior: detection methodology and its role in operationalizing unobservable intent
- Network effects and information cascades: structural virality and narrative spread
- Accuracy-nudge and inoculation-theory interventions in misinformation correction
- The attention economy: how engagement-optimized ranking rewards emotional and divisive content, independent of DIMM category
- State-sponsored influence operations and the documented-case evidentiary standard for disinformation attribution