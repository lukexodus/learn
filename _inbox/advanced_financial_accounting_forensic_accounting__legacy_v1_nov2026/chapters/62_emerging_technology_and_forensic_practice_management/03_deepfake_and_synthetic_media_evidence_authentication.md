## Deepfake and Synthetic Media Evidence Authentication


### Overview

Synthetic media is audio, video, imagery, or documents that were wholly or partly generated or altered by machine-learning systems. A deepfake is synthetic media that realistically depicts a person saying or doing something they did not say or do, or an event that did not occur. Common generation techniques include face swapping, lip-sync manipulation, voice cloning (text-to-speech and voice conversion), diffusion-based image and video generation, and generative adversarial networks (GANs). A cheapfake is a non-AI manipulation such as splicing, speed changes, relabeling, or misleading context. Cheapfakes are still more common in practice than AI fakes and are often harder to rebut.

For forensic accountants and fraud investigators, synthetic media creates two linked problems:

1. **Fabricated evidence and fraud vectors.** Examples include a cloned executive voice authorizing a wire, a fake video-conference participant, forged invoices or bank statements produced with image or document generators, synthetic identities passing video KYC, and fabricated chat screenshots or "recorded admissions."
2. **The liar's dividend.** Because convincing fakes exist, a party can claim that genuine evidence is fake. Investigators must be able to defend authentic evidence as well as detect forged evidence.

Authentication is the process of establishing that an item is what its proponent claims it is. It is a layered, probabilistic exercise combining provenance, technical analysis, and corroboration. No single detector or tool is sufficient.

**Key Points**

- Authentication asks "is this item what it purports to be?" Detection asks "does it show signs of synthesis or manipulation?" Detection supports authentication, and neither is proof alone.
- Provenance and corroboration are usually stronger and more defensible than pixel- or waveform-level detector scores.
- Detector scores are probabilistic, degrade on compressed or out-of-distribution media, and can produce false positives against genuine evidence. Report error rates and limitations.
- Absence of provenance metadata does not prove fakery, and presence of provenance data does not prove truth. It proves only who signed what and that the signed content was not changed.
- Acquire native files from the original device or platform, hash them at once, and document chain of custody before any analysis.
- Evidence rules, standards, and detection technology are changing quickly. Treat statements about current rule status as time-sensitive.

---

### Threat Landscape and Forensic Accounting Relevance

#### Synthetic Media Types and Typical Misuse

| Media type | Generation methods | Forensic accounting scenario |
| --- | --- | --- |
| Voice | Voice cloning, voice conversion, text-to-speech | Fake "CEO" phone instruction to pay a vendor or change bank details; fabricated "recorded admission" |
| Video | Face swap, lip-sync, full video generation | Fake video-conference participants approving transfers; fabricated confession or meeting footage |
| Still images | Diffusion models, GANs, inpainting | Forged receipts, IDs, signed documents, damaged-goods photos, inventory photos |
| Documents | Image generators, PDF editors, LLM-written text | Fabricated invoices, contracts, bank statements, board minutes, audit confirmations |
| Text/chat | LLM-written messages, edited screenshots | Fake emails or chat threads implicating or exonerating a custodian |
| Identity | Synthetic faces and documents, liveness spoofing | Shell vendors, ghost employees, account-opening fraud |

A widely reported 2024 incident involved a finance employee at the engineering firm Arup in Hong Kong who was reported to have transferred about HK$200 million (roughly US$25 million) after a video call with deepfaked colleagues. The U.S. Financial Crimes Enforcement Network (FinCEN) also issued an alert in late 2024 on fraud schemes involving deepfake media targeting financial institutions. Confirm figures and citations against primary sources before using them in a report.

#### The Two-Sided Evidentiary Problem

| Direction | Risk | Investigator's task |
| --- | --- | --- |
| Fabricated item offered as genuine | Wrongful findings, misdirected investigation, fraudulent claims | Detect and document manipulation indicators |
| Genuine item attacked as fake | Loss of valid evidence, delay, discovery disputes | Establish provenance and corroboration so authenticity survives challenge |

#### Why This Is Hard

- **Quality:** Modern generators can defeat casual human inspection. Human accuracy at spotting fakes is often near chance in published studies [Inference: results vary by study, media type, and audience].
- **Detector brittleness:** Detectors trained on one generator often generalize poorly to new generators. Re-encoding, resizing, and social-media compression erase fine-grained artifacts.
- **Arms race:** Generators are trained, directly or indirectly, to evade detectors.
- **Evidence degradation:** Screenshots, forwarded messages, and platform-recompressed files lose metadata and original structure.
- **Interpretation risk:** Genuine media can contain apparent anomalies (compression, beautification filters, noise reduction, accessibility "enhancements") that mimic fakery.

---

### Authentication Framework

#### Four Evidence Layers

