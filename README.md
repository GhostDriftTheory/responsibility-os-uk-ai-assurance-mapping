# Responsibility OS × UK AI Assurance

[![Verify](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml/badge.svg)](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml)

**Purpose-grounded assurance liveness for frontier AI: sustaining justified decisions under changing evidence, authorized goals and finite resources.**

Independent mathematical reference mapping by **AI Assurance, Inc. (Japan)** · v0.1.0 formal baseline (unchanged) · public evidence report, 24 December 2026 · independently reproducible assurance liveness research, 25 December 2026

**Research question:** How can an evaluator sustain justified, timely safety and reliance decisions as autonomous activity continues, authorized goals and evidence change, and resources remain finite — without making assurance activity itself the objective, weakening required safety coverage, or losing historical review duties?

**Public formal baseline:** A checked, conditional connection between exact information sufficiency, four-valued evidence judgement, context-indexed retention equivalence, scoped admission and episode-specific review duties. Seven general Lean statements and seven synthetic witnesses use existing public mathematical foundations. This is not an official UK Government or UK AISI specification, complete safety case, conformity assessment, certification, or operational safety claim. No endorsement or affiliation is implied.

## Main research contribution: reproducible assurance liveness and the integration principle

**[Read the research, formal results and executed comparison](ASSURANCE_LIVENESS.md).**

AI Assurance, Inc.'s Beacon × Finite Closure starts from an authorized substantive objective, derives decision-relevant evidence requirements, establishes a scoped conclusion and maintains its validity and independent review obligations as circumstances change. The new public consequence model isolates **when the architecture matters even with an ideal verifier and scheduler**:

