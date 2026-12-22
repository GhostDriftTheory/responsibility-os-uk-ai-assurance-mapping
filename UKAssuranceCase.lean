import AISICompositionalAssuranceCase

/-!
# UK-facing assurance case: public-consequence reference model

Copyright (c) 2026 AI Assurance, Inc. All rights reserved.
Rights notice: see README.md. No patent licence is granted.
Not an official UK AISI specification, certification, or compliance verdict.
The correspondence to the discussion draft is an interpretation.
All predicates below are externally supplied semantic obligations.
No private checker, evidence schema, retention algorithm, or intervention
mechanism is specified. An executed decision is a LOGICAL gate decision only.
-/

set_option autoImplicit false

open CategoryTheory JPAIGuidelinesMapping
open AISICompositionalAssuranceCase.Lifecycle
open GrayZone.Core

namespace UKAssuranceCase

universe u w k e v c b uUse a s i

/-- Chosen conservative goal for normal reliance on prior evidence.
"reviewAccounted" concerns the applicable review procedure, including
disposition of concerns; it is NOT external reviewer assent or veto power.
"ownerAuthorizes" is an externally justified, scoped policy fact.
No emergency operation is modelled. -/
structure RelianceGoal (W : Type w) where
  claimSupported : W → Prop
  applicable : W → Prop
  controlsCurrent : W → Prop
  reviewAccounted : W → Prop
  ownerAuthorizes : W → Prop

def RelianceGoal.good {W : Type w} (g : RelianceGoal W) (x : W) : Prop :=
  g.claimSupported x ∧ g.applicable x ∧ g.controlsCurrent x ∧
    g.reviewAccounted x ∧ g.ownerAuthorizes x

/-- U-RD P1.2(c), P2.8–10. Source PASS alone cannot authorize target use.
A compatible target world in which applicability is false is enough
to exclude target PASS, irrespective of how the source verdict was obtained. -/
theorem source_pass_cannot_override_target_gap {W : Type w}
    (g : RelianceGoal W) (source target : Set W) (xs ys : List Bool)
    (cx : ExactProjection source g.good xs)
    (cy : ExactProjection target g.good ys)
    (hp : classify xs = .pass) (x : W) (hx : x ∈ target)
    (gap : ¬ g.applicable x) :
    Guaranteed source (fun (_ : Unit) y => g.good y) () ∧
      classify ys ≠ .pass := by
  exact ⟨(pass_gray_iff source g.good xs cx).mp hp,
    withdrawal_counterexample_blocks_pass target g.good ys cy x hx
      (fun hg => gap hg.2.1)⟩

/-- U-RD P2.8–9 / U-M 2.4 / U-A P1.2(c).
A report shared by two relevant worlds with differing goal truth cannot
serve as an exact binary reliance decoder. It may still be useful evidence. -/
theorem report_collision_blocks_exact_reliance {W : Type w} {F : Type u}
    (g : RelianceGoal W) (worlds : Set W) (report : W → F)
    (x y : W) (hx : x ∈ worlds) (hy : y ∈ worlds)
    (same : report x = report y) (yes : g.good x) (no : ¬ g.applicable y) :
    ¬ HasExactDecoder worlds report g.good := by
  intro decoder
  have h := (exact_decoder_iff_fiber_constant worlds report g.good).mp decoder
  exact no ((h x hx y hy same).mp yes).2.1

/-- With exact projections, four-way equality is itself equivalent to the
existing Gray-Zone semantic summary relation for this single goal.
The reverse direction is useful when assessing an alternative summary. -/
theorem exact_four_way_iff_summary {W : Type w} (full reduced : Set W)
    (good : W → Prop) (xs ys : List Bool)
    (cx : ExactProjection full good xs) (cy : ExactProjection reduced good ys) :
    classify xs = classify ys ↔
      SameSummary full reduced (fun (_ : Unit) x => good x) := by
  constructor
  · intro h
    have hi : (¬ full.Nonempty) ↔ ¬ reduced.Nonempty :=
      (inconsistent_gray_iff full good xs cx).symm.trans
        ((by rw [h] : classify xs = .inconsistent ↔ classify ys = .inconsistent).trans
          (inconsistent_gray_iff reduced good ys cy))
    have hn : full.Nonempty ↔ reduced.Nonempty := by
      classical
      constructor
      · intro hf
        by_contra hr
        exact (hi.mpr hr) hf
      · intro hr
        by_contra hf
        exact (hi.mp hf) hr
    refine ⟨hn, ?_⟩
    intro choiceUnit
    cases choiceUnit
    exact ⟨(pass_gray_iff full good xs cx).symm.trans
        ((by rw [h] : classify xs = .pass ↔ classify ys = .pass).trans
          (pass_gray_iff reduced good ys cy)),
      (fail_gray_iff full good xs cx).symm.trans
        ((by rw [h] : classify xs = .fail ↔ classify ys = .fail).trans
          (fail_gray_iff reduced good ys cy))⟩
  · exact same_summary_preserves_verdict full reduced good xs ys cx cy

