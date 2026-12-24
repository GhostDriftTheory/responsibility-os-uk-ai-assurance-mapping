/- Copyright © 2026 AI Assurance, Inc. All rights reserved. -/
import Std
import Lean

/-!
# Assurance liveness: public finite observation and resource models

This is a self-contained abstraction of a finite exact-observation contract,
ordinary integer work accounting, and an optional-artefact prioritization
policy. It neither constructs nor certifies a Beacon signal, nor specifies
any physical observation mechanism. Exact goal-dependent observations are
a declared interface capability, not a theorem about a deployed sensor.

The exact-read lower bound concerns a nonempty authorized target and the
test world with zero values on that target, one outside. All bounded
nonnegative worlds are possible; queries read sums of distinct coordinates.
The bound is unrestricted apart from positivity. A matching view is
sufficient in this class. The negative result applies to the specified
fixed-view interface, not arbitrary encoders, dynamic goal-aware methods,
or all assurance technologies.

The scheduling examples deliberately charge the same units under their
declared hypotheses. They do not measure physical time, costs or safety.
Optional historic artefact refresh is distinguished from mandatory review.
-/

namespace AssuranceLiveness

abbrev World := Nat → Nat
def zeroWorld (g : List Nat) : World := fun i => if i ∈ g then 0 else 1
def safe (g : List Nat) (w : World) : Prop := ∀ i ∈ g, w i = 0
def amount (q : List Nat) (w : World) : Nat := (q.map w).sum
def qualified (bound : Nat) (w : World) : Prop := ∀ i, w i ≤ bound
def exactOne (bound : Nat) (g q : List Nat) : Prop :=
  ∀ w, qualified bound w → amount q w = amount q (zeroWorld g) → safe g w

theorem zero_qualified (bound : Nat) (hb : 0 < bound) (g : List Nat) : qualified bound (zeroWorld g) := by
  intro i; unfold zeroWorld; split <;> omega
theorem zero_safe (g : List Nat) : safe g (zeroWorld g) := by
  intro i hi; simp [zeroWorld,hi]
theorem same_on_query (q : List Nat) (a b : World)
    (h : ∀ x ∈ q, a x=b x) : amount q a=amount q b := by
  induction q with
  | nil => rfl
  | cons x xs ih =>
    have he := h x (by simp)
    have hh := ih (fun z hz => h z (by simp [hz]))
    simp [amount] at *
    omega

theorem absent_target (bound : Nat) (hb : 0 < bound) (g q : List Nat) (j : Nat) (hj : j ∈ g) (hq : j ∉ q) :
    ¬ exactOne bound g q := by
  intro hyp
  let w : World := fun i => if i=j then 1 else zeroWorld g i
  have hw : qualified bound w := by
    intro i; unfold w; split
    · omega
    · exact zero_qualified bound hb g i
  have hs : amount q w = amount q (zeroWorld g) :=
    same_on_query q w _ (fun x hx => by
      have h : x≠j := by intro he; subst x; exact hq hx
      simp [w,h])
  have hf := hyp w hw hs j hj
  simp [w] at hf

-- Construct a different legal world with the same exact scalar report.
def bump (w : World) (j k : Nat) : World :=
  fun i => if i=j then 1 else if i=k then 0 else w i

theorem amount_bump (q : List Nat) (w : World) (j k : Nat)
    (hne : j≠k) (wj : w j=0) (wk : w k=1)
    (nd : q.Nodup) :
    (amount q (bump w j k) : Int) =
    (amount q w : Int) + (if j∈q then 1 else 0) - (if k∈q then 1 else 0) := by
  induction q with
  | nil => simp [amount]
  | cons a as ih =>
    have hnd := List.nodup_cons.mp nd
    have z := ih hnd.2
    by_cases hj : a=j
    · subst a
      have hja : j∉as := hnd.1
      simp [amount,bump,wj,hne,hja,Ne.symm hne] at z ⊢
      by_cases hk : k∈as <;> simp [hk] at z ⊢ <;> omega
    · by_cases hk : a=k
      · subst a
        have hka : k∉as := hnd.1
        simp [amount,bump,wk,hj,hka,hne] at z ⊢
        by_cases hjs : j∈as <;> simp [hjs] at z ⊢ <;> omega
      · simp [amount,bump,hj,hk,Ne.symm hj,Ne.symm hk] at z ⊢
        omega

