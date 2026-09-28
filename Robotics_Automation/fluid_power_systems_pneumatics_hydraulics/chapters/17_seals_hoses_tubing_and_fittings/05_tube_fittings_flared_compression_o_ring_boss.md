## Tube Fittings: Flared, Compression, O-Ring Boss

### Overview

Tube fittings create a sealed mechanical joint between rigid or semi-rigid metal tubing and a port, valve, or another tube segment. Unlike hose fittings (which are crimped or field-attachable onto flexible hose), tube fittings rely on precision-machined mating geometry and controlled assembly torque to achieve a metal-to-metal or elastomeric seal. Three major families dominate fluid power tube connections: flared fittings, compression (ferrule) fittings, and O-ring boss (ORB) port connections. Each solves the sealing problem differently, with distinct tolerances for vibration resistance, pressure capability, reusability, and installation skill requirements.

### Flared Fittings

**Sealing Principle**

The tube end is mechanically flared outward to a specified cone angle, then compressed between a mating male fitting cone and a female flare nut. The seal is metal-to-metal, formed by the flare surface being drawn tight against the fitting's seat under axial load from the nut.

**Common Standards**

| Standard | Flare Angle | Typical Application |
| --- | --- | --- |
| SAE 45° flare | 45° | Common in lower-pressure hydraulic and automotive/mobile circuits |
| JIC 37° | 37° | Widely used industrial and mobile hydraulic standard |
| AN (Army-Navy) 37° | 37° | Aerospace-derived, dimensionally similar to JIC but not always interchangeable |

[Inference — JIC 37° and AN 37° flares share the same flare angle but thread and dimensional details can differ by manufacturer; verify compatibility rather than assuming interchangeability across standards.]

**Construction**

- Tube end is flared using a dedicated flaring tool to the specified angle and diameter
- A flare nut is slipped onto the tube prior to flaring
- The fitting body presents a male cone (or matching female seat) that the flare compresses against
- Torque draws the flared tube face into intimate contact with the fitting seat

**Advantages**

- High pressure capability with proper flare quality
- Reusable — can be disassembled and reassembled multiple times without new parts, provided the flare itself is undamaged
- Well-suited to vibration-prone mobile equipment when properly torqued

**Limitations**

- Requires a correctly formed flare; an off-angle, cracked, or under/oversized flare will leak or fail under pressure
- Thin-wall or hardened tubing may crack during flaring if not properly annealed/prepared
- Flare angle mismatch (assembling a 37° fitting to a 45°-flared tube, or vice versa) is a common and serious field error that produces a partial seal prone to blow-out under pressure

**Failure Modes**

- Flare cracking from over-torquing or repeated flare/unflare cycles
- Seat damage from cross-threading during assembly
- Leak paths from flare angle mismatch or an incompletely formed flare

### Compression Fittings

**Sealing Principle**

A compression fitting uses a ferrule (sometimes called a sleeve or olive) that is compressed between the fitting body and nut as it's tightened onto the tube. The ferrule deforms into and around the tube outer surface, creating a mechanical bite and seal without requiring the tube end itself to be shaped.

**Types**

- **Single-ferrule compression fittings**: one ferrule performs both the grip and seal function
- **Two-ferrule (double-ferrule) compression fittings**: a front ferrule seals against the fitting body while a back ferrule grips the tube and provides pull-out resistance; this is the dominant design in high-quality instrumentation and hydraulic tube fitting systems (e.g., Swagelok- and Parker-style fittings)

**Construction/Assembly**

- Tube is cut square and deburred (no flaring or special end-forming required)
- Nut and ferrule(s) are slid onto the tube
- Tube is inserted into the fitting body to full depth against an internal shoulder
- Nut is tightened to a manufacturer-specified number of turns (often stated as turns-past-finger-tight rather than a torque value) to swage the ferrule onto the tube

**Advantages**

