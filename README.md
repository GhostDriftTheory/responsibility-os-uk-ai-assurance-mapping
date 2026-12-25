# Responsibility OS × UK AI Assurance

[![Verify](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml/badge.svg)](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml)

**Purpose-grounded finite closure for sustainable and formally verifiable AI assurance**

Independent research by **AI Assurance, Inc. (Japan)** · 22–25 December 2026

## TL;DR

Responsibility OS studies how to turn an authorised AI-safety purpose into a finite, independently checkable assurance problem: **what must be assured, what evidence is sufficient, and when the conclusion must be reopened**. Under stated public models, our Lean proofs and exact experiments show why inadequate observations cannot be repaired by a stronger verifier, how justified evidence and past review duties can survive change, and when optional assurance work can displace legitimate activity. We propose an independently falsifiable UK AISI evaluation of the complete formation-to-maintenance process, including its total cost, without giving any method a pre-solved assurance boundary.

```sh
bash verify.sh
```

Checks the original UK formal baseline and the liveness supplement, including their axiom audits, exact comparisons and pinned-source audit. Requires the documented [verification environment](#6-reproduce-and-review-in-lean). The [reviewer's 30-minute path](ASSURANCE_LIVENESS.md#for-reviewers) identifies the decisive assumptions, proof sources and conditions for disconfirmation.

## Start here

| Time | Recommended path |
|---|---|
| **1 minute** | TL;DR, the three integrated functions and the AISI research questions above. |
| **5 minutes** | Results at a glance, then [the end-to-end evaluation](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team). |
| **30 minutes** | [For reviewers: assumptions, theorem chain, adverse/equal results and commands](ASSURANCE_LIVENESS.md#for-reviewers). For the exact formal mapping, use [§4](#4-theorem-by-theorem-review-map). |

**日本語のレビュー案内:** 責任OSは、Beaconによる目的認定、正当な有限閉包による保証範囲形成、形式検証を一体化した研究です。[公開数理・比較実験](ASSURANCE_LIVENESS.md)と[形成から維持・承継までの共同研究提案](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team)を区別してご確認ください。

## The integrated research principle

An evaluation can be scientifically sound yet insufficient for a particular reliance decision. A proof against a specification does not establish that the specification answers the right question.

| Function | What it establishes or requires |
|---|---|
| **Beacon — purpose qualification** | Which authorised substantive outcome and binding safety obligations must the assurance answer? A favourable proxy is not a substitute for that purpose. |
| **Finite Closure — justified assurance boundary** | Which distinctions and observations are necessary, which omissions have a valid warrant, what remains unresolved, and what changes reopen the claim? |
| **Formal Verification — checkable justification** | Does the stated evidence actually support that precise claim and boundary, and are reuse, withdrawal and outstanding duties handled correctly? |

The proposed contribution is **Beacon × Finite Closure × Formal Verification as one integrated contract**: purpose determines the required distinctions; evidence can expose inadequacies in the purpose or scope; verification checks that the relationship is valid. This is not three independent tools or a one-way pipeline. A finite closure is a justified boundary for a stated claim and domain, not a declaration that all real-world risks are finite. Unknown hazards, binding requirements and missing evidence cannot be made harmless by excluding them.

### Why this research matters to UK AISI

AISI's work goes well beyond collecting logs or building monitors. This research addresses a complementary problem: how to form and preserve the question that those instruments must answer.

| UK AISI research | Research opportunity |
|---|---|
| [Loss of Oversight](https://www.aisi.gov.uk/research/loss-of-oversight-how-ai-systems-may-become-harder-to-audit-monitor-and-investigate) and [monitorability trends](https://www.aisi.gov.uk/blog/how-ai-systems-are-becoming-harder-to-monitor) | Identify exactly which warranted claim is lost when a monitoring signal ceases to distinguish relevant worlds. |
| [Control safety cases](https://www.aisi.gov.uk/research/a-sketch-of-an-ai-control-safety-case) and [attack-policy selection](https://www.aisi.gov.uk/research/attack-policy-selection-can-mislead-monitor-evaluators) | Establish when an apparently favourable evaluation can actually support a target reliance decision. |
| [Transect](https://www.aisi.gov.uk/research/transect-retaining-observability-for-long-horizon-llm-agent-evaluations) and [ControlArena](https://www.aisi.gov.uk/blog/introducing-controlarena-a-library-for-running-ai-control-experiments) | Test whether assurance remains justified over long agent runs under changing evidence and finite resources, separately from actual control safety and task usefulness. |
| [Technical best practices](https://www.aisi.gov.uk/blog/towards-safer-frontier-ai-development-our-first-technical-best-practices) | Make the connection between claims, evidence, applicability, reassessment and accountable decisions independently inspectable. |

**One real research example.** In one [AISI monitor case study](https://www.aisi.gov.uk/blog/attack-policy-selection-can-make-monitor-evaluations-misleading), reported miss rates ranged from 0.2% to 23% for the same monitor under different evaluation conditions. The question is not whether the earlier measurement was wrong, but whether it warrants the proposed target claim. Our [source-grounded example](RESEARCH.md#2-a-checkable-public-evidence-example-policy-dependent-monitor-evaluation) and [formal two-world witness](#2-one-example-through-the-research-question) explain why a favourable report alone may be insufficient. This is not an estimate of deployment risk.

## Main research contribution: reproducible assurance liveness and the integration principle

Once the purpose, domain and observation contract are qualified, the public mathematics establishes consequences of keeping them connected. **Assurance liveness** here means the ability to deliver warranted decisions and complete eligible work by their deadlines, without weakening binding safety or review requirements.

| Checked consequence | Evidence and why it matters |
|---|---|
| **Information sufficiency and finite closure** | [T1–T3](#4-theorem-by-theorem-review-map) connect distinguishability, exact judgement and non-vacuous support. [`one_read_iff`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/c93054686e164e3a95e39cbbceb901e5bc27f961/AssuranceLiveness.lean#L134-L156) proves that in the specified reference-world model, a single exact unweighted subset-sum query certifies a nonempty goal iff its support matches the goal. With M distinct multi-source targets, K resident non-singleton views plus singleton views (K ≤ M), a fixed catalogue needs at least **2M − K reads** versus M for supplied goal-matched views. The lower bound allows adaptive selection within that catalogue. |
| **Assurance assets** | [T4](#4-theorem-by-theorem-review-map) gives a necessary and sufficient condition for retaining evidence while preserving all four verdicts across declared contexts. Positive assets support claims; negative assets justify when specified work is dispensable. Both require current applicability. |
| **Avoiding assurance becoming its own objective** | [`surrogate_starves`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/c93054686e164e3a95e39cbbceb901e5bc27f961/AssuranceLiveness.lean#L245-L261) and [`limited_no_release_forever`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/c93054686e164e3a95e39cbbceb901e5bc27f961/AssuranceLiveness.lean#L460-L465) show that specified optional-check maximisation or indefinite optional historical refresh can halt eligible work under finite capacity. Mandatory safety work is not optional. |
| **Responsibility continuity** | [T5–T7](#4-theorem-by-theorem-review-map) link a justified claim to the same scoped logical admission and preserve review duties from earlier reliance episodes even after a current PASS recovers. |
| **Economic and long-term feasibility** | [`temporal_break_even`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/c93054686e164e3a95e39cbbceb901e5bc27f961/AssuranceLiveness.lean#L235-L244) separates the information lower bound from the economic condition including setup and recurrent cost. A justified scope enables selective re-evaluation; whether it saves total cost depends on forming and maintaining that scope. |

The central structural point is that no verifier, however powerful, can infer a required distinction from a report identical in worlds requiring opposite decisions. **The larger research question is how the right finite, verifiable boundary is formed and sustained in the first place**, not whether a particular proof checker runs faster.

### Results at a glance

| Evidence | Result | What it establishes |
|---|---|---|
| [Mixed longitudinal stream](ASSURANCE_LIVENESS.md#31-mixed-longitudinal-workload-compare-valid-outcomes-before-cost) | 319/320 eligible operations completed vs 253 (optimised fixed), 242 (adaptive formation) in one 800-request scenario; across 20 conditions **6 wins / 8 ties / 6 losses** vs the best implemented non-equivalent arm | Same mandatory constraints and reference verdicts. An unrestricted generic alternative with the same supplied capability ties in all 20. |
| [Lower bound and cost sensitivity](ASSURANCE_LIVENESS.md#32-scheduler-independent-lower-bound-and-cost-sensitivity) | 821 below optimistic alternative work floor; 150 at floor; 2,404 above floor (no strict claim) | 3,375 model parameter combinations, not empirical win probabilities; the last category is not evidence of losses. |
| [Qualified asset reuse](https://github.com/GhostDriftTheory/beacon-assurance-optimality/blob/abf2ded79d9ffb3e184272d1212c397858c4fb82/README.md#53-integrated-change-response-trace) | In a seven-period fixture: 68 fresh / 65 positive / 61 negative / 55 combined work units | Same six certified periods and one correct INCONSISTENT stop. Equality and infeasibility also occur under other declared prices/budgets. |
| [Machine-checked proofs](#6-reproduce-and-review-in-lean) | 7 general UK statements + 7 synthetic witnesses; 38 liveness and 6 PC² declarations | Includes interoperability with the actual pinned PC² core in a minimal release-obligation fragment, not native full-system evaluation. |

**Scope of these results:** the cost and capacity numbers above are synthetic and the observation separation is conditional on the specified unweighted query interface, reference worlds and absence of independent current side information. Neither real-world purpose/domain formation nor the actual cost of forming a qualified observation is established by those proofs or experiments. The rigorous public contribution includes the conditions under which the separation disappears; equal-capability alternatives remain valid.

### The distinguishing research question and its test

The [2026 comparative study](https://github.com/GhostDriftTheory/beacon-finite-closure-comparative-study-2026/tree/de650740c01a9f0e1b9f32b8192f22217fc13495) and [strong-method review](ASSURANCE_LIVENESS.md#4-existing-strong-methods-and-public-evaluation-evidence) include AI-GRACE, PC², FRET, ALISA, decision-region determination and Assurance 2.0. In the reviewed public material, we did not identify a demonstrated equivalent covering the complete contract from qualified purpose through justified finite boundary, independent verification and continuing responsibility. This is a focused research distinction, not proof of world-wide exclusivity or patent priority.

A genuinely independent method that forms and maintains the same justified contract is a fair competitor. Giving a generic method our already-qualified inputs tests downstream equivalence; it does not establish the cost of independent formation. The same distinction applies to our own current public proofs.

**Proposed AISI evaluation: [Study C → Study D](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team).**

- Begin with imperfect proxies, shared access to authority and evidence, and no free correct scope.
- Compare strongest independently composed methods, including requirements modelling, exact/incremental inference, adaptive observation, evidence reuse and scheduling. Share ControlArena, Transect and OptStop where appropriate. Give every arm the same binding safety and evidence-quality criteria.
- Independently check that the formed closure is justified, that necessary observations are not omitted, and that responsibility and the basis of conclusions survive change. Record correctly unresolved claims separately from unfinished work.
- Charge the entire lifecycle: purpose and domain qualification; underlying raw acquisition, observation formation and verification; asset issuance, reuse and maintenance; requalification, repair and historical duties. Test separate purpose-guided and asset-maintenance components as well as their integrated operation.

The hypothesis is disconfirmed or narrowed if justified formation fails, safety or coverage degrades, an unresolved duty is lost, or an independently derived alternative achieves the same capability more economically. A pre-qualified-input control is useful but cannot replace the formation experiment.

## New research contribution: maintaining assurance under changing evidence and resource limits

The [public evidence report](RESEARCH.md) separately checks actual published evaluation records and bounded examples. It reproduces 13 dispositions from the monitor-evaluation example (the illustrative decision threshold is fictional); checks six historical metadata objects containing three distinct runs and 60 run/sample pairs (not matched control-efficacy trials); and tests an artificial two-label read budget (74 vs 120 reads, tied by an equally capable short-circuit evaluator; withdrawing either required label eliminates all 11 initial PASS results). These are source-use and model checks, not new live model evaluations or measured operational costs.

For primary data and exact numbers: [public evidence report](RESEARCH.md) · [source-hash archive audit](ASSURANCE_LIVENESS.md#4-existing-strong-methods-and-public-evaluation-evidence) · [synthetic comparison](ASSURANCE_LIVENESS.md#3-executed-public-comparative-experiments).

## 1. Where UK AISI has reached, and the question we study

AISI's technical practice discussion drafts substantially address reuse, applicability, evidence limitations, independent review and reassessment. Our selected additional formal question is when a report exactly supports the intended target goal, what evidence can be retained across contexts, and how a scoped reliance duty survives change. See the [detailed source-linked interpretation](RESEARCH.md#1-where-uk-aisi-has-reached-and-the-question-we-study) and [clause mapping](#5-mapping-to-uk-aisi-technical-best-practices). This is our research formulation, not a claim that AISI has identified these as omissions.

### Why our approach is relevant

The [public finite-closure foundations](https://github.com/GhostDriftTheory/beacon-finite-closure-foundations/tree/61a87eba4c0c059c944474bbfd4c0d06c44b4a0f) and [assurance economics](https://github.com/GhostDriftTheory/beacon-finite-closure-economics/tree/a3010621baacf614f2ea6ffc1115c526f9167f40) use the guarantee goal to decide which distinctions matter. The formal UK mapping connects exact four-way judgement, context-relative retention, scoped logical admission and continuity of prior responsibility; the checked liveness supplement strengthens the conditional resource and observation results. The UK Lean imports the pinned Responsibility OS / Japan mapping / Gray-Zone baseline, not private Beacon mechanisms.

## 2. One example through the research question

Suppose the same favourable source report could describe two target worlds: one satisfying the target applicability requirement, the other failing it. A stronger verifier cannot distinguish them from that report alone; the source can be PASS while the target must remain HOLD. Extra valid target evidence can resolve the ambiguity; a later withdrawal can reopen it. If an earlier episode relied on that claim, a newly restored PASS does not by itself close the earlier review duty.

| Verdict | Meaning under exact evidence projection |
|---|---|
| PASS | Nonempty compatible-world set; all satisfy the goal. |
| FAIL | Nonempty compatible-world set; none satisfies the goal. |
| HOLD | Both satisfying and non-satisfying compatible worlds exist. |
| INCONSISTENT | No compatible world exists. |

The [two-world witness](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L184-L224) is implemented in Lean. The progression explains T1–T7 together; it is not an observed end-to-end lifecycle. Only PASS can pass the normal logical gate, subject to all other admission conditions.

## 3. The mathematical contract

An external authorised goal and domain are supplied. Evidence defines compatible worlds; exact projections record precisely the existence of satisfying and non-satisfying witnesses. Retained evidence must continue to exclude every critical world that would overturn the verdict in each declared context. Logical admission and historical review duties refer to the same defined scope and episode.

See [full definitions, dependencies and assumptions](RESEARCH.md#3-the-mathematical-contract). Exactness is a premise, not a finding of authentic evidence, domain completeness, actual authority or correct human intent.

## 4. Theorem-by-theorem review map

| UK baseline theorem | Review focus |
|---|---|
| T1 `source_pass_cannot_override_target_gap` | Source support cannot establish target applicability. |
| T2 `report_collision_blocks_exact_reliance` | An observation collision prevents exact reliance decoding. |
| T3 `exact_four_way_iff_summary` | Exact four-way verdict equality iff semantic summary equality. |
| T4 `all_context_reuse_iff` | Judgement preservation iff exclusion witnesses cover critical worlds in every declared context. |
| T5 `normal_execution_requires_supported_reliance` | Exact scope and adapter obligations for normal logical admission. |
| T6 `counterexample_blocks_gate_and_opens_review` | Compatible counterexample blocks the logical gate and opens review for the relied-upon episode. |
| T7 `loss_then_recovery_keeps_unresolved_review` | Recovery without a supported disposition preserves the earlier review duty. |

[Full theorem table with exact premises, conclusions, immutable Lean links and dependencies](RESEARCH.md#4-theorem-by-theorem-review-map) · [Liveness reviewer map](ASSURANCE_LIVENESS.md#for-reviewers).

T4 is a semantic equivalence, not an algorithm that automatically discovers an optimal evidence set or covers unknown future contexts. T5–T7 concern modelled permission and duties, not physical enforcement or legal accountability.

### Immutable formal baseline

[Exact pinned upstream revisions and source links](RESEARCH.md#immutable-formal-baseline) (unchanged).

## 5. Mapping to UK AISI technical best practices

| Source | Selected mathematical correspondence |
|---|---|
| Risk documentation (U-RD P1–7) | Rationale for reuse, applicability, exact support, scoped admission, re-evaluation, review continuity and independent checking. |
| Monitoring (U-M C1–9) | Evidence distinctions, conditional logical gate, continuing support; monitor integrity, efficacy and robustness require separate empirical evidence. |
| R&D automation transparency (U-A P1–3) | Evidence sufficiency and judgement preservation for alternative reporting measures; no claim of measured R&D speed or reporting accuracy. |

Read the [complete clause-by-clause mapping, page references and limitations](RESEARCH.md#5-mapping-to-uk-aisi-technical-best-practices) against the [source PDFs and hashes](#primary-sources). These are voluntary discussion drafts, not regulations or a compliance checklist. The mapping is conditional; it neither adopts every clause as a formal premise nor replaces scientific evaluation.

## 6. Reproduce and review in Lean

**Prerequisites:** Linux/compatible Bash, Lean/Lake 4.26.0, Git, Python 3, curl, GNU coreutils and network access to pinned public dependencies and Mathlib cache. No private sources, model API or extra Python packages.

### Reproduce the CI check

```sh
bash verify.sh
python3 -E -B check_public_evidence.py
python3 -E -B control_archive_audit.py
```

The first command checks both formal suites and the pinned liveness archive; the other two reproduce the additional bounded evidence and offline historical-metadata checks in the [workflow](.github/workflows/verify.yml). To check **only the liveness supplement** (38 + 6 declarations, axiom audit, comparison and pinned-source audit), run `bash verify.sh --liveness-only`. For only its synthetic benchmark, fully offline, run `python3 -E -B check_liveness.py --verify`; this is not the Lean build or source-byte audit.

### Prepare a local workspace for authorised reviewers

Use [the documented verified-review workspace procedure](RESEARCH.md#prepare-a-local-workspace-for-authorised-reviewers) to inspect the original Lean modules and imported definitions. This does not grant permission beyond the rights notice.

### Verification record and scope

The CI badge shows current workflow status. The [detailed original baseline record](RESEARCH.md#verification-record-and-scope) preserves the exact upstream revisions, SHA-256 digests, 14/14 audited UK declarations, 66,561/66,561 finite regressions, prior build warnings and their scope. The separate [liveness supplement](ASSURANCE_LIVENESS.md#1-findings-and-how-to-reproduce-them) adds 38 + 6 declarations and exact comparison and archive checks. Each proof suite is independently checked; the finite fixtures are synthetic and do not substitute for general proofs.

## 7. Questions for independent review

We welcome objections and independently formulated counterexamples, not only confirming results. The [reviewer map](ASSURANCE_LIVENESS.md#for-reviewers) locates the main observation assumptions, cost boundary, fairness control and independent formation challenge. The [baseline review questions](RESEARCH.md#7-questions-for-independent-review) address exactness, scope, retention and duty continuity.

A useful report identifies the reviewed commit, theorem or assumption, minimal counterexample or alternative, and whether the effect concerns the proof, model, cost or empirical validity. Independent alternative formalisations are welcome; no licence terms are expanded by this invitation. Research citation: AI Assurance, Inc., *Responsibility OS × UK AI Assurance*, cite the exact reviewed commit and relevant theorem or study.

**Public research boundary:** this repository does not contain the private Beacon generation/extraction mechanism, private mathematical results or private evaluation records. This is independent research, not UK AISI endorsement, certification, a complete safety case or deployment authorisation.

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

These are complementary lines of work. The public formal mapping's mathematical claim remains restricted to its stated connection to the Responsibility OS/Gray-Zone baseline. The new supplement reports a distinct conditional architecture-level separation and its limits, not a blanket ranking of these lines of work.

## Rights notice

© 2026 AI Assurance, Inc. All rights reserved.

Except for the limited research-verification permission below, no licence is granted to use, copy, modify, distribute, sublicense, or create derivative works from the source code in this repository except with prior written permission from the copyright holder.

**Limited research-verification permission:** AI Assurance, Inc. permits retrieval and execution of the unmodified public proof and verification files solely to independently reproduce this repository’s reported research results, without a separate evidence-access request. This permission does not extend to redistribution, modification, commercial implementation or any private technology. No patent licence is granted; third-party materials remain governed by their own terms.

This reservation does not restrict rights arising under applicable law or [GitHub's Terms of Service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service), including their provisions for public repositories. Cited publications and third-party dependencies remain governed by their respective terms; this notice does not relicense them.

No patent licence is granted by this notice. Publication of this independent research does not imply authorisation to practise any patented technology. This is a mathematical reference, not legal, regulatory or risk acceptance advice.
