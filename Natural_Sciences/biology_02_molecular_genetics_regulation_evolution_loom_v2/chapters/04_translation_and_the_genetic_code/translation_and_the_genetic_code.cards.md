---
deck: Learning::biology_02_molecular_genetics_regulation_evolution
tags: [weave, ch04]
status: draft
---

<!-- anki-mod: 1797831347 -->
<!-- anki-hash: 7ed289413d -->
<!-- anki-id: 1797831347464 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Why does a single start position fix the grouping of every later codon?
A: Codons are consecutive, non-overlapping triplets, so once the first one is set, every later boundary falls three bases apart.
Extra: There are no gaps or overlaps to reset the count, so the start alone defines the frame.
---
<!-- anki-mod: 1797831347 -->
<!-- anki-hash: a60c74e0e3 -->
<!-- anki-id: 1797831347606 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Why should you find the first `AUG` before cutting a processed mRNA into triplets, rather than starting at base 1?
A: Translation begins at the start codon, so the frame is set there, not at the first base of the molecule.
Extra: Cutting from base 1 can put every codon in the wrong frame and give a different protein.
---
<!-- anki-mod: 1797831347 -->
<!-- anki-hash: f8ebf386f7 -->
<!-- anki-id: 1797831347752 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] After the start codon, why is sliding along the mRNA by one base at a time the wrong way to read it?
A: Codons don't overlap, so you jump by three bases to reach the next codon.
Extra: A one-base slide would read overlapping triplets that the ribosome never reads.
---
<!-- anki-mod: 1797831347 -->
<!-- anki-hash: 02627d28fc -->
<!-- anki-id: 1797831347910 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Contrast: how does a stop codon differ from a sense codon in the chain it produces?
A: A sense codon adds one amino acid, while a stop codon ends the chain and adds nothing.
Extra: "Stop" is a termination signal, not a 21st amino acid.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: ef972ea697 -->
<!-- anki-id: 1797831348052 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Boundary: when does a `UAA`, `UAG`, or `UGA` in an mRNA actually end translation?
A: Only when it sits in frame with the start codon.
Extra: An identical triplet read out of frame is just part of other codons.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: ad249b67e4 -->
<!-- anki-id: 1797831348186 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Why can a protein sequence not be converted back into one exact mRNA sequence?
A: The code is redundant, so most amino acids have several codons and many RNAs encode the same protein.
Extra: Mapping codon to amino acid is many-to-one, so it can't be reversed uniquely.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: 160d94e2d1 -->
<!-- anki-id: 1797831348343 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Transfer: translate mRNA 5'-GCAUGGCCUAAGAUG-3' and give the chain length.
A: The first `AUG` begins at base 4, giving `AUG GCC UAA`, which is Met–Ala and then a stop, so the chain is 2 residues long.
Extra: The `AUG` after the stop never matters, because the chain has already ended.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: c508261a9c -->
<!-- anki-id: 1797831348471 -->
<!-- status: approved -->
Q: [Ch4 / Codons and Reading Frames] Before applying a code table to a sequence, which checks catch a sequence that is not directly translatable?
A: Confirm it is processed mRNA written 5'→3'; otherwise convert it, orient it, or remove the introns first.
Extra: The table only maps codons on the mRNA, not the template DNA strand or unspliced transcript.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: 5b4aedfe47 -->
<!-- anki-id: 1797831348590 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] How does the anticodon of a tRNA relate to the codon it reads?
A: It is the reverse complement of the codon, since the two pair antiparallel. For codon 5'-GCA-3' the anticodon is 5'-UGC-3'.
Extra: Antiparallel pairing means you must reverse as well as complement when writing the anticodon 5'→3'.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: 4e8c71220c -->
<!-- anki-id: 1797831348719 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] What enforces the match between a codon and the amino acid it specifies: the ribosome or the synthetase?
A: The aminoacyl-tRNA synthetase enforces it by attaching the right amino acid to the right tRNA.
Extra: The ribosome only checks that the anticodon pairs with the codon, not what amino acid the tRNA carries.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: 7282b2888e -->
<!-- anki-id: 1797831348843 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] What does charging a tRNA require, and why does that make the genetic code a chemical fact rather than a ribosome property?
A: A synthetase uses ATP to join one amino acid to its tRNA, and its specific binding of that amino acid and tRNA sets which amino acid each anticodon delivers.
Extra: The "code" is carried out at the synthetase step, before the ribosome is involved.
---
<!-- anki-mod: 1797831348 -->
<!-- anki-hash: 5d8c8aa4e0 -->
<!-- anki-id: 1797831348970 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] Why are there only about 40–50 tRNA anticodon types instead of 64?
A: Wobble lets one anticodon pair with more than one codon, and there are no tRNAs for stop codons.
Extra: Wobble loosens pairing at the third codon position, so fewer tRNA types cover the sense codons.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: aa09349f66 -->
<!-- anki-id: 1797831349085 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] Boundary: where does wobble apply, and does it apply to any base pair?
A: It applies only at the third codon position (anticodon 5' base) and only for certain base combinations.
Extra: The first two codon positions pair strictly, which keeps the specificity of the code.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: 2af57ea559 -->
<!-- anki-id: 1797831349218 -->
<!-- status: approved -->
Q: [Ch4 / tRNA Adapters and Charging] Transfer: a mutant synthetase attaches Ile to a tRNA that normally carries Leu. What happens in protein synthesis, and is it inherited?
A: Ile is inserted at every codon that tRNA reads, and the DNA is unchanged, so the error is not inherited.
Extra: The ribosome only checks the anticodon, so it can't detect the wrong amino acid.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: fa16880b47 -->
<!-- anki-id: 1797831349332 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] In a trace question, how do you track the chain from one cycle to the next?
A: After peptide bond formation the chain is on the A-site tRNA, and after translocation it is on the P-site tRNA.
Extra: Tracking one event at a time (enter, bond, shift) keeps the chain's location straight.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: a08162007e -->
<!-- anki-id: 1797831349468 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] Contrast: what acts at a sense codon in the A site versus a stop codon in the A site?
A: A charged tRNA enters at a sense codon, and a release factor acts at a stop codon.
Extra: No tRNA matches a stop codon, so hydrolysis by the release factor frees the chain.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: 033ae5001d -->
<!-- anki-id: 1797831349622 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] Contrast: how does the initiator tRNA enter the ribosome compared with the other tRNAs?
A: It enters the P site directly, while later tRNAs enter the A site.
Extra: This leaves the A site open for the first elongation tRNA.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: 34fe0a29c4 -->
<!-- anki-id: 1797831349773 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] An mRNA has 10 codons including the start and the stop codon. How many amino acids are in the finished chain, and why?
A: Nine, because the stop codon adds no amino acid.
Extra: Chain length = number of codons − 1 stop, counting the start codon.
---
<!-- anki-mod: 1797831349 -->
<!-- anki-hash: a772e35e61 -->
<!-- anki-id: 1797831349923 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] Transfer: a drug blocks translocation. Where does the ribosome stall, and why?
A: It stalls with the chain on the A-site tRNA, because without the shift the A site is occupied and the next codon can't be read.
Extra: For drug questions, name the blocked stage first, then ask what the next step needed from it.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: 5257899663 -->
<!-- anki-id: 1797831350070 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] Why can many ribosomes translate one mRNA at the same time?
A: Each ribosome works at a different position on the mRNA, forming a polysome.
Extra: Many ribosomes at different steps give much more protein per mRNA.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: c15521d35e -->
<!-- anki-id: 1797831350189 -->
<!-- status: approved -->
Q: [Ch4 / The Ribosome Cycle] Boundary: which AUG does the ribosome start at, and what decides it?
A: Not just any AUG. In bacteria the ribosome-binding site decides it, and in eukaryotes the scan from the 5' cap does.
Extra: This is why the "first AUG" working rule is a simplification, not a universal law.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: e46eccb045 -->
<!-- anki-id: 1797831350307 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] Why does the amino acid sequence determine how a chain folds?
A: Oily residues pack into the core and charged or polar residues face the water, driven by the hydrophobic effect and many weak interactions.
Extra: The sequence sets which residues want to be buried and which exposed, so it sets the fold.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: e102cdc763 -->
<!-- anki-id: 1797831350444 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] Why can one gene give a cool-dark, warm-pale coat in a cat?
A: Heat lowers the fraction of folded enzyme (f), so fewer working molecules ($A = N \times f \times k$) make less pigment.
Extra: The DNA is unchanged and the effect is not inherited, so the temperature acts on the folded protein.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: 45f6512c44 -->
<!-- anki-id: 1797831350561 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] Contrast: how does an oily→charged change in the core differ from a charge-keeping Lys→Arg change at the surface?
A: A core change lowers stability and makes the protein condition-sensitive, while a surface swap that keeps charge has little effect.
Extra: Many weak interactions give a thin stability margin, so changes that break the core hurt most.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: 7d3d4d9e82 -->
<!-- anki-id: 1797831350692 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] What does a chaperone do, and what does it use?
A: It shields exposed oily patches so the chain can retry folding, using ATP.
Extra: It doesn't change the sequence or fold rules, only reduces misfolding while the chain is vulnerable.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: ca46f14950 -->
<!-- anki-id: 1797831350809 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] Why does a damaged signal sequence cause loss of function at every temperature?
A: The signal sequence is part of the chain and acts as the address label, so damage sends the protein to the wrong place.
Extra: Function needs both a correct fold and the correct location.
---
<!-- anki-mod: 1797831350 -->
<!-- anki-hash: 5a4668b75f -->
<!-- anki-id: 1797831350943 -->
<!-- status: approved -->
Q: [Ch4 / Folding, Conditions, and Destination] Boundary: how certain is a severity prediction made by hand from a sequence change?
A: It is only a hypothesis, which a controlled comparison must test.
Extra: A core vs surface judgment predicts a likely effect, but only measurement tests it.
