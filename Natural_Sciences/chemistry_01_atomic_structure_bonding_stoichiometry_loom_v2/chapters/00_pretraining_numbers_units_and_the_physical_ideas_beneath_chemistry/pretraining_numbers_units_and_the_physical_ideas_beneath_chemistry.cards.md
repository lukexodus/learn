---
deck: Learning::chemistry_01_atomic_structure_bonding_stoichiometry
tags: [weave, ch00]
status: draft
---

<!-- anki-mod: 1797831213 -->
<!-- anki-hash: 22c2964fb8 -->
<!-- anki-id: 1797831213304 -->
<!-- status: approved -->
[Ch0 / Scientific Notation]  
Q: Why is $10^{-3}$ a positive number, and what does the minus sign actually encode?
A: $10^{-3} = 0.001 > 0$. The minus sign encodes direction on the powers-of-ten ladder (three steps of dividing by 10), not a negative value.
Extra: Every step down the ladder divides by 10, and $10^{0} = 1$ is the anchor.
---
<!-- anki-mod: 1797831213 -->
<!-- anki-hash: 9e79a3a1e7 -->
<!-- anki-id: 1797831213434 -->
<!-- status: approved -->
[Ch0 / Scientific Notation]  
Q: Contrast: why do exponents add in $(3\times10^{4})(2\times10^{3})$ but not in $(3.0\times10^{4}) + (2.0\times10^{3})$? Give the sum.
A: Exponents add only in products. For a sum, match the powers first: $30\times10^{3} + 2.0\times10^{3} = 32\times10^{3} = 3.2\times10^{4}$.
Extra: Adding requires the same "size of piece" to be counted, so only the coefficients combine.
---
<!-- anki-mod: 1797831213 -->
<!-- anki-hash: 12898de5be -->
<!-- anki-id: 1797831213558 -->
<!-- status: approved -->
[Ch0 / SI Prefixes]  
Q: A wavelength is 450 nm. Convert it to metres in scientific notation.
A: $4.5\times10^{-7}$ m
Extra: nano is $10^{-9}$, so $450\times10^{-9} = 4.5\times10^{2}\times10^{-9}$, which gives $4.5\times10^{-7}$.
---
<!-- anki-mod: 1797831215 -->
<!-- anki-hash: 1861206c1c -->
<!-- anki-id: 1797831215991 -->
<!-- status: approved -->
[Ch0 / SI Prefixes]  
Q: Contrast: how many times bigger is 1 mm than 1 µm, and why is the confusion m vs µ dangerous?
A: $10^{-3}/10^{-6} = 10^{3}$, so 1 mm is 1000 times bigger than 1 µm. Mixing the two symbols is a factor-of-1000 error.
Extra: Always replace the prefix symbol with its power of ten before computing.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: 7fa4284d36 -->
<!-- anki-id: 1797831216127 -->
<!-- status: approved -->
[Ch0 / Scientific Notation]  
Q: Compute $(4.0\times10^{3})(5.0\times10^{-1})$ in proper scientific notation.
A: $2.0\times10^{3}$
Extra: The raw product is $20\times10^{2}$, but the coefficient must satisfy $1 \le a < 10$, so shift one place and raise the exponent by 1.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: c4de7c2160 -->
<!-- anki-id: 1797831216267 -->
<!-- status: approved -->
[Ch0 / Scientific Notation]  
Q: An atom is about $2\times10^{-10}$ m across and its nucleus about $2\times10^{-14}$ m. How many orders of magnitude bigger is the atom, and why does subtracting exponents give that?
A: 4 orders of magnitude (a factor of about $10^{4}$).
Extra: Dividing sizes subtracts exponents: $-10 - (-14) = 4$. "Orders of magnitude" is a rough power-of-ten gap, not an exact ratio.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: 89146e0b00 -->
<!-- anki-id: 1797831216406 -->
<!-- status: approved -->
[Ch0 / Unit-Factor Method]  
Q: Why is multiplying by a conversion factor like $1000\ \text{m}/1\ \text{km}$ legitimate and not a change in the quantity?
A: The factor is a fraction equal to 1, because the top and bottom are the same amount in different names.
Extra: Multiplying by 1 changes the units used to describe the amount, not the amount itself.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: 642893526a -->
<!-- anki-id: 1797831216540 -->
<!-- status: approved -->
[Ch0 / Unit-Factor Method]  
Q: Why is $1\ \text{m}^3 = 10^{6}\ \text{cm}^3$ and not $100\ \text{cm}^3$?
A: Cubing the unit means cubing the whole factor: $(100\ \text{cm})^3 = 10^{6}\ \text{cm}^3$.
Extra: Cubing only the number or only the unit is the standard trap. Put the factor in parentheses, then raise it to the power.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: 2449c0f619 -->
<!-- anki-id: 1797831216657 -->
<!-- status: approved -->
[Ch0 / Unit-Factor Method]  
Q: Convert 72 km/h to m/s with a unit-factor setup, and state what you check before doing any arithmetic.
A: $72\ \dfrac{\text{km}}{\text{h}}\times\dfrac{1000\ \text{m}}{1\ \text{km}}\times\dfrac{1\ \text{h}}{3600\ \text{s}} = 20\ \text{m/s}$. Before the arithmetic, check that the leftover unit is m/s.
Extra: A unit you want to remove sits on top, so its factor must carry it on the bottom. The leftover-unit check decides whether the setup is valid, and plausibility is only a final check.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: d86b0fefb0 -->
<!-- anki-id: 1797831216782 -->
<!-- status: approved -->
[Ch0 / Percent and Proportion]  
Q: Contrast: "15 g is 20% of what?" versus "what is 20% of 15 g?" Give both answers and the rule that separates them.
A: First: whole $= 15/0.20 = 75$ g. Second: part $= 0.20\times15 = 3$ g. In "percent of ___", the blank is the whole.
Extra: Reverse-percent problems divide by the fraction, so the answer must come out larger than the part.
---
<!-- anki-mod: 1797831216 -->
<!-- anki-hash: 4b11cba8d0 -->
<!-- anki-id: 1797831216907 -->
<!-- status: approved -->
[Ch0 / Percent and Proportion]  
Q: A square tile's side is doubled. Why is scaling its area by 2 wrong, and what is the correct factor?
A: Area scales with side squared, so the factor is $2^{2} = 4$.
Extra: Only linear relationships that start at zero together scale proportionally. Squared and cubed relationships need the exponent applied.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: ca0653e90d -->
<!-- anki-id: 1797831217036 -->
<!-- status: approved -->
[Ch0 / Isolating an Unknown]  
Q: You rearrange $c = \lambda\nu$ to find $\nu$ and get $\nu = c/\lambda$. What check confirms the rearrangement is sound?
A: Units: $(\text{m/s})/\text{m} = \text{s}^{-1} = \text{Hz}$, which is the correct unit for frequency.
Extra: A correct rearrangement leaves the units consistent on both sides.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: 314235f00a -->
<!-- anki-id: 1797831217155 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: Contrast: how do the measurements 5 g and 5.00 g differ in meaning, and why must the zeros in 5.00 g never be deleted?
A: 5.00 g has 3 sig figs (known to ±0.01 g). 5 g has 1 sig fig (known only to the nearest gram).
Extra: Sig figs record the sharpness of a measurement. The zeros are information about the instrument, not filler.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: 8473236e19 -->
<!-- anki-id: 1797831217293 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: How many sig figs does 1500 g have, and how do you remove the ambiguity?
A: It is ambiguous without a decimal point. Write $1.5\times10^{3}$ (2 sig figs), $1.50\times10^{3}$ (3), or $1.500\times10^{3}$ (4).
Extra: Trailing zeros count only when a decimal point is present, and scientific notation makes the count explicit.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: 71b10241c4 -->
<!-- anki-id: 1797831217412 -->
<!-- status: approved -->
[Ch0 / Exact vs Measured Numbers]  
Q: A recipe uses 12 beakers and a conversion $1000\ \text{g} = 1\ \text{kg}$. Why do neither of these limit the sig figs of an answer?
A: 12 is counted and 1000 g/kg is defined, so both are exact numbers with unlimited sig figs.
Extra: Only measured numbers carry uncertainty, so only they limit an answer.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: b1602ac2a9 -->
<!-- anki-id: 1797831217539 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: Contrast the rounding rules: multiplication/division vs addition/subtraction. Compute $12.11 + 0.3$ and state why.
A: Multiplication and division keep the fewest sig figs. Addition and subtraction keep the fewest decimal places. $12.11 + 0.3 = 12.4$.
Extra: In a sum, the answer is only as certain as its least precise decimal position (here, tenths).
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: 4308240b76 -->
<!-- anki-id: 1797831217656 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: Compute $10.52 - 10.48$ with correct sig figs, and explain what happened.
A: $0.04$, which has 1 sig fig. Subtracting nearly equal numbers cancels the leading certain digits.
Extra: A difference can lose sig figs even when both inputs have four.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: c72aca41d9 -->
<!-- anki-id: 1797831217785 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: Why should you carry extra digits through a multistep calculation and round only once at the end?
A: Rounding at every step stacks small errors, so the last digit drifts away from the true answer.
Extra: Use calculator memory for intermediates, and apply the sig-fig rule once to the final result.
---
<!-- anki-mod: 1797831217 -->
<!-- anki-hash: 604080ba15 -->
<!-- anki-id: 1797831217911 -->
<!-- status: approved -->
[Ch0 / Significant Figures]  
Q: Does converting 2.50 g to 2500 mg change the number of sig figs? How should you write it?
A: No. It still has 3 sig figs, written $2.50\times10^{3}$ mg.
Extra: Only the instrument sets sig figs, never the choice of unit. Writing "2500 mg" would blur the count.
---
<!-- anki-mod: 1797831218 -->
<!-- anki-hash: 9e0734829f -->
<!-- anki-id: 1797831218108 -->
<!-- status: approved -->
[Ch0 / Linear Systems by Substitution]  
Q: A rule says "A is twice C." A student writes $2a = c$. How do you catch the direction error?
A: Test with real numbers: if C is 3, then A must be 6, so $a = 2c$. The student's version gives $a = 1.5$.
Extra: Putting concrete numbers in is a quick sanity test for any "times as many" statement.
---
<!-- anki-mod: 1797831219 -->
<!-- anki-hash: f4bb6d4693 -->
<!-- anki-id: 1797831219600 -->
<!-- status: approved -->
[Ch0 / Linear Systems by Substitution]  
Q: Rules: $a = \tfrac{3}{2}b$ and $c = 2b$. Find the smallest whole-number solution for $(a, b, c)$.
A: $(3, 2, 4)$. Anchor $b = 1$ to get $a = 1.5$ and $c = 2$, then multiply every variable by 2.
Extra: Scale all unknowns together, so pure-comparison rules stay true. Verify against the original rules: $3 = \tfrac{3}{2}(2)$ and $4 = 2(2)$.
---
<!-- anki-mod: 1797831219 -->
<!-- anki-hash: 98f5841036 -->
<!-- anki-id: 1797831219725 -->
<!-- status: approved -->
[Ch0 / Linear Systems by Substitution]  
Q: Boundary: when does "anchor one variable at 1" fail as a strategy?
A: When a rule is not a pure comparison, such as $a + c = 10$. That rule fixes absolute amounts, so scaling would break it.
Extra: Fewer equations than unknowns does not mean "no answer." It means a family of solutions, and the smallest whole-number member is the one you report.
---
<!-- anki-mod: 1797831219 -->
<!-- anki-hash: bdedbc7c94 -->
<!-- anki-id: 1797831219857 -->
<!-- status: approved -->
[Ch0 / Coulomb's Law]  
Q: Why does tripling the distance between two charges cut the force to one-ninth?
A: $F \propto 1/r^{2}$, and $3^{2} = 9$.
Extra: The force falls with the square of the separation, so "farther apart means stronger" is always wrong.
---
<!-- anki-mod: 1797831219 -->
<!-- anki-hash: 7e2d5ca15f -->
<!-- anki-id: 1797831219986 -->
<!-- status: approved -->
[Ch0 / Coulomb's Law]  
Q: One charge is doubled and the separation is also doubled. By what factor does the force change?
A: It becomes $2/4 = \tfrac{1}{2}$ of the original.
Extra: Charge scales force linearly (×2) and distance acts by inverse square (÷4). Combine the factors multiplicatively.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: eb25928917 -->
<!-- anki-id: 1797831220139 -->
<!-- status: approved -->
[Ch0 / Coulomb's Law]  
Q: Contrast: "neutral" vs "no charge." Why can a neutral object still be attracted to a nearby charged one?
A: Neutral means equal + and − in total. A nearby charge can rearrange them unevenly, and the nearer side feels the stronger pull, giving a net attraction.
Extra: Neutral does not mean uncharged. It means the signed sum is zero, and the distribution can still be uneven.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: 2c197e81b2 -->
<!-- anki-id: 1797831220264 -->
<!-- status: approved -->
[Ch0 / Coulomb's Law]  
Q: Boundary: under what conditions is $F = k|q_1q_2|/r^2$ exact, and how should you use it inside atoms?
A: It is exact for still point charges in a vacuum. Inside atoms, use it as a guide with effective charges.
Extra: Many charges and motion complicate the real picture, but the direction of the trend still holds.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: 8ae96b8db7 -->
<!-- anki-id: 1797831220390 -->
<!-- status: approved -->
[Ch0 / Potential Energy Curves]  
Q: Why does an energy-versus-distance curve for two opposite charges have a minimum instead of dropping forever?
A: Long-range attraction pulls the pair together, and a short-range push-back takes over at small separation. The balance point is the minimum.
Extra: The separation at the minimum is the equilibrium distance.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: 0e78a599a0 -->
<!-- anki-id: 1797831220507 -->
<!-- status: approved -->
[Ch0 / Potential Energy Curves]  
Q: Why does an opposite-charge pair that moves to its energy minimum end up staying there?
A: Stored energy becomes motion, and that energy then leaves as heat to the surroundings, so the pair cannot climb back out.
Extra: Without that energy leaving, the pair would just oscillate.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: 10875059b3 -->
<!-- anki-id: 1797831220632 -->
<!-- status: approved -->
[Ch0 / Potential Energy Curves]  
Q: How do charge product and charge sign change the well? Contrast bigger opposite charges with same-sign charges.
A: A bigger charge product gives a deeper well. Same-sign charges have no well at all, because they repel at every separation.
Extra: Well depth is the energy needed to pull the pair from the minimum to far apart.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: 0c16d2460a -->
<!-- anki-id: 1797831220756 -->
<!-- status: approved -->
[Ch0 / Potential Energy Curves]  
Q: A pair moves from $-200$ kJ to $-350$ kJ. Is energy released or supplied, and how much?
A: Released, 150 kJ. $E_{\text{start}} - E_{\text{end}} = -200 - (-350) = +150$ kJ.
Extra: A positive result means released, and a negative result means supplied.
---
<!-- anki-mod: 1797831220 -->
<!-- anki-hash: ed0ccbf7a3 -->
<!-- anki-id: 1797831220882 -->
<!-- status: approved -->
[Ch0 / Potential Energy and Stability]  
Q: Contrast: stable vs unreactive. Why does a very stable compound still sometimes react?
A: Stability is about energy (lower than the alternative arrangement). Reactivity is about barriers on the path to change.
Extra: "Seek lower energy" is only a tendency, and barriers and a disorder effect (a later topic) can block or reverse it.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: bb50a85721 -->
<!-- anki-id: 1797831221012 -->
<!-- status: approved -->
[Ch0 / Vectors and Symmetry]  
Q: Contrast: three equal arrows at 120° spacing cancel, but 3 units east and 4 units north do not. What is the 3-and-4 sum?
A: The 3-and-4 pair is at 90°, so the sum has magnitude $\sqrt{3^{2}+4^{2}} = 5$. Lengths add only when arrows point the same way.
Extra: Direction decides the sum. Same direction adds lengths, opposite directions subtract, and right angles use the right-triangle rule.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: 5ce146dadc -->
<!-- anki-id: 1797831221140 -->
<!-- status: approved -->
[Ch0 / Vectors and Symmetry]  
Q: Two arrows of magnitude 10 are 120° apart. Use components to find the magnitude of the sum.
A: $(10, 0) + (-5, 8.66) = (5, 8.66)$, so the magnitude is $\sqrt{25+75} = 10$.
Extra: Add x's with x's and y's with y's. A third arrow of 10 at 240° would add $(-5, -8.66)$ and bring the total to zero.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: 49f56e9efe -->
<!-- anki-id: 1797831221262 -->
<!-- status: approved -->
[Ch0 / Vectors and Symmetry]  
Q: Four equal arrows cancel by symmetry, and one is removed. What is the net arrow?
A: A single arrow equal in size and opposite in direction to the removed one.
Extra: Cancellation needs equal magnitudes AND exact symmetry. Remove, shrink, or misplace one arrow and a net arrow remains.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: afc7d8cc53 -->
<!-- anki-id: 1797831221396 -->
<!-- status: approved -->
[Ch0 / Waves and Light]  
Q: Why does $v = \lambda\nu$ hold? Explain it using units.
A: (Length per wave) × (waves per second) = length per second, which is a speed.
Extra: The units make the relation self-checking: $\text{m}\times\text{s}^{-1} = \text{m/s}$.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: 7bc904fe98 -->
<!-- anki-id: 1797831221513 -->
<!-- status: approved -->
[Ch0 / Waves and Light]  
Q: At a fixed wave speed, why does higher frequency mean shorter wavelength?
A: More crests pass per second while the wave travels the same distance, so the crests are packed closer together.
Extra: $\nu$ and $\lambda$ are inversely proportional when $v$ is constant. This is why X-rays (short $\lambda$) have far higher frequency than radio waves.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: fb4239fb94 -->
<!-- anki-id: 1797831221636 -->
<!-- status: approved -->
[Ch0 / Waves and Light]  
Q: Green light has $\lambda = 500$ nm. Find its frequency in air, and name the key unit step.
A: $\nu = c/\lambda = 3.00\times10^{8}\ \text{m/s}\,/\,5.00\times10^{-7}\ \text{m} = 6.00\times10^{14}\ \text{Hz}$. First convert nm to m.
Extra: Without converting nm to m, the length units do not cancel and the answer is off by a factor of $10^{9}$.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: f33d857f72 -->
<!-- anki-id: 1797831221761 -->
<!-- status: approved -->
[Ch0 / Waves and Light]  
Q: Contrast amplitude vs frequency. Which one appears in $v = \lambda\nu$?
A: Frequency does. Amplitude (rest line to crest) does not appear in $v = \lambda\nu$.
Extra: Amplitude relates to the wave's intensity, not to how fast it moves or how closely the crests are spaced.
---
<!-- anki-mod: 1797831221 -->
<!-- anki-hash: 3b9687c33b -->
<!-- anki-id: 1797831221910 -->
<!-- status: approved -->
[Ch0 / Waves and Light]  
Q: Boundary: when can you not use $c = 3.00\times10^{8}$ m/s in $v = \lambda\nu$?
A: $c$ applies to electromagnetic waves in a vacuum (and closely in air). In other materials, or for non-EM waves, use that wave's own speed.
Extra: The relation $v = \lambda\nu$ itself holds for any wave. Only the value of $v$ changes with the medium and wave type.
