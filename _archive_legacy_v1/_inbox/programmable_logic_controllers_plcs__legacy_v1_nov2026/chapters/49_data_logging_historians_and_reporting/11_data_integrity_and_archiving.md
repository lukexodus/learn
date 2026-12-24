## Data Integrity and Archiving


### Overview

A historian full of numbers is only useful if those numbers can be trusted today and will still be trustworthy, readable, and retrievable years from now. **Data integrity** is the assurance that recorded data is complete, consistent, accurate, and unaltered from the moment of generation through its entire retention period. **Archiving** is the controlled, long-term preservation of that data, together with the context needed to interpret it, on media and in formats chosen for durability rather than speed.

For PLC-based systems, the integrity chain runs through several links, each of which can fail independently:

- sensor and I/O channel
- PLC logic and local buffer
- network transport
- gateway or driver
- historian database
- backup
- long-term archive
- retrieval and reporting

**Key Points**

- Integrity must be designed in at every stage. A strong archive cannot repair data that was wrong or incomplete when it was captured.
- Preserve **raw data immutably**. Corrections, annotations, and recalculations are stored as new, attributed, reasoned records. They never overwrite the original.
- Attach **context** to every value: quality, timestamp, source, sequence number, units, and configuration version.
- Use **sequence numbers and acknowledgements** so that data lost during network or server outages can be detected and recovered.
- **Backup is not archive.** Backup restores a system after failure. An archive preserves records for long-term, auditable retrieval.
- Protect archives with **immutable storage**, **cryptographic hashes**, and **independent copies**. Verify them periodically (fixity checks), not just when a restore is needed.
- Archive in **open, documented formats** with metadata, so the data stays interpretable after the original software is gone.
- **Test restores and retrievals.** An untested backup or archive is an assumption, not a control.
- Regulated industries add requirements for audit trails, electronic signatures, retention periods, and validation.

---

### Core Concepts

#### Dimensions of Data Integrity

| Dimension | Meaning | Typical PLC/Historian Failure |
| --- | --- | --- |
| Accuracy | Value reflects the true process state within stated uncertainty | Drifted sensor, wrong scaling, stale value |
| Completeness | All expected records are present | Gaps from network outage, buffer overflow, historian downtime |
| Consistency | Same data agrees across systems and copies | Mismatched PLC log vs historian, replica divergence |
| Validity | Values conform to defined ranges, types, and rules | Out-of-range counts, NaN, wrong units |
| Timeliness | Data is available within the required latency, with correct timestamps | Unsynchronized clocks, late back-filled data |
| Authenticity | Data originates from the claimed source and is unaltered | Spoofed data, manual edits, tampered archives |
| Durability | Data survives failures and time | Media failure, bit rot, format obsolescence |

#### ALCOA+ Principles

ALCOA+ is a data-integrity framework used by regulators in life sciences and widely adopted elsewhere. It states that records must be:

| Principle | Meaning | Engineering Implementation |
| --- | --- | --- |
| Attributable | Who or what created or changed the data | Source ID, unique user IDs, audit trail |
| Legible | Readable and understandable | Open formats, tag dictionary, units |
| Contemporaneous | Recorded when the event occurred | Source timestamps from synchronized clocks |
| Original | The first capture, or a certified true copy | Immutable raw store, hash verification |
| Accurate | Free from errors, with corrections documented | Quality flags, validated calibration, audited corrections |
| Complete (+) | All data, including repeats and re-runs | Sequence numbers, gap detection |
| Consistent (+) | Chronological, with consistent time and format | UTC storage, schema versioning |
| Enduring (+) | Lasts through the retention period | Archive media, migration plan |
| Available (+) | Retrievable for review and inspection | Indexed archive, tested retrieval |

#### Data Lifecycle

Data moves through generation, capture, processing, review, reporting, active storage, archiving, retrieval, and finally destruction. Each stage has its own integrity risks and controls.

```mermaid
flowchart LR
    A["Generation: sensor and I/O channel"] --> B["Capture: PLC range check, quality flag, seq no, CRC"]
    B --> C["Local ring buffer: store and forward"]
    C --> D["Secure transport: OPC UA Sign+Encrypt or TLS"]
    D --> E{"Ack received?"}
    E -->|"No"| C
    E -->|"Yes"| F["Historian: idempotent append-only insert"]
    F --> G["Audit trail and hash chain"]
    G --> H["Backup and replica"]
    H --> I["Archive: WORM storage plus manifest"]
    I --> J["Periodic fixity check"]
    J -->|"Mismatch"| K["Restore from second copy and raise incident"]
    J -->|"Match"| L["Retention review and controlled disposal"]
```

#### Threat Model for Logged PLC Data

| Threat | Example | Primary Controls |
| --- | --- | --- |
| Sensor/I/O fault | Wire break reads as 0, saturated analog input | Diagnostics, range and rate checks, quality flags |
| Logic error | Wrong scaling or unit in logging code | Code review, validation, configuration management |
| Data loss in transit | Network outage, driver crash, UDP drops | Sequence numbers, acknowledgements, store-and-forward |
| Duplicate data | Retransmission after lost acknowledgement | Idempotent writes keyed by source and sequence |
| Clock error | Unsynchronized or stepped clock | Clock-quality flags, time-sync monitoring |
| Accidental edit/deletion | Operator or admin edits historian values | Append-only tables, RBAC, audit trail |
| Malicious tampering | Altered logs to hide an incident | Hash chains, external anchoring, WORM, segregation of duties |
| Ransomware | Encryption of historian and online backups | Offline or immutable copies, segmentation |
| Storage corruption | Bit rot, controller failure, silent errors | Checksumming file systems, ECC, fixity checks, multiple copies |
| Format/technology obsolescence | Proprietary database no longer readable | Open formats, metadata, migration plan |
| Loss of context | Tag renamed, units changed, no record of it | Versioned tag dictionary archived with the data |

**Clock synchronization refresher:** Timestamps in the integrity chain are only meaningful if device clocks are aligned to a common reference (normally UTC) using protocols such as NTP or PTP. A record with a precise timestamp from an unsynchronized clock is precise but not accurate, so records should carry a clock-quality indicator.

---

### Integrity at the Source: PLC-Level Controls

#### Data Quality Flags

Every logged value should travel with a quality indicator. OPC UA encodes quality in a 32-bit `StatusCode` whose top two bits give severity: `00` Good, `01` Uncertain, `10` Bad. Historians typically map this to good/uncertain/bad or similar categories.

Typical conditions that should downgrade quality:

