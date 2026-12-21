## File Versioning, Metadata and Data Management


### Overview

Additive manufacturing (AM) depends on a chain of digital artifacts: CAD source, exported meshes, repaired meshes, build-preparation files, slicer projects, machine toolpaths (G-code or vendor build files), process logs and inspection records. Each artifact depends on the one before it. A change to one link can silently change the printed part, so AM data management has three connected jobs:

- **Versioning:** recording how each artifact changed over time and which version was used for which build.
- **Metadata:** attaching structured descriptive data to files so they can be found, interpreted and audited.
- **Data management:** storing, securing, retaining, sharing and archiving the artifacts across their life cycle.

**Key Points**

- A printed part is the product of a *digital thread*: design, preparation, machine settings, material lot, process logs and inspection data. The ability to reconstruct that thread is called traceability.
- Version identity should come from content (hashes) or from controlled revision labels, not from file names such as `final_v2_REALLYfinal.stl`.
- Metadata can live inside the file (for example 3MF metadata elements), beside it (sidecar files), or in a database or PLM system. Each placement has trade-offs.
- Large binary files (meshes, CAD, build files) behave differently from text under version control. Tool choice should reflect this.
- Regulated sectors (aerospace, medical) impose record-keeping requirements. Applicable standards and regulations differ by jurisdiction and product, so verify against the governing documents.

### The AM Digital Thread

| Stage | Typical artifacts | What can change between versions |
| --- | --- | --- |
| Design | Native CAD (SLDPRT, F3D, STEP source), design notes | Geometry, tolerances, features |
| Export | STEP, STL, 3MF, OBJ | Tessellation tolerance, units, orientation |
| Repair and simulation | Repaired mesh, simulation decks and results | Hole fills, offsets, distortion compensation |
| Build preparation | Slicer project, support and orientation data, nesting layout | Orientation, supports, layer height, parameters |
| Machine instructions | G-code, vendor build files (for example SLM, OAF, BUILD formats) | Toolpaths, laser or extrusion parameters |
| Execution | Machine logs, sensor and monitoring data, camera frames | Actual temperatures, chamber conditions, alarms |
| Material | Powder, filament or resin lot records, reuse history | Lot chemistry, moisture, reuse count |
| Post-processing | Heat treatment, support removal, machining, finishing records | Cycle parameters, operators, equipment |
| Inspection | CT scans, CMM reports, tensile coupon results | Measured dimensions, defects, mechanical properties |

```mermaid
flowchart LR
    A[CAD source] --> B[Exported mesh]
    B --> C[Repaired mesh]
    C --> D[Build preparation]
    D --> E[Machine file]
    E --> F[Build execution]
    F --> G[Post-processing]
    G --> H[Inspection]
    M[Material lot records] --> F
    P[Process parameter set] --> D
    F --> L[Machine and sensor logs]
    H --> R[Quality record]
    L --> R
    R -.->|feedback| A
```

### Versioning Fundamentals

#### What counts as a version

A **version** is an immutable snapshot of an artifact at a point in time, identified unambiguously. A **revision** is a controlled, approved version (for example "Rev C" in a released drawing). A **baseline** is a named set of artifact versions that belong together, such as everything used for one qualified build.

Versioning applies at three levels:

1. **File level:** one file, one history.
2. **Package level:** several files that must be consistent with each other (CAD, mesh, build file).
3. **Build level:** a complete record that ties a physical build to specific versions of every input.

#### Identifier schemes

| Scheme | Example | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Sequential revision letters or numbers | `Rev A`, `Rev B`, `v7` | Familiar, works with PLM change control | Requires a central authority to avoid conflicts |
| Semantic versioning | `2.1.0` (major.minor.patch) | Communicates impact of changes | Works best for libraries and parameter sets, less for single parts |
| Date-based | `2026-10-02` | Easy to sort | Several changes per day need a suffix |
| Content hash | `sha256:9f86d0…` | Detects any change, needs no authority | Not human-friendly, says nothing about intent |
| Hybrid | `bracket-ABC-123_RevC_9f86d081` | Readable and verifiable | Needs a naming convention and tooling |

