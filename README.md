# Responsibility OS × UK AI Assurance

[![Lean verification](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml)

**From safety-case evidence to governed use: goal-relative evidence sufficiency, reuse and continuing review duties.**

Independent mathematical reference mapping by **AI Assurance, Inc. (Japan)** · v0.1.0 · 22 December 2026

This project connects selected questions in UK AI assurance, especially the UK AI Security Institute's December 2026 technical best practice discussion drafts, to previously published Responsibility OS and Gray-Zone mathematics.

It is not an official UK Government or UK AISI specification, complete safety case, conformity assessment, certification, or operational safety claim. No endorsement or affiliation is implied.

## 1. Why this mapping matters

A favourable evaluation provides evidence for a claim. It does not, by itself, establish that the evidence remains applicable to a different activity, configuration, policy or period of reliance.

The UK's discussion drafts address this distinction directly. In particular, [U-RD, Principle 1, practice 2(c)](#primary-sources) discusses the conditional reuse of prior evidence and arguments when they remain applicable, with explicit limits. Other practices address the limits of evaluations, review, authorised risk acceptance and reassessment. The precise question of evidence sufficiency matters both for assurance quality and for responsible reuse of assurance work.

**Our contribution is to connect three mathematical questions in one checked reference model:**

1. **Evidence sufficiency:** Can the declared evidence distinguish worlds in which a particular reliance goal holds from worlds in which it does not?
2. **Context-relative reuse:** Under the stated observation assumptions, which retained evidence preserves the assurance judgement across every declared context?
3. **Continuing responsibility:** How do the supported goal and the logical admission decision relate, and what review obligation remains after a prior basis for reliance is lost?

This is AI Assurance's goal-relative mathematical approach to assurance. It draws on the published [Beacon × Finite Closure foundations](https://github.com/GhostDriftTheory/beacon-finite-closure-foundations/tree/61a87eba4c0c059c944474bbfd4c0d06c44b4a0f) and the [assurance asset reuse research](https://github.com/GhostDriftTheory/beacon-finite-closure-economics/tree/a3010621baacf614f2ea6ffc1115c526f9167f40): begin with the particular guarantee objective rather than the amount of information collected. The actual Lean dependency here is the fixed Responsibility OS / Japan mapping / Gray-Zone formal baseline below, not a new implementation or integration of the Beacon numerical foundations.

This complements empirical evaluations, claims-and-evidence argumentation, independent assessment and monitoring. It neither replaces them nor asserts that those established approaches lack rigorous mathematics.

## 2. A small illustration

Consider a previously evaluated internal activity and a new activity proposed as part of the same assurance class. Both may have the same favourable evaluation report. If the report does not distinguish a context where the evaluation is applicable from one where it is not, the report alone cannot provide an exact reliance decision in the declared model.

The project uses the existing four-way judgement:

| Judgement | Compatible worlds for the declared goal | Normal logical admission |
|---|---|---|
| PASS | Nonempty; all satisfy the goal | Eligible only when the other admission and request conditions also hold |
| FAIL | Nonempty; none satisfies the goal | Not permitted |
| HOLD | Both satisfying and non-satisfying witnesses exist | Not permitted |
| INCONSISTENT | No compatible worlds | Not permitted |

An empty world set cannot be used to justify PASS. A counterexample in a compatible target world prevents a new PASS even when the previous source judgement was PASS. The goal, admissible world set and exactness of the positive and negative evidence projections are explicit modelling obligations, not automatically inferred from a report.

Importantly, normal logical admission and real-world execution or safety are different. The reference model does not assert that a monitor catches every event, an external operation is physically blocked, or a risk owner has valid legal authority.

## 3. Mathematics, checked in Lean

[`UKAssuranceCase.lean`](UKAssuranceCase.lean) imports the existing, unchanged published modules. Seven general statements specialise or compose those results using an abstract reliance goal for normal, governed use. A further seven declarations provide small synthetic regression witnesses.

| Checked statement | Meaning and exact boundary |
|---|---|
| `source_pass_cannot_override_target_gap` | Source PASS and a compatible target world with false applicability imply semantic support of the source goal and exclusion of target PASS. |
| `report_collision_blocks_exact_reliance` | Two compatible worlds with the same report, one satisfying the goal and the other failing applicability, preclude an exact binary decoder from that report. |
| `exact_four_way_iff_summary` | Given exact positive and negative projections, equality of four-way judgements is equivalent to the existing semantic summary relation for a single goal. |
| `all_context_reuse_iff` | Given exact projections before and after retention in each declared context, preservation of the four-way judgement in every such context is equivalent to the existing critical-world exclusion condition with live, retained evidence. |
| `normal_execution_requires_supported_reliance` | Under the supplied adapter laws and projection adequacy, normal logical execution implies the existing scoped Admission and non-vacuous support of the declared reliance goal for the same attempt. |
| `counterexample_blocks_gate_and_opens_review` | Under the chosen normal gate, a compatible counterexample excludes logical execution and, where the exact episode was already relied upon, opens a review obligation. |
| `loss_then_recovery_keeps_unresolved_review` | For two modelled review events concerning the same episode, recovered permission does not discharge a duty without supported disposition under the supplied closure law. The correctness of any real state transition is external. |

The fourth statement concerns **judgement preservation**, not automatic authority to reuse a prior decision, proof that a new context is equivalent, or permission to discard records. The last three statements concern logical admission and obligations, not physical intervention or legal accountability decisions.

The contribution is the specific formal connection among the four-valued evidence judgement, context-indexed retention equivalence, scoped admission, and persistence of unresolved review duties. The underlying mathematical concepts and results are reused from the linked public work; we make no claim to have invented assurance cases, counterevidence, formal verification or lifecycle assurance. No assertion of patent novelty or comparative superiority is made.

### Formal baseline

- [Responsibility OS — Japan AI Guidelines mapping](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/tree/3664d5cd7cadf6419d321503e5a98bac3285bb23), commit `3664d5cd7cadf6419d321503e5a98bac3285bb23`: `JPAIGuidelinesMapping.lean` and `AISICompositionalAssuranceCase.lean`.
- [Gray-Zone Assurance](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean), commit `d42fc3034bf409eab84012c73bc8de2a8235f2fc`: `GrayZone/Core.lean`.
- [Responsibility OS Kernel](https://github.com/GhostDriftTheory/responsibility-os-kernel/tree/9b4e7d25572f3a1e114508bdf1a2d62349e83993), commit `9b4e7d25572f3a1e114508bdf1a2d62349e83993`: upstream dependency of the Japanese mapping.

The central published foundations include the exact-decoder/fibre-constancy equivalence, evidence retention and future-retention equivalences, four-way projections, admission and scoped review obligations. The UK module introduces no new computational mechanism for obtaining or validating evidence.

## 4. Mapping to UK AISI technical best practices

The three documents in [Primary sources](#primary-sources) are voluntary discussion drafts, not regulations or a compliance checklist. Their principal scopes concern high-stakes internal frontier AI activities, the monitoring of higher-risk internal AI use, and reporting on AI R&D automation, respectively. This mapping selects local mathematical correspondences; it does not represent full coverage of any document.

**L** = local, conditional mathematical correspondence; **S** = supporting relationship to externally established facts; **O** = operational or organisational matter outside the checked model. The descriptions are interpretive summaries, not reproductions of the UK texts.

| Source and precise location | Correspondence in this reference | Limit |
|---|---|---|
| U-RD P1.2(a–c), pp.9–10: reuse and grouping; P1.5–6, p.11: records and gating | **L/S:** applicability, context-relative judgement preservation, existing scoped admission | Actual class homogeneity, activity inventory, enforcement and risk tiers remain external. |
| U-RD P2.5–10, pp.12–14: claims, evidence, limitations, coverage and reassessment | **L/S:** nonempty goal support, exact projection, information sufficiency, context dependence | Does not establish completeness of risk modelling, evaluator performance, evidence quality or acceptable residual risk. |
| U-RD P3.1–8, pp.15–16: review | **S:** abstract review-process obligation | Reviewer independence, access and dispositions must be established externally; external review is advisory under P3.2, not a veto or regulatory approval. |
| U-RD P4.1–5, p.17: acceptance and decision records | **L/S:** scoped logical admission and an external owner-authorisation condition | Actual authority, decision rationality, risk acceptance and records remain separate obligations. |
| U-RD P5.1–5, pp.18–19: reassessment and pause conditions | **L/S:** loss of normal logical admission, review duty, continuity across two review events | A reassessment trigger is not itself a finding that risk justification is materially undermined. The model does not specify operational pause, emergency interim safeguards, or restart. |
| U-RD P6.1–5, pp.20–21: external audit; P7.1–4, pp.22–23: transparency | **S/O:** independently checkable logical results and information sufficiency | Not a substitute for procedural or substantive audit, actual access, independence, lawful reporting or confidentiality. |
| U-M C1, pp.12–14, and C2.1–4, pp.15–18: policy, implementation, fail-closed operation and records | **L/S:** declared goal, normal logical gate and evidence sufficiency | Does not establish real deployment coverage, tamper resistance, availability or compensating controls. |
| U-M C3–5, pp.19–33, and C8, pp.41–45: monitoring integrity, efficacy, human review and assessment robustness | **O:** empirical and engineering evidence inputs | No model-monitor evaluation, adversarial robustness or human-review-performance guarantee. |
| U-M C6, pp.34–36, and C7, pp.37–40: intervention and continuing monitorability | **L/S:** normal logical eligibility and preservation or loss of declared support | No performance, timing or physical intervention proof; future unknown models are not covered. |
| U-M C9, pp.46–49: independent verification and transparency | **S:** independent proof checking and declared report sufficiency | No claim of independent organisational assessment or access to operational evidence. |
| U-A P1.2(c), p.9: rationale for alternative reporting measures | **L/S:** exact information sufficiency and judgement preservation for a specified goal | Does not measure R&D speed, establish quantitative accuracy or set reporting intervals. |
| U-A P2, pp.13–14, and P3, pp.15–16: risk management transparency and audit | **S/O:** review-duty and evidence-sufficiency questions | Actual reporting, decisions, implementation and audit are outside the model. |

The adopted reliance goal is a conservative modelling choice for the normal path. It includes support, applicability, current controls, accounting for the applicable review procedure and external scoped owner authorisation. In particular, accounting for review concerns is not identical to the reviewer's agreement. This interpretation also does not turn every non-PASS into a universal legal requirement to stop all real activity.

## 5. Verification and reproducibility

The source is checked with Lean 4.26.0 against fixed upstream commits. [`verify.sh`](verify.sh) fetches new upstream checkouts, verifies the expected ten dependency revisions and four upstream source digests, obtains the required Mathlib cache, builds the Japanese baseline and checks the three dependent modules and the UK module with warnings treated as errors. The audit of all 14 UK theorem declarations allows only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); the UK source contains no `sorry`, `admit`, `native_decide` or new axiom. [`check_finite.py`](check_finite.py) independently checks bounded abstract semantics, not operational software.

With Lean/Lake 4.26.0, Git, Bash, Python 3, GNU coreutils and network access to the public upstream repositories and Mathlib cache:

```sh
bash verify.sh
```

The [workflow](.github/workflows/verify.yml) uses a pinned checkout action and a SHA-256-checked Lean release archive, and calls the same verification script. It has no write permission for the repository.

**Verification record (22 December 2026):** the shipped workflow's two shell steps (pinned Lean installation and verification) completed successfully in a fresh local Linux environment with isolated home, cache and temporary directories, newly fetched upstream sources, and a fresh Mathlib download. The same workflow passed static validation with actionlint 1.7.7. This is a local reproduction of the workflow's verification steps, not an observed run on GitHub Actions; hosted CI had not yet been executed at the time of this local verification. The workflow badge above reports its subsequent status.

| Check | Result |
|---|---|
| Lean release archive integrity | SHA-256 match |
| Fixed dependency revisions / upstream source hashes | 10/10 and 4/4 matched |
| Upstream build and source checks | Pass (633 Lake jobs in build) |
| UK Lean declarations and axiom audit | 14/14 passed |
| Finite semantic regressions | 66,561/66,561 passed |
| Workflow static validation | Pass |

The unchanged upstream kernel produced 17 unused-simp-argument warnings during its ordinary dependency build. The explicit source checks of JP, Gray-Zone, the AISI addition and the UK module all passed with warnings treated as errors; no linter was disabled and no upstream source was altered.

Verified SHA-256:
- `UKAssuranceCase.lean`: `749a5d230b858501f37cff83361e5ce4315da0c40751c63ef7b2fcee1613a29b`
- `check_finite.py`: `42ff8392a71f934ae534ebd9a2b47a0a550e2e80fb84056433ca8aaa538b7835`

The finite checks count 512 four-way/summary cases, 65,536 retention cases, 512 decoder cases and one present-vs-later-context witness. These 66,561 cases are finite synthetic combinations, not observations of UK frontier AI systems, a performance benchmark, or evidence of real-world safety. The general Lean results do not depend on these finite regressions.

The upstream mathematical contracts are explicit premises. The model does not validate the chosen worlds, evidence authenticity, completeness of the evidence projections, interpretation of the goal or applicable policy, the real correspondence of `AdapterLaws`, the completeness of observed events, the binding of episode identity to actual operations, actual reviewer independence, legal authority or supported disposition. Obtaining those facts and verifying real-world implementation require separate evidence.

## Primary sources

All three UK AISI technical documents below are **version 1.0, published for discussion on 10 December 2026**. Page references in the mapping refer to the original PDFs reviewed on 22 December 2026. The source PDFs are not redistributed in this repository.

- **U-RD:** UK AI Security Institute, [Technical Best Practice for Risk Documentation of High-Stakes Frontier AI Activities](https://cdn.prod.website-files.com/663bd486c5e4c81588db7a1d/6b1a8f3e162c7ab68174a9b1_Technical_Best_Practice_for_Risk_Documentation_of_High_Stakes_Frontier_AI_Activities.pdf), 23 pp. SHA-256: `fe3b837717917a8ca077f5ef554fda81f3d6cdf56261f866ae2b9692f062b42d`.
- **U-M:** UK AI Security Institute, [Technical Best Practice for Monitoring of Frontier AI Systems](https://cdn.prod.website-files.com/663bd486c5e4c81588db7a1d/6b1a8f3e7d6b797ca98761b3_Technical_Best_Practice_for_Monitoring_of_Frontier_AI_Systems.pdf), 54 pp. SHA-256: `afec2d236c3f3b290e8962c7676b6ddb6b32ce1e1b3905700ceb9d0cb514ef4b`.
- **U-A:** UK AI Security Institute, [Technical Best Practice for Transparency into AI R&D Automation](https://cdn.prod.website-files.com/663bd486c5e4c81588db7a1d/6b1a8f3e77a06ee974ed4f01_Technical_Best_Practice_for_Transparency_into_AI_RD_Automation.pdf), 16 pp. SHA-256: `f0824e0ac2f0a03c919dc1fb4aab890e5f87430723b16712a9a7af32e28fff4a`.
- UK AISI, [announcement of the three documents](https://www.aisi.gov.uk/blog/towards-safer-frontier-ai-development-our-first-technical-best-practices), 10 December 2026.
- Department for Science, Innovation and Technology, [Introduction to AI assurance](https://www.gov.uk/government/publications/introduction-to-ai-assurance/introduction-to-ai-assurance), 2024, and [Trusted third-party AI assurance roadmap](https://www.gov.uk/government/publications/trusted-third-party-ai-assurance-roadmap/trusted-third-party-ai-assurance-roadmap), 2025: broader assurance context and information-access questions.

### Related work

- Hilton et al., [Safety Cases: A Scalable Approach to Frontier AI Safety](https://arxiv.org/abs/2503.04744), 2025: safety cases as evidence-based decision support.
- Goemans et al., [Safety case template for frontier AI: a cyber inability argument](https://arxiv.org/abs/2411.08088), 2024; Korbak et al., [A sketch of an AI control safety case](https://arxiv.org/abs/2501.17315), 2025: structured arguments, evaluation adequacy and transfer between environments.
- Bloomfield and Rushby, [Assessing Confidence with Assurance 2.0](https://arxiv.org/abs/2205.04522), 2022; Bloomfield, Netkachova and Rushby, [Defeaters and Eliminative Argumentation in Assurance 2.0](https://arxiv.org/abs/2405.15800), 2024: rigorous assurance reasoning, evidence and the treatment of counterevidence.

These are complementary lines of work. The value claimed here is restricted to the stated mathematical connection to the Responsibility OS/Gray-Zone formal baseline.

## Rights notice

© 2026 AI Assurance, Inc. All rights reserved.

No licence is granted to use, copy, modify, distribute, sublicense, or create derivative works from the source code in this repository except with prior written permission from the copyright holder.

This reservation does not restrict rights arising under applicable law or [GitHub's Terms of Service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service), including their provisions for public repositories. Cited publications and third-party dependencies remain governed by their respective terms; this notice does not relicense them.

No patent licence is granted by this notice. Publication of this independent research does not imply authorisation to practise any patented technology. This is a mathematical reference, not legal, regulatory or risk acceptance advice.
