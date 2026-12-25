# Responsibility OS × UK AI Assurance

[![Verify](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml/badge.svg)](https://github.com/GhostDriftTheory/responsibility-os-uk-ai-assurance-mapping/actions/workflows/verify.yml)

**Purpose-grounded finite closure for sustainable and formally verifiable AI assurance**

Independent research by **AI Assurance, Inc. (Japan)** · 22–25 December 2026 · [Formal baseline](#4-theorem-by-theorem-review-map) · [Reproducible comparative study](ASSURANCE_LIVENESS.md) · [AISI evaluation proposal](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team)

**The research problem is to form the assurance question itself:** what must be assured, within what justified scope, against which evidence, and when that conclusion must be reopened. A proof against a given specification is not a justification that the specification is the right one. More accurate monitoring is not a guarantee that its result answers the intended safety question.

Responsibility OS studies **Beacon × Finite Closure × Formal Verification** as one integrated approach. Its aim is to turn an authority-qualified, externally grounded assurance question into a bounded, independently verifiable one, then maintain that justification under changing goals, evidence and finite resources. The substantive protected purpose and binding safety duties remain the objective, not the volume of assurance activity.

| Integral function | Assurance problem it addresses |
|---|---|
| **Beacon — purpose qualification** | Which substantive outcome, authority, binding constraints and relevant distinctions define the claim? Expose ambiguity and challenge an inadequate proxy; never let the system waive obligations to make a claim easier to prove. |
| **Finite Closure — justified formation of the guarantee boundary** | Which distinctions, observations and evidence obligations must be kept to settle that claim? Which omissions or non-applicability decisions can be justified? What remains open, and what would invalidate a conclusion? |
| **Formal Verification — independently checkable justification** | Check the relation between the qualified claim, scope and evidence, the sufficiency of the resulting decision, and what may be retained, withdrawn or reopened. Preserve the identity of reliance episodes and unresolved review duties. |

These are mutually constraining functions, not three independent tools or a compulsory serial procedure. Evidence can reveal that purpose or scope must be clarified. A closure is **relative to a declared, justified domain and claim**, not a claim that the real world contains finitely many risks. An unknown hazard, unevaluated condition or binding obligation cannot be removed by declaring it out of scope. Formal checking tests the stated warrants; it cannot manufacture empirical validity, legitimate authority or domain completeness.

### Why this research matters to UK AISI

AISI already has sophisticated monitoring, evaluation and safety-case research. Its findings make assurance-problem formation an urgent, distinct question.

| AISI research or documented priority | The specific research question addressed by Responsibility OS |
|---|---|
| [Loss of Oversight](https://www.aisi.gov.uk/research/loss-of-oversight-how-ai-systems-may-become-harder-to-audit-monitor-and-investigate) and [monitorability trends](https://www.aisi.gov.uk/blog/how-ai-systems-are-becoming-harder-to-monitor) | When a signal becomes less informative, which claim loses its justification? Can an alternative observation restore the necessary distinction, or must the decision remain unresolved? A stronger verifier cannot recover information it never received. |
| [Control safety cases](https://www.aisi.gov.uk/research/a-sketch-of-an-ai-control-safety-case) and [evaluation-policy-dependent monitor results](https://www.aisi.gov.uk/research/attack-policy-selection-can-mislead-monitor-evaluators) | Can evidence actually support the intended reliance decision across changed assumptions, rather than merely preserve a favourable source result? |
| [Transect](https://www.aisi.gov.uk/research/transect-retaining-observability-for-long-horizon-llm-agent-evaluations) and [ControlArena](https://www.aisi.gov.uk/blog/introducing-controlarena-a-library-for-running-ai-control-experiments) | Given increasingly extensive agent activity and independently scored safety/usefulness, can reviewers form and maintain the necessary assurance boundary without exhausting the resources needed for new risks? |
| [December technical best practices](https://www.aisi.gov.uk/blog/towards-safer-frontier-ai-development-our-first-technical-best-practices) | Testable claims, justified evidence, applicability, independent review, reassessment and named accountability call for explicitly warranted evidence-use and continuity. Risk reduction takes priority over saving work. |

**A concrete consequence:** [AISI reported](https://www.aisi.gov.uk/blog/attack-policy-selection-can-make-monitor-evaluations-misleading) miss rates from 0.2% to 23% for the same monitor under different evaluation conditions in one case study. That is not a deployment risk estimate. Our [checked two-world witness and general information-sufficiency theorems](#2-one-example-through-the-research-question) explain the logical consequence: if the same recorded report is compatible with target contexts in which the authorised conclusion differs, no report-only decision procedure can warrant both conclusions. Re-establish the missing applicability or evidence distinction; when this is not possible, retain the unresolved claim. The [reproducible source-grounded exercise](RESEARCH.md#2-a-checkable-public-evidence-example-policy-dependent-monitor-evaluation) connects this failure mode to the actual published result. The research opportunity is to make such a boundary explicit and verifiable *before* treating a favourable metric as a guarantee.

The proposal is complementary: Transect may supply traceable evidence; ControlArena may test actual control efficacy; scientific safety cases justify elicitation, transfer and extrapolation; Responsibility OS investigates the validity and resource requirements of using, maintaining and independently checking those evidence-backed claims. It does not substitute a logical result for the empirical premises. The [clause-by-clause mapping](#5-mapping-to-uk-aisi-technical-best-practices) retains the original source scopes; the UK documents are discussion drafts, not certification requirements.

## Main research contribution: reproducible assurance liveness and the integration principle

**What follows mathematically when purpose, evidence boundary and verification must remain connected?** The public formal baseline establishes a conditional claim-to-evidence-to-decision-to-duty contract. The 25 December [formal and comparative study](ASSURANCE_LIVENESS.md) establishes when losing that connection causes a limitation even with an ideal verifier or scheduler.

| Integrated consequence | Independently checkable public foundation |
|---|---|
| **No unsupported guarantee from an inadequate view** | [T1–T3](#4-theorem-by-theorem-review-map): a favourable source result cannot override a target gap; reports that conflate worlds requiring different judgements cannot be exact decoders. Non-vacuous four-valued judgement distinguishes PASS, FAIL, HOLD and INCONSISTENT. |
| **Observation and justified finite closure** | [`one_read_iff`, `fixed_cover_cardinality`](ASSURANCE_LIVENESS.md#21-exact-observation-a-structural-separation-before-cost-assumptions): the observation must distinguish the relevant goal. For M distinct multi-source targets and K resident non-singleton views plus all singleton views (K ≤ M), the fixed exact subset-sum catalogue needs at least 2M − K reads, compared with M for a qualified goal-matching view, in the specified reference worlds. Adaptive selection within the fixed catalogue is allowed. |
| **Assurance assets and responsibility continuity** | [T4–T7](#4-theorem-by-theorem-review-map): necessary and sufficient exclusion-witness condition for judgement-preserving retention in all declared contexts; scoped admission; review on loss of support; recovery does not discharge an unresolved earlier reliance duty. |
| **Avoiding assurance as an end in itself** | [`surrogate_starves`, `limited_no_release_forever`](ASSURANCE_LIVENESS.md#22-assurance-objective-displacement-two-independent-failure-mechanisms): specified proxy-maximisation and indefinite optional refresh policies can halt eligible activity under finite capacity. Mandatory safety and review work cannot be waived. |
| **Economics and long-term feasibility** | [Break-even theorem and exact comparison](ASSURANCE_LIVENESS.md#3-executed-public-comparative-experiments): information sufficiency, acquisition, setup and recurrent costs are distinct. The resource frontier, not simply a count of reports or proofs, determines whether justified decisions can be delivered on time. |

**Public experimental result:** in one specified 800-request mixed stream at the same mandatory constraints and assigned resource contract, the goal-derived interface completed **319 of 320 eligible operations**, against 253 for the optimised fixed catalogue and 242 for adaptive formation. All supported verdicts agreed with the independent reference. Across 20 conditions it wins/ties/loses **6/8/6** against the best implemented non-equivalent arm; a generic alternative with the same supplied integrated capability matches exactly. The separate 3,375-condition analysis places it below the optimistic alternative work floor in 821 cases, at the floor in 150 and above it in 2,404; the last relation alone does not decide the winner. These are synthetic resource results, not measured frontier-model safety or operational prices. The [full cost model](ASSURANCE_LIVENESS.md#21-exact-observation-a-structural-separation-before-cost-assumptions), including setup and per-query overhead, makes the break-even condition falsifiable.

**Assurance assets across change:** the earlier [pinned assurance-optimality study, §5.3](https://github.com/GhostDriftTheory/beacon-assurance-optimality/blob/abf2ded79d9ffb3e184272d1212c397858c4fb82/README.md#53-integrated-change-response-trace) provides the complementary fixed-contract evidence. Positive assets establish qualified evidence support and negative assets justify when a particular observation or assurance task is unnecessary for the supplied goal; both require current applicability. The specified seven-period trace costs 68 units with fresh direct assessment, 65 with positive assets, 61 with negative assets and 55 with both, at the same six certified periods and one correct inconsistent stop. The independent optimum checks also record equality at high retention prices and infeasibility under a tight withdrawal budget. This is a public example of benefit from qualified reuse, not a universal interaction or a measurement of live labour savings.

**Proof and interoperability:** the original seven general Lean statements and seven synthetic witnesses remain unchanged. The [38 public liveness theorem declarations](AssuranceLiveness.lean) and [six theorems using the actual pinned PC² core](LivenessPC2.lean) are independently checked by CI. The PC² equivalence is for the minimal release contract with one call, identity transition and an always-false stop predicate, not a comparison of its full Airlock or operational system. [Pinned AISI evaluation records](check_public_liveness_data.py) provide separate evidence of why favourable source results or same sample identifiers cannot automatically qualify another context.

### The distinguishing research question and its test

The distinctive object of research is not goal modelling, finite representations, proof checking or caching in isolation. It is **justified assurance-problem formation, its independent verification, and its sustained validity as one contract**. [Existing purpose-grounded comparative research](https://github.com/GhostDriftTheory/beacon-finite-closure-comparative-study-2026/tree/de650740c01a9f0e1b9f32b8192f22217fc13495) recognises strong integrated neighbours, including AI-GRACE and PC²; the [further comparison](ASSURANCE_LIVENESS.md#4-existing-strong-methods-and-public-evaluation-evidence) also considers FRET, ALISA, decision-region determination and Assurance 2.0. In the specifically reviewed public material, a fully corresponding demonstrated contract from purpose qualification through justified evidence boundary, verification and continuing responsibility was not identified. That is a focused, testable research distinction, not a proof of exclusivity or patent priority.

A generic method supplied the same already qualified purpose, sufficient observation and prices may attain the same optimum; that is not evidence that an independent existing system forms those inputs at equal cost. Conversely, an independent method that actually establishes the same complete contract must count as a genuine alternative. **Our public proofs, too, assume authorised semantics and a justified reference model/observation contract.** They establish necessary obligations and downstream consequences, not automatic formation of a correct real-world domain or evidence mechanism.

The decisive next experiment is [Study C → Study D](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team): start from an imperfect proxy, common authority and evidence access, and no free correct scope; compare whether each method can obtain a justified finite boundary, have an independent reviewer check it, then maintain it through changed evidence and objectives. Include the costs of formation, underlying observation, verification, positive and negative assurance assets, requalification and historical review. An oracle-qualified input is a control for downstream work, not a substitute for end-to-end formation. This tests the integrated approach rather than a brand or an intentionally weaker comparator.

```sh
bash verify.sh --liveness-only
python3 -E -B check_liveness.py --verify
```

The first command checks the public Lean modules and their axioms, reproduces the complete deterministic comparison and verifies the actual pinned archive bytes. The second reproduces the synthetic benchmark offline. The original mapping, all proof sources, benchmark and verification pipeline remain intact. The earlier internal aggregates are superseded for public reporting by these specified, independently executable experiments. The unpublished Beacon generation/extraction mechanism, new private mathematics and private evaluation records are excluded. This research is independent of UK AISI; no endorsement, certification, complete safety case or deployment permission is claimed.

## New research contribution: maintaining assurance under changing evidence and resource limits

**[Read the 24 December public evidence report](RESEARCH.md).** These source-grounded cases motivate the integrated problem of purpose qualification, justified finite closure and formal verification, using actual published evaluation records and reproducible bounded reference checks. Scientific safety effectiveness and mandatory coverage take priority over workload. The current public mathematical baseline assumes authorised purpose and domain semantics; it does not determine correct human intent, validate a risk model or substitute for real-world control, containment or risk acceptance.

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
- **日本語のレビュー案内:** 責任OSの研究の中心は、Beaconによる目的認定・正当な有限閉包による保証範囲形成・その根拠の形式検証を一体化し、保証結果を維持・承継することです。[公開数理・再現実験](ASSURANCE_LIVENESS.md)は、認定済みの目標・観測契約の下で成立する情報限界、保証資産・責任の維持、目的化防止と経済性を示します。[AISI向け共同研究提案](RESEARCH.md#6-a-falsifiable-controlarena-evaluation-for-an-independent-research-team)では正しい保証範囲を最初から与えず、形成から独立検証・長期運用までを公平に比較します。非公開の数理・Beacon生成・抽出過程は含めず、既存証明と再現データをCIで検証します。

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

**The contribution of the unchanged public Lean mapping is the specific composition of these public results within the three-way research programme:** connect four-valued judgement to an exact semantic summary, use it to obtain an equivalence for judgement preservation across declared contexts, and connect the same goal to scoped admission and review obligations. The Lean imports are the pinned Responsibility OS / Japan mapping / Gray-Zone baseline, not the Beacon numerical foundations themselves. This public mapping is not a new implementation of a private assurance mechanism or by itself a claim of patent novelty, priority or comparative superiority. The distinct conditional comparative findings of 25 December are reported in [ASSURANCE_LIVENESS.md](ASSURANCE_LIVENESS.md).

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