| Condition | Typical Quality |
| --- | --- |
| I/O module or channel diagnostic active (wire break, short circuit, overrange) | Bad (device failure) |
| Value outside engineering range (plus tolerance) | Bad (out of range) |
| Rate of change exceeds a physical maximum | Uncertain |
| Value unchanged for implausibly long | Uncertain (possible stuck signal) |
| Communication lost to a remote device, last value held | Bad (no communication) or Uncertain (last usable) |
| Value substituted manually or by simulation | Uncertain (substituted) |
| Clock unsynchronized at capture | Flag in a separate clock-quality field |

Logging "Bad" data with its quality is better than silently dropping it, because the gap itself becomes evidence of a problem.

**Example**

**Structured Text: signal integrity checker producing a quality code**

```pascal
TYPE E_DataQuality :
(
    DQ_GOOD             := 0,
    DQ_UNCERTAIN_RATE   := 1,
    DQ_UNCERTAIN_STUCK  := 2,
    DQ_BAD_RANGE        := 3,
    DQ_BAD_DEVICE       := 4
) USINT;
END_TYPE

FUNCTION_BLOCK FB_SignalIntegrity
VAR_INPUT
    rValue       : REAL;    // scaled engineering value
    rEngMin      : REAL;    // lower engineering range
    rEngMax      : REAL;    // upper engineering range
    rMaxRate     : REAL;    // max physically plausible rate, EU per second
    rDtSec       : REAL;    // task period in seconds
    rEps         : REAL;    // changes smaller than this count as "unchanged"
    tStuckLimit  : TIME;    // unchanged longer than this is suspicious
    bModuleFault : BOOL;    // I/O diagnostic: wire break, overrange, channel fault
END_VAR
VAR_OUTPUT
    eQuality     : E_DataQuality;
END_VAR
VAR
    rPrev        : REAL;
    rLastChange  : REAL;
    bFirst       : BOOL := TRUE;
    bUnchanged   : BOOL;
    fbStuck      : TON;
    rMargin      : REAL;
END_VAR

IF bFirst THEN
    rPrev := rValue;
    rLastChange := rValue;
    bFirst := FALSE;
END_IF

rMargin := 0.02 * (rEngMax - rEngMin);        // allow 2 % beyond range before flagging

bUnchanged := ABS(rValue - rLastChange) < rEps;
IF NOT bUnchanged THEN
    rLastChange := rValue;
END_IF
fbStuck(IN := bUnchanged, PT := tStuckLimit);

IF bModuleFault THEN
    eQuality := E_DataQuality.DQ_BAD_DEVICE;
ELSIF (rValue < rEngMin - rMargin) OR (rValue > rEngMax + rMargin) THEN
    eQuality := E_DataQuality.DQ_BAD_RANGE;
ELSIF (rDtSec > 0.0) AND (ABS(rValue - rPrev) / rDtSec > rMaxRate) THEN
    eQuality := E_DataQuality.DQ_UNCERTAIN_RATE;
ELSIF fbStuck.Q THEN
    eQuality := E_DataQuality.DQ_UNCERTAIN_STUCK;
ELSE
    eQuality := E_DataQuality.DQ_GOOD;
END_IF

rPrev := rValue;
```

Notes: Stuck-signal detection must be tuned per signal. A tank level or ambient temperature may legitimately remain constant for long periods. Syntax details (enum scoping, `TON` usage) vary slightly between IEC 61131-3 runtimes.

#### Sequence Numbers and Session Identifiers

A per-controller, monotonically increasing sequence number is the simplest and strongest completeness control. It lets any downstream system detect gaps (lost records), duplicates (retransmissions), and reordering.

- Keep the counter in **retentive memory**, or pair it with a **session ID** that increments on every cold start. Otherwise a restart resets the counter and old and new records collide.
- Define the unique record key as `(plc_id, session_id, seq)`.
- Use one sequence per logging stream (per controller, or per buffer). Per-tag sequences make gap detection harder.

#### Record-Level Checksums

A cyclic redundancy check (CRC) added to each record, or to each block written to a file or message, detects accidental corruption from memory faults, flash wear, communication errors, or truncated writes.

- CRC-16 detects all burst errors up to 16 bits long. For random corruption, the chance an altered record still matches its CRC is about $2^{-16} \approx 1.5 \times 10^{-5}$.
- CRC-32 reduces that probability to about $2^{-32} \approx 2.3 \times 10^{-10}$.
- A CRC is **not** a security control. Anyone who can modify a record can recompute the CRC. Tamper evidence requires cryptographic hashes or MACs (see the historian section).

**Example**

**Structured Text: CRC-16/CCITT over a serialized record buffer**

```pascal
// Pointer-based access shown in CODESYS-style syntax; adapt to the target platform.
// Serialize the record into a byte array in a fixed field order and endianness
// before computing the CRC, so sender and receiver compute identical values.
FUNCTION FC_Crc16Ccitt : UINT
VAR_INPUT
    pData : POINTER TO BYTE;
    nLen  : UINT;
END_VAR
VAR
    crc : UINT;
    i   : UINT;
    b   : USINT;
END_VAR

crc := 16#FFFF;
FOR i := 0 TO nLen - 1 DO
    crc := crc XOR SHL(TO_UINT(pData[i]), 8);
    FOR b := 1 TO 8 DO
        IF (crc AND 16#8000) <> 0 THEN
            crc := SHL(crc, 1) XOR 16#1021;
        ELSE
            crc := SHL(crc, 1);
        END_IF
    END_FOR
END_FOR
FC_Crc16Ccitt := crc;
```

Calculating a CRC bit by bit is slow on small controllers. Use a hardware CRC function, a precomputed lookup table, or compute CRCs at an edge gateway if CPU time is limited.

#### Logging to Removable Media and PLC Internal Storage

Many PLCs log to an SD card, USB stick, or internal flash. These carry specific integrity risks:

- **Power loss during a write** can corrupt the file system or leave a truncated final record. Use controlled file close/flush behavior, write to a temporary file then rename where supported, and include per-record CRCs so a truncated tail can be detected.
- **Flash wear** limits write cycles. Use industrial-grade media with wear leveling, and avoid rewriting the same sectors at high frequency.
- **Unplanned removal** should not be possible during writes. Use a "safe to remove" handshake.
- **Rotating files** (for example, one file per hour or day) limit the damage radius of any corruption.
- **Header and schema version** in each file make later interpretation unambiguous.
- Removable media is an uncontrolled copy. Treat files read from it as unverified until checked against manifests or hashes.

---

### Delivery Guarantees: Store-and-Forward and Idempotent Writes

**Store-and-forward** means the data source keeps records in a local buffer until the receiver confirms they are safely stored. If the network or historian is unavailable, records accumulate and are sent later, with their original timestamps.

The reliable pattern is **at-least-once delivery** plus **idempotent writes**: the sender may retransmit, and the receiver ignores duplicates using the unique record key. This yields effectively exactly-once storage without requiring a perfect network.