- No flaring tool or flaring skill required — reduces installation error surface
- Two-ferrule designs offer strong vibration resistance and can typically be disassembled and reassembled on the same ferrule/tube without relearing
- Good dimensional tolerance to minor tube surface imperfections compared to flare fittings, since the ferrule bites into the tube rather than relying on a pre-formed mating surface

**Limitations**

- Requires correct ferrule/fitting pairing — mixing manufacturer ferrule geometries across brands is not guaranteed to seal correctly even if thread sizes nominally match [Unverified — some manufacturers explicitly warn against cross-brand ferrule substitution due to subtle geometry differences]
- Assembly quality is sensitive to correct number of turns; under-swaging leaks, over-swaging can damage the tube or ferrule
- Tube must be reasonably round and free of deep scratches at the ferrule contact zone

### O-Ring Boss (ORB) Fittings

**Sealing Principle**

O-ring boss fittings seal using a captured elastomeric O-ring rather than a metal-to-metal interface. The male fitting has a straight-thread body (commonly SAE straight thread, per SAE J1926 / ISO 11926) with an O-ring seated in a groove behind the threads. As the fitting is torqued into the port, the O-ring compresses against a machined boss face on the port, forming a positive seal independent of thread engagement precision.

**Construction**

- Port: straight-thread bore with a machined flat or chamfered sealing face (the "boss")
- Fitting: matching straight thread with an O-ring retained in a groove near the shoulder
- Optional back-up ring (anti-extrusion ring) paired with the O-ring in high-pressure applications to prevent O-ring extrusion into the thread clearance gap under pressure

**Advantages**

- Because sealing is via O-ring compression rather than thread taper/interference, ORB fittings tolerate a range of tightening torque without the leak sensitivity of tapered-thread fittings
- Excellent for repeated assembly/disassembly (e.g., valve manifold ports) since the O-ring, not the threads, does the sealing work
- Straight thread avoids the port-diameter distortion that tapered pipe threads can induce on repeated use

**Limitations**

- O-ring is a wear/aging component — requires periodic inspection and eventual replacement, and material compatibility with the working fluid and temperature range must be verified (e.g., Buna-N vs. Viton vs. EPDM)
- Boss face must be free of nicks/scratches or the O-ring seal will be compromised
- Adds one more component (the O-ring) as a potential point of failure compared to a metal-to-metal flare seal

**Common Variants**

- SAE straight-thread O-ring boss (port side)
- ORFS (O-Ring Face Seal) — a related but distinct design where the O-ring seals on a flat face between two fitting halves rather than in a port boss groove, commonly used at high-pressure hose-to-fitting connections

### Comparative Summary

| Attribute | Flared | Compression | O-Ring Boss |
| --- | --- | --- | --- |
| Seal mechanism | Metal-to-metal cone | Ferrule bite/deform | Elastomeric O-ring compression |
| Tube end prep | Flaring required | Square cut + deburr only | N/A (port-side fitting) |
| Reusability | Good, if flare undamaged | Good (esp. two-ferrule) | Excellent (O-ring replaceable) |
| Vibration resistance | Good with correct torque | Very good | Good |
| Sensitivity to installation error | High (flare quality critical) | Moderate (ferrule swage turns) | Lower (O-ring tolerant of torque range) |
| Typical pressure range | Medium–high | Medium–high | Medium–high, application/size dependent |

[Inference — relative pressure ranges depend heavily on specific product line, tube wall thickness, and size; this table reflects general industry tendencies, not fixed numeric limits.]

### Assembly Decision Flow