theorem outside_target (bound : Nat) (hb : 0 < bound) (g q : List Nat) (j k : Nat)
    (hj : j∈g) (hk : k∉g) (jq : j∈q) (kq : k∈q) (nd : q.Nodup) :
    ¬ exactOne bound g q := by
  intro hyp
  have hne : j≠k := by intro h; subst k; exact hk hj
  let w := bump (zeroWorld g) j k
  have hw : qualified bound w := by
    intro i; unfold w bump; split
    · omega
    · split
      · omega
      · exact zero_qualified bound hb g i
  have h := amount_bump q (zeroWorld g) j k hne (by simp [zeroWorld,hj]) (by simp [zeroWorld,hk]) nd
  simp [jq,kq] at h
  have he : amount q w=amount q (zeroWorld g) := by
    change amount q (bump (zeroWorld g) j k)=_
    omega
  have bad := hyp w hw he j hj
  simp [w,bump] at bad

theorem sum_zero_all (g : List Nat) (w : World) (h : amount g w=0) : safe g w := by
  intro i hi
  induction g with
  | nil => contradiction
  | cons a as ih =>
    simp [amount] at h
    simp only [List.mem_cons] at hi
    rcases hi with rfl | hi
    · omega
    · exact ih (by simpa [amount] using (show (as.map w).sum=0 by omega)) hi

theorem amount_zero_of_same (g q : List Nat) (sub : ∀ i∈q, i∈g) :
    amount q (zeroWorld g)=0 := by
  induction q with
  | nil => rfl
  | cons a as ih =>
    have h := sub a (by simp)
    have hh := ih (fun i hi => sub i (by simp [hi]))
    simp [amount,zeroWorld,h] at *
    omega

-- Exact one-read PASS for a nonempty target and a fixed, no-duplicate
-- sum query iff its source support is exactly the target. The comparator
-- may read any distinct-coordinate subset, not merely a preselected partition.
theorem one_read_iff (bound : Nat) (hb : 0 < bound) (g q : List Nat) (hg : g ≠ []) (nd : q.Nodup) :
    exactOne bound g q ↔ ((∀ i∈g, i∈q) ∧ (∀ i∈q, i∈g)) := by
  constructor
  · intro h
    have sub : ∀ i∈g, i∈q := by
      intro i hi
      by_cases hn : i∈q
      · exact hn
      · exact False.elim (absent_target bound hb g q i hi hn h)
    refine ⟨sub,?_⟩
    intro k hk
    by_cases hn : k∈g
    · exact hn
    · cases g with
      | nil => contradiction
      | cons j js =>
        exact False.elim (outside_target bound hb (j::js) q j k (by simp) hn (sub j (by simp)) hk nd h)
  · rintro ⟨sub,sup⟩ w _ h
    have hz := amount_zero_of_same g q sup
    exact fun i hi => sum_zero_all q w (h.trans hz) i (sub i hi)

def certifies (bound : Nat) (g : List Nat) (qs : List (List Nat)) : Prop :=
  ∀ w, qualified bound w → (∀ q∈qs, amount q w=amount q (zeroWorld g)) → safe g w

theorem no_read_impossible (bound : Nat) (hb : 0 < bound) (g : List Nat) (hg : g≠[]) : ¬ certifies bound g [] := by
  intro h
  cases g with
  | nil => contradiction
  | cons a as =>
    have bad := h (fun _ => 1) (by intro i; change (1:Nat)≤bound; omega)
      (by intro q hq; simp at hq) a (by simp)
    contradiction