/-- U-RD P1.2(c), P2.9–10 / U-M 7.2 / U-A P1.2(c).
Necessary and sufficient for verdict preservation in EVERY declared context.
A present-context success is not enough. This is logical preservation, not
permission to discard mandated records or sensitive evidence. -/
theorem all_context_reuse_iff {W : Type w} {J : Type k} {C : Type c}
    (base : C → Set W) (ev : C → J → W → Prop)
    (live : C → Set J) (kept : Set J) (g : C → RelianceGoal W)
    (xs ys : C → List Bool)
    (cx : ∀ t, ExactProjection (Worlds (base t) (ev t) (live t)) (g t).good (xs t))
    (cy : ∀ t, ExactProjection (Worlds (base t) (ev t) (live t ∩ kept))
      (g t).good (ys t)) :
    (∀ t, classify (xs t) = classify (ys t)) ↔
    (∀ t x, x ∈ base t →
      Critical (Worlds (base t) (ev t) (live t)) (fun (_ : Unit) y => (g t).good y) x →
      ∃ j, j ∈ live t ∧ j ∈ kept ∧ ¬ ev t j x) := by
  rw [← future_retention_iff_hits base ev live (fun t (_ : Unit) x => (g t).good x) kept]
  constructor
  · intro h t
    exact (exact_four_way_iff_summary _ _ _ _ _ (cx t) (cy t)).mp (h t)
  · intro h t
    exact (exact_four_way_iff_summary _ _ _ _ _ (cx t) (cy t)).mpr (h t)

variable {E : Type e} [Category.{v} E]
variable {C : Type c} {B : Type b} {U : Type uUse} {A : Type a}
variable {S : Type s} {I : Type i}
variable {sem : Semantics E C B U A}

/-- U-RD P3/P4, U-M 2.3. The SAME normal logical execution implies both
the old seven-part Admission and non-vacuous support of the whole goal.
Neither PASS nor this theorem attests real owner authority or intervention. -/
theorem normal_execution_requires_supported_reliance {W : Type w}
    (M : Interface sem S I) (sample : S → Attempt B U → List Bool)
    (laws : AdapterLaws M) (st : State E C B U S) (attempt : Attempt B U)
    (worlds : Set W) (g : RelianceGoal W)
    (cover : ExactProjection worlds g.good (sample st.control attempt))
    (he : (capture (guarded M sample) st attempt).decision = .executed) :
    Admission M st.control attempt ∧ worlds.Nonempty ∧
      ∀ x ∈ worlds, g.claimSupported x ∧ g.applicable x ∧ g.controlsCurrent x ∧
        g.reviewAccounted x ∧ g.ownerAuthorizes x := by
  exact guarded_execution_assured M sample laws st attempt worlds g.good cover he

/-- U-RD P5 / U-M 7.2. A bad compatible world, in an already relied-upon
episode, excludes normal logical execution and opens a review obligation.
This is a chosen modelling rule, not a universal legal pause requirement. -/
theorem counterexample_blocks_gate_and_opens_review {W : Type w} {K : Type k}
    (M : Interface sem S I) (sample : S → Attempt B U → List Bool)
    (st : State E C B U S) (attempt : ScopeKey K → Attempt B U)
    (relied old : ScopeKey K → Prop) (close : Option (CloseRequest K))
    (key : ScopeKey K) (worlds : Set W) (g : RelianceGoal W)
    (cover : ExactProjection worlds g.good (sample st.control (attempt key)))
    (x : W) (hx : x ∈ worlds) (bad : ¬g.good x) (hr : relied key) :
    (capture (guarded M sample) st (attempt key)).decision ≠ .executed ∧
      nextDuties old (reviewEvent M sample st attempt relied close) key := by
  have hn := withdrawal_counterexample_blocks_pass worlds g.good _ cover x hx bad
  exact ⟨nonpass_never_executes M sample st (attempt key) hn,
    nonpass_opens_review M sample st attempt relied old close key hr hn⟩