```mermaid
sequenceDiagram
    participant P as PLC or edge buffer
    participant G as Gateway
    participant H as Historian database
    P->>G: Batch of records seq 1001 to 1100
    G->>H: INSERT with ON CONFLICT DO NOTHING
    H-->>G: Committed, highest contiguous seq 1100
    G-->>P: Ack up to seq 1100
    Note over P: Free buffer entries up to seq 1100
    P->>G: Batch of records seq 1101 to 1200
    G--xH: Link down, no commit
    Note over P: No ack, keep records and retry with backoff
    P->>G: Retry batch seq 1101 to 1200
    G->>H: INSERT with ON CONFLICT DO NOTHING
    H-->>G: Committed, highest contiguous seq 1200
    G-->>P: Ack up to seq 1200
```

Key rules:

- The sender removes a record from its buffer **only after an acknowledgement** that covers it.
- The acknowledgement should be the **highest contiguous sequence number committed**, so a gap is never hidden behind a later record.
- Retries use **exponential backoff** to avoid flooding a recovering server.
- The receiver must accept **late and out-of-order** records using their source timestamps, without rejecting them as stale.

**Example**

**Structured Text: releasing buffer entries on acknowledgement**

```pascal
// aBuf is a ring buffer of ST_LogRecord; nHead is the next write index,
// nTail is the oldest unacknowledged record. C_BUF_SIZE is the buffer capacity.
// nAckSeq is the highest contiguous sequence number the gateway reports as committed.
WHILE (nTail <> nHead) AND (aBuf[nTail].Seq <= nAckSeq) DO
    nTail := (nTail + 1) MOD C_BUF_SIZE;
END_WHILE

// Overflow policy: if the buffer is full, drop the oldest record and count it,
// so the loss is visible as a gap and in a diagnostic counter.
IF ((nHead + 1) MOD C_BUF_SIZE) = nTail THEN
    nTail := (nTail + 1) MOD C_BUF_SIZE;
    nDroppedRecords := nDroppedRecords + 1;
END_IF
```

Dropping the oldest data is not always the right policy. Some systems prioritize preserving the oldest records, or give alarms and events higher priority than routine samples. The policy should be a documented design decision.

#### Sizing the Buffer

$$B_{min} = R \cdot T_{out} \cdot s \cdot k$$

Here $R$ is the record rate (records per second), $T_{out}$ is the longest outage to ride through (seconds), $s$ is the record size (bytes), and $k$ is a safety factor.

**Example**

For $R = 50$ records/s, an outage of 4 hours ($T_{out} = 14400$ s), $s = 32$ bytes, and $k = 1.5$:

$$B_{min} = 50 \times 14400 \times 32 \times 1.5 = 34{,}560{,}000\ \text{bytes} \approx 34.6\ \text{MB}$$

Many PLC memory areas cannot hold this. In that case, place the buffer in an edge gateway or industrial PC with disk storage, or reduce the data rate with deadbands and event-based logging for outage periods.

---

### Transport Integrity

| Link | Integrity Considerations |
| --- | --- |
| OPC UA | Security modes: `None`, `Sign`, `SignAndEncrypt`. Use at least `Sign` (preferably `SignAndEncrypt`) with application-instance certificates. Preserve `SourceTimestamp` and status codes end to end. |
| MQTT | Use TLS. QoS 0 can lose messages, QoS 1 is at-least-once (duplicates possible), QoS 2 is exactly-once at the protocol level but still needs application-level sequence numbers for end-to-end gap detection. Sparkplug B includes a sequence number (`seq`) in its payload for message ordering. |
| Modbus TCP/RTU | No built-in security, timestamps, or buffering. Modbus RTU frames carry a CRC-16, Modbus TCP relies on TCP checksums only. Timestamps and sequencing must be added by the master or gateway. |
| Fieldbus (PROFINET, EtherNet/IP, EtherCAT) | Cyclic data with frame checks and watchdogs. Detect lost frames through diagnostic counters and quality bits. |
| SQL/ODBC links from a PLC or gateway | Use transactions, TLS, and parameterized statements. Verify row counts and handle failed commits explicitly. |
| File transfer (FTP/SFTP/SMB) | Prefer SFTP. Transfer a hash with the file and verify it on arrival. Never process a partially transferred file. |

**Note on authenticity:** Transport security protects data in motion between two endpoints, but once decrypted at the gateway or historian, nothing in TLS proves the data was not changed afterwards. Authenticity at rest is addressed with the controls in the next sections.

---

### Integrity in the Historian

#### Raw Data and Derived Data

Keep a clear separation:

- **Raw data** is what was received from the source with its original timestamp, value, and quality. It is stored once and never modified.
- **Derived data** includes interpolations, compressed or aggregated values, calculated tags, and corrected values. It must always be reproducible from raw data plus documented rules.

Compression and deadband settings deserve special care. **Deadband** suppresses samples whose value has not changed by more than a threshold, and **compression** algorithms (such as swinging-door) discard points that can be reconstructed by interpolation within a tolerance. Both reduce storage but are lossy. The archive record must state which settings were in force, because the absence of a point does not mean the absence of a measurement.

#### Append-Only Storage Design

**Example**

**SQL (PostgreSQL): append-only raw table with idempotent key**

```sql
CREATE TABLE raw_samples (
    plc_id         TEXT             NOT NULL,
    session_id     BIGINT           NOT NULL,  -- increments on every PLC cold start or buffer reset
    seq            BIGINT           NOT NULL,  -- per-controller sequence number
    source_ts      TIMESTAMPTZ      NOT NULL,  -- UTC time at the source
    ingest_ts      TIMESTAMPTZ      NOT NULL DEFAULT now(),
    tag            TEXT             NOT NULL,
    value_num      DOUBLE PRECISION,
    quality        SMALLINT         NOT NULL,
    clock_quality  SMALLINT         NOT NULL,
    rec_crc        INTEGER          NOT NULL,  -- CRC computed at the source
    PRIMARY KEY (plc_id, session_id, seq)
);

-- Idempotent insert: retransmitted records are silently ignored
INSERT INTO raw_samples (plc_id, session_id, seq, source_ts, tag, value_num, quality, clock_quality, rec_crc)
VALUES ('PLC_A', 7, 1001, '2026-11-17T08:15:32.120Z', 'TT101.PV', 71.4, 0, 2, 51234)
ON CONFLICT (plc_id, session_id, seq) DO NOTHING;

-- Make the table append-only
REVOKE UPDATE, DELETE, TRUNCATE ON raw_samples FROM PUBLIC;

CREATE FUNCTION forbid_mutation() RETURNS trigger AS $$
BEGIN
    RAISE EXCEPTION 'Table \% is append-only', TG_TABLE_NAME;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_raw_no_update_delete
    BEFORE UPDATE OR DELETE ON raw_samples
    FOR EACH ROW EXECUTE FUNCTION forbid_mutation();

CREATE TRIGGER trg_raw_no_truncate
    BEFORE TRUNCATE ON raw_samples
    FOR EACH STATEMENT EXECUTE FUNCTION forbid_mutation();
```