A practical rule is to use a **human-readable revision** for communication and a **content hash** for verification.

#### Content hashing

A cryptographic hash function $H$ maps a file of arbitrary size to a fixed-length digest. If two files have the same SHA-256 digest, they are identical for practical purposes, because finding two different files with the same digest is computationally infeasible with current knowledge [Inference: based on the current state of published cryptanalysis]. The digest of a file is:

$$d = H(\text{file bytes})$$

For an $n$-bit hash, the probability of an accidental collision among $k$ distinct files is approximated by the birthday bound:

$$P \approx 1-e^{-k^2/2^{n+1}}$$

For SHA-256 ($n=256$) and $k=10^{9}$ files, $P\approx 10^{18}/2^{257}\approx 4\times10^{-60}$, which is negligible.

**Example**

Hash-based verification of a build package:



```
sha256sum bracket_v3.3mf
# 5d41402abc4b2a76b9719d911017c592...  bracket_v3.3mf (illustrative value)
```

A manifest stores each hash so that a later check can confirm nothing has changed.

#### Why geometric identity differs from byte identity

Two files can describe the same geometry yet differ in bytes, because of vertex order, number formatting, timestamps or ZIP compression. A 3MF re-saved by an application may produce a new hash even when nothing meaningful changed. Two strategies address this:

- **Canonicalization:** normalize the file (sort vertices, fix number format, strip volatile metadata) before hashing.
- **Geometric comparison:** compare volume, bounding box, surface area, centroid and Hausdorff distance between meshes.

The Hausdorff distance between point sets $A$ and $B$ is:

$$d_H(A,B)=\max\left\{\sup_{a\in A}\inf_{b\in B}\|a-b\|,\ \sup_{b\in B}\inf_{a\in A}\|a-b\|\right\}$$