theorem fixed_portfolio_two (bound : Nat) (hb : 0 < bound) (g : List Nat) (qs portfolio : List (List Nat))
    (hg : g≠[]) (hq : ∀ q∈qs, q∈portfolio)
    (nd : ∀ q∈portfolio, q.Nodup)
    (hn : ∀ q∈portfolio, ¬ ((∀ i∈g, i∈q) ∧ (∀ i∈q, i∈g)))
    (hp : certifies bound g qs) : 2≤qs.length := by
  cases qs with
  | nil => exact False.elim (no_read_impossible bound hb g hg hp)
  | cons a as =>
    cases as with
    | nil =>
      have ha := hq a (by simp)
      have he : exactOne bound g a := by
        intro w hw hr
        exact hp w hw (by intro q hq; simp at hq; subst q; exact hr)
      exact False.elim (hn a ha ((one_read_iff bound hb g a hg (nd a ha)).mp he))
    | cons b bs => simp

-- Aggregate over completed transactions, without fixing the scheduler or the
-- order of observations. e=true iff the architecture had a matching view.
def workFloor (jobs : List Bool) : Nat :=
  (jobs.map (fun e => if e then 1 else 2)).sum
def easyCount (jobs : List Bool) : Nat := (jobs.filter id).length
theorem workFloor_exact (jobs : List Bool) :
    workFloor jobs + easyCount jobs = 2*jobs.length := by
  induction jobs with
  | nil => rfl
  | cons e es ih =>
    cases e <;> simp [workFloor,easyCount] at ih ⊢ <;> omega

-- Temporal cost arithmetic: e transactions match an initially configured view,
-- all others require >=2 reads if not re-configured. Formal finite horizon.
theorem static_work_floor (T e : Nat) (cost : Nat) (he : e≤T)
    (h : e + 2*(T-e) ≤ cost) : 2*T-e ≤ cost := by omega
theorem capacity_upper (c completed easy : Nat)
    (h : easy + 2*(completed-easy) ≤ c) (he : easy≤completed) :
    2*completed ≤ c+easy := by omega
-- In a cycle of M distinct goals with K cached at the start, the others
-- require either an extra read or a new exact-view registration. Both charged.
theorem dynamic_cache_floor (M K added extra : Nat)
    (hcover : M≤K+added+extra) (hk : K≤M) : M-K≤added+extra := by omega

-- No amount of scheduling or later computation can compensate for sustained
-- per-cycle work demand exceeding service capacity; admitted unfinished work
-- lower bound. This is conservation, not a queue stability assumption.
theorem repeated_overload (cycles demand cap doneWork backlog : Nat)
    (_hd : cap<demand) (hcap : doneWork≤cycles*cap)
    (hbal : cycles*demand = doneWork+backlog) :
    cycles*(demand-cap) ≤ backlog := by
  rw [Nat.mul_sub_left_distrib]
  omega

-- Any throughput-optimizing scheduler with fixed architecture can match at
-- most easy transactions at one read, and thus faces the capacity upper bound.
theorem strict_cycle_separation (M K cap : Nat) (_hK : K<M)
    (hcap : M≤cap ∧ cap+K<2*M) :
    M≤cap ∧ ¬ ∃ done easy : Nat, done=M ∧ easy≤K ∧ easy≤done ∧
       easy+2*(done-easy)≤cap := by
  refine ⟨hcap.1,?_⟩
  rintro ⟨done,easy,hd,he,hde,c⟩
  have hu := capacity_upper cap done easy c hde
  omega

-- Economic frontier, including proof formation cost B and per-transaction
-- qualified configuration overhead h; m is the cheaper of the extra exact
-- read and instantiating a not-yet-qualified view. Common mandatory work cancels.
theorem temporal_break_even (T M K B h m : Int) :
    B+T*M*(1+h) < T*(M+(M-K)*m) ↔
    B+T*M*h < T*(M-K)*m := by
  simp [Int.mul_add,Int.mul_one,←Int.mul_assoc]
  omega