Database owners and superusers can bypass these controls, so they provide protection against mistakes and unprivileged users but not against a privileged insider. The hash chain and external anchoring described later address that gap.

#### Completeness Monitoring

Completeness is measured against what was expected:

$$C = \frac{N_{received}}{N_{expected}} \times 100\%$$

**Example**

A controller emits 100 records per second, so $N_{expected} = 100 \times 86400 = 8{,}640{,}000$ per day. The historian holds 8,631,360 of them:

$$C = \frac{8{,}631{,}360}{8{,}640{,}000} \times 100\% = 99.90\%$$

That is 8,640 missing records, or about 86.4 seconds of data. With sequence numbers the missing ranges can be listed exactly:

```sql
SELECT plc_id,
       session_id,
       seq + 1          AS gap_start,
       next_seq - 1     AS gap_end,
       next_seq - seq - 1 AS missing_records
FROM (
    SELECT plc_id, session_id, seq,
           lead(seq) OVER (PARTITION BY plc_id, session_id ORDER BY seq) AS next_seq
    FROM raw_samples
) t
WHERE next_seq IS NOT NULL AND next_seq > seq + 1;
```

Gaps should raise alarms or tickets. A gap that is later filled by store-and-forward disappears from this query, which is the intended result.

#### Corrections and Annotations

Real-world data sometimes needs correction, for example when a transmitter was found out of calibration or a sample was flagged by an investigation. The rule is: **never overwrite, always supersede**.

```sql
CREATE TABLE sample_corrections (
    correction_id     BIGSERIAL PRIMARY KEY,
    plc_id            TEXT        NOT NULL,
    session_id        BIGINT      NOT NULL,
    seq               BIGINT      NOT NULL,
    corrected_value   DOUBLE PRECISION,
    corrected_quality SMALLINT,
    reason            TEXT        NOT NULL,   -- mandatory justification
    entered_by        TEXT        NOT NULL,
    entered_at        TIMESTAMPTZ NOT NULL DEFAULT now(),
    approved_by       TEXT,                   -- second-person review
    FOREIGN KEY (plc_id, session_id, seq) REFERENCES raw_samples (plc_id, session_id, seq)
);

CREATE VIEW effective_samples AS
SELECT r.plc_id, r.session_id, r.seq, r.source_ts, r.tag,
       COALESCE(c.corrected_value,   r.value_num) AS value_num,
       COALESCE(c.corrected_quality, r.quality)   AS quality,
       (c.correction_id IS NOT NULL)              AS is_corrected
FROM raw_samples r
LEFT JOIN LATERAL (
    SELECT sc.*
    FROM sample_corrections sc
    WHERE sc.plc_id = r.plc_id AND sc.session_id = r.session_id AND sc.seq = r.seq
      AND sc.approved_by IS NOT NULL
    ORDER BY sc.entered_at DESC
    LIMIT 1
) c ON TRUE;
```

This two-time model separates *when the process event happened* (`source_ts`) from *when the record or correction was entered* (`ingest_ts`, `entered_at`). It lets you answer both "what is the best-known value now" and "what did we believe on a given date," which matters for investigations and audits.

#### Audit Trail with a Hash Chain

An **audit trail** is a secure, time-stamped record of who did what, when, and why: logins, configuration changes, tag edits, data corrections, time changes, and archive actions. Making it tamper-evident with a **hash chain** means each entry includes the hash of the previous entry:

$$H_i = \text{SHA-256}(H_{i-1} \Vert r_i)$$

where $r_i$ is the serialized content of entry $i$. Altering or deleting any earlier entry changes its hash and breaks every hash after it, so tampering is detectable by recomputing the chain.

For large datasets, a **Merkle tree** hashes records in pairs, then hashes the pairs, and so on, producing one root hash that covers the whole set. A single record can then be verified with a short proof instead of rehashing everything:

$$H_{parent} = \text{SHA-256}(H_{left} \Vert H_{right})$$

**Example**

**SQL (PostgreSQL with pgcrypto): hash-chained audit table**

```sql
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE SEQUENCE audit_log_seq;

CREATE TABLE audit_log (
    id          BIGINT      PRIMARY KEY,           -- assigned inside the trigger
    event_ts    TIMESTAMPTZ NOT NULL DEFAULT now(),
    user_id     TEXT        NOT NULL,
    action      TEXT        NOT NULL,
    object_ref  TEXT        NOT NULL,
    old_value   TEXT,
    new_value   TEXT,
    reason      TEXT        NOT NULL,
    prev_hash   BYTEA,
    row_hash    BYTEA       NOT NULL
);

CREATE FUNCTION audit_hash(p_prev BYTEA, p_ts TIMESTAMPTZ, p_user TEXT, p_action TEXT,
                           p_obj TEXT, p_old TEXT, p_new TEXT, p_reason TEXT)
RETURNS BYTEA AS $$
    SELECT digest(
        coalesce(encode(p_prev, 'hex'), '') || '|' ||
        extract(epoch FROM p_ts)::text      || '|' ||
        p_user || '|' || p_action || '|' || p_obj || '|' ||
        coalesce(p_old, '') || '|' || coalesce(p_new, '') || '|' || p_reason,
        'sha256');
$$ LANGUAGE sql;

CREATE FUNCTION audit_log_chain() RETURNS trigger AS $$
DECLARE
    v_prev BYTEA;
BEGIN
    PERFORM pg_advisory_xact_lock(4242);              -- serialize writers so the chain stays linear
    NEW.id := nextval('audit_log_seq');
    SELECT row_hash INTO v_prev FROM audit_log ORDER BY id DESC LIMIT 1;
    NEW.prev_hash := v_prev;
    NEW.row_hash  := audit_hash(v_prev, NEW.event_ts, NEW.user_id, NEW.action,
                                NEW.object_ref, NEW.old_value, NEW.new_value, NEW.reason);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_audit_chain BEFORE INSERT ON audit_log
    FOR EACH ROW EXECUTE FUNCTION audit_log_chain();

CREATE TRIGGER trg_audit_no_mutation BEFORE UPDATE OR DELETE ON audit_log
    FOR EACH ROW EXECUTE FUNCTION forbid_mutation();   -- function defined in the append-only example
```

Verification query (returns the IDs of broken entries):

```sql
SELECT a.id
FROM (SELECT *, lag(row_hash) OVER (ORDER BY id) AS expected_prev FROM audit_log) a
WHERE a.prev_hash IS DISTINCT FROM a.expected_prev
   OR a.row_hash <> audit_hash(a.prev_hash, a.event_ts, a.user_id, a.action,
                               a.object_ref, a.old_value, a.new_value, a.reason);
```

