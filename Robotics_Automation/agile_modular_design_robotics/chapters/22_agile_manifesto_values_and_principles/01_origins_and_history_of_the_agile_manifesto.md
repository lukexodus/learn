## Origins and History of the Agile Manifesto


### Overview

The Agile Manifesto is a foundational document authored in February 2001 by a group of seventeen software practitioners who gathered to discuss lightweight alternatives to the heavyweight, plan-driven software development methodologies dominant at the time. While this curriculum's broader context concerns Agile & Modular Design in robotics, understanding the Manifesto's actual historical origin in software engineering is necessary to correctly apply its principles and values when they are subsequently adapted to hardware and robotic system development contexts.

### The Pre-Agile Landscape

**Key Points**

- Through the 1980s and 1990s, large software projects commonly followed heavyweight, sequential process models — most notably the Waterfall model — characterized by extensive upfront requirements documentation, rigid phase gates (requirements → design → implementation → testing → deployment), and formal change-control processes.
- These methodologies were often criticized by practitioners for poor responsiveness to changing requirements, long feedback cycles between writing code and learning whether it met actual user needs, and significant overhead spent on process documentation relative to working software output.
- Throughout the 1990s, several individual "lightweight" methodologies emerged independently as reactions to this heavyweight paradigm, including Scrum, Extreme Programming (XP), Feature-Driven Development, Adaptive Software Development, Crystal, and Dynamic Systems Development Method (DSDM) — each addressing similar frustrations but without a shared unifying vocabulary or set of values across the different methodology communities.

### The Snowbird Meeting

#### Event Details

**[Inference]** The meeting is consistently reported in secondary and primary retrospective accounts as having taken place in February 2001 at a ski resort in Snowbird, Utah, where seventeen practitioners representing different lightweight methodology communities convened specifically to find common ground between their respective approaches. Exact procedural details of the multi-day discussion are drawn from participant recollections written after the fact rather than a formal contemporaneous transcript, so specific anecdotal details from various retrospective accounts should be treated with appropriate caution regarding precision.

#### Attendees and Represented Methodologies

The seventeen signatories represented a range of existing lightweight methodology communities rather than attending as a single unified group:

| Represented Approach | Notable Association |
| --- | --- |
| Extreme Programming (XP) | Kent Beck, Ward Cunningham, Ron Jeffries |
| Scrum | Ken Schwaber, Jeff Sutherland |
| Feature-Driven Development | Jon Kern |
| Adaptive Software Development | Jim Highsmith |
| Crystal methodologies | Alistair Cockburn |
| Dynamic Systems Development Method | Arie van Bennekum |
| Pragmatic Programming | Andrew Hunt, Dave Thomas |

**[Unverified]** This table reflects commonly cited associations between individuals and methodologies in retrospective accounts of the meeting; the full list of seventeen signatories and their precise methodology affiliations should be verified against the Agile Alliance's own historical documentation for authoritative accuracy, since secondary summaries occasionally vary in detail.

### The Resulting Document: Structure and Content

#### The Four Core Values

The Manifesto for Agile Software Development consists of four value statements, each expressing a preference rather than an absolute exclusion:

$$\text{Individuals and interactions} > \text{processes and tools}$$



$$\text{Working software} > \text{comprehensive documentation}$$



$$\text{Customer collaboration} > \text{contract negotiation}$$



$$\text{Responding to change} > \text{following a plan}$$

**Key Points**

- Each value statement explicitly frames the relationship as "while there is value in the items on the right, we value the items on the left more" — a deliberately non-absolute framing establishing a relative prioritization rather than a wholesale rejection of the right-hand items.
- This framing distinguishes the Manifesto from a prescriptive methodology; it does not itself define specific practices, ceremonies, or roles (unlike Scrum or XP individually), but instead articulates a shared value system underlying the various lightweight methodologies its authors already practiced.

#### The Twelve Supporting Principles

Beyond the four values, the Manifesto is accompanied by twelve principles elaborating on how the values translate into practice, covering themes including: prioritizing early and continuous delivery of valuable software, welcoming changing requirements even late in development, frequent delivery of working software (with a preference for shorter timescales), close daily cooperation between business people and developers, building projects around motivated individuals, face-to-face conversation as the most effective communication method, working software as the primary measure of progress, sustainable development pace, continuous attention to technical excellence and good design, simplicity as an essential practice, self-organizing teams as the source of the best architectures and designs, and regular team reflection on how to become more effective.

### Historical Context and Motivation for a Unified Document

**Key Points**

- A commonly cited motivation for the meeting was the recognition among these separate methodology communities that despite differing terminology and specific practices, they shared substantially overlapping underlying values and beliefs about software development — leading to the goal of producing a shared, methodology-agnostic articulation of those values rather than promoting any single one of the existing named methodologies over the others.
- The choice of the term "Agile" itself, adopted during this meeting, was intended to capture the shared emphasis on adaptability and responsiveness to change common across the represented approaches, distinguishing this shared value set from the term "lightweight," which some participants reportedly felt undersold the rigor and discipline actually involved in these methodologies. **[Unverified]** — the specific reasoning behind the "Agile" naming choice, as opposed to alternative terms considered, is recounted in various participant interviews and articles after the fact, and should be treated as historical recollection rather than a documented contemporaneous record.