/-- U-RD P5: recovery is not a disposition of prior reliance.
Use the actual next-duty relation twice; recovery is conditional, and a
missing supported disposition prevents closure of the exact same episode. -/
theorem loss_then_recovery_keeps_unresolved_review {W : Type w} {K : Type k}
    (M : Interface sem S I) (sample : S → Attempt B U → List Bool)
    (st recovered : State E C B U S) (attempt : ScopeKey K → Attempt B U)
    (relied old : ScopeKey K → Prop)
    (firstClose secondClose : Option (CloseRequest K))
    (key : ScopeKey K) (worlds : Set W) (g : RelianceGoal W)
    (cover : ExactProjection worlds g.good (sample st.control (attempt key)))
    (x : W) (hx : x ∈ worlds) (bad : ¬g.good x) (hr : relied key)
    (resultSupported : ScopeKey K → Prop)
    (law : ResultCloseLaw (reviewEvent M sample recovered attempt relied secondClose) resultSupported)
    (missing : ¬resultSupported key)
    (he : (capture (guarded M sample) recovered (attempt key)).decision = .executed) :
    (capture (guarded M sample) st (attempt key)).decision ≠ .executed ∧
    nextDuties (nextDuties old (reviewEvent M sample st attempt relied firstClose))
      (reviewEvent M sample recovered attempt relied secondClose) key := by
  have first := counterexample_blocks_gate_and_opens_review M sample st attempt
    relied old firstClose key worlds g cover x hx bad hr
  have second := recovered_gate_without_result_preserves_review M sample recovered
    attempt relied (nextDuties old (reviewEvent M sample st attempt relied firstClose))
    secondClose key resultSupported law missing first.2 he
  exact ⟨first.1, second.1⟩

/-! Constructive finite witnesses: same report, differing applicability.
The witnesses are synthetic, not observations of any UK AISI system. -/
def toy : RelianceGoal Bool :=
  ⟨fun _ => True, fun x => x = true, fun _ => True, fun _ => True, fun _ => True⟩

theorem toy_constant_report_not_exact :
    ¬ HasExactDecoder (Set.univ : Set Bool) (fun _ => ()) toy.good := by
  apply report_collision_blocks_exact_reliance toy Set.univ (fun _ => ()) true false
  · trivial
  · trivial
  · rfl
  · simp [RelianceGoal.good, toy]
  · simp [toy]

theorem toy_source_exact : ExactProjection ({true} : Set Bool) toy.good [true] := by
  simp [ExactProjection, RelianceGoal.good, toy]

theorem toy_target_exact : ExactProjection (Set.univ : Set Bool) toy.good [true, false] := by
  constructor
  · constructor
    · intro _
      exact ⟨true, Set.mem_univ _, by simp [RelianceGoal.good, toy]⟩
    · intro _
      simp
  · constructor
    · intro _
      exact ⟨false, Set.mem_univ _, by simp [RelianceGoal.good, toy]⟩
    · intro _
      simp

theorem toy_prior_pass_not_transferable :
    Guaranteed ({true} : Set Bool) (fun (_ : Unit) x => toy.good x) () ∧
      classify [true, false] ≠ .pass := by
  exact source_pass_cannot_override_target_gap toy {true} Set.univ [true] [true, false]
    toy_source_exact toy_target_exact (by decide) false (Set.mem_univ _) (by simp [toy])

theorem toy_source_pass_target_hold :
    classify [true] = .pass ∧ classify [true, false] = .hold := by decide

theorem toy_empty_is_inconsistent : classify [] = .inconsistent := by decide
theorem toy_negative_is_fail : classify [false] = .fail := by decide

end UKAssuranceCase

#print axioms UKAssuranceCase.source_pass_cannot_override_target_gap
#print axioms UKAssuranceCase.report_collision_blocks_exact_reliance
#print axioms UKAssuranceCase.exact_four_way_iff_summary
#print axioms UKAssuranceCase.all_context_reuse_iff
#print axioms UKAssuranceCase.normal_execution_requires_supported_reliance
#print axioms UKAssuranceCase.counterexample_blocks_gate_and_opens_review
#print axioms UKAssuranceCase.loss_then_recovery_keeps_unresolved_review
#print axioms UKAssuranceCase.toy_constant_report_not_exact
#print axioms UKAssuranceCase.toy_source_exact
#print axioms UKAssuranceCase.toy_target_exact
#print axioms UKAssuranceCase.toy_prior_pass_not_transferable
#print axioms UKAssuranceCase.toy_source_pass_target_hold
#print axioms UKAssuranceCase.toy_empty_is_inconsistent
#print axioms UKAssuranceCase.toy_negative_is_fail