A small $d_H$ (relative to the part's tolerance) indicates that two meshes are geometrically equivalent even when their bytes differ.

### Version Control Systems for AM Data

| Approach | Best for | Notes |
| --- | --- | --- |
| Git | Text artifacts: slicer configuration exports, parameter files, OpenSCAD or CadQuery scripts, G-code (small), documentation | Distributed, branching and merging, full history. Binary files are stored whole per version, so repositories grow quickly. |
| Git with Large File Storage (Git LFS) | Mixed repositories with some large binaries | Stores pointers in the repository and the binary content on a separate server. File locking is available. |
| Perforce Helix Core or similar centralized systems | Large binary assets and big teams | Exclusive checkout and locking suit files that cannot be merged. |
| Subversion | Moderate binary use with a central model | Simple central model. Less common in new setups. |
| PLM or PDM systems | Regulated product data, formal change control | Provide revisions, lifecycle states, approvals and bills of materials. Product-specific. |
| Data-versioning tools (DVC and similar) | Large datasets such as sensor logs and CT volumes | Keep data in object storage and track hashes in Git. |
| Object storage with versioning enabled | Raw machine data and archives | Keeps previous versions of an object on overwrite. Lifecycle rules can expire old versions. |

Binary formats generally cannot be merged line by line. Teams therefore combine *locking* (only one person edits at a time) with *explicit change control* rather than relying on automatic merges [Inference: common practice, varies by organization].

#### Git repository layout for a part family



```
part-bracket-abc/
├── README.md
├── cad/                    # native CAD or parametric script
├── mesh/                   # exported STL/3MF (Git LFS tracked)
├── build-prep/
│   ├── orientation.json
│   ├── supports.json
│   └── slicer-profile.ini
├── parameters/
│   └── pla-0.2mm.yaml
├── metadata/
│   └── part.json
├── inspection/
│   └── ct-summary.csv
└── CHANGELOG.md
```



```
# .gitattributes
*.stl  filter=lfs diff=lfs merge=lfs -text
*.3mf  filter=lfs diff=lfs merge=lfs -text
*.step filter=lfs diff=lfs merge=lfs -text
*.gcode filter=lfs diff=lfs merge=lfs -text
```

#### Tags and baselines

A **tag** marks a released state. A release tag such as `bracket-abc-RevC` freezes the repository state corresponding to a qualified configuration, and the tag name is recorded on the build record.



```
git tag -a bracket-abc-RevC -m "Qualified for production build, ECN-0427"
git push origin bracket-abc-RevC
```

#### Storage growth

If a binary file of size $s$ is committed $k$ times with little delta compression, repository size grows roughly as:

$$S_{repo}\approx s\cdot k$$

A 50 MB mesh revised 40 times therefore consumes about 2 GB in a plain repository, which is a reason to use LFS, object storage or a PLM vault.

### Change Management

Versioning records changes, and **change control** governs which changes are allowed and who approves them.

| Element | Description |
| --- | --- |
| Change request | A documented proposal, with reason and affected artifacts. |
| Impact assessment | Which downstream artifacts and qualified builds are affected (geometry, parameters, material). |
| Approval | A role-based sign-off, recorded with date and identity. |
| Implementation | The new revision is created, with the change description. |
| Verification | Test builds or analysis confirm that the change meets requirements. |
| Release | The new baseline is published, and the old one is marked superseded or obsolete. |

Typical triggers for re-qualification include a change of machine, material supplier or lot specification, orientation, support strategy, layer height, laser or extrusion parameters, post-processing step, or software version of a slicer or simulation tool [Inference: the exact triggers are defined by the applicable quality system].

### Metadata

#### Categories

| Category | Purpose | Examples |
| --- | --- | --- |
| Descriptive | Finding and identifying | Title, part number, description, keywords, designer |
| Administrative | Ownership and rights | Owner, license, export-control classification, confidentiality level, retention class |
| Technical | Interpreting the data | Units, coordinate system, mesh statistics, software and version, file format version |
| Process | Reproducing the build | Machine ID, material and lot, layer height, build orientation, parameter set ID |
| Provenance | Origin and history | Source files, derivation steps, who changed what and when |
| Quality | Evidence of conformance | Inspection results, certificates, non-conformance records |
| Structural | Relationships | Parent and child parts, assembly membership, links between files |

#### Metadata inside 3MF

The 3MF core specification defines a `metadata` element on the model. Reserved names include `Title`, `Designer`, `Description`, `Copyright`, `LicenseTerms`, `Rating`, `CreationDate`, `ModificationDate` and `Application`. Custom names must be qualified with a declared namespace prefix.

```xml
<model unit="millimeter" xml:lang="en-US"
       xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02"
       xmlns:acme="https://example.com/ns/am-metadata">
  <metadata name="Title">Bracket ABC-123</metadata>
  <metadata name="Designer">Example Lab</metadata>
  <metadata name="CreationDate">2026-10-02</metadata>
  <metadata name="acme:PartNumber">ABC-123</metadata>
  <metadata name="acme:Revision">C</metadata>
  <metadata name="acme:SourceCADHash">sha256:9f86d081884c7d65...</metadata>
</model>
```

The Production extension adds `p:UUID` identifiers for builds and items, which support stable identification of parts across file edits. Importers and slicers may preserve, rewrite or drop custom metadata [behavior may vary by application], so embedded metadata should not be the only copy.

#### Metadata in other formats

| Format | Metadata support |
| --- | --- |
| STL | None. Binary STL has an 80-byte header with no defined structure, and ASCII STL has only a solid name. |
| OBJ | Comments and a companion MTL file. No structured metadata. |
| AMF | XML metadata elements (an ISO/ASTM 52915 format). |
| STEP | Header section and product structure, with extensions such as AP242 for product manufacturing information. |
| G-code | Comment lines, which slicers often use to record settings. Comments are not standardized. |
| Vendor build files | Machine-specific headers and embedded parameter sets. |

Because STL has no metadata, an STL must travel with a **sidecar** or be tracked in a database to preserve its identity and units.

#### Sidecar and manifest files

A sidecar is a separate file that describes another file and shares its base name.



```
bracket_abc.3mf
bracket_abc.3mf.meta.json
```

```json
{
  "schema": "am-part-record/1.0",
  "part_number": "ABC-123",
  "revision": "C",
  "status": "released",
  "units": "mm",
  "file": {
    "name": "bracket_abc.3mf",
    "sha256": "9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08",
    "size_bytes": 2406114
  },
  "derived_from": {
    "file": "bracket_abc.step",
    "sha256": "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
  },
  "process": {
    "technology": "material extrusion",
    "machine_id": "FFF-07",
    "material": "PETG",
    "layer_height_mm": 0.2,
    "orientation": "flat on XY, long axis along X"
  },
  "approved_by": "j.doe",
  "approved_on": "2026-10-02"
}
```

The values above are illustrative. A **manifest** lists many files and their hashes so that a delivered package can be verified as a set.



```
# manifest.sha256
9f86d081884c7d65...  bracket_abc.3mf
ba7816bf8f01cfea...  bracket_abc.step
2c26b46b68ffc68f...  parameters/petg-0.2mm.yaml
```



```
sha256sum -c manifest.sha256
```

#### Embedded versus external metadata

| Placement | Advantages | Drawbacks |
| --- | --- | --- |
| Embedded in file | Travels with the file, no lookup needed | May be stripped or rewritten by tools, limited by format |
| Sidecar file | Format-independent, human-readable | Can be separated from the data file |
| Database or PLM | Queryable, access-controlled, relational | Requires infrastructure and links that must stay valid |
| Filename and folder | Visible without tools | Fragile, limited length, easy to misname |

A common pattern combines all of them: a database record is the system of record, an embedded identifier (such as a UUID) links the file to the record, and a hash proves the file matches the record.

#### Standards and schemas

- **ISO/ASTM 52900** defines terminology for additive manufacturing.
- **ISO/ASTM 52915** specifies the AMF format.
- The **3MF Consortium specification** defines 3MF, including metadata and extensions.
- **ISO/ASTM 52950** and related standards address data processing and file handling [verify current scope and edition].
- **ASTM F42 / ISO TC 261** committees publish a range of AM standards, including qualification and data-related documents [verify the current catalog].
- **Dublin Core** provides a general-purpose descriptive vocabulary.
- **PROV-O** (W3C) provides a model for provenance relationships such as "entity derived from entity" and "activity used entity".
- **FAIR principles** (Findable, Accessible, Interoperable, Reusable) are used for research data management.
- **STEP AP242** and the **QIF** (Quality Information Framework) family support product and inspection data exchange [verify applicability to a given workflow].

Standard numbers and scopes change between editions. Confirm the current version before citing one in a controlled document.

### Provenance and Traceability

**Provenance** answers "where did this come from and how was it made?" A minimal provenance record for a physical part links:

$$\text{Part serial} \rightarrow \text{Build ID} \rightarrow \{\text{machine file version},\ \text{machine ID},\ \text{material lot},\ \text{software versions},\ \text{operator}\}$$

#### Build record

```json
{
  "build_id": "B-2026-10-0042",
  "date": "2026-10-02",
  "machine": {"id": "FFF-07", "firmware": "2.1.4", "last_calibration": "2026-09-28"},
  "software": {"slicer": "ExampleSlicer 3.2.1", "profile_version": "petg-0.2mm@1.4.0"},
  "inputs": [
    {"file": "bracket_abc.3mf", "sha256": "9f86d081...", "revision": "C"}
  ],
  "material": {"type": "PETG", "lot": "LOT-88213", "dried": true},
  "environment": {"ambient_c": 22.5, "humidity_pct": 38},
  "outputs": [
    {"serial": "ABC-123-0007", "location": "plate 1, position 3"}
  ],
  "logs": ["logs/B-2026-10-0042/machine.csv"],
  "operator": "a.lee"
}
```

#### Provenance graph

```mermaid
flowchart TD
    CAD["CAD source Rev C"] -->|exported as| MESH["bracket_abc.3mf"]
    MESH -->|used by| PREP["Build preparation job"]
    PROFILE["Process profile 1.4.0"] -->|used by| PREP
    PREP -->|generated| MFILE["Machine file"]
    MFILE -->|used by| BUILD["Build B-2026-10-0042"]
    LOT["Material lot LOT-88213"] -->|used by| BUILD
    MACHINE["Machine FFF-07"] -->|performed| BUILD
    BUILD -->|produced| PART["Part ABC-123-0007"]
    PART -->|measured by| INSP["Inspection record"]
```

Each arrow corresponds to a relationship that can be queried. A relational or graph database can answer questions such as "which parts were built from material lot LOT-88213?" or "which builds used a profile that has since been revised?".

#### Serialization and part identification

Physical parts are identified by serial numbers, lot or batch codes, or machine-readable marks (data matrix codes, QR codes, engraved marks). Serial numbers link the physical part to its digital record. Marking method, location and survivability through post-processing are design decisions that depend on the part [Inference].

### Data Management Practices

#### Naming conventions

A consistent file name encodes enough information to identify an artifact without opening it.



```
<PartNumber>_<Type>_<Rev>_<YYYYMMDD>.<ext>
ABC-123_mesh_RevC_20261002.3mf
```

Guidelines:

- Avoid spaces and special characters, and keep names within common path-length limits.
- Never encode information that must be authoritative (such as approval status) only in a file name.
- Use zero-padded numbers so that files sort correctly.

#### Folder structure

Organize by project or part, then by life-cycle stage. Keep **source** data (CAD, parameters) separate from **derived** data (meshes, G-code) so derived data can be regenerated. Keep raw machine data read-only.

#### Single source of truth

Define one system of record for each data type. Copies elsewhere (such as on a machine's local drive) are working copies, and the system of record wins when there is a conflict.

#### Data classification and access control

| Level | Example content | Typical controls |
| --- | --- | --- |
| Public | Marketing images, open designs | None |
| Internal | General process notes | Authenticated access |
| Confidential | Proprietary designs, parameter sets | Role-based access, logging, encryption |
| Restricted | Export-controlled or customer-controlled technical data | Need-to-know access, geographic and personnel restrictions, audit trails |

Process parameters often represent significant intellectual property, because they encode machine-specific know-how. Export-control and customer-contract rules may restrict where files can be stored or who can open them. Compliance requirements depend on jurisdiction and contract, so confirm them with the responsible compliance function.

#### Data integrity and security

- **Hashing** detects accidental corruption and tampering with unprotected files.
- **Digital signatures** bind an identity to a file or manifest. The 3MF Secure Content extension supports signing and encryption of package content [verify current extension status].
- **Encryption at rest and in transit** protects confidential files.
- **Immutable or write-once storage** (object lock or WORM) prevents deletion or alteration of released records for a retention period.
- **Backups** follow the 3-2-1 rule: three copies, on two kinds of media, with one copy off-site. Restore tests are required for a backup to be trusted.

The availability of a system with replication factor $r$ and independent failure probability $p$ per copy over a period is approximately:

$$A \approx 1-p^{r}$$

For $p=0.01$ and $r=3$, $A\approx 1-10^{-6}$. Real failures are often correlated (same site, same software bug), so this is an upper bound [Inference].

#### Retention and archiving

Retention periods depend on product type, customer contract and regulation. Medical device and aerospace records are often retained for many years, sometimes for the life of the product [verify against the applicable regulation and quality system]. Long-term archiving adds a second concern: file formats and software must still be readable decades later.

| Strategy | Description |
| --- | --- |
| Open, documented formats | Prefer STEP, 3MF, CSV, JSON, PDF/A, TIFF. Avoid formats that depend on one vendor's tool. |
| Format migration | Convert archived files periodically to current formats, keeping the original and the conversion record. |
| Fixity checks | Recompute hashes on a schedule and compare them with stored values to detect bit rot. |
| Bundle context | Archive the file together with its metadata, schema and a human-readable description. |
| Archive the toolchain description | Record the software names and versions that produced the file, since some data can only be interpreted with them. |

### Process Data and Large Datasets

AM machines can generate several categories of high-volume data: layer images, melt-pool or thermal camera streams, acoustic signals, laser power logs, chamber sensor logs and CT volumes. Raw volumes can reach gigabytes to terabytes per build [Inference: depends on sensor resolution and sampling rate].

For a sensor sampled at $f_s$ Hz with $b$ bytes per sample and $c$ channels over $T$ seconds, the data volume is:

$$D = f_s \cdot b \cdot c \cdot T$$

**Example**

A build records 8 channels at 1000 Hz, 4 bytes each, for 10 hours (36 000 s):

$$D = 1000 \times 4 \times 8 \times 36\,000 = 1.152\times10^{9}\ \text{bytes} \approx 1.15\ \text{GB}$$

Management strategies:

- **Tiered storage:** keep recent data on fast storage and move older data to cheaper tiers.
- **Columnar formats** such as Parquet, and **array formats** such as HDF5 or Zarr, support compression and partial reads. NetCDF and similar scientific formats are alternatives.
- **Time and layer indexing:** store layer number and timestamp with every record so that signals can be aligned to the geometry.
- **Downsampling and summaries:** store raw data for a retention window and long-term summaries (statistics per layer) afterward. The decision to discard raw data must be consistent with quality requirements.
- **Coordinate registration:** record the coordinate transform between build coordinates, part coordinates and sensor coordinates, otherwise defect locations cannot be mapped back to the model.

A Python sketch that writes a per-layer summary with identifying metadata to a sidecar:

```python
import json
import hashlib
from pathlib import Path

import numpy as np


def sha256_file(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()


def summarize_layers(signal, layer_index):
    """signal: 1-D array of samples. layer_index: array of layer numbers (same length)."""
    summary = {}
    for layer in np.unique(layer_index):
        values = signal[layer_index == layer]
        summary[int(layer)] = {
            "n": int(values.size),
            "mean": float(values.mean()),
            "std": float(values.std(ddof=1)) if values.size > 1 else 0.0,
            "max": float(values.max()),
        }
    return summary


# Synthetic example data
rng = np.random.default_rng(0)
layers = np.repeat(np.arange(1, 4), 1000)
temp = 210 + rng.normal(0, 0.5, layers.size)

record = {
    "build_id": "B-2026-10-0042",
    "signal": "nozzle_temp_c",
    "layers": summarize_layers(temp, layers),
}

out = Path("B-2026-10-0042_nozzle_temp.json")
out.write_text(json.dumps(record, indent=2))
print("Wrote", out, "sha256:", sha256_file(out)[:16], "...")
```

### Data Management Systems

| System type | Role |
| --- | --- |
| PLM / PDM | Controls CAD and part revisions, bills of materials, change workflows. |
| MES | Executes and records production, including job scheduling and machine data capture. |
| LIMS | Records materials testing and lab results. |
| QMS | Controls documents, non-conformances and corrective actions. |
| AM-specific build management software | Manages build files, queues, machine connections and traceability for AM workflows. Features are vendor-specific. |
| Data lake or object store | Holds raw sensor and image data. |
| Digital asset management | Organizes design files and media for search. |

Integration between these systems is often the hardest problem. Common integration paths include REST APIs, message queues and standardized machine communication protocols such as OPC UA (with the OPC UA companion work for additive manufacturing, and MTConnect for machine data) [verify coverage for specific machines].

### Regulatory and Quality Context

Some sectors require documented control of design and production records.

| Sector | Typical expectation | Reference (verify applicability and edition) |
| --- | --- | --- |
| Medical devices | Design history, device master and history records, controlled changes | ISO 13485, and regional regulations such as FDA 21 CFR Part 820 or EU MDR |
| Aerospace | Configuration management, first article inspection, process control | AS9100 family, AS9102, and customer specifications |
| General industry | Quality management and document control | ISO 9001 |
| Electronic records | Audit trails, user authentication, signatures | FDA 21 CFR Part 11 where applicable |

For regulated records, an **audit trail** should capture who made a change, what changed, when, and why, and records should be attributable, legible, contemporaneous, original and accurate. These are commonly summarized as the ALCOA attributes [verify the current formulation in the applicable guidance].

### Workflow Example: Releasing a Build Package

```mermaid
flowchart TD
    A[Design change approved] --> B[Update CAD and tag revision]
    B --> C[Export mesh and record unit and tessellation settings]
    C --> D[Run mesh checks]
    D --> E{Checks pass?}
    E -- No --> F[Repair mesh and record repair steps]
    F --> D
    E -- Yes --> G[Prepare build and save parameter set]
    G --> H[Generate hashes and manifest]
    H --> I[Peer review and approval]
    I --> J[Tag baseline and lock files]
    J --> K[Release package to production]
    K --> L[Build executed and record linked to baseline]
    L --> M[Inspection and results archived with build record]
```

**Example**

A minimal release script that builds a manifest and tags the repository:

```bash
#!/usr/bin/env bash
set -euo pipefail

PART="ABC-123"
REV="C"
FILES=(
  "cad/bracket_abc.step"
  "mesh/bracket_abc.3mf"
  "parameters/petg-0.2mm.yaml"
  "metadata/part.json"
)

# 1. Manifest of hashes
: > manifest.sha256
for f in "${FILES[@]}"; do
  sha256sum "$f" >> manifest.sha256
done

# 2. Verify that the manifest matches the files
sha256sum -c manifest.sha256

# 3. Commit and tag the baseline
git add manifest.sha256 "${FILES[@]}"
git commit -m "Release ${PART} Rev ${REV}"
git tag -a "${PART}-Rev${REV}" -m "Released baseline for ${PART} Rev ${REV}"
```

Approval is recorded in the controlled system (PLM or QMS), not only in the Git tag.

### Common Problems and Mitigations

| Problem | Consequence | Mitigation |
| --- | --- | --- |
| Ambiguous file names | Wrong version printed | Controlled naming, status stored outside the file name, hash verification |
| Missing units | Parts printed at 25.4× or 1000× scale | Use formats with units (3MF), record units in the sidecar |
| Metadata stripped on re-export | Lost traceability | Keep a database record keyed by UUID and hash |
| Local copies on machines | Stale files used for builds | Pull from the system of record on each build, check hashes at the machine |
| Undocumented parameter changes | Irreproducible builds | Version parameter sets, record the set ID in every build record |
| Software update changes output | Same input yields different G-code | Record software versions, pin versions where qualification depends on them |
| Binary merge conflicts | Lost work | File locking, branching policy, clear ownership |
| Repository bloat | Slow clones and high storage cost | Git LFS, object storage, archive old baselines |
| Orphaned inspection data | Results cannot be tied to a build | Include build and serial IDs in every inspection file name and record |
| Unreadable archive | Data lost over time | Open formats, fixity checks, periodic migration |

### Best Practices

- Define a **system of record** per data type and treat all other copies as disposable.
- Identify every artifact by revision *and* hash.
- Record the full input set for each build as a baseline, including software and profile versions.
- Keep source and derived data separate, and regenerate derived data from source when possible.
- Embed a stable identifier (UUID) in files where the format allows it, and keep a database record for everything else.
- Use open, documented formats for long-term storage.
- Version process parameter sets as first-class artifacts with their own change history.
- Capture units, coordinate systems and registration transforms explicitly.
- Apply access controls that match the data's classification, and log access to restricted data.
- Test restores and fixity checks routinely.
- Automate manifest creation, hashing and metadata validation so that compliance does not depend on manual discipline.

**Conclusion**

File versioning, metadata and data management turn a collection of AM files into a reliable, auditable record of how each part was designed, prepared, built and verified. Versioning supplies identity and history, metadata supplies meaning and context, and data management supplies storage, security, retention and retrieval. Content hashes, controlled revisions, structured metadata, build baselines and a defined system of record together make builds reproducible and traceable. The right level of rigor depends on the application, from lightweight Git and sidecar files for a prototyping lab to PLM-controlled baselines and audit trails for regulated production.

**Related Topics**

- Digital thread and digital twin architectures for AM
- 3MF metadata, Production extension and Secure Content extension in detail
- Git LFS, DVC and object-storage versioning configuration
- Product lifecycle management (PLM) integration with AM build preparation
- Process parameter set management and qualification baselines
- In-situ monitoring data formats (HDF5, Parquet, Zarr) and layer-wise registration
- Machine connectivity: OPC UA, MTConnect and AM companion specifications
- Medical and aerospace AM quality systems (ISO 13485, AS9100) and record requirements
- Provenance models (PROV-O) and FAIR data practices for AM research
- Export control and intellectual property protection of AM data
- Long-term digital preservation and format migration