**Output**

An empty result means the chain is intact. Any returned `id` marks the first point where content or linkage was altered.

#### Anchoring the Chain Externally

A privileged database administrator could rebuild the entire chain after editing it. To defeat that, periodically (for example daily) export the latest chain hash to a location the administrator cannot rewrite:

- an immutable object store or WORM volume
- an RFC 3161 time-stamp authority, which signs the hash with a trusted time
- a printed or email-delivered record to an independent custodian
- a separate system owned by quality or security staff

Verification then compares the live chain against anchored hashes. A rewritten chain no longer matches the anchor.

#### Authenticating Records with Keys

An **HMAC** (hash-based message authentication code) computed with a secret key proves that a record was produced by a holder of the key:

$$\text{tag} = \text{HMAC-SHA-256}(K, m)$$

Few PLCs can protect keys or compute HMACs efficiently, so this control is normally applied at an edge gateway or at the historian ingestion service, with keys held in a hardware security module or secrets manager. Digital signatures (asymmetric) allow third parties to verify records without sharing a secret.

---

### Backup Versus Archive

| Aspect | Backup | Archive |
| --- | --- | --- |
| Purpose | Recover a system after failure or loss | Preserve records for long-term retention and retrieval |
| Content | Whole system state, databases, configurations | Selected records plus context metadata |
| Retention | Days to months, rotating | Years to decades, per retention schedule |
| Format | Often proprietary or system-specific | Open, documented, self-describing |
| Restore target | The same or equivalent system | Any compliant reader, possibly years later |
| Changes | Overwritten as new backups are made | Immutable once sealed |
| Verification | Test restores | Fixity checks, retrieval tests, audit |

Related but distinct concepts:

- **Replication** (real-time copying to a standby) protects against hardware failure but also replicates deletions and corruption.
- **RAID** protects against disk failure, not against deletion, corruption, malware, or site loss. RAID is not a backup.
- **Snapshots** provide fast point-in-time recovery but usually live on the same storage system as the data, so they share its failure domains.

#### Recovery Objectives

- **RPO (recovery point objective)** is the maximum tolerable data loss, measured in time. Backup frequency must be at least as frequent as the RPO.
- **RTO (recovery time objective)** is the maximum tolerable time to restore service.

For a historian with store-and-forward sources, effective RPO for recent data can be near zero because controllers still hold unacknowledged records and can resend them after a restore. This works only if buffer capacity exceeds the time between the last good backup and the failure.

#### Backup Rules

The widely used **3-2-1-1-0 rule** states:

- **3** copies of the data
- **2** different media or storage technologies
- **1** copy offsite
- **1** copy offline or immutable
- **0** errors after verification

Additional practices:

- Back up PLC programs, firmware versions, HMI/SCADA projects, historian configuration, tag dictionaries, certificates, and network device configurations, not only the data itself.
- Take **application-consistent** backups of databases (using the database's own backup or snapshot-coordination tools), not simple file copies of live database files.
- Keep full, incremental, and differential schedules documented. A restore after a weekly full plus daily incrementals needs the full backup and every subsequent incremental, so the whole chain must be preserved.
- Keep backup credentials separate from production credentials, so a compromised domain account cannot delete backups.

---

### Archive Design

#### Storage Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 560" width="820" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Data Integrity and Archive Tiers (svg_diagram)</title>
<rect x="0" y="0" width="820" height="560" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Data Integrity and Archive Tiers (svg_diagram)</text>
<text x="260" y="46" text-anchor="middle" font-size="12" fill="#555555">Tier and integrity controls</text>
<text x="640" y="46" text-anchor="middle" font-size="12" fill="#555555">Typical retention and role</text>
<rect x="40" y="55" width="440" height="56" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="260" y="77" text-anchor="middle" font-weight="bold" fill="#111111">1. PLC / Edge Buffer</text>
<text x="260" y="97" text-anchor="middle" fill="#111111">Seq no, CRC, quality flag, ack-based store-and-forward</text>
<text x="640" y="88" text-anchor="middle" fill="#111111">Minutes to hours, outage ride-through</text>
<line x1="260" y1="111" x2="260" y2="135" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<rect x="40" y="135" width="440" height="56" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="260" y="157" text-anchor="middle" font-weight="bold" fill="#111111">2. Gateway and Transport</text>
<text x="260" y="177" text-anchor="middle" fill="#111111">TLS or OPC UA Sign+Encrypt, idempotent delivery</text>
<text x="640" y="168" text-anchor="middle" fill="#111111">Seconds to minutes, in flight</text>
<line x1="260" y1="191" x2="260" y2="215" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<rect x="40" y="215" width="440" height="56" rx="6" fill="#fff9db" stroke="#f08c00" />
<text x="260" y="237" text-anchor="middle" font-weight="bold" fill="#111111">3. Hot Historian (online)</text>
<text x="260" y="257" text-anchor="middle" fill="#111111">Append-only raw store, audit trail, hash chain, RBAC</text>
<text x="640" y="248" text-anchor="middle" fill="#111111">Days to months, fast query and trending</text>
<line x1="260" y1="271" x2="260" y2="295" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<rect x="40" y="295" width="440" height="56" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="260" y="317" text-anchor="middle" font-weight="bold" fill="#111111">4. Warm Tier (near-line) and Replica</text>
<text x="260" y="337" text-anchor="middle" fill="#111111">Compressed partitions, checksummed storage, 2nd site</text>
<text x="640" y="328" text-anchor="middle" fill="#111111">Months to years, slower query</text>
<line x1="260" y1="351" x2="260" y2="375" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<rect x="40" y="375" width="440" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="260" y="397" text-anchor="middle" font-weight="bold" fill="#111111">5. Cold Archive (immutable)</text>
<text x="260" y="417" text-anchor="middle" fill="#111111">WORM or object lock, open formats, manifest + SHA-256</text>
<text x="640" y="408" text-anchor="middle" fill="#111111">Years to decades, per retention schedule</text>
<line x1="260" y1="431" x2="260" y2="455" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<rect x="40" y="455" width="440" height="56" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="260" y="477" text-anchor="middle" font-weight="bold" fill="#111111">6. Offline / Offsite Copy</text>
<text x="260" y="497" text-anchor="middle" fill="#111111">Air-gapped tape or disk, periodic fixity checks</text>
<text x="640" y="488" text-anchor="middle" fill="#111111">Disaster and ransomware recovery</text>
<line x1="40" y1="535" x2="80" y2="535" stroke="#333333" stroke-width="1.5" marker-end="url(#arrTier)" />
<text x="90" y="539" fill="#111111">Data flows downward as it ages, integrity checks repeat at every tier</text>
</svg>

#### Archive Formats

| Format | Strengths | Cautions |
| --- | --- | --- |
| CSV (UTF-8) | Universally readable, simple | No types or metadata, large, ambiguous time zone and decimal separators unless documented |
| Parquet | Columnar, compressed, typed, good for large time series | Needs a compatible reader, record the schema version |
| JSON / NDJSON | Self-describing, flexible | Verbose, numeric precision issues if not careful |
| SQL dump | Preserves relational structure | Tied to a database product and version |
| PDF/A (ISO 19005) | Self-contained, long-term rendering of reports | Archive presentation, not analyzable raw data |
| Proprietary historian binary | Efficient, native | Risk of obsolescence, include an open-format export alongside it |

Use the open-format export as the preservation copy, and keep a proprietary native copy only as a convenience.

#### Metadata an Archive Must Carry

Data without context is not an archive. Include:

| Metadata | Why It Matters |
| --- | --- |
| Tag dictionary (name, description, units, engineering range, data type) | Interpretation of values |
| Scaling and calibration history | Reconstructing engineering values |
| Time basis (UTC), clock-quality definitions, time-sync status | Interpretation of timestamps |
| Compression and deadband settings in force | Understanding data density and gaps |
| Quality code definitions | Interpretation of flags |
| PLC project identification (name, version, hash of the approved program) | Knowing what logic produced the data |
| System and software versions | Reproducibility, format decoding |
| Audit trail extract for the period | Attribution of changes |
| Batch or run identifiers | Linking data to business records |
| Archive creation date, creator, and hash manifest | Provenance and fixity |

The **OAIS reference model (ISO 14721)** formalizes this idea: a Submission Information Package (SIP) is ingested, stored as an Archival Information Package (AIP) that bundles content with preservation metadata, and delivered as a Dissemination Information Package (DIP).

#### Example Archive Package Layout

```plaintext
archive_2026-10/
  MANIFEST.json                       (SHA-256 and size for every file)
  README.txt                          (scope, UTC time range, format description, contact)
  data/raw_samples_2026-10.parquet
  metadata/tag_dictionary_v42.csv
  metadata/plc_project_hash.txt
  metadata/compression_settings.json
  audit/audit_log_2026-10.csv
  reports/batch_report_B-10492.pdf    (PDF/A)
```

#### Fixity: Proving the Archive Has Not Changed

**Fixity** is the property that a file is bit-for-bit unchanged since it was sealed. It is verified by recomputing a cryptographic hash and comparing it to a stored value.

**Example**

**Python: build and verify a SHA-256 manifest**

```python
import hashlib
import json
import pathlib
import sys

MANIFEST = "MANIFEST.json"

def sha256_file(path: pathlib.Path, chunk: int = 1024 * 1024) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def build_manifest(root: str) -> None:
    root_path = pathlib.Path(root)
    entries = {}
    for p in sorted(root_path.rglob("*")):
        if p.is_file() and p.name != MANIFEST:
            entries[p.relative_to(root_path).as_posix()] = {
                "sha256": sha256_file(p),
                "bytes": p.stat().st_size,
            }
    (root_path / MANIFEST).write_text(json.dumps(entries, indent=2, sort_keys=True))

def verify_manifest(root: str) -> bool:
    root_path = pathlib.Path(root)
    entries = json.loads((root_path / MANIFEST).read_text())
    ok = True
    for rel, meta in entries.items():
        p = root_path / rel
        if not p.is_file():
            print(f"MISSING  {rel}")
            ok = False
        elif p.stat().st_size != meta["bytes"] or sha256_file(p) != meta["sha256"]:
            print(f"MISMATCH {rel}")
            ok = False
    on_disk = {p.relative_to(root_path).as_posix()
               for p in root_path.rglob("*") if p.is_file() and p.name != MANIFEST}
    for extra in sorted(on_disk - set(entries)):
        print(f"UNLISTED {extra}")
        ok = False
    return ok

if __name__ == "__main__":
    mode, folder = sys.argv[1], sys.argv[2]
    if mode == "build":
        build_manifest(folder)
    else:
        sys.exit(0 if verify_manifest(folder) else 1)
```

Usage: `python fixity.py build archive_2026-10` after sealing, and `python fixity.py verify archive_2026-10` for scheduled checks.

**Output**

A clean archive prints nothing and exits with status 0. A damaged one prints lines such as `MISMATCH data/raw_samples_2026-10.parquet` and exits with status 1, which a scheduler can turn into an alarm.

A manifest stored beside the data only proves consistency with itself. Store a copy of the manifest hash (or the manifest itself) in a **separate, protected location** and, for important records, timestamp it with a trusted authority.

#### Immutable Storage and Trusted Time-Stamping

**WORM** (write once, read many) storage refuses modification and deletion for a defined retention period. Options include object stores with object lock, WORM-capable storage appliances, and WORM tape cartridges. In S3-compatible object locks, *compliance* mode prevents deletion or overwrite by any user (including administrators) until the retention date, while *governance* mode can be bypassed by users with special permission.

**Example**

**Shell: seal an archive, time-stamp it, and store it with a retention lock**

```bash
# 1. Hash the sealed archive file
sha256sum -b archive_2026-10.tar.zst > archive_2026-10.sha256

# 2. Request an RFC 3161 trusted timestamp for the file's hash
openssl ts -query -data archive_2026-10.tar.zst -sha256 -cert -out archive_2026-10.tsq
curl -sS -H "Content-Type: application/timestamp-query" \
     --data-binary @archive_2026-10.tsq \
     https://tsa.example.internal/tsr -o archive_2026-10.tsr

# 3. Verify the timestamp response against the request and the TSA's CA
openssl ts -verify -in archive_2026-10.tsr -queryfile archive_2026-10.tsq -CAfile tsa-ca.pem

# 4. Upload with a compliance-mode retention lock (bucket must be created with Object Lock enabled)
aws s3api put-object \
    --bucket plant-archive \
    --key 2026/10/archive_2026-10.tar.zst \
    --body archive_2026-10.tar.zst \
    --checksum-algorithm SHA256 \
    --object-lock-mode COMPLIANCE \
    --object-lock-retain-until-date 2036-10-31T00:00:00Z
```

`tsa.example.internal` is a placeholder for a time-stamping authority you operate or trust. Equivalent controls exist on-premises (S3-compatible stores with object lock, WORM appliances, WORM tape). Retention locks in compliance mode cannot be shortened, so confirm the retention period is correct before applying it.

#### Media Durability

- Spinning disks and SSDs fail and can suffer silent corruption. Use checksumming file systems or storage layers, ECC memory, and scheduled scrubs.
- Optical and tape media have long design lifetimes (manufacturers commonly cite decades for tape under proper storage conditions [vendor claim]), but drives and formats become obsolete sooner than the media wears out.
- Plan **media refresh and format migration**, typically on a cycle tied to technology generations (for example every few years for drives, with hash verification after each migration).
- Store offline media in controlled temperature and humidity, away from magnetic fields and fire risks.
- Recommended fixity schedule [Recommendation]: verify a sample monthly and the full corpus at least annually, more often for critical records.

#### Capacity Planning

$$V = \frac{N \cdot r \cdot s \cdot T}{CR}$$

Here $N$ is the number of tags, $r$ is the effective stored samples per second per tag (after deadband), $s$ is bytes per sample, $T$ is the period in seconds, and $CR$ is the compression ratio.

**Example**

With $N = 50{,}000$ tags, $r = 0.1$ samples/s, $s = 16$ bytes:

$$\text{per day} = 50{,}000 \times 0.1 \times 86{,}400 \times 16 = 6.912 \times 10^{9}\ \text{bytes} \approx 6.9\ \text{GB}$$



$$\text{per year} \approx 6.9 \times 365 \approx 2.5\ \text{TB raw}$$

At $CR = 4$ the yearly volume is about 0.63 TB, so a 10-year retention needs roughly 6.3 TB before indexes, replicas, audit data, and growth. Multiply by the number of copies in the backup plan. All figures are illustrative.

---

### Retention, Legal Hold, and Disposal

A **retention schedule** states, for each record class, how long it must be kept and what happens afterwards. Sources include regulations, customer contracts, permits, insurance requirements, and company policy. Examples of commonly cited minimums (always verify against the current text and local law):

| Record Class | Example Requirement | Source (verify current text) |
| --- | --- | --- |
| Pharmaceutical batch production and control records | At least 1 year after the batch expiration date | 21 CFR 211.180 |
| Human food manufacturing records | At least 2 years after the record was created | 21 CFR 117.305 |
| Air-permit monitoring records (Title V) | At least 5 years | 40 CFR 70.6(a)(3)(ii)(B) |
| Electric-sector cyber event logs | At least the last 90 consecutive days | NERC CIP-007 |
| Process trends without regulatory driver | Defined by internal policy | Company records policy |

Practical rules:

- Set retention by record class, and record the class in archive metadata.
- A **legal hold** (litigation, investigation, regulatory inquiry) suspends disposal for affected records regardless of the schedule.
- Disposal must be **controlled and documented**: authorization, a list of what was destroyed, method, and date.
- Media sanitization should follow a recognized method such as NIST SP 800-88 (clear, purge, destroy) according to media type and sensitivity.
- Encrypted archives can use **cryptographic erasure**, destroying the keys, but only if keys were never copied elsewhere.
- Keep the **audit trail at least as long as the records it covers**. 21 CFR Part 11 states this expectation explicitly for electronic records.

---

### Retrieval and Reproducibility

An archive is useful only when an auditor, investigator, or engineer can find the right data and understand it.

- Maintain an **index or catalog** (what, when, which plant area, which batch, where stored, which format version, hash).
- Define **retrieval service levels**, for example standard requests within hours and urgent requests within minutes.
- Be able to reproduce a past report **as originally issued** (using the data and calculations as they were) and **as currently corrected** (including later approved corrections), with the difference clearly shown.
- Retrieved copies should be **certified true copies**: verified by hash against the archived original and accompanied by a retrieval record.
- Include a **reader plan**: which software or script reads each archived format, with versions pinned and kept alongside the archive (or documented in the README).
- Perform scheduled **retrieval drills**. Choose a random record from several years ago and prove that it can be found, verified, and interpreted.

---

### Governance, Standards, and Compliance

| Standard / Regulation | Relevant Expectations |
| --- | --- |
| 21 CFR Part 11 (US FDA) | Validated systems (11.10(a)), accurate and complete copies (11.10(b)), protection of records for ready retrieval throughout retention (11.10(c)), access limited to authorized individuals (11.10(d)), secure time-stamped audit trails that do not obscure earlier entries (11.10(e)), authority checks (11.10(g)), controls for electronic signatures (11.50, 11.70, 11.100 to 11.300) |
| EU GMP Annex 11 | Data storage secured physically and electronically, with regular checks of accessibility, readability, and accuracy (clause 7). Audit trails (clause 9), security (clause 12), electronic signatures (clause 14), and archiving with checks for accessibility, readability, and integrity, plus retrievability after system changes (clause 17). A revision of Annex 11 has been under development, so check the current published status [Unverified]. |
| FDA Data Integrity and Compliance with Drug CGMP: Q&A (2018) | Interprets ALCOA expectations, audit trails, and shared logins for GMP data |
| MHRA GxP Data Integrity Guidance (2018), PIC/S PI 041-1, WHO TRS 1033 Annex 4 | Data governance, data lifecycle, and risk-based controls for data integrity |
| ISPE GAMP 5 (2nd edition) | Risk-based approach to validating computerized systems |
| IEC 62443-3-3 | System security requirements relevant to this topic: SR 2.8 auditable events, SR 2.9 audit storage capacity, SR 2.10 response to audit processing failures, SR 2.11 timestamps, SR 3.1 communication integrity, SR 3.4 software and information integrity, SR 3.9 protection of audit information, SR 7.3 control system backup, SR 7.4 recovery and reconstitution |
| ISO 14721 (OAIS) | Reference model for long-term digital preservation |
| ISO 19005 (PDF/A) | Long-term archival PDF format |
| ISO 15489 | Principles for records management |

Compliance is demonstrated by evidence, not intent. Keep the validation documentation, procedures, backup and restore logs, fixity reports, access reviews, and audit trail reviews.

---

### Security and Access Control

- Use **unique named accounts** with role-based access control. Avoid shared logins, which destroy attribution.
- Apply **segregation of duties**: people who operate the process should not administer the audit trail or archive, and those who edit corrections should not be the same ones who approve them.
- Protect the **time source**. An attacker who can change the clock can make records appear older or newer.
- Place the historian and archive in a **segmented network zone** with only required flows permitted.
- Encrypt archives **at rest** and in transit where policy requires, with managed keys and documented key-recovery procedures. Lost keys mean lost data.
- Detect **unauthorized PLC program changes** by comparing a hash of the running project against an approved baseline, and log the result. Logging code that has been silently altered undermines every record it produces.
- Keep a **ransomware-resilient** copy: immutable or offline backups, separate credentials, and tested restoration from them.
- Review **privileged access and audit logs** on a defined schedule, and protect the logs from the people being reviewed.

---

### Validation and Testing

For regulated systems, and good practice elsewhere, verify the data-integrity design with documented tests during commissioning and after changes (risk-based validation approaches such as GAMP 5 and Computer Software Assurance principles apply).

| Test | Pass Criterion |
| --- | --- |
| Network outage and recovery | All records produced during the outage arrive after recovery, none lost, none duplicated |
| Historian downtime and restart | Same as above, with sequence continuity verified |
| PLC power cycle | Session ID increments, no sequence collision, no corrupt last record |
| Buffer overflow | Overflow is counted, gap is detectable, alarm is raised |
| Duplicate delivery | Retransmitted records do not create duplicate rows |
| Clock step | Step is detected, logged, and flagged in clock quality |
| Out-of-range, wire-break, stuck signal | Quality flags are set correctly |
| Unauthorized edit or delete attempt | Blocked and written to the audit trail |
| Audit chain tamper test (in a test copy) | Verification query identifies the altered entry |
| Backup restore (full and point-in-time) | Restored system matches the source, hashes verify, RPO and RTO met |
| Archive retrieval drill | Data located, hash verified, readable with documented tools, metadata complete |
| Fixity failure simulation | Mismatch detected and repaired from the second copy |
| Format reader test | Archived files open with the documented reader versions |

---

### Monitoring and Operations

Treat integrity indicators as process variables and alarm on them:

| Indicator | Alarm Condition |
| --- | --- |
| Record completeness per controller | Below target, such as 99.9 %, over a defined window |
| Sequence gaps older than the expected recovery time | Any unresolved gap |
| Buffer fill level in controllers and gateways | Above 70 to 80 % |
| Rejected or duplicate records at ingestion | Unusual rate |
| Clock-quality or time-sync loss | Any unsynchronized controller |
| Historian free storage and growth rate | Projected exhaustion within a set horizon |
| Backup job status and age of last successful backup | Failure or age greater than RPO |
| Last successful restore test | Older than policy |
| Audit chain verification | Any mismatch |
| Archive fixity result | Any missing, mismatched, or unlisted file |
| Privileged account activity and failed logins | Unusual patterns |

Operational routines:

- **Daily:** review backup and ingestion health, and gap reports.
- **Monthly:** fixity sampling, access review, restore test of a sample.
- **Annually (or per policy):** full archive verification, full disaster-recovery exercise, media and format refresh review, retention schedule review.
- **After any change:** verify tag dictionary updates, rerun relevant validation tests, and archive the updated configuration.

---

### Troubleshooting and Common Pitfalls

| Symptom | Likely Cause | Check / Fix |
| --- | --- | --- |
| Gaps in data after maintenance | Buffer too small, acknowledgement logic frees data too early | Check buffer sizing, release only on contiguous acknowledged sequence |
| Duplicate rows in historian | No unique key, retransmission without idempotency | Enforce key `(plc_id, session_id, seq)`, use conflict handling |
| Sequence numbers jump backward after restart | Counter not retentive, no session ID | Persist counter or increment session ID at cold start |
| Records with future timestamps | Clock ahead or stepped forward | Check time sync, compare source and ingestion times, flag clock quality |
| Values look flat for hours | Stuck signal, held last value during communication loss, or heavy deadband | Check quality flags, comms diagnostics, compression settings |
| Trend differs between historian and PLC local log | Different compression, sampling, or lost data | Compare using sequence numbers and raw data, document compression |
| Archive restore works but data cannot be interpreted | Missing tag dictionary, units, or format description | Archive metadata with data, add README and schema versions |
| Fixity mismatch on old archive file | Media degradation or storage fault | Restore from second copy, verify hashes, investigate media, review refresh cycle |
| Backups succeed but restore fails | Inconsistent backup method, missing chain elements, credentials lost | Use application-consistent backups, test restores, preserve full chain |
| Audit trail edited by administrator | No external anchoring, no segregation of duties | Anchor hashes externally, separate roles, monitor privileged actions |
| Ransomware encrypted backups | Backups reachable with production credentials | Immutable or offline copy, separate credentials, segmentation |
| Reports change when regenerated years later | Corrections applied silently, tag scaling changed without versioning | Version corrections and metadata, keep "as issued" and "as corrected" views |
| Archive file unreadable after software upgrade | Proprietary format dependency | Maintain open-format preservation copies, test readers, migrate formats |

---

### Best Practices Checklist

- Define a data-integrity policy covering the full lifecycle, with owners for each stage.
- Capture quality, source timestamp, clock quality, sequence number, session ID, and CRC with every record.
- Use store-and-forward with acknowledgements, and make historian writes idempotent.
- Size buffers from outage duration, and document the overflow policy.
- Secure transport with signed and encrypted channels, and add application-level sequencing where the protocol lacks it.
- Keep raw data immutable, and apply corrections as attributed, reasoned, approved, versioned records.
- Maintain a tamper-evident audit trail (hash chain) and anchor it outside the control of administrators.
- Separate roles, use unique accounts, and review privileged access.
- Follow 3-2-1-1-0 for backups, include configurations and PLC programs, and test restores regularly.
- Archive in open formats with complete metadata and a manifest of SHA-256 hashes.
- Use WORM or immutable storage with correct retention periods, and consider trusted time-stamping.
- Run scheduled fixity checks, media and format refresh cycles, and retrieval drills.
- Define retention by record class, honor legal holds, and document controlled disposal.
- Monitor integrity indicators as process variables, and alarm on gaps, buffer fill, clock loss, backup failure, and fixity mismatches.
- Validate the data path end to end, repeat tests after changes, and keep the evidence.
- Treat the behaviors described here as typical. Confirm specifics against the documentation for the specific PLC, historian, database, and storage platform, since implementations vary.

**Conclusion**

Data integrity and archiving turn raw PLC signals into records that can be defended years later. The strongest designs build controls into every link: quality flags, sequence numbers, and checksums at the source, acknowledged and idempotent delivery through the network, append-only storage with a tamper-evident audit trail in the historian, and immutable, verified, well-described archives at the end. Backups restore systems, archives preserve evidence, and both need regular verification. When corrections are versioned instead of overwritten, metadata travels with the data, and retrieval is tested before it is needed, the organization can show not only what its process did but that the record of it is complete, authentic, and enduring.

**Related Topics**

- Time stamping and clock synchronization for event ordering and audit trails
- Historian compression algorithms (deadband, swinging-door) and their effect on fidelity
- Store-and-forward architectures and exactly-once processing patterns
- 21 CFR Part 11 and EU GMP Annex 11 computerized-system validation
- Electronic signatures, approval workflows, and certified true copies
- Merkle trees, digital signatures, and RFC 3161 trusted time-stamping
- Immutable storage, object lock, and ransomware-resilient backup design
- OAIS (ISO 14721) digital preservation and format migration planning
- IEC 62443 security requirements for audit, backup, and recovery
- Disaster recovery planning for SCADA and historian systems
- Time-series databases and columnar formats (Parquet) for industrial archives
- Records retention schedules, legal holds, and secure media sanitization