```mermaid
flowchart TD
    A[Determine connection type needed] --> B{Tube-to-tube or tube-to-port?}
    B -->|Tube-to-tube or tube-to-fitting body| C{Flaring capability available and tube flareable?}
    C -->|Yes| D[Consider flared fitting: SAE 45 or JIC/AN 37]
    C -->|No or tube not suited to flaring| E[Use compression ferrule fitting]
    B -->|Tube-to-port on valve/manifold/pump| F{Port is straight-thread SAE / ISO 11926?}
    F -->|Yes| G[Use O-ring boss fitting]
    F -->|No - tapered pipe thread port| H[Use appropriate tapered thread fitting with sealant/tape as required]
    D --> I[Verify flare angle matches standard: 37 vs 45]
    E --> J[Verify ferrule/fitting brand compatibility]
    G --> K[Verify O-ring material compatible with fluid and temperature]
```

### Cross-Section Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Tube Fitting Sealing Mechanisms — Cross Section (svg_diagram)</text>


<text x="115" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a1a1a`">Flared</text>

<rect x="60" y="90" width="12" height="140" fill="#888" />

<path d="M 72 90 L 110 105 L 110 215 L 72 230 Z" fill="#aaa" stroke="#333" stroke-width="1" />

<path d="M 110 105 L 160 90 L 160 230 L 110 215 Z" fill="none" stroke="#333" stroke-width="2" />

<text x="115" y="255" text-anchor="middle" font-size="10" fill="#333">Cone seat contact</text>

<text x="115" y="268" text-anchor="middle" font-size="10" fill="#333">= metal-to-metal seal</text>



<text x="350" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a1a1a`">Compression (2-ferrule)</text>

<rect x="300" y="150" width="12" height="20" fill="#888" />

<line x1="312" y1="160" x2="440" y2="160" stroke="#888" stroke-width="12" />

<ellipse cx="345" cy="160" rx="10" ry="16" fill="`#c99b3d`" stroke="#333" stroke-width="1.5" />

<ellipse cx="375" cy="160" rx="10" ry="16" fill="`#c99b3d`" stroke="#333" stroke-width="1.5" />

<rect x="400" y="130" width="45" height="60" fill="none" stroke="#333" stroke-width="2" />

<text x="345" y="200" text-anchor="middle" font-size="10" fill="#333">Front ferrule</text>

<text x="345" y="212" text-anchor="middle" font-size="10" fill="#333">(seal)</text>

<text x="375" y="228" text-anchor="middle" font-size="10" fill="#333">Back ferrule (grip)</text>



<text x="585" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="`#1a1a1a`">O-Ring Boss</text>

<rect x="550" y="90" width="70" height="30" fill="none" stroke="#333" stroke-width="2" />

<rect x="560" y="120" width="50" height="90" fill="#ccc" stroke="#333" stroke-width="2" />

<circle cx="585" cy="122" r="9" fill="none" stroke="`#c0392b`" stroke-width="4" />

<text x="585" y="235" text-anchor="middle" font-size="10" fill="#333">O-ring compressed</text>

<text x="585" y="248" text-anchor="middle" font-size="10" fill="#333">against boss face</text>

</svg>

### Key Points

- Flared fittings seal metal-to-metal via a precisely formed cone; flare angle (37° vs. 45°) must match the mating standard exactly.
- Compression fittings use a deformable ferrule to grip and seal the tube without requiring end-forming; two-ferrule designs offer strong vibration resistance.
- O-ring boss fittings seal via elastomer compression on a straight-thread port, making them more tolerant of torque variation but dependent on O-ring condition and fluid compatibility.
- Cross-brand mixing of ferrules or flare-angle mismatches are common, serious field assembly errors.
- Selection depends on the connection context: tube-to-tube (flared/compression) vs. tube-to-port (commonly ORB).

**Related Topics**

- SAE J1926 / ISO 11926 straight-thread port dimensional standards
- O-ring material selection and compatibility charts (Buna-N, Viton, EPDM)
- Tube bending and preparation for flared/compression assemblies
- Torque specifications and turns-past-finger-tight procedures for compression fittings
- ORFS (O-Ring Face Seal) hose fitting connections
- Tapered pipe thread (NPT/BSPT) sealing methods and limitations