(svg_diagram) The diagram shows four evidence layers feeding a weighted conclusion.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img">
<title>Layered Media Authentication Model (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Layered Media Authentication Model (svg_diagram)</text>
<rect x="20" y="55" width="200" height="175" rx="8" fill="#e8f1fb" stroke="#2f6fb0" stroke-width="2" />
<text x="120" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a3a5c">1. Provenance</text>
<text x="120" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Native file from origin</text>
<text x="120" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Chain of custody</text>
<text x="120" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Hash and trusted timestamp</text>
<text x="120" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Signed provenance data</text>
<text x="120" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Platform and device records</text>
<rect x="235" y="55" width="200" height="175" rx="8" fill="#eaf6ec" stroke="#3b8a4a" stroke-width="2" />
<text x="335" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1d4a27">2. Container and Metadata</text>
<text x="335" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">File structure and codecs</text>
<text x="335" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Encoder and producer strings</text>
<text x="335" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Edit and revision history</text>
<text x="335" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Timestamp consistency</text>
<text x="335" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Device identifiers</text>
<rect x="450" y="55" width="200" height="175" rx="8" fill="#fdf3e1" stroke="#c98a1b" stroke-width="2" />
<text x="550" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5c3d08">3. Content Analysis</text>
<text x="550" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Visual and acoustic artifacts</text>
<text x="550" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Sensor noise (PRNU), ENF</text>
<text x="550" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Lip-sync and physics checks</text>
<text x="550" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Detector scores</text>
<text x="550" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">with stated error rates</text>
<rect x="665" y="55" width="200" height="175" rx="8" fill="#f3e9fa" stroke="#7a45a8" stroke-width="2" />
<text x="765" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3d1f58">4. Corroboration</text>
<text x="765" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Phone and system logs</text>
<text x="765" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Witnesses with knowledge</text>
<text x="765" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Calendar, badge, location data</text>
<text x="765" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Independent copies</text>
<text x="765" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Financial records</text>
<line x1="120" y1="230" x2="120" y2="272" stroke="#444444" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="335" y1="230" x2="335" y2="272" stroke="#444444" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="550" y1="230" x2="550" y2="272" stroke="#444444" stroke-width="2" marker-end="url(#arrow3)" />
<line x1="765" y1="230" x2="765" y2="272" stroke="#444444" stroke-width="2" marker-end="url(#arrow3)" />
<rect x="20" y="275" width="845" height="70" rx="8" fill="#fbe9e9" stroke="#b33a3a" stroke-width="2" />
<text x="442" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a1b1b">Weighted conclusion</text>
<text x="442" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Supports authenticity | Supports manipulation | Inconclusive, each with stated assumptions and limitations</text>
</svg>

#### Layer Definitions

| Layer | Question answered | Strength | Weakness |
| --- | --- | --- | --- |
| Provenance | Where did it come from, and who handled it? | Often decisive when documented from the origin | Cannot be reconstructed after the fact if the source was lost |
| Container and metadata | Does the file's internal structure fit the claimed origin? | Cheap, objective, repeatable | Metadata is easy to edit or strip |
| Content analysis | Does the signal itself show manipulation or synthesis? | Can find fakes with clean metadata | Probabilistic, sensitive to compression and new generators |
| Corroboration | Do independent records and witnesses agree? | Hard for a forger to fake all of it | Depends on availability of independent records |

#### Investigation Decision Flow

```mermaid
flowchart TD
    A[Item received or flagged] --> B[Preserve: obtain native file from origin if possible]
    B --> C[Hash with SHA-256 and record chain of custody]
    C --> D[Work only on forensic copies]
    D --> E{Signed provenance data present and valid?}
    E -- Yes --> F[Verify signer, certificate, and hash binding]
    E -- No --> G[Record absence, do not treat as proof of fakery]
    F --> H[Container and metadata analysis]
    G --> H
    H --> I[Content analysis with validated tools and documented settings]
    I --> J[Corroborate with logs, records, and witnesses]
    J --> K{Findings consistent across layers?}
    K -- Yes --> L[Form opinion with stated limits]
    K -- No --> M[Investigate conflicts, widen sources, seek second examiner]
    M --> J
    L --> N[Report with methods, error rates, and alternatives considered]
```

---

### Evidence Acquisition and Preservation

The strongest authentication position is built at acquisition. Once a file has been forwarded, recompressed, or screenshotted, information is permanently lost.

#### Acquisition Priorities

1. **Original device or account.** Image the phone, laptop, or recorder holding the original, or collect from the cloud account or conferencing platform with appropriate legal authority.
2. **Native format.** Obtain the original file (for example, the camera or recorder file, not a messaging-app re-share). Collect platform logs, call detail records, and meeting metadata.
3. **Multiple independent copies.** Compare copies from different custodians or systems. Differences are leads.
4. **Hash immediately.** Compute SHA-256 on receipt and after each transfer. Record who, when, how, and with what tool.
5. **Trusted timestamping.** Where appropriate, apply an RFC 3161 timestamp or comparable method to prove the file existed in a given state at a given time.
6. **Preserve context.** Keep surrounding messages, email headers, delivery paths, and account identifiers.

Relevant guidance includes ISO/IEC 27037 (identification, collection, acquisition, and preservation of digital evidence), ISO/IEC 27041, 27042, and 27043 (assurance, analysis and interpretation, and investigation principles), and Scientific Working Group on Digital Evidence (SWGDE) best-practice documents for image, video, and audio authentication. Check current versions.

#### Platform-Specific Considerations

| Source | Preservation note |
| --- | --- |
| Messaging apps | Forwarded media is typically recompressed, and metadata is often stripped. Seek the sender's original and the device database. |
| Video conferencing | Request platform logs, participant lists, join and leave times, IP addresses, and any cloud recording. Locally recorded screen captures carry little provenance. |
| Voicemail and phone systems | Collect carrier call detail records and PBX logs alongside the audio. |
| Email attachments | Preserve full headers and the message container, not just the attachment. |
| Social media | Capture the post, account ID, URL, timestamps, and platform-provided identifiers. Content may later be deleted or edited. |

---

### Provenance Technologies

#### Cryptographic Hashing and Digital Signatures

A cryptographic hash such as SHA-256 maps a file to a fixed-length digest. Any change to the file changes the digest with overwhelming probability. A hash proves a file has not changed since it was hashed. It does not prove the file was genuine when hashed. A digital signature binds a hash to the signer's private key, so a verifier can confirm both integrity and signer identity, provided the signer's certificate is trusted.

#### Content Credentials and C2PA

The Coalition for Content Provenance and Authenticity (C2PA) publishes an open technical standard for signed provenance manifests, marketed to consumers as Content Credentials. A manifest records assertions (such as capture device, editing actions, and use of generative AI) and cryptographically binds them to the asset using hashes and signatures, with an X.509 certificate chain identifying the signer. Some cameras, editing tools, and generative-AI products can attach these credentials [Inference: adoption varies by vendor and changes over time].

| Observation | Interpretation |
| --- | --- |
| Valid manifest, trusted signer, hash matches | The asset is unchanged since signing, and the signer asserts the recorded history |
| Valid manifest, claim "generated by AI" | Supports synthetic origin, subject to signer trust |
| Manifest present but hash mismatch or invalid signature | The asset or manifest was altered after signing, so investigate |
| No manifest | Unremarkable today, because most genuine media lacks one. Not evidence of fakery |
| Manifest stripped by platform | Common on re-upload. Seek an earlier copy |

#### Watermarking

Some generators embed invisible watermarks (for example, Google's SynthID) or visible labels. A detected watermark is useful positive evidence of synthesis by that system. Its absence means little, since many generators do not watermark, and watermarks can be degraded by editing, re-encoding, or adversarial removal [Inference: robustness varies by method].

#### Limits of Provenance

Provenance records who vouched for content, not whether the depicted event is true. A genuine camera can photograph a staged scene or a displayed screen, and a compromised signer can sign anything.

---

### Technical Analysis Methods

#### Container and Metadata Analysis

| Check | What to look for |
| --- | --- |
| File hashes and duplicates | Identical content under different names or timestamps |
| Format structure | Atom or box layout (MP4), chunk layout (WAV), segment layout (JPEG), cross-reference tables and incremental updates (PDF) |
| Encoder and producer strings | Software tags inconsistent with claimed origin (for example, a "phone video" encoded by a desktop editor) |
| Timestamps | Creation, modification, and embedded capture times that disagree with each other or with the claimed event |
| Device identifiers | Make, model, firmware, and lens data inconsistent with the claimed device |
| Thumbnails and embedded previews | Thumbnail content that differs from the main image |
| Edit history | XMP history, layers, and revision records |

Metadata can be forged easily, so a clean metadata profile does not authenticate an item, and an odd one is a lead rather than a conclusion.

#### Image Analysis

- **Sensor pattern noise (PRNU).** Camera sensors imprint a faint, device-specific multiplicative noise pattern. A model of the sensor fingerprint $\hat{K}$ is estimated from reference images, and a questioned image's noise residual is compared to it. A simplified form is $I = I_0(1 + K) + \Theta$, where $I_0$ is the noiseless image, $K$ the fingerprint, and $\Theta$ other noise. The residual is $W = I - F(I)$ with $F$ a denoising filter. The maximum-likelihood estimate over $N$ reference images is:

$$\hat{K} = \frac{\sum_{i=1}^{N} W_i I_i}{\sum_{i=1}^{N} I_i^{2}}$$

Correlation (or peak-to-correlation energy) between the questioned residual and $\hat{K} \cdot I$ supports or contradicts the claim that a specific camera produced the image. Fully synthetic images lack a camera's PRNU, but processing, resizing, and compression weaken it.

- **Compression analysis.** Double JPEG quantization, inconsistent blocking grids, and mismatched quantization tables can indicate regional editing. Error level analysis is a quick visual aid with a high false-positive rate and should not be a sole basis for opinion.
- **Color filter array (CFA) consistency.** Demosaicing leaves periodic correlations that splices or synthesized regions may disrupt.
- **Frequency-domain artifacts.** Upsampling layers in some generators leave periodic peaks in the Fourier spectrum. The azimuthally averaged power spectrum $P(k)$ is one diagnostic [Inference: modern diffusion pipelines show weaker or different signatures, and artifacts vary by model].
- **Geometric and physical consistency.** Shadow directions, specular highlights in eyes, vanishing points, perspective, and reflections.
- **Semantic checks.** Anatomical errors, garbled text, inconsistent jewelry or background details. These are common in older generators and less reliable as generators improve.

#### Video Analysis

- **Temporal consistency.** Flicker around faces, unstable boundary blending, identity drift across frames.
- **Lip-sync and phoneme-viseme alignment.** Mismatch between mouth shapes and the audio track.
- **Physiological signals.** Remote photoplethysmography (rPPG) extracts a pulse-related signal from skin color changes. Some synthetic faces lack coherent signals, though reliability depends on lighting and compression.
- **Head pose and 3D consistency.** Inconsistent geometry between the face region and head or body.
- **Codec forensics.** Group-of-pictures (GOP) structure anomalies, double compression, and mixed frame-rate or timebase artifacts can reveal splicing or re-encoding.
- **Live-call indicators.** Real-time face swaps may fail under occlusion (hand across the face), extreme profile views, or rapid lighting change. Requesting such actions on a call is a practical live test, but sophisticated tools may handle them.

#### Audio Analysis

- **Spectral and cepstral features.** Features such as linear-frequency cepstral coefficients (LFCC) and constant-Q cepstral coefficients (CQCC) are used in synthetic-speech and spoofing detectors. The ASVspoof challenge series provides public benchmarks.
- **Vocoder artifacts.** Neural vocoders may leave periodic or band-limited traces.
- **Prosody and breathing.** Unnatural rhythm, missing breaths, or consistent micro-timing.
- **Room acoustics and background.** Reverberation or noise-floor discontinuities at splice points.
- **Electric Network Frequency (ENF) analysis.** Mains-powered recordings can capture small fluctuations around the nominal grid frequency (60 Hz in the Philippines and the U.S., 50 Hz in many other countries). Comparing the extracted ENF trace with grid reference logs can help verify recording time, or reveal edits. It requires suitable recordings and reference data, and many battery-powered recordings lack usable ENF.
- **Forensic speaker comparison.** Determining whether a voice belongs to a particular person is a specialist discipline. Voice-clone attacks can defeat both listeners and automatic speaker verification, so any opinion needs a qualified expert and documented limitations.

#### Document and Invoice Forensics (Synthetic Documents)

| Indicator | Why it matters |
| --- | --- |
| Producer or creator strings inconsistent with the issuer's usual systems | A vendor that normally issues from an ERP but whose PDF shows an image editor or generic library |
| Single flattened image inside a PDF, no text layer | Common for generated or edited "scans" |
| Creation date after the stated invoice date, or modification after creation | Suggests post-hoc preparation |
| Multiple `%%EOF` markers or incremental updates | The PDF was edited and re-saved |
| Font substitution, kerning or alignment irregularities | Spliced numbers or text |
| Image noise inconsistent between regions | Local editing or inpainting |
| Content errors (invalid tax IDs, impossible bank routing details, address and postcode mismatch) | Generators often get structured identifiers wrong |
| Sequence anomalies (invoice numbers, PO references) versus the vendor's known sequence | Fabricated documents rarely fit the real numbering pattern |

For documents, content checks against the ledger, vendor master, bank records, and the counterparty's own copy are often more decisive than pixel analysis.

---

### Detector Performance and Interpretation

#### Metrics

| Metric | Meaning |
| --- | --- |
| True positive rate (TPR) | Share of synthetic items correctly flagged |
| False positive rate (FPR) | Share of genuine items wrongly flagged |
| AUC | Ranking quality across all thresholds, not an operating-point accuracy |
| Equal error rate (EER) | Threshold where false accept and false reject rates are equal, common in audio spoofing |
| Calibration | Whether a reported score of 0.9 corresponds to roughly 90% of such items being synthetic. Many detectors are poorly calibrated |

Published detector accuracy is usually measured on benchmark datasets that do not match casework (different generators, compression, languages, speakers, devices). Performance on your exhibit can be substantially worse [Inference: the gap depends on how far the exhibit's conditions are from the training and test data]. Validate tools on data resembling the case and report results honestly.

#### Why Base Rates Matter: Bayesian Reasoning

A detector flag must be combined with the prior probability that the item is synthetic. Using Bayes' theorem:

$$P(S \mid +) = \frac{\text{TPR}\cdot \pi}{\text{TPR}\cdot \pi + \text{FPR}\cdot (1-\pi)}$$

where $S$ means "synthetic," $+$ means "detector flagged," and $\pi$ is the prior probability of synthesis. In odds form:

$$\underbrace{\frac{P(S\mid +)}{P(\bar{S}\mid +)}}_{\text{posterior odds}} = \underbrace{\frac{\pi}{1-\pi}}_{\text{prior odds}} \times \underbrace{\frac{\text{TPR}}{\text{FPR}}}_{\text{likelihood ratio}}$$

**Example**

A detector has TPR $= 0.90$ and FPR $= 0.05$ on data resembling the case, so the likelihood ratio is $0.90/0.05 = 18$. In a large population of audio clips where only 2% are synthetic ($\pi=0.02$):

- Prior odds $= 0.02/0.98 \approx 0.0204$.
- Posterior odds $= 0.0204 \times 18 \approx 0.367$.
- Posterior probability $= 0.367/1.367 \approx 0.269$.

So a flagged clip is synthetic with only about 27% probability. A "90% accurate" detector does not mean a flag is 90% reliable.

```python
def posterior_synthetic(prior, tpr, fpr, flagged=True):
    """P(synthetic | detector result) via Bayes' theorem."""
    if flagged:
        num = tpr * prior
        den = num + fpr * (1 - prior)
    else:
        num = (1 - tpr) * prior
        den = num + (1 - fpr) * (1 - prior)
    return num / den

tpr, fpr = 0.90, 0.05
for prior in (0.01, 0.02, 0.10, 0.30):
    p_flag = posterior_synthetic(prior, tpr, fpr, flagged=True)
    p_clear = posterior_synthetic(prior, tpr, fpr, flagged=False)
    print(f"prior={prior:.2f}  P(S|flag)={p_flag:.3f}  P(S|no flag)={p_clear:.4f}")
```

**Output**

```plaintext
prior=0.01  P(S|flag)=0.154  P(S|no flag)=0.0011
prior=0.02  P(S|flag)=0.269  P(S|no flag)=0.0021
prior=0.10  P(S|flag)=0.667  P(S|no flag)=0.0113
prior=0.30  P(S|flag)=0.885  P(S|no flag)=0.0396
```

The prior is context-dependent. For a clip received through a suspicious channel with other red flags, $\pi$ is much higher than for a random file from a regulated recording system. That is why contextual corroboration changes how much a detector result should weigh.

#### Combining Independent Evidence

If findings are conditionally independent given the hypothesis, likelihood ratios multiply, or equivalently log-likelihood ratios add:

$$\text{LR}_{\text{total}} = \prod_{j=1}^{m} \text{LR}_j, \qquad \log \text{LR}_{\text{total}} = \sum_{j=1}^{m} \log \text{LR}_j$$

This holds only if the pieces of evidence are truly independent. Two detectors trained on similar data, or two metadata checks reading the same field, are not independent. Multiplying their results overstates certainty.

#### Verbal Scales for Opinions

Evaluative reporting frameworks (for example, ENFSI guidance on evaluative reporting) map likelihood ratios to verbal expressions. An approximate illustration:

| Approximate LR | Verbal expression of support |
| --- | --- |
| 1 | Neutral, does not help either side |
| 2–10 | Weak or limited |
| 10–100 | Moderate |
| 100–1,000 | Moderately strong |
| 1,000–10,000 | Strong |
| above 10,000 | Very strong |

[Unverified: exact band boundaries differ across organizations. Use your jurisdiction's or organization's accepted scale.] Report support for competing propositions (for example, "the recording is an unaltered capture of a real call" versus "the recording is partly or wholly synthetic") rather than a bare statement that something "is fake."

---

### Worked Example: File Triage Script

This vendor-neutral Python sketch computes a hash, extracts container metadata, and records neutral flags for follow-up. It is a triage aid, not an authentication opinion. Library behavior and metadata fields vary by file type and version.

```python
import hashlib
import json
import subprocess
from datetime import datetime, timezone
from pathlib import Path

from PIL import ExifTags, Image
from pypdf import PdfReader


def sha256(path: str, chunk: int = 1 << 20) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(chunk), b""):
            h.update(block)
    return h.hexdigest()


def image_meta(path: str) -> dict:
    with Image.open(path) as im:
        exif = im.getexif()
        tags = {ExifTags.TAGS.get(k, str(k)): str(v) for k, v in exif.items()}
        return {"format": im.format, "size": im.size, "exif": tags}


def video_audio_meta(path: str) -> dict:
    cmd = ["ffprobe", "-v", "quiet", "-print_format", "json",
           "-show_format", "-show_streams", path]
    out = subprocess.run(cmd, capture_output=True, text=True, check=True)
    return json.loads(out.stdout)


def pdf_meta(path: str) -> dict:
    reader = PdfReader(path)
    info = {k: str(v) for k, v in (reader.metadata or {}).items()}
    raw = Path(path).read_bytes()
    return {"pages": len(reader.pages), "info": info,
            "eof_markers": raw.count(b"%%EOF")}


def triage(path: str) -> dict:
    p = Path(path)
    st = p.stat()
    report = {
        "file": p.name,
        "sha256": sha256(path),
        "bytes": st.st_size,
        "fs_modified_utc": datetime.fromtimestamp(st.st_mtime, timezone.utc).isoformat(),
        "flags": [],
    }
    ext = p.suffix.lower()
    if ext in {".jpg", ".jpeg", ".png", ".tif", ".tiff", ".webp"}:
        meta = image_meta(path)
        report["meta"] = meta
        if not meta["exif"]:
            report["flags"].append("no_exif_metadata (common after re-upload; not proof of fakery)")
        elif "Software" in meta["exif"]:
            report["flags"].append(f"software_tag: {meta['exif']['Software']}")
    elif ext in {".mp4", ".mov", ".m4a", ".wav", ".mp3", ".mkv"}:
        meta = video_audio_meta(path)
        report["meta"] = meta
        tags = meta.get("format", {}).get("tags", {})
        if "encoder" in tags:
            report["flags"].append(f"encoder_tag: {tags['encoder']}")
    elif ext == ".pdf":
        meta = pdf_meta(path)
        report["meta"] = meta
        if meta["eof_markers"] > 1:
            report["flags"].append("multiple_eof_markers (incremental updates present)")
        info = meta["info"]
        if info.get("/CreationDate") and info.get("/ModDate") \
                and info["/CreationDate"] != info["/ModDate"]:
            report["flags"].append("modified_after_creation")
    return report


if __name__ == "__main__":
    print(json.dumps(triage("exhibit_017.pdf"), indent=2))
```

**Output (hypothetical)**

```plaintext
{
  "file": "exhibit_017.pdf",
  "sha256": "9f2c...e41a",
  "bytes": 184322,
  "fs_modified_utc": "2026-11-10T03:12:44+00:00",
  "flags": [
    "multiple_eof_markers (incremental updates present)",
    "modified_after_creation"
  ],
  "meta": {
    "pages": 1,
    "info": {"/Producer": "Example PDF Library 1.2", "/CreationDate": "D:20261104090000Z", "/ModDate": "D:20261109221500Z"},
    "eof_markers": 2
  }
}
```

**Interpretation:** the flags show the invoice PDF was edited and re-saved after creation. A genuine vendor invoice may be legitimately revised, so the next step is to compare it with the vendor's own copy, the ERP posting, and the approval trail. The hash goes in the chain-of-custody log, and the original file is left untouched.

---

### Worked Example: Disputed Executive Voice Recording

**Scenario.** During an investigation into an unauthorized vendor payment, a whistleblower supplies a 90-second audio file in which a senior executive appears to instruct a subordinate to "move the payment before the audit." The executive says the voice is a clone.

| Step | Action | Finding (hypothetical) |
| --- | --- | --- |
| 1. Preserve | Request the original from the recipient's phone. Image the device under counsel's direction. Hash the file | Original is an app-recorded `.m4a`, hash recorded. The whistleblower's copy came via a messaging app and has a different hash |
| 2. Provenance | Compare the original with the forwarded copy | Forwarded copy is recompressed. Content is otherwise identical |
| 3. Container | Inspect encoder, timestamps, and device tags | Encoder and device tags match the phone's recording app. Creation time falls on the stated date |
| 4. Telephony records | Obtain carrier call detail records and PBX logs | A 93-second call from the executive's registered number to the subordinate is logged at the matching time |
| 5. Content analysis | Run two validated spoofing detectors and a manual spectral review | Both detectors score low-risk, and the review finds no splice discontinuities. Detector validation on similar compressed telephone audio shows an estimated FPR near 6% |
| 6. ENF | Check for a usable ENF trace | Phone-recorded call audio contains no usable trace, so ENF is inconclusive |
| 7. Corroboration | Interview the subordinate, review email and approval timestamps | Subordinate recalls the instruction. The payment was released the following morning, consistent with the audio |
| 8. Voice comparison | Engage a qualified forensic speaker-comparison expert | Expert reports support for the same-speaker proposition at a stated level, with limitations noted for telephone-band audio |

**Conclusion of the example:** The convergence of device provenance, carrier logs, witness testimony, and unremarkable technical analysis supports authenticity far more strongly than any detector score. The report should state limits: the detectors have nonzero error rates, ENF was unusable, and a sophisticated real-time voice clone played into a call cannot be completely excluded by audio analysis alone, so the carrier records and the witness account carry most of the weight. [Inference: the relative weights here are an illustration, and actual weighting depends on the evidence.]

---

### Legal and Evidentiary Framework

Applicability varies by jurisdiction, forum, and engagement type. Confirm with counsel.

#### U.S. Federal Rules of Evidence (Orientation)

| Rule | Relevance |
| --- | --- |
| FRE 901(a), 901(b) | Authentication requires evidence sufficient to support a finding that the item is what the proponent claims. Examples include testimony of a witness with knowledge (901(b)(1)), distinctive characteristics (901(b)(4)), and a process or system producing an accurate result (901(b)(9)) |
| FRE 902(13), 902(14) | Self-authentication of certain machine-generated electronic records and data copied from devices, shown by certification and hash verification |
| FRE 104(b) | Authenticity is generally a conditional-relevance question. The court asks whether a reasonable jury could find the item authentic, and the jury weighs the rest |
| FRE 702 | Expert opinions must rest on sufficient facts or data, reliable methods, and reliable application. The December 2023 amendment stresses the proponent's burden to show this is more likely than not met |
| FRE 403 | Court may exclude evidence whose probative value is substantially outweighed by unfair prejudice or confusion |
| FRE 1002 | The original writing, recording, or photograph is generally required to prove its content, subject to exceptions |

#### Rulemaking on AI Evidence and Deepfakes

The federal evidence-rules process has been actively considering AI-related changes. As of searches run for this item:

- Proposed Rule 707 (Machine-Generated Evidence) would require machine output offered without an expert, and that would fall under Rule 702 if given by a human witness, to meet Rule 702's reliability requirements before admission. The proposed text would let a court admit such evidence only if it satisfies Rule 702's requirements. The Advisory Committee approved it for public comment in May 2025, and in May 2026 it decided to gather further input rather than advance it, including a fall 2026 mini-conference. [natlawreview](https://natlawreview.com/article/new-evidence-rule-707-would-set-standards-ai-generated-courtroom-evidence)[lexvisio](https://www.lexvisio.com/article/2026/08/26/federal-rules-committee-still-reviewing-ai-expert-witnesses)
- Proposed Rule 901(c), aimed at deepfakes, has been drafted but not finally approved, and the Committee declined to publish it for public comment. The draft uses a two-step structure: the challenger must first offer evidence sufficient to support a finding that the item is a deepfake, and the proponent must then show the item is more likely than not authentic. The Committee also acknowledged that the draft does not address the separate risk that awareness of deepfakes leads jurors to distrust genuine evidence. [- with readers working within the Insurance industries +3](https://www.mondaq.com/unitedstates/court-procedure/1803862/federal-evidence-rulemaking-on-ai-hits-pause-an-edva-update)
- [Unverified: the outcome of the fall 2026 mini-conference and any later Committee action. Confirm current status on the U.S. Courts website before relying on it.]

Until any rule changes take effect, parties rely on existing Rules 901, 702, 403, and the court's inherent authority. Courts have also addressed synthetic-media claims in individual cases. For example, a 2023 California state-court dispute over alleged deepfakes of a public figure was reported to have rejected a blanket "it might be a deepfake" objection, and a 2025 California state-court matter was reported to have ended in sanctions over submitted deepfake evidence [Unverified: confirm case names, courts, and holdings before citing].

#### Other Regimes (Orientation)

| Area | Reference |
| --- | --- |
| Philippines | Rules on Electronic Evidence (A.M. No. 01-7-01-SC) on authentication of electronic documents and ephemeral communications. Rule on Cybercrime Warrants (A.M. No. 17-11-03-SC). Cybercrime Prevention Act (RA 10175). Data Privacy Act (RA 10173) |
| EU | EU AI Act transparency obligations for deepfake disclosure under Article 50 [Unverified: application dates and any amendments, so verify current timing]. GDPR for biometric and personal data in analysis |
| Digital evidence standards | ISO/IEC 27037, 27041, 27042, 27043. SWGDE best practices. Laboratory accreditation under ISO/IEC 17025 where applicable |
| Financial regulators | FinCEN alert on deepfake media fraud (U.S.), plus equivalent supervisory guidance in other jurisdictions |
| Privacy | Voice and face data are biometric or sensitive data in many jurisdictions, so check lawful basis and cross-border transfer rules before sending files to external tools |

#### Expert Testimony Considerations

- Methods must be testable, documented, peer-reviewed or generally accepted where possible, and have known or estimable error rates (the *Daubert* factors, as applied under Rule 702).
- Commercial "AI detector" outputs are hearsay-like black boxes unless the examiner understands, validates, and can explain them. Reliance on a vendor's score alone invites exclusion.
- The expert should explain competing hypotheses, alternative explanations (for example, noise suppression or beautification filters), and what the analysis cannot show.

---

### Fraud Prevention and Response Controls

Authentication after the fact is expensive. Preventive controls reduce exposure.

| Control | Purpose |
| --- | --- |
| Out-of-band callback verification using a directory number, not one supplied in the request | Defeats voice and video impersonation for payment and bank-detail changes |
| Dual authorization and payment-amount tiering | A single deceived employee cannot release large transfers |
| Code words or challenge questions for executives' payment instructions | Adds a shared secret that a cloner lacks |
| Vendor master change controls with independent verification | Stops fake vendor onboarding and bank-detail swaps |
| Prohibit authorizing payments solely by voice, chat, or video | Removes the vulnerable channel |
| Liveness and device-intelligence checks in onboarding | Counter synthetic-identity and injected-video attacks |
| Training with simulated deepfake scenarios | Improves employee escalation behavior |
| Secure meeting practices (authenticated participants, waiting rooms, recording policies) | Improves provenance of meetings that matter |
| Logging and retention of call and meeting metadata | Enables later corroboration |

#### Incident Response Outline for a Suspected Synthetic-Media Fraud

1. **Contain.** Stop or recall payments immediately (contact the bank, and where applicable the correspondent bank). Speed strongly affects recovery chances.
2. **Preserve.** Capture call logs, recordings, emails, meeting artifacts, and endpoint data. Hash and log everything.
3. **Escalate.** Notify legal counsel, the incident response lead, and, as appropriate, insurers and law enforcement or financial-crime reporting channels.
4. **Investigate.** Apply the layered authentication framework above, and trace the payment destination accounts.
5. **Remediate.** Close the control gap, and review similar requests across the prior period.
6. **Report.** Document facts, evidence, and limitations for management, auditors, and regulators.

---

### Practice Management

#### Tool and Method Validation

- Maintain a written validation file for each tool: version, intended use, test data, results, known failure modes, and date of validation.
- Test on material that resembles casework (codecs, bitrates, languages, accents, devices, compression levels). Include genuine items to measure false positives.
- Re-validate after any tool or model update, and after major new generators appear.
- Keep the software, versions, settings, and command history for each analysis so another examiner can reproduce it.
- Use blind peer review or a second examiner on contested or high-stakes items.

#### Staffing and Engagement Structure

| Role | Contribution |
| --- | --- |
| Digital forensic examiner | Acquisition, container and metadata analysis |
| Multimedia or audio-video forensic specialist | Image, audio, and video authentication opinions |
| Forensic accountant | Financial corroboration, transaction tracing, loss quantification |
| Forensic speaker-comparison expert | Voice identification opinions where needed |
| Legal counsel | Privilege, admissibility, regulatory notification, engagement direction |
| Privacy and security officer | Biometric data handling, tool and vendor approval |

Engage specialists through counsel where appropriate to support privilege and work-product protections, and document who directed the work.

#### Reporting Standards

A defensible report includes:

- Description of the item as received, with hash values and chain of custody
- The propositions tested (including the opponent's likely alternative)
- Methods and tools, with versions and validation references
- Results for each layer, including those that did not support the conclusion
- Stated error rates, limitations, and assumptions
- The opinion expressed with calibrated language (for example, "the findings are more likely if the recording is an unaltered capture than if it is synthetic, with moderately strong support")
- What additional information would change the conclusion

**Example of cautious conclusion language**

> The examined file is consistent with an unaltered recording produced by the recording application on the identified device. Detection tools did not identify indicators of synthesis, but their validated false-negative rate on comparable material is non-trivial. Carrier records and witness testimony independently corroborate the call. The analysis cannot exclude every form of real-time voice conversion, and weight should be placed on the combined evidence rather than on any single test.

#### Key Performance Indicators

- Time from receipt of a flagged item to documented preservation
- Share of exhibits with native-source acquisition rather than forwarded copies
- Share of conclusions supported by at least two independent evidence layers
- Tool validation currency (days since last validation)
- Second-examiner concordance rate on contested items
- Incident response time to payment recall

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating a detector score or an "AI probability" as proof of fakery or of authenticity.
- Working on forwarded or screenshotted copies when the original was obtainable.
- Altering or opening original files without a forensic copy and hash.
- Relying on metadata alone, even though it is easily edited or stripped.
- Ignoring base rates and the false-positive burden of detectors.
- Multiplying likelihood ratios from correlated tests.
- Applying benchmark accuracy to case media without validation.
- Dismissing genuine evidence because a party claims it is fake, without a structured analysis.
- Sending sensitive or biometric material to third-party tools without privacy and privilege review.
- Presenting opinions with certainty beyond what the evidence and methods support.

**Best Practices**

- Preserve at the source, hash immediately, and keep a documented chain of custody.
- Work in layers: provenance, container, content, corroboration.
- Frame findings against competing propositions and state limitations.
- Validate tools on case-like data, and report error rates.
- Use preventive financial controls so the authentication problem arises less often.
- Seek independent records (carrier, platform, ERP, banking) because forgers rarely control all of them.
- Use a second examiner for contested items, and keep specialists engaged through counsel.
- Re-check rule and standard status periodically, because both are changing.

---

### Conclusion

Synthetic media turns authentication from a formality into a core investigative discipline. Forensic accountants face fabricated evidence, impersonation-driven payment fraud, and the opposite risk, where genuine evidence is dismissed as fake. The most defensible approach combines source-level preservation, provenance verification, container and content analysis with validated tools, and independent corroboration, then expresses the result as calibrated support for competing propositions. Detector outputs are inputs to judgment, and base rates, error rates, and limitations must be stated. Preventive controls such as callback verification and dual authorization remain the most cost-effective defense. Because evidence rules, provenance standards, and generation technology are all moving, practitioners should document methods carefully and revisit their protocols regularly.

---

### Related Topics

**Next Steps**

- Digital forensics fundamentals: imaging, hashing, and chain of custody (ISO/IEC 27037)
- Content provenance standards: C2PA Content Credentials and trusted timestamping
- Forensic audio analysis: ENF, speaker comparison, and ASVspoof-style spoofing detection
- Forensic image and video authentication: PRNU, compression forensics, and temporal analysis
- Business email compromise and payment-diversion fraud investigation
- Synthetic identity fraud and KYC liveness controls
- Admissibility of expert and machine-generated evidence (FRE 702, proposed FRE 707 and 901(c))
- Likelihood-ratio frameworks for evaluative reporting
- Expert witness practice and report writing
- Incident response and wire recall procedures for payment fraud
- AI governance and model validation for forensic tools (NIST AI RMF, ISO/IEC 42001)