- **Information-theoretic separation before cost assumptions.** [38 Lean theorem declarations](AssuranceLiveness.lean) establish a necessary-and-sufficient one-query certificate condition for exact nonnegative subset-sum observations, fixed-view resource ceilings, and absorbing starvation under a specified optional-artefact refresh policy. For M distinct multi-source goals per cycle in the stated reference cases and K resident non-singleton views plus all singleton views (K ≤ M), the derived fixed-catalogue read floor is 2M − K versus M with a qualified goal-matching view. The fixed comparator may select adaptively from its catalogue; the structural distinction is whether the observation itself can be formed to match the authorized goal. Our contribution is to formalize the resource and continuity consequences of this integration principle in assurance, not to claim a new general query-complexity phenomenon or to disclose or prove a proprietary physical Beacon mechanism.
- **Reproducible comparison, including inconvenient outcomes.** In a public 800-request mixed stream with the same mandatory constraints, the exact goal-derived interface completed 319 of 320 eligible operations vs 253 for the optimized fixed catalogue and 242 for adaptive formation in one specified scenario. Across the full 20-condition grid it wins/ties/loses 6/8/6 against the best implemented non-equivalent arm. All supported verdicts agree with the independent reference; the equal-capability generic alternative matches it. The [complete experiment and results](ASSURANCE_LIVENESS.md#3-executed-public-comparative-experiments) also include scheduler-independent bounds (within the declared interface) and longitudinal objective-displacement tests.
- **Independent scrutiny and complementarity.** Six checked theorems connect the actual [pinned Proof-Carrying Contracts (PC²) formal core](LivenessPC2.lean) to observation sufficiency for a minimal release contract (one release call, identity control transition, stop predicate always false). This is a faithful equivalence for the specified obligation, not a comparison of the full PC² runtime or integrated system. [Pinned public evaluation records](check_public_liveness_data.py) independently show why favourable source results or shared sample identifiers cannot be transferred unconditionally. Equal-capability general approaches remain competitive; the contribution is a conditional structural difference, not a universal brand ranking or measured frontier-AI safety improvement.

**Resource and economic interpretation.** The [observation model and break-even theorem](ASSURANCE_LIVENESS.md#21-exact-observation-a-structural-separation-before-cost-assumptions) distinguish the proved read-count separation from the economic result: setup and per-query configuration overhead are charged under a declared cost contract, not measured in a live system. In the separate [3,375-condition analytic sensitivity study](ASSURANCE_LIVENESS.md#32-scheduler-independent-lower-bound-and-cost-sensitivity), the goal-matched interface is strictly **below the optimistic alternative work floor in 821 conditions**, equal to it in 150, and above it in 2,404 (a lower bound alone cannot determine the winner). These are comparisons to a lower bound, not the 20-condition implemented win/tie/loss comparison above. Whether the exact observation model and its formation costs hold in operational AI evaluation is an empirical question for Study D.

```sh
bash verify.sh --liveness-only
python3 -E -B check_liveness.py --verify
```

The first command checks the new Lean modules (and every declared theorem's axioms), reproduces the deterministic comparison, and verifies the actual public archive bytes and their data-derived findings. The second reproduces the synthetic comparison offline. **CI now checks the new research itself** in addition to the existing formal mapping and public evidence checks. The previously reported non-reproducible internal aggregates are superseded by the independently executable public experiments. All inputs of these public claims are specified; no proprietary signal construction, extraction or private data is released.

**Why this is relevant to UK AISI:** alongside scientific control efficacy, claim support and monitoring, test the *capacity to sustain correct assurance and appropriately scoped decisions* over long periods under finite resources. Holding unsafe or under-evidenced activity remains essential; avoid mistaking optional assurance-output volume for achievement of the protected objective. The [proposed Study D](ASSURANCE_LIVENESS.md#5-concrete-contribution-to-uk-aisi-proposed-study-d) is a falsifiable method-neutral addition to the existing AISI-related studies, not a new official requirement or endorsement.

The [2026 comparative research (fixed revision)](https://github.com/GhostDriftTheory/beacon-finite-closure-comparative-study-2026/tree/de650740c01a9f0e1b9f32b8192f22217fc13495) supplies the wider comparison; the new [public study's final section](ASSURANCE_LIVENESS.md#6-connection-to-the-2026-comparative-research) explains how the downstream findings connect to it and why upstream purpose qualification is not yet proved.

## New research contribution: maintaining assurance under changing evidence and resource limits

**[Read the 24 December public evidence report](RESEARCH.md).** This earlier report makes an independent contribution to the discussion of risk documentation, monitoring and R&D automation transparency: qualify the legitimate purpose (Beacon), then establish sufficient current evidence and a bounded decision (finite closure), maintain its validity across relevant changes, and preserve independent review obligations. Safety effectiveness and required coverage take priority over reduced workload. This approach assumes authorized purpose and domain semantics; it neither determines humanity's correct safety objectives nor replaces scientific validity, containment, monitoring or real-world risk acceptance.

| Research evidence | Result and interpretation |
|---|---|
| [Contemporary UK AISI monitor study](RESEARCH.md#2-a-checkable-public-evidence-example-policy-dependent-monitor-evaluation) | Same monitor, 0.2% vs 23.0% reported miss rates in different test conditions. Thirteen reproducible source-backed/illustrative dispositions show why the earlier estimate cannot serve as an unqualified target conclusion. The threshold in the example is fictional; no new monitor test. |
| [Public ControlArena historical metadata](RESEARCH.md#3-independent-retrospective-check-on-historical-evaluation-metadata) | Six immutable metadata objects checked; three distinct run IDs and 60 run/sample pairs. No matched honest/attack pair by named model, protocol, parameter and revision in this subset. No estimate of control safety or usefulness. |
| [Artificial evidence-read budget and withdrawal](RESEARCH.md#4-resource-constraints-check-correctness-before-comparing-cost) | 74 vs 120 reads in one exact two-label reference comparison; an equally capable short-circuit evaluator ties, and the one-read cap supports no PASS. All 11 initially positive joint-label cases lose PASS if either label is withdrawn. Counts are synthetic, not measured costs or online control performance. |
| [Existing mathematical and economic results](RESEARCH.md#5-public-mathematical-and-empirical-evidence) | Verified public Lean baseline and independent replay of the published fixed-contract optimality experiments, including cases of equal cost and infeasible resource bounds. This earlier public exercise claims neither a new mathematical theorem nor an exclusive advantage. |
| [Independent challenge design](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team) | Strong comparators, including optstop/Transect in both arms as appropriate, explicit expiry and applicability, separate empirical safety/usefulness and lifecycle cost accounting. The new live matched experiment remains proposed. |

Run the two bounded reference checks locally without a model API or third-party Python packages:

```sh
python3 -E -B check_public_evidence.py
python3 -E -B control_archive_audit.py
```

The archive verifier has an optional source-byte mode described in the report. These checks are distinct from the existing Lean proof suite and the original 66,561 finite regressions. The actual public archive has been source-hash verified during this study; CI runs the offline, aggregate-based fixture. The new independently reproducible formal development is described above; private mathematical mechanisms and data are excluded.

## Start here

- **AI safety / assurance researchers:** [New comparative findings and independent challenge](ASSURANCE_LIVENESS.md) → [Public evidence and bounded reproducible checks](RESEARCH.md) → [UK AISI's contribution and the research question](#1-where-uk-aisi-has-reached-and-the-question-we-study) → [one example](#2-one-example-through-the-research-question) → [precise source mapping](#5-mapping-to-uk-aisi-technical-best-practices).
- **Formal methods researchers:** [definitions and assumptions](#3-the-mathematical-contract) → [seven statements with proof dependencies](#4-theorem-by-theorem-review-map) → [reproduction and review workspace](#6-reproduce-and-review-in-lean) → [questions for review](#7-questions-for-independent-review).
- **日本語のレビュー案内:** [今回の研究成果](ASSURANCE_LIVENESS.md)には、観測先行型の情報・資源上の限界と、任意の保証活動の目的化による長期停止に関する公開定理・再現実験を収録しています。同等の統合能力を持つ一般方式との公平な比較、実際の公開評価記録の検証、英国側への方法中立の評価提案も含めています。非公開のBeacon生成・抽出過程を含めず、新規成果自体をCIで検証します。

## 1. Where UK AISI has reached, and the question we study

UK AISI's December 2026 [technical best practice discussion drafts](#primary-sources) represent substantial work on evidence-backed safety decisions. They are not merely a call for more evaluation or logging. Earlier safety-case research, including the related work cited below, already reasons about the adequacy and limits of evidence and the treatment of counterevidence.

| Achievement documented in the UK sources | Further formal question selected by this project | Checked connection |
|---|---|---|
| U-RD P1.2(c), P2.8–10: conditional reuse, applicability, evaluation limitations and renewed assessment | When can a report support an exact decision about the target goal, rather than merely inform it? | T1–T3: distinguishable worlds, non-vacuous support and exact four-way summary |
| U-RD P1.2(c), P2.9–10; U-M C7; U-A P1.2(c): continued applicability, monitoring and justification for alternative reporting measures | Which retained evidence preserves the judgement in every declared context, including modelled withdrawals or policy changes? | T4: necessary **and** sufficient exclusion of critical worlds |
| U-RD P3–5; U-M C2 and C6–7: review, responsibility for risk acceptance, reassessment and intervention | How can the evidence judgement constrain normal logical admission, and how can a prior reliance episode remain subject to review? | T5–T7: scoped admission and review-duty persistence |

The first column is a reading of the UK documents; the middle column is **our research formulation**, not a list of omissions identified by UK AISI or an account of everything the Institute has or has not proved. Other formal and empirical methods may also address these questions. The UK documents are voluntary discussion drafts, not regulations; their stated scopes and important exceptions are preserved in §5.

### Why our approach is relevant

The design principle of the published [Beacon × Finite Closure foundations](https://github.com/GhostDriftTheory/beacon-finite-closure-foundations/tree/61a87eba4c0c059c944474bbfd4c0d06c44b4a0f) and [assurance asset reuse research](https://github.com/GhostDriftTheory/beacon-finite-closure-economics/tree/a3010621baacf614f2ea6ffc1115c526f9167f40) is to start with the guarantee objective, not the amount of information collected. In this reference model the goal determines which distinctions between compatible worlds matter. This gives a semantic criterion for information sufficiency; it also makes counterevidence and changes of context explicit.

**The contribution of the unchanged public Lean mapping is the specific composition of these public results:** connect four-valued judgement to an exact semantic summary, use it to obtain an equivalence for judgement preservation across declared contexts, and connect the same goal to scoped admission and review obligations. The Lean imports are the pinned Responsibility OS / Japan mapping / Gray-Zone baseline, not the Beacon numerical foundations themselves. This public mapping is not a new implementation of a private assurance mechanism or by itself a claim of patent novelty, priority or comparative superiority. The distinct conditional comparative findings of 25 December are reported in [ASSURANCE_LIVENESS.md](ASSURANCE_LIVENESS.md).

## 2. One example through the research question

Suppose an internal AI activity was evaluated favourably in a source configuration. It is proposed for reuse in a target configuration. The same report could describe both of the following target worlds:

| Compatible world | Report | Applicable to target use? | Whole declared reliance goal |
|---|---|---|---|
| A | Favourable | Yes | True (other conditions satisfied) |
| B | Favourable | No | False |

This is an illustrative model, not data from a UK system. Assume both worlds are compatible with the target evidence and the source evidence had a nonempty set of only satisfying worlds.

1. The source can be PASS while the target is HOLD. The shared report cannot, alone, be an exact binary decoder of the goal (T1, T2). It can nevertheless be useful evidence. See the [actual two-world witness](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L184-L224).
2. An applicable additional evidence item might exclude B. If the declared projections are exact and a nonempty set of only satisfying worlds remains, the target is PASS. To preserve a judgement when evidence is retained or withdrawn, one must exclude the critical worlds in **each declared context**, not just this one (T3, T4).
3. A target PASS is still not an execution entitlement. The existing admission conditions and the rest of the normal capture conditions must hold for the same attempt (T5).
4. If the exact episode was already relied upon and an exact projection includes a compatible counterexample, the chosen gate denies normal logical execution and opens a review duty (T6).
5. When logical permission later recovers, the prior episode's duty persists if no supported disposition is available under the closure law (T7). This does not model the physical pause, restart, or a legal determination of responsibility.

The existing four-way judgement distinguishes mixed compatible worlds, an empty world set and a supported negative result:

| Verdict | Compatible worlds for the goal, assuming exact projections | Normal logical gate |
|---|---|---|
| PASS | Nonempty, all satisfy the goal | Eligible subject to all other conditions |
| FAIL | Nonempty, none satisfies the goal | No permission |
| HOLD | Both a satisfying and a non-satisfying world exist | No permission |
| INCONSISTENT | Empty | No permission |

The first two-world witness is implemented in Lean. The full sequence is an explanatory reading of the general statements, not a single simulated or observed end-to-end lifecycle.

## 3. The mathematical contract

The model uses externally specified semantic predicates, not a procedure for choosing or validating them.

- **Goal:** [`RelianceGoal.good`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L25-L39) conjoins claim support, applicability, current controls, review accounted for, and scoped owner authorisation. This is our conservative normal-path modelling choice, not a verbatim UK requirement. Review accounted for does not mean reviewer assent or veto.
- **Worlds and exactness:** [`Worlds`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L105-L114) contains the base worlds satisfying every live evidence predicate. [`ExactProjection`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L278-L299) requires the positive and negative support bits to be present exactly when corresponding compatible-world witnesses exist. [`Guaranteed`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L20-L23) requires a nonempty world set and universal goal truth. An empty domain cannot yield semantic PASS. Neither evidence coverage nor the validity of the domain is proved by assuming exactness.
- **Information sufficiency:** [`HasExactDecoder` and `FiberConstant`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L266-L290) state the existence of a deterministic Boolean decoder correct on the declared domain and the constancy of goal truth on each observation fibre, respectively. The existing equivalence connects the two. This is a semantic existence result, not an efficient or automatically synthesised checker.
- **Retention:** [`SameSummary` and `Critical`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L45-L60) define summary equality (preservation of nonemptiness and both definite verdicts) and criticality, respectively. A critical world would overturn one of those properties if admitted. [`future_retention_iff_hits`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L138-L155) applies this to every context in a declared family. Retaining only a subset of live evidence can enlarge the compatible-world set; each critical base world must still be excluded by some live retained item.
- **Admission:** [`Admission` and `AdapterLaws`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/JPAIGuidelinesMapping.lean#L185-L206) are the existing seven-part postcondition and adapter obligations. [`guarded`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L401-L408) adds the PASS test to the existing check. For T5, the adapter's soundness and the exactness of the projection must be established separately for the actual attempt.
- **Continuity:** [`ScopeKey`, `AuthorizedClose`, `nextDuties`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L309-L334) identify a scope and its generation, define episode-specific authorised closure and update duties; a new duty has priority over simultaneous closure. [`ResultCloseLaw`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L522-L534) requires every authorised close to have a supported result for its target episode. T7 assumes this external law; it does not establish that a real disposition was recorded.

These public contracts are the relevant mathematical interfaces. In particular, applicability, the context family, real-world identity, observation completeness, and the support of a disposition are not consequences of the Lean checker accepting the theorem.

## 4. Theorem-by-theorem review map

The links lead to immutable source revisions (the UK formal source is unchanged from the baseline commit). T1–T7 are reading labels, not additional theorem names.

| Statement in UK Lean | Premise → conclusion | Main upstream dependency to inspect |
|---|---|---|
| T1 [`source_pass_cannot_override_target_gap`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L44-L54) | Exact source and target projections; source PASS; target world with false applicability → semantic source guarantee **and** target non-PASS | [`pass_gray_iff`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L286-L299), [`withdrawal_counterexample_blocks_pass`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L386-L396) |
| T2 [`report_collision_blocks_exact_reliance`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L59-L66) | Same report for two compatible worlds, one satisfying the goal and one failing applicability → no exact Boolean decoder from that report | [`exact_decoder_iff_fiber_constant`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L266-L290) |
| T3 [`exact_four_way_iff_summary`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L71-L100) | Both projections exact → equality of four-way verdicts **iff** semantic summary equality for one goal | [exact projection and verdict equivalences](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L278-L359); [`SameSummary`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L45-L53) |
| T4 [`all_context_reuse_iff`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L106-L122) | Exact projections before and after retention in every declared context → verdict preservation in all those contexts **iff** each critical base world has a live retained exclusion witness | T3; [`future_retention_iff_hits`](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean#L138-L155) |
| T5 [`normal_execution_requires_supported_reliance`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L132-L141) | Adapter laws, exact projection and normal logical execution → existing admission and non-vacuous support of all five goal conditions for the same attempt | [`guarded_execution_assured`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L447-L458) |
| T6 [`counterexample_blocks_gate_and_opens_review`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L146-L157) | Exact projection, compatible bad world, prior reliance on the exact episode → no normal logical execution and a review duty | [`nonpass_never_executes`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L438-L445), [`nonpass_opens_review`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L508-L520) |
| T7 [`loss_then_recovery_keeps_unresolved_review`](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/blob/056e52ace71ca145bcf01ceed4d9ab6daa66c83f/UKAssuranceCase.lean#L162-L182) | T6 loss, modelled recovery, closure law, absence of supported result → review duty remains through the two events for that episode | T6; [`recovered_gate_without_result_preserves_review`](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/blob/3664d5cd7cadf6419d321503e5a98bac3285bb23/AISICompositionalAssuranceCase.lean#L525-L548) |

The mathematical centre of T4, stated in words, is an equivalence under exact projection: judgement preservation for all declared contexts holds exactly when every critical base world in every such context is excluded by at least one live, retained evidence item. The guarantee goal, rather than the size of the record, determines which possible worlds are critical.

**Suggested proof order:** local witness → T1/T2 → T3/T4 → T5/T6 → T7. T3 proves the converse to the existing summary-to-verdict result for the single goal; T4 uses T3 in both directions with the existing context retention equivalence. T7 uses the actual two-step next-duty relation, with no assumption that recovery itself constitutes disposition. T1, T2 and T5 largely specialise existing results; their value in this mapping is their explicit role in the common reliance-goal contract.

The fourth statement is judgement preservation, **not** automatic authority to reuse a decision, a proof that new contexts are equivalent, a minimum-evidence algorithm, or permission to delete records. T5–T7 concern modelled logical admission and obligations, not physical enforcement or legal accountability.

### Immutable formal baseline

- [Responsibility OS — Japan AI Guidelines mapping](https://github.com/GhostDriftTheory/responsibility-os-jp-ai-guidelines-mapping/tree/3664d5cd7cadf6419d321503e5a98bac3285bb23), `3664d5cd7cadf6419d321503e5a98bac3285bb23`: `JPAIGuidelinesMapping.lean`, `AISICompositionalAssuranceCase.lean`.
- [Gray-Zone Assurance](https://github.com/GhostDriftTheory/beacon-gray-zone-assurance/blob/d42fc3034bf409eab84012c73bc8de2a8235f2fc/GrayZone/Core.lean), `d42fc3034bf409eab84012c73bc8de2a8235f2fc`: `GrayZone/Core.lean`.
- [Responsibility OS Kernel](https://github.com/GhostDriftTheory/responsibility-os-kernel/tree/9b4e7d25572f3a1e114508bdf1a2d62349e83993), `9b4e7d25572f3a1e114508bdf1a2d62349e83993`: dependency of the Japanese mapping.

## 5. Mapping to UK AISI technical best practices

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

## 6. Reproduce and review in Lean

The original formal baseline is retained. The independently reproducible assurance liveness study adds public Lean proof modules, a standalone Python benchmark and fixed results, and a pinned-data audit. The new Lean proofs use the Lean standard library and an independently fetched pinned PC² core. No new third-party Python packages or model API are needed.

**Prerequisites:** Linux or a compatible Bash environment, Lean/Lake 4.26.0 (an elan-managed toolchain is fine), Git, Python 3, GNU coreutils and network access to the public upstream repositories and Mathlib cache.

### Reproduce the CI check

```sh
bash verify.sh
```

The script fetches fresh upstream checkouts, verifies 10 dependency revisions and four upstream source digests, obtains the required Mathlib cache, builds the Japanese dependency, checks JP, Gray-Zone, the AISI addition and the UK module with warnings as errors, audits all 14 UK theorem declarations, and runs the independent finite Python regressions. It also runs the new assurance liveness verification, including the public exact observation/resource proofs, PC² interoperability, deterministic comparative benchmark and pinned-source archive audit. The default temporary workspace is removed on exit. The [workflow](.github/workflows/verify.yml) uses a pinned checkout action and a SHA-256-checked Lean archive, runs the new research step separately, followed by the baseline verification and two independent bounded research checks, and has no repository write permission. To reproduce the entire current workflow locally, also run `python3 -E -B check_public_evidence.py` and `python3 -E -B control_archive_audit.py`.

### Prepare a local workspace for authorised reviewers

Run from the cloned UK repository (use a **new, non-existing directory**):

```sh
bash verify.sh --review-dir "$PWD/../uk-assurance-review"
cd ../uk-assurance-review/jp
lake env lean -DwarningAsError=true UKAssuranceCase.lean
```

Open the resulting `jp` folder (not the original UK repository) in a Lean-enabled editor, then open `UKAssuranceCase.lean`. It contains the verified public baseline and local source copies for navigation, with Lean interface files for the imported JP and Gray-Zone results. The option performs the full normal verification and rechecks the actual local UK source copy. Local preparation and four cross-module definition lookups plus hover were tested using the Lean language server (not an editor GUI). No remote repository is modified, and existing directories are rejected rather than overwritten. A failed preparation leaves an explicitly incomplete folder for inspection; use a different new directory for a fresh attempt.

For reviewers who have permission to modify the code, experiments belong in that local workspace; the fixed baseline itself should be kept separately for comparison. Do not treat edited proofs as the verified baseline, and re-run Lean and relevant tests for any changes. This convenience option does not grant a licence beyond the rights notice below.

### Verification record and scope

The original UK formal source and finite regressions are identical to the [baseline commit](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/commit/056e52ace71ca145bcf01ceed4d9ab6daa66c83f), which passed the [hosted GitHub Actions run](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/runs/51069279679). The badge links to current workflow status; the baseline record does not assert that any later revision has passed. The workflow's shell steps were also independently reproduced in a fresh local Linux environment and statically validated with actionlint 1.7.7.

| Baseline check | Result |
|---|---|
| Lean archive integrity | SHA-256 match |
| Dependency revisions / source hashes | 10/10 and 4/4 matched |
| Build and explicit dependent-module source checks | Passed |
| UK Lean theorems and axiom audit | 14/14 passed (7 general, 7 synthetic) |
| Finite semantic regressions | 66,561/66,561 passed |
| Workflow static validation | Passed |

The original baseline record above is separate from the new assurance liveness step; see the [current workflow](.github/workflows/verify.yml) for the latter. The allowed axiom set for the 14 UK declarations is `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide` or new axiom appears in the UK source. The unchanged upstream kernel produced 17 warnings in the ordinary build (five unused variables, eleven unused simp arguments, and one tactic suggestion); the explicit strict module checks passed and no upstream source or linter was modified.

Verified SHA-256:
- `UKAssuranceCase.lean`: `749a5d230b858501f37cff83361e5ce4315da0c40751c63ef7b2fcee1613a29b`
- `check_finite.py`: `42ff8392a71f934ae534ebd9a2b47a0a550e2e80fb84056433ca8aaa538b7835`

The finite checks cover 512 four-way/summary cases, 65,536 retention cases, 512 decoder cases and one present-vs-later-context witness. They are synthetic finite combinations, not observations of UK systems, a performance benchmark, or evidence of real-world safety. The general proofs do not depend on those regressions.

## 7. Questions for independent review

We invite critical assessment of the mathematical connection, including counterexamples, alternative formalisations and limits. A conclusion in favour of this approach is not a condition of review.

| Review question | Where to start |
|---|---|
| Does the goal faithfully represent the selected normal-path problem without equating independent review with approval? Are other goals needed? | §1, U-RD P1–5; `RelianceGoal.good` |
| Are the positive and negative projection assumptions strong enough, non-vacuous, and clearly distinguished from evidence authenticity and real-world coverage? | T1–T3; `ExactProjection`; the two-world witness |
| Does the equivalence in T4 cover all four verdicts, including inconsistent and mixed reference cases? Is a context omitted, or is a weaker/stronger statement appropriate? | T3/T4; `SameSummary`, `Critical`; finite present-vs-later witness |
| Is the logical decision bound to the same attempt and goal? Which additional obligations would establish an actual checker-to-system link? | T5; `Admission`, `AdapterLaws`, `guarded` |
| Does the review duty remain scoped to the correct generation? What is required to model real event completeness and a supported disposition? | T6/T7; `ScopeKey`, `nextDuties`, `ResultCloseLaw` |
| Would a different formalism express the same composition more directly? Which conclusions are specific to the mapping versus already known? | §3–4 and related work |

A useful review record identifies the pinned commit, theorem or source clause, assumptions, and either an objection/counterexample or a proposed improvement; distinguish a proof-level issue from a domain-model, implementation or policy issue. Any proposed safety recommendation should be labelled separately from the UK source interpretation and the Lean theorem. In particular, the model does not establish risk-model completeness, evidence authenticity, real event capture, monitor effectiveness, legal authority, reviewer independence, physical blocking, or real-world implementation correctness. Those need independent supporting evidence.

For research references, cite AI Assurance, Inc., *Responsibility OS × UK AI Assurance*, v0.1.0 formal baseline (22 December 2026), the *Purpose-grounded and resource-bounded assurance for frontier AI* public evidence report (24 December 2026), or the [*Purpose-grounded assurance liveness for autonomous AI*](ASSURANCE_LIVENESS.md) comparative research findings (25 December 2026), with the exact reviewed commit and relevant theorem or research section; cite UK AISI's original documents directly for their recommendations.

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
