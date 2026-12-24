/- Copyright © 2026 AI Assurance, Inc. All rights reserved. -/
import PC2.Basic
import AssuranceLiveness

/-!
# Interoperability check with the pinned public PC² formal core

PC2.Basic is fetched separately by the verifier from its upstream repository
at the declared immutable commit and exact SHA-256; upstream source is not
included here. Only the formal core (Contract.Obl and Cert) is exercised. This
check is not a performance experiment on the native PC² runtime, Airlock, or
the complete PC² project. The very same authorized goal and exact view
semantics are supplied to both sides. PC² accepts a sufficient view and
correctly cannot certify a view that conflates safe and unsafe worlds.
The goal-dependent observation interface is supplied independently; no
assertion is made that PC² could not employ such an interface itself.
-/

namespace LivenessPC2
open AssuranceLiveness

def releaseContract {W V : Type} (goal : W → Prop) (view : W → V) :
    PC2.Contract (W × Bool) where
  C s := s.2 = true → goal s.1
  V := V
  view s := view s.1
  Name := Unit
  tools _ := ⟨Unit,fun _ s t => t=(s.1,true)⟩
  ctrl s t := t=s
  stop _ := false

def call {W V : Type} (goal : W → Prop) (view : W → V) :
    (releaseContract goal view).Call := ⟨(),()⟩

theorem native_obligation_iff {W V : Type} (goal : W → Prop) (view : W → V) (v : V) :
    (releaseContract goal view).Obl (call goal view) v ↔
      ∀ w, view w=v → goal w := by
  constructor
  · intro h w hw
    have a := h (w,false) rfl hw (by simp [releaseContract])
    have b := a.2 (w,true) rfl
    exact b rfl
  · intro h s _ hv _
    refine ⟨⟨(s.1,true),rfl⟩,?_⟩
    intro t ht
    change t=(s.1,true) at ht
    subst t
    intro _
    exact h s.1 hv

theorem native_certificate {W V : Type} (goal : W → Prop) (view : W → V) :
  (releaseContract goal view).Cert := by
  constructor
  · intro s _ hs
    refine ⟨⟨s,rfl⟩,?_⟩
    intro t ht
    change t=s at ht
    subst t
    exact hs
  · intro s t h _ _
    exact False.elim (h rfl)
  · intro s _
    exact ⟨s,rfl⟩

theorem native_same_view_blocks {W V : Type} (goal : W → Prop) (view : W → V)
    (safe badWorld : W) (hSame : view safe=view badWorld) (hBad : ¬goal badWorld) :
    ¬(releaseContract goal view).Obl (call goal view) (view safe) := by
  intro h
  exact hBad ((native_obligation_iff goal view _).mp h badWorld hSame.symm)

-- Arbitrarily positive finite per-coordinate bound; no device construction.
abbrev QualifiedWorld (bound : Nat) := { w : World // qualified bound w }

def current (bound : Nat) (hb : 0 < bound) (g : List Nat) : QualifiedWorld bound :=
  ⟨zeroWorld g,zero_qualified bound hb g⟩

def target {bound : Nat} (g : List Nat) (w : QualifiedWorld bound) : Prop :=
  safe g w.val

def observation {bound : Nat} (q : List Nat) (w : QualifiedWorld bound) : Nat :=
  amount q w.val

-- The actual pinned PC² obligation and the independent finite-observation
-- certificate have exactly the same meaning in this model.
theorem pc2_exact_iff (bound : Nat) (hb : 0 < bound) (g q : List Nat) :
    (releaseContract (target (bound:=bound) g) (observation q)).Obl
      (call (target (bound:=bound) g) (observation q)) (observation q (current bound hb g))
      ↔ exactOne bound g q := by
  rw [native_obligation_iff]
  constructor
  · intro h w hw hr
    exact h ⟨w,hw⟩ hr
  · intro h w hr
    exact h w.val w.property hr

theorem fixed_native_impossible (bound : Nat) (hb : 0 < bound)
    (g q : List Nat) (hg : g≠[]) (nd : q.Nodup)
    (hm : ¬ ((∀ i∈g, i∈q) ∧ (∀ i∈q, i∈g))) :
    ¬ (releaseContract (target (bound:=bound) g) (observation q)).Obl
      (call (target (bound:=bound) g) (observation q)) (observation q (current bound hb g)) := by
  intro h
  exact hm ((one_read_iff bound hb g q hg nd).mp ((pc2_exact_iff bound hb g q).mp h))

theorem adapted_native_accepts (bound : Nat) (hb : 0 < bound)
    (g : List Nat) (hg : g≠[]) (nd : g.Nodup) :
    (releaseContract (target (bound:=bound) g) (observation g)).Obl
      (call (target (bound:=bound) g) (observation g)) (observation g (current bound hb g)) := by
  exact (pc2_exact_iff bound hb g g).mpr (matching_query_suffices bound hb g hg nd)

#print axioms native_obligation_iff
#print axioms native_certificate
#print axioms native_same_view_blocks
#print axioms pc2_exact_iff
#print axioms fixed_native_impossible
#print axioms adapted_native_accepts

end LivenessPC2
