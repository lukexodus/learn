## Bit Shift and Sequencer Instructions


### Overview

Bit Shift and Sequencer instructions are specialized ladder instructions that manage the ordered movement of data through a defined structure over successive scans or triggering events. Bit shift instructions move individual Boolean bit values through a register or array, commonly used to track discrete items as they move through a series of physical positions. Sequencer instructions manage a repeating cycle of predefined output patterns (words) stepped through in order, commonly used for cyclic machine operations. Both instruction families are historically rooted in relay-based drum sequencer and shift-register hardware and remain in active use for tracking and cyclic-control applications.

### Bit Shift Instructions

**Bit Shift Left (BSL) / Bit Shift Right (BSR)**

**Behavior**

- On each triggering event (typically a rising edge on a dedicated shift/clock input), a bit shift instruction moves every bit within a defined bit array one position to the left (BSL) or right (BSR).
- A new bit value, supplied from a specified input source, is shifted into the vacated position at one end of the array.
- The bit shifted out of the opposite end of the array is typically made available as a status output bit and then discarded (unless separately captured by the program logic).

**Graphical Representation**



```
—| |———[BSL: Array=PartTrackingBits, Input=PartPresentSensor, Length=10]———
 ShiftTrigger
```

**Typical Application**

Tracking discrete parts as they move along a conveyor through a series of known physical positions — each bit in the array represents whether a part is present at a corresponding physical station, and each shift event (e.g., triggered by a part-advance signal) moves every part's tracked presence one position further along the line, with a new "part present/absent" reading shifted in at the entry position based on an entry sensor.

**Key Points**

- Bit shift instructions are conceptually simple but limited to tracking a single Boolean attribute (e.g., presence/absence) per tracked item; tracking multiple attributes per item (e.g., part type and pass/fail status) typically requires either multiple parallel bit-shift registers or a shift register of words rather than single bits, or a transition to an array-of-structures approach combined with indexed addressing.
- The shift trigger must be reliably synchronized with the actual physical movement of tracked items (e.g., a fixed-interval conveyor advance or a discrete-position confirmation sensor) — a mismatch between the logical shift rate and actual physical movement causes the tracked bit positions to drift out of correspondence with real part positions.

### Sequencer Instructions

**Sequencer Output (SQO)**

**Behavior**

- A sequencer output instruction steps through a predefined table (array) of preset output word values, one step per triggering event, writing the currently selected step's word value to a specified destination (commonly a group of output bits controlling several devices simultaneously).
- An internal position pointer (step number) advances by one on each trigger, wrapping back to the first step after reaching the configured last step (or a specified wrap point), producing a repeating cyclic output pattern.
- A mask operand is commonly supported, restricting which bits of the destination word are actually affected by each step's output, similar in concept to a masked move instruction.

**Graphical Representation**



```
—| |———[SQO: Table=CycleSteps, Dest=OutputWord, Mask=16#00FF, Length=8]———
 SequencerAdvance
```

**Typical Application**

Controlling a repeating multi-step mechanical cycle — for example, a rotary indexing machine that must energize a specific combination of solenoids and indicator outputs at each of eight distinct positions in its cycle, repeating continuously as the machine indexes through its stations.

**Sequencer Compare (SQC)**

**Behavior**

- Rather than writing an output pattern, a sequencer compare instruction reads the current state of a specified group of input bits and compares it against the currently selected step's preset value in its table, producing a match/no-match Boolean result.
- Commonly used to verify that actual machine input conditions correctly correspond to the expected pattern for the current sequence step, before permitting the sequence to advance.

**Typical Application**

Verifying that all expected sensor conditions (e.g., correct fixture clamped, correct part orientation confirmed) match the expected pattern for the current step of a multi-step assembly cycle before allowing the sequencer to advance to the next step, providing a built-in interlock against advancing the cycle when actual conditions do not match expectations.

**Sequencer Load (SQL)**