### Timeline Summary

```mermaid
timeline
    title Origins of the Agile Manifesto
    1990s : Multiple independent lightweight methodologies emerge (Scrum, XP, Crystal, DSDM, FDD, ASD)
    Feb 2001 : Seventeen practitioners meet at Snowbird, Utah
    Feb 2001 : Four values and twelve principles drafted and agreed upon
    2001 onward : Agile Alliance formed to promote and steward the Manifesto
    2000s-2010s : Agile principles adapted and extended beyond software (project management, hardware, organizational design)
```

### From Software to Broader Adoption

**Key Points**

- Although authored specifically in the context of software development, the underlying values — prioritizing working results over exhaustive upfront documentation, embracing iterative feedback, and favoring adaptive planning over rigid long-range plans — proved generalizable enough that subsequent decades saw adaptation of Agile thinking into other domains, including project management broadly, organizational design, and, relevant to this curriculum, hardware and robotic system development.
- **[Inference]** The adaptation of Agile values to hardware/robotics contexts (the subject of subsequent chapters) is not a direct, unmodified transplant of the original software-specific principles, since several of the twelve principles explicitly reference software-specific concepts (e.g., "working software" as the primary measure of progress) that require reinterpretation when applied to physical hardware, where iteration cycles, manufacturing lead times, and physical prototyping costs differ substantially from software's comparatively low-cost, rapid iteration cycle. This reinterpretation is a recurring theme addressed later in this curriculum's treatment of Agile & Modular Design in robotics specifically.

### Governance and Ongoing Stewardship

- Following the 2001 meeting, the Agile Alliance was established as a non-profit organization to support and promote the Agile Manifesto's values and principles, providing an organizational home for ongoing community discussion, conferences, and resources related to Agile practice, separate from any single one of the originally represented methodology communities.
- The Manifesto document itself has remained unchanged since its original 2001 publication, with subsequent evolution occurring instead in the surrounding body of practices, frameworks, and interpretations built upon it (e.g., the continued evolution of Scrum, the emergence of Scaled Agile frameworks, and later adaptation into non-software domains) rather than through revision of the founding document.

### Illustration: Convergence of Methodologies into the Agile Manifesto (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Convergence at Snowbird, 2001 (svg_diagram)</text>
<rect x="20" y="50" width="110" height="35" fill="lightblue" stroke="black" />
<text x="75" y="72" text-anchor="middle" font-size="9">Extreme Programming</text>
<rect x="20" y="100" width="110" height="35" fill="lightblue" stroke="black" />
<text x="75" y="122" text-anchor="middle" font-size="9">Scrum</text>
<rect x="20" y="150" width="110" height="35" fill="lightblue" stroke="black" />
<text x="75" y="172" text-anchor="middle" font-size="9">Crystal</text>
<rect x="20" y="200" width="110" height="35" fill="lightblue" stroke="black" />
<text x="75" y="222" text-anchor="middle" font-size="9">DSDM</text>
<rect x="20" y="250" width="110" height="35" fill="lightblue" stroke="black" />
<text x="75" y="272" text-anchor="middle" font-size="9">FDD / ASD</text>
<line x1="130" y1="67" x2="280" y2="150" stroke="gray" stroke-width="1.5" />
<line x1="130" y1="117" x2="280" y2="150" stroke="gray" stroke-width="1.5" />
<line x1="130" y1="167" x2="280" y2="150" stroke="gray" stroke-width="1.5" />
<line x1="130" y1="217" x2="280" y2="150" stroke="gray" stroke-width="1.5" />
<line x1="130" y1="267" x2="280" y2="150" stroke="gray" stroke-width="1.5" />
<rect x="280" y="110" width="140" height="80" fill="gold" stroke="black" stroke-width="2" />
<text x="350" y="140" text-anchor="middle" font-size="10" font-weight="bold">Snowbird, 2001</text>
<text x="350" y="158" text-anchor="middle" font-size="9">17 practitioners</text>
<text x="350" y="174" text-anchor="middle" font-size="9">draft shared values</text>
<line x1="420" y1="150" x2="540" y2="150" stroke="black" stroke-width="2" />
<rect x="540" y="110" width="140" height="80" fill="lightgreen" stroke="black" stroke-width="2" />
<text x="610" y="140" text-anchor="middle" font-size="10" font-weight="bold">Agile Manifesto</text>
<text x="610" y="158" text-anchor="middle" font-size="9">4 Values</text>
<text x="610" y="174" text-anchor="middle" font-size="9">12 Principles</text>
</svg>

**Related Topics**

- The four core values of the Agile Manifesto in depth
- The twelve supporting principles and their software-specific origins
- Adapting Agile software values to hardware and robotic development contexts
- Comparative overview of Scrum, XP, and Crystal as pre-Manifesto lightweight methodologies
- Scaled Agile frameworks and post-2001 evolution of Agile practice