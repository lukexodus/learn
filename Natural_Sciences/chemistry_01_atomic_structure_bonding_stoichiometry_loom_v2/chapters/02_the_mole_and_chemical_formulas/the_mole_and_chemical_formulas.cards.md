---
deck: Learning::chemistry_01_atomic_structure_bonding_stoichiometry
tags: [weave, ch02]
status: draft
---

<!-- anki-mod: 1797831206 -->
<!-- anki-hash: 55e19f812e -->
<!-- anki-id: 1797831206336 -->
<!-- status: approved -->
Q: [Ch02 / Mole & Avogadro] Why does 1 mol of iron have a different mass than 1 mol of carbon, even though both contain the same number of atoms?
A: Each iron atom has more protons and neutrons than each carbon atom, so the same count gives a larger total mass.
Extra: A mole fixes only the count, and mass = count × mass per entity.
---
<!-- anki-mod: 1797831206 -->
<!-- anki-hash: 612361817a -->
<!-- anki-id: 1797831206455 -->
<!-- status: approved -->
Q: [Ch02 / Mole & Avogadro] Why is the atomic mass of an element in u numerically equal to its molar mass in g/mol?
A: Because $N_A \times 1\ \text{u} \approx 1\ \text{g}$, so scaling one atom's mass by a mole of atoms converts u to g.
Extra: $N_A$ (~$10^{23}$) and the u-to-gram scale (~$10^{-24}$) nearly cancel, which is why the numbers match.
---
<!-- anki-mod: 1797831206 -->
<!-- anki-hash: 8321403420 -->
<!-- anki-id: 1797831206582 -->
<!-- status: approved -->
Q: [Ch02 / Mole & Avogadro] Why can an element's molar mass be a non-whole number that no single atom of it has?
A: Natural samples are mixtures of isotopes, so molar mass is the abundance-weighted average of isotope masses.
Extra: Mass per atom is roughly protons + neutrons, so each isotope has a whole-number mass and only the average is fractional.
---
<!-- anki-mod: 1797831206 -->
<!-- anki-hash: 7618f2668a -->
<!-- anki-id: 1797831206708 -->
<!-- status: approved -->
Q: [Ch02 / Naming the Entity] How do the number of molecules and the number of atoms compare in 1 mol of O₂, and what habit prevents mixing them up?
A: There are $N_A$ molecules but $2N_A$ atoms. Always name the entity you are counting.
Extra: The subscript tells you atoms per molecule, so "1 mol O" and "1 mol O₂" are different amounts.
---
<!-- anki-mod: 1797831206 -->
<!-- anki-hash: e309b99f62 -->
<!-- anki-id: 1797831206840 -->
<!-- status: approved -->
Q: [Ch02 / Naming the Entity] Why is 1 mol of NaCl described as $N_A$ formula units rather than $N_A$ molecules?
A: An ionic solid is a lattice of ions with no discrete NaCl molecules, so the formula gives only the simplest ion ratio.
Extra: Use "formula units" for the counted group and "ions" for what it contains.
---
<!-- anki-mod: 1797831206 -->
<!-- anki-hash: 056c9033c2 -->
<!-- anki-id: 1797831206985 -->
<!-- status: approved -->
Q: [Ch02 / Molar Mass Bridge] You have grams and want moles. Which factor do you multiply by, and why does a unit check catch the common slip?
A: Multiply by $\dfrac{1\ \text{mol}}{M\ \text{g}}$ (i.e. $n = m/M$) so grams cancel and moles remain.
Extra: Multiplying by $M$ out of habit leaves g²/mol, and the leftover units show the error.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 1ec6bd15aa -->
<!-- anki-id: 1797831207105 -->
<!-- status: approved -->
Q: [Ch02 / Molar Mass Bridge] Before computing $n = m/M$, what 5-second estimate checks your answer's size?
A: Compare the sample mass to the molar mass: if $m < M$ you have less than 1 mol, and if $m > M$ you have more than 1 mol.
Extra: This catches an upside-down conversion factor before it propagates.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: d844b3d30c -->
<!-- anki-id: 1797831207236 -->
<!-- status: approved -->
Q: [Ch02 / Molar Mass Bridge] A sample has a measured mass and a known number of moles. How do you find its molar mass, and why is that value independent of sample size?
A: $M = m/n$. Doubling the sample doubles both $m$ and $n$, so the ratio is unchanged.
Extra: $M$ depends only on the formula (and isotope makeup), not on how much you have.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 29937aa1d5 -->
<!-- anki-id: 1797831207354 -->
<!-- status: approved -->
Q: [Ch02 / Conversion Chains] How many atoms are in one formula unit of Al₂(SO₄)₃, and which step is most often skipped when counting?
A: 2 Al + 3 S + 12 O = 17 atoms. The subscript 3 outside the parentheses multiplies every atom inside, giving 12 O, not 4.
Extra: Skipping this undercounts O and corrupts both molar mass and the atom-count conversion.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 0e67fad9e3 -->
<!-- anki-id: 1797831207485 -->
<!-- status: approved -->
Q: [Ch02 / Conversion Chains] You are given grams of Al₂(SO₄)₃ and asked for the number of O atoms. What is the order of conversions?
A: grams → mol compound (÷ $M$) → formula units (× $N_A$) → O atoms (× 12 O per formula unit).
Extra: The 12:1 ratio holds at every scale, so it can be applied to moles or to formula units.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 59d0b8581f -->
<!-- anki-id: 1797831207609 -->
<!-- status: approved -->
Q: [Ch02 / Conversion Chains] Why is multiplying grams directly by Avogadro's constant wrong, and how does the error show up in the result?
A: $N_A$ is per mole, so grams must first become moles. Skipping that step makes the answer too large by a factor of $M$.
Extra: Grams → moles comes first in every chain whose target is a count.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 7a747e74f1 -->
<!-- anki-id: 1797831207746 -->
<!-- status: approved -->
Q: [Ch02 / Conversion Chains] In a chain where you divide by a measured mass and multiply by "12 O atoms per formula unit," what sets the answer's significant figures, and when do you round?
A: The measured value with the fewest significant figures sets the precision, since 12 is an exact count. Round only at the end.
Extra: Rounding mid-chain compounds error before the final step.
---
<!-- anki-mod: 1797831207 -->
<!-- anki-hash: 16441a02b0 -->
<!-- anki-id: 1797831207891 -->
<!-- status: approved -->
Q: [Ch02 / Percent Composition] Starting from a formula, what is the first move to get its percent composition, and what check validates it?
A: Find each element's mass in 1 mol (atoms × atomic molar mass), then divide by $M$ and multiply by 100. The percentages should sum to about 100%.
Extra: A total far from 100% signals a missed subscript or a wrong molar mass.
---
<!-- anki-mod: 1797831208 -->
<!-- anki-hash: 1f817f453d -->
<!-- anki-id: 1797831208017 -->
<!-- status: approved -->
Q: [Ch02 / Empirical Formulas] Why must you convert percentages (or masses) to moles before finding an empirical formula instead of using the percent ratio directly?
A: Subscripts count atoms, and moles count atoms, while grams depend on each element's atomic mass.
Extra: Example: 12 g C with 1 g H is a 1:1 atom ratio, not 12:1.
---
<!-- anki-mod: 1797831208 -->
<!-- anki-hash: 2e37f433de -->
<!-- anki-id: 1797831208196 -->
<!-- status: approved -->
Q: [Ch02 / Empirical Formulas] Your mole ratio comes out as 1 : 1.5. What do you do next, and why not round 1.5 to 2?
A: Multiply every term by 2 to get 2 : 3.
Extra: Rounding changes the actual atom ratio, and ratios like 1.33 call for ×3 for the same reason.
---
<!-- anki-mod: 1797831212 -->
<!-- anki-hash: d3c02ca374 -->
<!-- anki-id: 1797831212426 -->
<!-- status: approved -->
Q: [Ch02 / Empirical vs Molecular] Why can percent composition alone never tell you the molecular formula, even for the same compound?
A: Multiplying every subscript by $n$ leaves the mass fractions unchanged, so the data fits every multiple of the empirical formula.
Extra: You need an independent molar mass to fix $n$.
---
<!-- anki-mod: 1797831213 -->
<!-- anki-hash: 6f30b42b60 -->
<!-- anki-id: 1797831213036 -->
<!-- status: approved -->
Q: [Ch02 / Empirical vs Molecular] Given an empirical formula and the compound's molar mass, how do you reach the molecular formula, and why is stopping at the empirical formula a mistake?
A: Compute $n = M_{\text{molecular}} / M_{\text{empirical}}$ and multiply all subscripts by $n$. Stopping early gives the simplest ratio rather than the actual molecule.
Extra: Scaling by $n$ changes the molar mass but not the percent composition.
---
<!-- anki-mod: 1797831213 -->
<!-- anki-hash: 89d4247d16 -->
<!-- anki-id: 1797831213182 -->
<!-- status: approved -->
Q: [Ch02 / Empirical Formulas] When converting an element's mass to moles of oxygen atoms, why use 16.00 g/mol rather than 32.00 g/mol?
A: 16.00 g/mol is the molar mass of O atoms, which is what a subscript counts, whereas 32.00 g/mol is for O₂ molecules.
Extra: Subscripts compare moles of atoms, so use the atomic molar mass.