**Behavior**

- Captures the current state of a specified group of input bits and stores (loads) that captured pattern into the current step's position within a sequencer table, effectively "teaching" or recording the observed input pattern at each step, typically used during a setup, teaching, or diagnostic mode of operation rather than during normal automatic cycling.

### Comparison: Bit Shift vs. Sequencer

| Aspect | Bit Shift (BSL/BSR) | Sequencer (SQO/SQC/SQL) |
| --- | --- | --- |
| Data unit moved/compared | Individual Boolean bits | Entire preset words (multi-bit patterns) per step |
| Typical use | Tracking discrete items through physical positions | Cycling through predefined multi-output patterns |
| Structure | A shift register (bit array) with an entry/exit point | A table of preset step values with a position pointer |
| Wraparound behavior | Bits exit at one end and are discarded | Sequencer position typically wraps back to step 1 |

### Modern Alternatives

**Key Points**

- On modern platforms with strong array, structure, and indexed addressing support, many applications historically implemented with dedicated bit-shift or sequencer instructions can alternatively be implemented using an indexed array of structures combined with explicit comparison and move instructions, offering greater flexibility (e.g., tracking multiple attributes per item, arbitrary step logic) at the cost of somewhat more explicit programming compared to the single dedicated instruction. [Inference — general modernization trend, dedicated instructions remain in active use particularly on legacy-heritage platforms]
- Sequential Function Chart (SFC) is often considered a more modern, visually explicit alternative for representing genuinely sequential, step-based machine cycles, particularly where each step involves substantially different logic rather than simply a different preset output pattern; SQO-style sequencers remain well suited to cycles that are fundamentally the same logic repeated with different preset values at each step.

### Diagram: Bit Shift Register Operation

```mermaid
flowchart LR
    A[New Input Bit] --> B[Position 1]
    B -->|Shift Trigger| C[Position 2]
    C -->|Shift Trigger| D[Position 3]
    D -->|Shift Trigger| E[Position ... N]
    E -->|Shift Trigger| F[Bit Shifted Out / Discarded]
```

### Diagram: Sequencer Output Cycle

```mermaid
flowchart TD
    A[Step 1 Preset Word] -->|Trigger| B[Step 2 Preset Word]
    B -->|Trigger| C[Step 3 Preset Word]
    C -->|Trigger| D[Step ... N Preset Word]
    D -->|Trigger, Wraps| A
    A -.writes to.-> Out[Destination Output Word via Mask]
    B -.writes to.-> Out
    C -.writes to.-> Out
    D -.writes to.-> Out
```

### Common Errors and Pitfalls

**Key Points**

- **Shift trigger and physical movement mismatch**: Triggering a bit-shift instruction at a rate or timing that does not precisely correspond to actual physical part movement causes tracked positions to drift out of sync with reality, producing incorrect presence/absence tracking.
- **Incorrect mask configuration on sequencer outputs**: Misconfiguring the mask operand on an SQO instruction can cause unintended destination bits to be overwritten (mask too broad) or intended bits to be left unaffected (mask too narrow).
- **Sequencer position not properly initialized**: Failing to ensure the sequencer's internal step pointer begins at a known, correct starting position (particularly after a power cycle or program download) can cause the cycle to begin mid-sequence rather than at its intended first step.
- **Using a bit-shift register where multiple attributes must be tracked per item**: Attempting to track more than a single Boolean attribute per item using only a basic bit-shift register leads to awkward workarounds (multiple parallel registers); an array-of-structures approach is generally more appropriate once more than one attribute per tracked item is required. [Inference — design-pattern recommendation]

**Next Steps**

- Arrays and User-Defined Data Structures
- Indirect and Indexed Addressing
- Sequential Function Chart (SFC) Language
- FIFO and LIFO Load/Unload Instructions
- Data Move and Copy Instructions
- Conveyor Tracking and Part-Presence Detection Design Patterns