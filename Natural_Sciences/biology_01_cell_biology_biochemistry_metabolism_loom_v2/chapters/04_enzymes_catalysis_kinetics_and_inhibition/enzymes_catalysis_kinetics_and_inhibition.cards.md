---
deck: Learning::biology_01_cell_biology_biochemistry_metabolism
tags: [weave, ch04]
status: draft
---

<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 24d12a3909 -->
<!-- anki-id: 1797831305116 -->
<!-- status: approved -->
Q: [Ch4 / Transition State] Why does an active site that fits the transition state better than the substrate speed up a reaction?
A: The extra contacts form at the peak, lowering the transition state's energy relative to the reactant and so shrinking $E_a$.
Extra: Stabilizing substrate and transition state equally would lower both and leave the barrier unchanged.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 2e475d3771 -->
<!-- anki-id: 1797831305244 -->
<!-- status: approved -->
Q: [Ch4 / Catalysis vs Thermodynamics] An enzyme lowers a reaction's barrier. Why is the equilibrium constant unchanged?
A: The reactant and product energy levels are untouched, so $\Delta G^\circ$, and therefore $K$, stays the same.
Extra: Forward and reverse rate constants rise by the same factor, so equilibrium is only reached sooner.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: b32be9328d -->
<!-- anki-id: 1797831305365 -->
<!-- status: approved -->
Q: [Ch4 / Barrier Arithmetic] At 25 °C, about how much faster is a reaction if an enzyme lowers its barrier by 17 kJ/mol?
A: About $10^3$-fold.
Extra: Each 5.7 kJ/mol is about ×10, assuming the pre-exponential factor is unchanged.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 2c1883801c -->
<!-- anki-id: 1797831305517 -->
<!-- status: approved -->
Q: [Ch4 / Direction of Reaction] A step has $K < 1$ yet runs forward in a cell with its enzyme. What condition makes this possible?
A: $Q < K$, for example because product is continually removed.
Extra: The enzyme sets how fast the step approaches equilibrium, while $Q$ versus $K$ sets the direction.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 769a7f20f5 -->
<!-- anki-id: 1797831305643 -->
<!-- status: approved -->
Q: [Ch4 / Specificity] Trypsin and chymotrypsin use the same catalytic chemistry. Why do they cut after different amino acids?
A: Their substrate pockets differ in shape and charge, so each holds a different side chain.
Extra: Trypsin's negatively charged pocket favors Lys or Arg, and chymotrypsin's hydrophobic pocket favors bulky aromatics.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 3e1f937c53 -->
<!-- anki-id: 1797831305784 -->
<!-- status: approved -->
Q: [Ch4 / Cofactors] Why do some enzymes need a metal ion or a coenzyme such as NAD⁺?
A: The cofactor supplies chemistry that amino acid side chains lack or do poorly.
Extra: NAD⁺, for example, accepts a hydride, and it must be reoxidized separately before it can be used again.
---
<!-- anki-mod: 1797831305 -->
<!-- anki-hash: 8d9fc47c9b -->
<!-- anki-id: 1797831305913 -->
<!-- status: approved -->
Q: [Ch4 / Saturation] Why does $v$ level off as $[S]$ rises at a fixed enzyme concentration?
A: Nearly every enzyme is already occupied as ES, so added substrate has few free sites to bind.
Extra: In this regime $v \approx V_{max} = k_{cat}[E]_{total}$.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: 763972e137 -->
<!-- anki-id: 1797831306037 -->
<!-- status: approved -->
Q: [Ch4 / Steady State] During steady state, how can $[ES]$ stay nearly constant while product keeps accumulating?
A: ES is formed as fast as it is lost by unbinding plus catalysis.
Extra: A steady state is a balanced flow and does not mean the overall reaction is at equilibrium.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: 72c55381a5 -->
<!-- anki-id: 1797831306165 -->
<!-- status: approved -->
Q: [Ch4 / Michaelis–Menten Assumptions] Why does the standard derivation require $[S] \gg [E]_{total}$?
A: So that binding removes a negligible amount of substrate and free $[S]$ can be treated as total $[S]$.
Extra: If enzyme is comparable to substrate, the bound S must be tracked explicitly.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: 5d1cce3dd8 -->
<!-- anki-id: 1797831306283 -->
<!-- status: approved -->
Q: [Ch4 / $K_m$ vs $K_d$] When is $K_m$ a good estimate of the ES dissociation constant?
A: When $k_2 \ll k_{-1}$, so ES usually falls apart before it reacts.
Extra: $K_m = (k_{-1}+k_2)/k_1$ exceeds $K_d = k_{-1}/k_1$ by $k_2/k_1$ in this scheme.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: e0c9292307 -->
<!-- anki-id: 1797831306432 -->
<!-- status: approved -->
Q: [Ch4 / Fraction of $V_{max}$] An enzyme follows Michaelis–Menten kinetics. What fraction of $V_{max}$ does it reach at $[S] = 4K_m$?
A: $4/5$, or 80%.
Extra: $v/V_{max} = [S]/(K_m+[S])$, so the approach to the plateau is gradual.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: 47b018328a -->
<!-- anki-id: 1797831306564 -->
<!-- status: approved -->
Q: [Ch4 / Low vs High Substrate] Why does doubling $[S]$ nearly double $v$ when $[S] \ll K_m$ but barely change it when $[S] \gg K_m$?
A: At low $[S]$ most sites are free to take more substrate, while at high $[S]$ most are already occupied.
Extra: The rate is roughly first order in S at the low end and zero order at the high end.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: ac2fa7e384 -->
<!-- anki-id: 1797831306687 -->
<!-- status: approved -->
Q: [Ch4 / Turnover Number] $V_{max} = 6\ \mu\text{M s}^{-1}$ with $[E]_{total} = 20$ nM. What is $k_{cat}$?
A: $300\ \text{s}^{-1}$.
Extra: Convert 20 nM to 0.020 µM before dividing, and count active sites if the enzyme has several.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: ef278a3c30 -->
<!-- anki-id: 1797831306808 -->
<!-- status: approved -->
Q: [Ch4 / Enzyme Amount] A cell doubles the amount of one enzyme. Which changes, $V_{max}$ or $K_m$?
A: $V_{max}$ doubles and $K_m$ stays the same.
Extra: $K_m$ and $k_{cat}$ describe each enzyme molecule under given conditions, not how many there are.
---
<!-- anki-mod: 1797831306 -->
<!-- anki-hash: 2912e8f43a -->
<!-- anki-id: 1797831306934 -->
<!-- status: approved -->
Q: [Ch4 / Specificity Constant] Substrate A has $k_{cat} = 100\ \text{s}^{-1}$, $K_m = 1$ mM. Substrate B has $k_{cat} = 10\ \text{s}^{-1}$, $K_m = 10\ \mu$M. Which does the enzyme favor when both are scarce and equally concentrated?
A: B, with $k_{cat}/K_m = 10^6$ versus $10^5\ \text{M}^{-1}\text{s}^{-1}$ for A.
Extra: A higher $k_{cat}$ does not guarantee a higher rate at low $[S]$.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: 5af1905ce3 -->
<!-- anki-id: 1797831307061 -->
<!-- status: approved -->
Q: [Ch4 / Catalytic Ceiling] Why can $k_{cat}/K_m$ not rise much beyond $10^8$–$10^9\ \text{M}^{-1}\text{s}^{-1}$?
A: Enzyme and substrate must first meet, and diffusion limits how often that happens.
Extra: Near this limit, faster chemical steps give little further gain at low $[S]$.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: 67f8fd4774 -->
<!-- anki-id: 1797831307183 -->
<!-- status: approved -->
Q: [Ch4 / Competitive Inhibition] Why does raising $[S]$ overcome a competitive inhibitor?
A: S and I compete for free enzyme, so more S captures more of the empty sites and less enzyme is held as EI.
Extra: $V_{max}$ is still reachable in the high-$[S]$ limit, but apparent $K_m$ is raised.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: 5e7c2e27c5 -->
<!-- anki-id: 1797831307311 -->
<!-- status: approved -->
Q: [Ch4 / Competitive Arithmetic] $K_m = 2$ mM and a competitive inhibitor has $K_i = 5\ \mu$M. What is the apparent $K_m$ at $[I] = 15\ \mu$M?
A: 8 mM.
Extra: The factor is $1 + [I]/K_i = 4$, so only the ratio of $[I]$ to $K_i$ matters.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: 4c36a0d316 -->
<!-- anki-id: 1797831307440 -->
<!-- status: approved -->
Q: [Ch4 / Meaning of $K_i$] A competitive inhibitor is present at $[I] = K_i$ and $[S] = K_m$. What fraction of the uninhibited rate remains?
A: Two thirds.
Extra: Apparent $K_m$ doubles, giving $v = V_{max}/3$ instead of $V_{max}/2$.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: fcd475353c -->
<!-- anki-id: 1797831307593 -->
<!-- status: approved -->
Q: [Ch4 / Inhibitor Accumulation] A pathway has a constant substrate supply. Why can flux through a competitively inhibited step recover?
A: Substrate accumulates until it outcompetes the inhibitor enough to restore the rate.
Extra: This needs the supply to stay below $V_{max}$ and the inhibitor level to hold steady.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: c61158ed5c -->
<!-- anki-id: 1797831307739 -->
<!-- status: approved -->
Q: [Ch4 / Noncompetitive Inhibition] Why can't more substrate rescue a pure noncompetitive inhibitor?
A: The inhibitor binds E and ES equally well, so filling the active site does not stop it from binding.
Extra: $V_{max}$ falls and $K_m$ is unchanged, an idealized special case of mixed inhibition.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: e95e83d1cd -->
<!-- anki-id: 1797831307870 -->
<!-- status: approved -->
Q: [Ch4 / Uncompetitive Inhibition] Why does uncompetitive inhibition become stronger as $[S]$ rises?
A: The inhibitor binds only ES, and more substrate makes more ES for it to bind.
Extra: At very low $[S]$ there is little ES, so the inhibitor has little effect.
---
<!-- anki-mod: 1797831307 -->
<!-- anki-hash: d91772fa08 -->
<!-- anki-id: 1797831307983 -->
<!-- status: approved -->
Q: [Ch4 / Uncompetitive $K_m$] Why does an uncompetitive inhibitor lower apparent $K_m$?
A: Trapping ES as ESI pulls more free E into substrate binding, so half-saturation occurs at a lower $[S]$.
Extra: The lower $K_m$ does not mean better catalysis, because $V_{max}$ falls by the same factor.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: 22a02facec -->
<!-- anki-id: 1797831308111 -->
<!-- status: approved -->
Q: [Ch4 / Mixed Inhibition] A mixed inhibitor gives $a_E = 3$ and $a_{ES} = 1.5$. What happens to $V_{max}$ and $K_m$?
A: $V_{max}$ falls to two thirds of its value and $K_m$ doubles.
Extra: $V_{max}^{app} = V_{max}/a_{ES}$ and $K_m^{app} = K_m a_E/a_{ES}$.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: 476208d13a -->
<!-- anki-id: 1797831308241 -->
<!-- status: approved -->
Q: [Ch4 / Irreversible vs Noncompetitive] Both an irreversible and a noncompetitive inhibitor can lower $V_{max}$ without changing $K_m$. What experiment helps separate them?
A: Preincubate enzyme with inhibitor, then dilute: activity recovers if binding is rapidly reversible but not if it is irreversible.
Extra: Covalent inactivation also tends to increase with preincubation time, though very slowly dissociating inhibitors can mimic it.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: 751424e64b -->
<!-- anki-id: 1797831308406 -->
<!-- status: approved -->
Q: [Ch4 / Covalent Inhibition] A covalent inhibitor permanently inactivates 40% of the enzyme molecules. What happens to $V_{max}$ and $K_m$?
A: $V_{max}$ falls to 60% and $K_m$ is unchanged.
Extra: This assumes modified enzyme is completely inactive, so the rest behaves normally at a lower $[E]_{total}$.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: ae3048297b -->
<!-- anki-id: 1797831308539 -->
<!-- status: approved -->
Q: [Ch4 / Allosteric Shift] An effector binds away from the active site and preferentially stabilizes the R state. How does the $v$ vs $[S]$ curve move?
A: It shifts left, giving more activity at the same $[S]$.
Extra: Favoring the weak-binding T state shifts it right.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: a2c81491fb -->
<!-- anki-id: 1797831308670 -->
<!-- status: approved -->
Q: [Ch4 / Cooperativity] Why can a cooperative enzyme respond more sharply to $[S]$ than a Michaelis–Menten enzyme?
A: Binding at one site shifts the enzyme toward a tighter-binding form, making the other sites easier to fill.
Extra: This positive cooperativity gives an S-shaped curve with its steepest response over a middle range of $[S]$.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: 89abd0a988 -->
<!-- anki-id: 1797831308818 -->
<!-- status: approved -->
Q: [Ch4 / Feedback Inhibition] Why is it useful for an end product to inhibit the early committed step rather than the final step?
A: It cuts entry into the branch, so unneeded intermediates do not pile up and resources are not wasted.
Extra: Acting after the branch point also leaves competing pathways supplied.
---
<!-- anki-mod: 1797831308 -->
<!-- anki-hash: 4eaaecdfe8 -->
<!-- anki-id: 1797831308935 -->
<!-- status: approved -->
Q: [Ch4 / Feedback Response] Cellular demand for a feedback-inhibiting end product P suddenly rises. Why does pathway flux increase?
A: P is consumed and its level falls, which relieves inhibition of the first committed enzyme.
Extra: The increase is graded and capped by that enzyme's maximum activity.
---
<!-- anki-mod: 1797831309 -->
<!-- anki-hash: 8731be9cf9 -->
<!-- anki-id: 1797831309058 -->
<!-- status: approved -->
Q: [Ch4 / pH Dependence] Catalysis needs one group deprotonated (p$K_a$ 4) and another protonated (p$K_a$ 8). Why does activity fall at pH 10?
A: The group that must be protonated has mostly lost its proton.
Extra: The active window lies between the two p$K_a$ values, provided the protein also stays folded.
---
<!-- anki-mod: 1797831309 -->
<!-- anki-hash: ea57aa60a4 -->
<!-- anki-id: 1797831309186 -->
<!-- status: approved -->
Q: [Ch4 / Temperature] Why does enzyme activity rise with temperature and then fall?
A: Catalysis speeds up, but at higher temperatures loss of folded enzyme outweighs the gain.
Extra: The observed optimum depends on assay duration, since unfolding damage can accumulate over time.