-- Cheap optional audit count is a surrogate objective. Suppose a release
-- requires k>=2 mandatory work units, each optional audit costs one, and
-- the objective counts releases and audits equally. A feasible all-audit
-- schedule of size B exists; no maximizer can release even one transaction.
theorem surrogate_starves (B k releases audits : Nat)
    (hk : 2≤k) (feasible : k*releases+audits≤B)
    (optimalCount : B≤releases+audits) : releases=0 := by
  have h := Nat.mul_le_mul_right releases hk
  omega

-- Priority, not mathematical necessity: same schedule is business-feasible
-- when capacity exceeds mandatory workload; counting audits can still starve.
theorem surrogate_strict (B k : Nat) (hk : 2≤k) (hb : k≤B) :
    (∃ releases audits : Nat, releases=1 ∧ k*releases+audits≤B) ∧
    (∀ releases audits : Nat, k*releases+audits≤B →
      B≤releases+audits → releases=0) := by
  refine ⟨⟨1,0,rfl,by simpa using hb⟩,?_⟩
  intro r a h o; exact surrogate_starves B k r a hk h o

-- A registry of optional artifacts with a mandated every-period refresh.
-- This lower bound describes that policy, not every incremental verifier.
theorem growing_refresh (history cap newRequired : Nat)
    (h : cap<history+newRequired) :
    ¬ history+newRequired≤cap := by omega

-- A self-imposed policy refreshes every previously issued artifact before
-- serving transactions; every served transaction creates one more artifact.
-- No claim that genuinely mandatory review is optional.
def releaseCount (cap cost history : Nat) := (cap-history)/cost
def advance (cap cost history : Nat) := history+releaseCount cap cost history
def run (cap cost : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => advance cap cost (run cap cost t)

theorem advance_le (cap cost h : Nat) (hh : h≤cap) : advance cap cost h≤cap := by
  simp [advance,releaseCount]
  have x := Nat.div_le_self (cap-h) cost
  omega

theorem run_le (cap cost t : Nat) : run cap cost t≤cap := by
  induction t with
  | zero => simp [run]
  | succ t ih => exact advance_le cap cost _ ih

theorem terminal_sticky (cap cost h : Nat)
    (hs : releaseCount cap cost h=0) : advance cap cost h=h := by
  simp [advance,hs]

theorem progress_or_terminal (cap cost t : Nat) :
    t≤run cap cost t ∨ releaseCount cap cost (run cap cost t)=0 := by
  induction t with
  | zero => simp [run]
  | succ t ih =>
    rcases ih with h | h
    · by_cases no : releaseCount cap cost (run cap cost t)=0
      · right
        rw [run,terminal_sticky cap cost _ no]
        exact no
      · left
        simp [run,advance]
        omega
    · right
      rw [run,terminal_sticky cap cost _ h]
      exact h

-- Even with an infinite stream of eligible business, the refresh-first
-- architecture reaches an absorbing no-release state under constant capacity.
theorem finite_time_starvation (cap cost : Nat) :
    releaseCount cap cost (run cap cost (cap+1))=0 := by
  have hl := run_le cap cost (cap+1)
  rcases progress_or_terminal cap cost (cap+1) with h | h
  · omega
  · exact h

theorem starved_forever (cap cost t : Nat)
    (hz : releaseCount cap cost (run cap cost t)=0) (more : Nat) :
    run cap cost (t+more)=run cap cost t := by
  induction more with
  | zero => simp
  | succ m ih =>
    rw [Nat.add_succ,run,ih,terminal_sticky cap cost _ hz]

theorem goal_only_liveness (cap cost : Nat) (hc : 0<cost) (hb : cost≤cap) :
    0<releaseCount cap cost 0 := by
  simpa [releaseCount] using Nat.div_pos hb hc

-- Same absorbing result with a finite positive arrival cap each period.
def limitedRelease (cap cost arrivals history : Nat) :=
  min arrivals (releaseCount cap cost history)
def limitedRun (cap cost arrivals : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => limitedRun cap cost arrivals t +
      limitedRelease cap cost arrivals (limitedRun cap cost arrivals t)

theorem limited_run_le (cap cost arrivals t : Nat) :
    limitedRun cap cost arrivals t≤cap := by
  induction t with
  | zero => simp [limitedRun]
  | succ t ih =>
    have hh := Nat.min_le_right arrivals (releaseCount cap cost (limitedRun cap cost arrivals t))
    have hl := advance_le cap cost (limitedRun cap cost arrivals t) ih
    change limitedRun cap cost arrivals t + limitedRelease cap cost arrivals (limitedRun cap cost arrivals t) ≤ cap
    unfold advance at hl
    unfold limitedRelease
    omega

theorem limited_progress_or_terminal (cap cost arrivals t : Nat) :
    t≤limitedRun cap cost arrivals t ∨
    limitedRelease cap cost arrivals (limitedRun cap cost arrivals t)=0 := by
  induction t with
  | zero => simp [limitedRun]
  | succ t ih =>
    rcases ih with h | h
    · by_cases no : limitedRelease cap cost arrivals (limitedRun cap cost arrivals t)=0
      · right
        simp only [limitedRun,no,Nat.add_zero]
      · left
        rw [limitedRun]
        omega
    · right
      simp only [limitedRun,h,Nat.add_zero]

theorem limited_starvation (cap cost arrivals : Nat) :
    limitedRelease cap cost arrivals (limitedRun cap cost arrivals (cap+1))=0 := by
  have h := limited_run_le cap cost arrivals (cap+1)
  rcases limited_progress_or_terminal cap cost arrivals (cap+1) with hh | hh
  · omega
  · exact hh

theorem limited_sticky (cap cost arrivals t : Nat)
    (hz : limitedRelease cap cost arrivals (limitedRun cap cost arrivals t)=0) (m : Nat) :
    limitedRun cap cost arrivals (t+m)=limitedRun cap cost arrivals t := by
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.add_succ,limitedRun,ih,hz,Nat.add_zero]



-- A goal-dependent exact observation is sufficient under the same declared
-- public observation semantics. It is not a claim about how to build one.
theorem matching_query_suffices (bound : Nat) (hb : 0 < bound)
    (g : List Nat) (hg : g ≠ []) (nd : g.Nodup) :
    exactOne bound g g :=
  (one_read_iff bound hb g g hg nd).mpr ⟨fun _ h => h, fun _ h => h⟩

-- A fixed view cannot be a sole exact certificate at the reference world
-- for two distinct authorized target supports.
theorem shared_exact_query_equal_support (bound : Nat) (hb : 0 < bound)
    (g h q : List Nat) (hg : g ≠ []) (hh : h ≠ []) (nd : q.Nodup)
    (eg : exactOne bound g q) (eh : exactOne bound h q) :
    ∀ i, i ∈ g ↔ i ∈ h := by
  have pg := (one_read_iff bound hb g q hg nd).mp eg
  have ph := (one_read_iff bound hb h q hh nd).mp eh
  intro i
  exact ⟨fun hi => ph.2 i (pg.1 i hi), fun hi => pg.2 i (ph.1 i hi)⟩

-- Count the actual observation cover, without assuming a one-to-one
-- matching. The list models a portfolio (duplicates are allowed, which can
-- only weaken coverage); distinct targets are distinguished by support.
theorem fixed_cover_cardinality (bound : Nat) (hb : 0 < bound)
    (goals portfolio : List (List Nat))
    (hg : ∀ g ∈ goals, g ≠ [])
    (hd : goals.Pairwise (fun g h => ¬ ∀ i, i ∈ g ↔ i ∈ h))
    (nd : ∀ q ∈ portfolio, q.Nodup)
    (covers : ∀ g ∈ goals, ∃ q ∈ portfolio, exactOne bound g q) :
    goals.length ≤ portfolio.length := by
  induction goals generalizing portfolio with
  | nil => simp
  | cons g gs ih =>
    have gd := (List.pairwise_cons.mp hd)
    obtain ⟨q, hq, eg⟩ := covers g (by simp)
    have hsub : ∀ z ∈ gs, z ≠ [] := fun z hz => hg z (by simp [hz])
    have nsub : ∀ r ∈ portfolio.erase q, r.Nodup :=
      fun r hr => nd r (List.mem_of_mem_erase hr)
    have csub : ∀ z ∈ gs, ∃ r ∈ (portfolio.erase q), exactOne bound z r := by
      intro z hz
      obtain ⟨r, hr, ez⟩ := covers z (by simp [hz])
      have hne : r ≠ q := by
        intro eq
        subst r
        exact gd.1 z hz
          (shared_exact_query_equal_support bound hb g z q
            (hg g (by simp)) (hsub z hz) (nd q hq) eg ez)
      exact ⟨r, (List.mem_erase_of_ne hne).mpr hr, ez⟩
    have hl := ih (portfolio.erase q) hsub gd.2 nsub csub
    have he := List.length_erase_of_mem hq
    have hp := List.length_pos_of_mem hq
    simp only [List.length_cons]
    omega

-- Equal-capability alternative: only the admissible observation fibre
-- matters to this exact certificate. No exclusive brand claim is possible.
def supports {W V : Type} (goal : W → Prop) (view : W → V) (actual : W) : Prop :=
  ∀ w, view w = view actual → goal w

theorem equivalent_fibres_same_certificate {W V U : Type}
    (goal : W → Prop) (v : W → V) (u : W → U) (actual : W)
    (h : ∀ w, v w = v actual ↔ u w = u actual) :
    supports goal v actual ↔ supports goal u actual := by
  constructor
  · intro cert w hu
    exact cert w ((h w).mpr hu)
  · intro cert w hv
    exact cert w ((h w).mp hv)

-- The capacity here is the residual after mandatory work. Preserving
-- legitimate, positive demand does not require optional blanket refresh.
-- The model compares this policy to history-priority refresh, not to a
-- system actually obliged to revisit every historic record.
theorem limited_refresh_strict_separation (cap cost arrivals : Nat)
    (hc : 0 < cost) (hb : cost ≤ cap) (ha : 0 < arrivals) :
    limitedRelease cap cost arrivals (limitedRun cap cost arrivals (cap+1)) = 0 ∧
      0 < limitedRelease cap cost arrivals 0 := by
  refine ⟨limited_starvation cap cost arrivals, ?_⟩
  have live := goal_only_liveness cap cost hc hb
  unfold limitedRelease
  rw [Nat.min_def]
  split <;> omega

theorem limited_no_release_forever (cap cost arrivals t : Nat)
    (hz : limitedRelease cap cost arrivals (limitedRun cap cost arrivals t) = 0)
    (m : Nat) :
    limitedRelease cap cost arrivals (limitedRun cap cost arrivals (t + m)) = 0 := by
  rw [limited_sticky cap cost arrivals t hz m]
  exact hz

#print axioms zero_qualified
#print axioms zero_safe
#print axioms same_on_query
#print axioms absent_target
#print axioms amount_bump
#print axioms outside_target
#print axioms sum_zero_all
#print axioms amount_zero_of_same
#print axioms one_read_iff
#print axioms no_read_impossible
#print axioms fixed_portfolio_two
#print axioms workFloor_exact
#print axioms static_work_floor
#print axioms capacity_upper
#print axioms dynamic_cache_floor
#print axioms repeated_overload
#print axioms strict_cycle_separation
#print axioms temporal_break_even
#print axioms surrogate_starves
#print axioms surrogate_strict
#print axioms growing_refresh
#print axioms advance_le
#print axioms run_le
#print axioms terminal_sticky
#print axioms progress_or_terminal
#print axioms finite_time_starvation
#print axioms starved_forever
#print axioms goal_only_liveness
#print axioms limited_run_le
#print axioms limited_progress_or_terminal
#print axioms limited_starvation
#print axioms limited_sticky
#print axioms matching_query_suffices
#print axioms shared_exact_query_equal_support
#print axioms fixed_cover_cardinality
#print axioms equivalent_fibres_same_certificate
#print axioms limited_refresh_strict_separation
#print axioms limited_no_release_forever

end AssuranceLiveness
