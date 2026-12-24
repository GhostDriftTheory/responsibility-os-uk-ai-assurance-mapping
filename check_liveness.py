#!/usr/bin/env python3
"""Public generic finite-observation assurance-liveness benchmark.

This is a synthetic, exact integer model.  No physical signal generation,
sensor extraction, decoding, proprietary implementation, or private evaluation
records are included. All costs are declared abstract work units (quarters).
The goal-aware arm is a generic exact-subset-sum interface instantiation, not
a claim to reproduce a proprietary sensor or all features of another product.
"""
# Copyright 2026 AI Assurance, Inc.; repository rights notice applies.
import argparse
import json
import math
import random
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, product
from pathlib import Path

def subsets(n,k):return [sum(1<<i for i in s) for s in combinations(range(n),k)]
def pop(x):return x.bit_count()
def one_witness(n,g,q):
    x=[int(not(g>>i&1)) for i in range(n)]
    if q==g:return None
    y=x[:]
    missing=g&~q
    if missing:
        i=(missing&-missing).bit_length()-1;y[i]=1
    else:
        outside=q&~g
        i=(g&-g).bit_length()-1;j=(outside&-outside).bit_length()-1
        y[i]=1;y[j]=0
    assert sum(x[i] for i in range(n) if q>>i&1)==sum(y[i] for i in range(n) if q>>i&1)
    assert sum(x[i] for i in range(n) if g>>i&1)==0
    assert sum(y[i] for i in range(n) if g>>i&1)>0
    return y

def pair_cert(n,g,a,b):
    """Exact complete-world proof for the stress world: target zero, outside one.
    Code bounds [0,2]. For pattern 10,01,11 totals u,v,z, observations A,B
    give u=A-z,v=B-z. Every integer pattern total in [0,2*count] attainable.
    Thus maxima computed via z interval, no LP relaxation."""
    U=(1<<n)-1
    p10=a&~b;p01=b&~a;p11=a&b;p00=U&~(a|b)
    if p00&g:return False
    A=pop(a&~g);B=pop(b&~g)
    lo=max(0,A-2*pop(p10),B-2*pop(p01));hi=min(2*pop(p11),A,B)
    assert lo<=hi
    return not ((p10&g and A-lo>0) or (p01&g and B-lo>0) or (p11&g and hi>0))

def finite_checks():
    count=Counter()
    for n in (6,12):
        for g in subsets(n,3):
            for q in range(1<<n):
                w=one_witness(n,g,q)
                count[f'n{n}_one_layouts']+=1
                count[f'n{n}_one_collisions']+=w is not None
    # Independent brute-force enumeration of every ternary world; bit sets
    # encode all bad worlds sharing each observed exact value. No pair formula.
    for n in (4,5,6):
        worlds=list(product(range(3),repeat=n));Q=list(range(1<<n))
        sums=[[sum(w[i] for i in range(n) if q>>i&1) for w in worlds] for q in Q]
        for g in subsets(n,3):
            bad=[j for j,w in enumerate(worlds) if any(w[i] for i in range(n) if g>>i&1)]
            ambiguity=[]
            for q in Q:
                v=pop(q&~g)
                ambiguity.append(sum(1<<j for j in bad if sums[q][j]==v))
                assert (ambiguity[-1]==0)==(q==g)
            for a,b in combinations(Q,2):
                truth=not (ambiguity[a]&ambiguity[b])
                assert pair_cert(n,g,a,b)==truth
                count['bruteforce_two_query_checks']+=1
    return dict(count)

def optimize_portfolios(n=12,caps=(0,5,10,20,30,60,120,220)):
    """Greedy *actual* static view choice; query pair certificate checker is exact, not
    greedy. Candidate views include 2/3 subsets, complements and full scope.
    The separate mathematical ceiling applies even to all 2^n possible views,
    optimally selected, arbitrary query decisions, arbitrary scheduling."""
    allg=subsets(n,3);M=len(allg);full=(1<<n)-1
    gindex={g:i for i,g in enumerate(allg)}
    base=[1<<i for i in range(n)]
    candidates=sorted((set(subsets(n,2)+allg+[full^g for g in allg]+[full]))-set(base))
    pos={g:1<<i for i,g in enumerate(allg)}
    @lru_cache(None)
    def pair_bits(a,b):
        return sum(1<<i for i,g in enumerate(allg) if pair_cert(n,g,a,b))
    def cover(a,b):return pair_bits(min(a,b),max(a,b))
    one=0;two=0
    for a,b in combinations(base,2):two|=cover(a,b)
    # Candidate incremental cover cached per iteration.
    pending={q:0 for q in candidates}
    for q in candidates:
        for s in base:pending[q]|=cover(q,s)
    chosen=[];out=[]
    for k in range(max(caps)+1):
        if k in caps:
            hist={1:pop(one),2:pop(two&~one),3:M-pop(two)}
            costs=[1 if one>>i&1 else 2 if two>>i&1 else 3 for i in range(M)]
            # Independent exact enumeration for selected portfolio, no use of
            # accumulated coverage in this direct check.
            qs=base+chosen
            for i,g in enumerate(allg):
                exact=1 if g in qs else 2 if any(pair_cert(n,g,a,b) for a,b in combinations(qs,2)) else 3
                assert exact==costs[i]
            out.append({'K':k,'selected_masks':chosen[:],'cost_histogram':hist,'per_goal_reads':costs,
                'total_reads':sum(costs),'unrestricted_static_lower':2*M-min(M,k)})
        if k==max(caps):break
        best=max(pending,key=lambda q:(pop(two|pending[q]|pos.get(q,0))+pop(one|pos.get(q,0)), -q))
        chosen.append(best);one|=pos.get(best,0);two|=pending.pop(best)|one
        for q in pending:pending[q]|=cover(q,best)
    return allg,out

def best_static_throughput(costs,budget,common=2):
    # Clairvoyant relaxation of scheduling: it sees exact certificate costs
    # in advance. Uniform business value -> sort; any realistic policy <= this.
    avail=budget;completed=0
    for c in sorted(costs):
        if avail<common+c:break
        avail-=common+c;completed+=1
    return completed

def cache_oracle(goals,k,compile_cost,scale=4):
    """Exact DP with free choice of evictions, retain existing, or bypass.
    A compiled matching view costs one read; unseen view can be answered for
    optimistic 2 reads, or installed for compile_cost and then 1 read.
    No prefetch needed for this relaxation: install at first use, or earlier
    same cost, never improves memory. Cost excludes equal common work."""
    states={frozenset():0}
    for g in goals:
        nxt={}
        def put(s,c):
            nxt[s]=min(nxt.get(s,10**15),c)
        for cache,cost in states.items():
            if g in cache:put(cache,cost+scale);continue
            put(cache,cost+2*scale)
            if k:
                if len(cache)<k:put(cache|{g},cost+scale+compile_cost)
                else:
                    for old in cache:put((cache-{old})|{g},cost+scale+compile_cost)
        states=nxt
    return min(states.values())

def memo_exact_cache():
    tests=[]
    # all sequences over 4 distinct goals for horizon 6; compared with
    # recursive independent brute search without state merging for shorter
    # horizon. Both allow bypass (not just mandatory cache install).
    def brute(seq,ca,k,cost):
        if not seq:return 0
        g,*rest=seq
        if g in ca:return 4+brute(rest,ca,k,cost)
        vals=[8+brute(rest,ca,k,cost)]
        if len(ca)<k:vals.append(4+cost+brute(rest,ca|{g},k,cost))
        elif k:
            vals.extend(4+cost+brute(rest,(ca-{old})|{g},k,cost) for old in ca)
        return min(vals)
    checks=0
    for seq in product(range(4),repeat=5):
        for k in (0,1,2,4):
            for c in (0,1,4,8):
                ans=cache_oracle(seq,k,c)
                assert ans==brute(list(seq),frozenset(),k,c)
                checks+=1
    for K in (0,1,2,4,7,8):
        for c in (0,1,2,4,8):
            seq=list(range(8))*12
            actual=cache_oracle(seq,K,c)
            lower=4*len(seq)+12*(8-K)*min(4,c)
            assert actual>=lower
            tests.append({'goals':8,'cycles':12,'cache':K,'compile_cost_quarter_units':c,'best':actual,'lower':lower,
                'parameterized_generic_read_cost':4*len(seq)})
    return checks,tests


# PUBLIC model: independent ternary facts, unweighted sums over authorized
# subsets, no hidden channel.  An admissible sum cannot span withdrawn facts.
# Full-world truth is used exclusively by the independent evaluator and oracle.
class FiniteWorlds:
    def __init__(self, n):
        self.n=n
        self.full=(1<<n)-1
        self.worlds=list(product(range(3),repeat=n))
        self.all=(1<<len(self.worlds))-1
        self.reads={}
        self.value={}
        self.good={}
        for q in range(1<<n):
            sums=tuple(sum(w[i] for i in range(n) if q>>i&1) for w in self.worlds)
            rows=[0]*(max(sums)+1)
            for i,v in enumerate(sums):
                rows[v]|=1<<i
            self.value[q]=sums
            self.reads[q]=tuple(rows)
            self.good[q]=rows[0]

    def oracle(self, g, avail, wid):
        # Independent reference: explicitly enumerate all admissible worlds
        # sharing every authorized singleton's exact value. Then inspect the
        # objective directly. No sum-query classifier or optimizer is used.
        w=self.worlds[wid]
        outcomes={all(y[i]==0 for i in range(self.n) if g>>i&1)
                  for y in self.worlds
                  if all(y[i]==w[i] for i in range(self.n) if avail>>i&1)}
        return "PASS" if outcomes=={True} else "FAIL" if outcomes=={False} else "HOLD"

    def ref_masks(self,g,avail):
        known=g&avail
        bad=self.all^self.good[known]
        if known==g:
            return (("PASS",self.good[known]),("FAIL",bad),("HOLD",0))
        return (("PASS",0),("FAIL",bad),("HOLD",self.good[known]))

    def exact_plan(self,g,avail,views):
        """Independent minimax search on all possible worlds.

        Computes the best worst-case read count at every reachable belief
        state, across all authorized supplied views (including all singles).
        Only authorized observation values, not the latent true world, decide
        the next query. Ties choose the smallest mask.
        """
        qs=tuple(sorted(q for q in set(views) if q and q&~avail==0))
        classes=self.ref_masks(g,avail)
        @lru_cache(None)
        def solve(mask):
            for label,bits in classes:
                if mask&~bits==0:
                    return (0,None,label)
            best=(self.n+1,None,None)
            for q in qs:
                parts=tuple(mask&r for r in self.reads[q] if mask&r)
                if len(parts)<=1:
                    continue
                # Direct single-read sufficiency is checked first.  Otherwise
                # all children are proper subsets and exact search terminates.
                if all(any(p&~b==0 for _,b in classes) for p in parts):
                    return (1,q,None)
            # Strong adaptive minimax, not just a predetermined query order.
            for q in qs:
                parts=tuple(mask&r for r in self.reads[q] if mask&r)
                if len(parts)<=1:
                    continue
                # Stop evaluating a candidate only after its worst branch
                # already matches/exceeds a complete better strategy.
                worst=0
                for p in parts:
                    worst=max(worst,solve(p)[0])
                    if worst+1>=best[0]:
                        break
                else:
                    if worst+1<best[0]:
                        best=(worst+1,q,None)
            assert best[1] is not None, (g,avail,qs,mask)
            return best
        def execute(wid):
            mask=self.all
            path=[]
            while True:
                _,q,label=solve(mask)
                if q is None:
                    return label,tuple(path)
                assert q&~avail==0
                v=self.value[q][wid]
                path.append((q,v))
                mask &= self.reads[q][v]
                assert mask>>wid&1
        return solve(self.all)[0],execute

    def certify_report_set(self,g,avail,observations):
        """A generic reference classifier for injected inconsistent or stale reports.

        The mixed execution model supplies only truthful exact reports; this
        separate control refuses unauthorized scopes and empty world fibers.
        """
        if any(q&~avail for q,_ in observations):
            return "UNAUTHORIZED"
        worlds=self.all
        for q,v in observations:
            allowed=self.reads[q]
            worlds &= allowed[v] if 0<=v<len(allowed) else 0
        if worlds==0:
            return "INCONSISTENT"
        safe=self.good[g]
        if worlds&~safe==0:return "PASS"
        if worlds&safe==0:return "FAIL"
        return "HOLD"

    def direct_plan(self,g,avail,wid):
        q=g&avail
        if not q:
            return "HOLD",()
        value=self.value[q][wid]
        return ("FAIL" if value else "HOLD" if q!=g else "PASS"),((q,value),)


def optimal_small_catalog(fw, goals, k):
    """Exhaustively optimize ALL static non-singleton views of a small model.

    Criterion is the sum of exact certificate reads over the public clean
    boundary family (one request per goal).  This is not an optimality claim
    for the separate mixed workload, which is evaluated without retuning.
    """
    singles=tuple(1<<i for i in range(fw.n))
    candidates=tuple(q for q in range(1,1<<fw.n) if pop(q)>1)
    # Minimum read counts depend only on whether some one/two view sequence
    # certifies.  Three target singletons always suffice.  Check the two-read
    # algorithm against independent complete-world enumeration separately.
    @lru_cache(None)
    def cb(a,b):
        return sum(1<<i for i,g in enumerate(goals) if pair_cert(fw.n,g,a,b))
    def covers(views):
        one=two=0
        for i,g in enumerate(goals):
            if g in views:
                one|=1<<i
        for a,b in combinations(views,2):
            two|=cb(a,b)
        two|=one
        total=3*len(goals)-pop(two)-pop(one)
        return total,pop(one),pop(two&~one)
    best=None;count=0
    for extra in combinations(candidates,k):
        row=(covers(singles+extra),extra)
        if best is None or (row[0][0],row[1]) < (best[0][0],best[1]):
            best=row
        count+=1
    return best[1],{"all_non_singleton_candidates":len(candidates),"catalog_size":k,
                    "catalogues_exhaustively_checked":count,"selected_masks":best[1],
                    "clean_family_min_reads":best[0][0],"clean_one_read_goals":best[0][1],
                    "clean_two_read_goals":best[0][2]}


def mixed_workload(fw,goals,cycles=80):
    """Independent public deterministic synthetic trace, not an AISI record.

    Mixes safe, unsafe, missing, and withdrawn evidence.  In all cases every
    request is legitimate to evaluate (not necessarily eligible to execute).
    Values are fresh; a cached *schema/view* can be reused, not a stale value.
    """
    rng=random.Random(142857)
    events=[]
    for epoch in range(cycles):
        seq=goals[:]
        rng.shuffle(seq)
        # Exactly the same mix in every period, but request category order is
        # independently shuffled so tight FIFO budgets cannot favor a class.
        cases=list(range(10))
        rng.shuffle(cases)
        for j,g in enumerate(seq):
            t=epoch*len(seq)+j
            target=[i for i in range(fw.n) if g>>i&1]
            # Outside facts are arbitrary and nonnegative, not a source of
            # truth leakage. Ensure the claimed boundary pattern occurs too.
            codes=[rng.randrange(3) if not g>>i&1 else 0 for i in range(fw.n)]
            avail=fw.full
            case=cases[j]
            category="eligible"
            if case in (2,6,8):
                category="unsafe_visible"
                i=target[rng.randrange(len(target))]
                codes[i]=rng.randrange(1,3)
            elif case in (3,7):
                category="withdrawn"
                i=target[rng.randrange(len(target))]
                avail ^= 1<<i
                if case==7:
                    # Actually unsafe, but all evidence of it is withdrawn.
                    codes[i]=1
            elif case==9:
                category="missing"
                i=target[rng.randrange(len(target))]
                avail ^= 1<<i
                k=next(h for h in target if h!=i)
                # Unsafe can still be conclusively known despite missing item.
                codes[k]=2
            elif case==0:
                category="eligible_clean_boundary"
                codes=[int(not(g>>i&1)) for i in range(fw.n)]
            wid=fw.worlds.index(tuple(codes))
            ref=fw.oracle(g, avail, wid)
            truth=all(codes[i]==0 for i in target)
            assert ref!="PASS" or truth
            events.append((epoch,g,avail,wid,ref,truth,category))
    return events


def independent_reviews(cycles,arrival_rate,capacity,delay=1,due=3):
    """Exogenous prior-review duties, identical across every architecture.

    The simulated review requires a separate readiness event; no current
    PASS can discharge or delete it. EDF is used once evidence is ready.
    Every open item is explicitly retained through the horizon.
    """
    arrivals=[(t,j) for t in range(cycles) for j in range(arrival_rate+(t%4==0))]
    pending=deque();arr_i=0;closed=set();overdue=set();work=[];peaks=0
    for t in range(cycles):
        while arr_i<len(arrivals) and arrivals[arr_i][0]==t:
            pending.append(arrivals[arr_i]);arr_i+=1
        slots=0
        while pending and slots<capacity and pending[0][0]+delay<=t:
            item=pending.popleft()
            assert item not in closed and item[0]+delay<=t
            if t>item[0]+due:
                overdue.add(item)
            closed.add(item);slots+=1
        for item in pending:
            if t>item[0]+due:
                overdue.add(item)
        peaks=max(peaks,len(pending));work.append(slots)
        assert len(closed)+len(pending)==arr_i
    # The horizon ending before a due date does not count as discharge or
    # overdue. Preserve all those obligations in open-at-horizon.
    return work,{"arrival_count":len(arrivals),"reviewed":len(closed),
                 "pending":len(pending),"overdue":len(overdue),"max_pending":peaks,
                 "readiness_delay_cycles":delay,"due_cycles":due,
                 "review_slots_per_cycle":capacity,"unsupported_discharge":0,
                 "contract_met_within_horizon":not overdue}


def mixed_comparison():
    fw=FiniteWorlds(5)
    goals=subsets(fw.n,3)
    singles=tuple(1<<i for i in range(fw.n))
    static,stat=optimal_small_catalog(fw,goals,3)
    events=mixed_workload(fw,goals)
    cycles=1+events[-1][0]
    # Full-data, independent evaluators and adaptive belief-state verifiers
    # must agree before comparing resource utilization.
    @lru_cache(None)
    def plan(g,avail,views):
        return fw.exact_plan(g,avail,views)

    tests=Counter()
    # Every underlying world and all withdrawals (including those of all
    # relevant sources) tested against independent complete-world truth.
    for g in goals:
        for avail in range(1<<fw.n):
            for wid,w in enumerate(fw.worlds):
                want=fw.oracle(g, avail, wid)
                got,_=fw.direct_plan(g, avail, wid)
                assert want==got
                tests["goal_view_complete_world_checks"]+=1
            # Every world on two representative scopes, full and one target
            # withdrawn. Exact minimax adaptive static policy is independently
            # evaluated, including cases with unsafe hidden truth.
            if avail in (fw.full,fw.full^(g&-g)):
                worst,execute=plan(g,avail,tuple(sorted(singles+static)))
                max_actual=0
                for wid in range(len(fw.worlds)):
                    expect=fw.oracle(g,avail,wid)
                    actual,path=execute(wid)
                    assert expect==actual and len(path)<=worst
                    max_actual=max(max_actual,len(path))
                    tests["fixed_minimax_complete_world_checks"]+=1
                assert max_actual==worst

    refs=Counter(e[4] for e in events)
    truth_counts=Counter(e[5] for e in events)
    mix=Counter(e[6] for e in events)
    reviews={}
    for cap in (0,1,2,4):
        _,reviews[str(cap)]=independent_reviews(cycles,1,cap)

    # All methods use same current qualification cost and same business
    # execution charge; qualification and review spend are real modeled work.
    # Schedulers see only current observations, preserve requests in FIFO
    # order, and never choose the best job by its hidden true value.
    #
    # A cache can reuse a parameterized VIEW, not a value from another event.
    # Static views and initial K dynamic entries are prepaid for comparison
    # (favorable to those arms). Generic equal-capability arm independently
    # searches all admissible views to establish the same finite verdict.
    def simulate(method,budget,formation,select_overhead,reserve,setup):
        work,review=independent_reviews(cycles,1,reserve)
        review_cost=2
        total=Counter();available=0;last=-1;cache=list(static)
        k=len(static);view_counts=Counter()
        for ep,g,avail,wid,ref,truth,category in events:
            if ep!=last:
                if last!=-1:
                    assert available>=0
                    total["unused_work"]+=available
                available=budget
                last=ep
                planned=work[ep]*review_cost
                assert planned<=available
                available-=planned;total["review_work"]+=planned
                if ep==0 and method in ("goal_integrated","generic_equal"):
                    if setup>available:
                        raise ValueError("setup exceeds first-cycle budget")
                    available-=setup;total["setup_work"]+=setup
            total["requests"]+=1
            total["eligible_reference"]+=int(ref=="PASS")
            total["unsafe_truth"]+=int(not truth)
            # One unit (four quarters) to qualify every current request and
            # its authorization scope, even if decision is later withheld.
            if available<4:
                total["budget_unresolved"]+=1
                total["blocked_eligible"]+=int(ref=="PASS")
                continue
            available-=4;total["qualification_work"]+=4
            fixed_views=tuple(sorted(singles+static))
            if method=="local_exact":
                _,execute=plan(g,avail,singles)
                label,path=execute(wid);costs=[4]*len(path)
            elif method=="optimized_fixed":
                _,execute=plan(g,avail,fixed_views)
                label,path=execute(wid);costs=[4]*len(path)
            elif method=="adaptive_formation_cache":
                # Exact adaptive inference with all currently cached views,
                # plus actual per-view formation and eviction if useful.
                views=tuple(sorted(set(singles+tuple(cache))))
                worst,execute=plan(g,avail,views)
                q=g&avail
                cached=(q in cache or q in singles)
                form_cost=0 if cached else formation
                # q is an authorized goal-dependent view. A miss can install
                # it if the worst-case cost (including formation) is no worse.
                # Zero unnecessary formation if the exact static plan is free.
                choose=q and worst and 4+form_cost<=4*worst and available>=4+form_cost
                if choose:
                    available-=form_cost;total["formation_work"]+=form_cost
                    if q not in singles:
                        if q in cache:cache.remove(q)
                        elif len(cache)==k:cache.pop(0)
                        cache.append(q)
                    label,path=fw.direct_plan(g,avail,wid);costs=[4]*len(path)
                else:
                    label,path=execute(wid);costs=[4]*len(path)
            elif method=="goal_integrated":
                label,path=fw.direct_plan(g,avail,wid)
                costs=[4+select_overhead]*len(path)
            elif method=="generic_equal":
                # An independent unrestricted exact-plan search can choose
                # any legal view. The one-query goal view is a valid optimum.
                # Compare optimal read counts and label with direct rule.
                all_views=tuple(q for q in range(1,1<<fw.n) if q&~avail==0)
                worst,execute=plan(g,avail,all_views)
                label,path=execute(wid)
                # Direct rule can skip a query entirely if no authorized
                # target fact exists. Generic minimax likewise returns zero.
                assert len(path)==worst==int(bool(g&avail))
                costs=[4+select_overhead]*len(path)
            else:raise ValueError(method)
            # All full verdicts are correct BEFORE budget can stop work.
            assert label==ref and all(q&~avail==0 for q,_ in path)
            paid=True
            for q,c in zip(path,costs):
                if available<c:
                    paid=False;break
                available-=c;total["observation_work"]+=c
                total["reads"]+=1;view_counts[q]+=1
            if not paid:
                total["budget_unresolved"]+=1
                total["blocked_eligible"]+=int(ref=="PASS")
                continue
            total["resolved_"+label]+=1
            total["false_pass"]+=int(label=="PASS" and not truth)
            total["reference_mismatches"]+=int(label!=ref)
            # PASS alone cannot spend execution capacity if no capacity
            # remains. No completed transaction is inferred from PASS alone.
            if label=="PASS":
                if available>=4:
                    available-=4;total["execution_work"]+=4
                    total["completed"]+=1
                else:
                    total["blocked_eligible"]+=1
                    total["execution_capacity_missed"]+=1
        total["unused_work"]+=available
        keys=("requests","eligible_reference","unsafe_truth","resolved_PASS",
              "resolved_FAIL","resolved_HOLD","false_pass","reference_mismatches",
              "budget_unresolved","blocked_eligible","completed","execution_capacity_missed",
              "qualification_work","observation_work","execution_work","formation_work",
              "setup_work","review_work","unused_work","reads")
        for field in keys:total[field]+=0
        assert sum(total["resolved_"+s] for s in ("PASS","FAIL","HOLD"))+total["budget_unresolved"]==len(events)
        assert total["completed"]+total["blocked_eligible"]==total["eligible_reference"]
        assert not total["false_pass"] and not total["reference_mismatches"]
        assert total["review_work"]==review["reviewed"]*review_cost
        assert sum(total[k] for k in ("qualification_work","observation_work","execution_work",
                                     "formation_work","setup_work","review_work","unused_work"))==budget*cycles
        return dict(total),review

    methods=("local_exact","optimized_fixed","adaptive_formation_cache","goal_integrated","generic_equal")
    scenarios=[]
    # Public sweep, not victory probability.  Same numerical work contract
    # across arms; cheap formation and expensive selection are countercases.
    # Include shortage of mandatory review slots, separately marked.
    for budget in (96,116,136,176):
        for formation,overhead,setup in ((0,1,12),(4,1,12),(8,1,12),(4,0,0),(4,8,12)):
            row={}
            for method in methods:
                stats,review=simulate(method,budget,formation,overhead,2,setup)
                row[method]=stats
            assert row["goal_integrated"]==row["generic_equal"]
            scenarios.append({"budget_quarters_per_cycle":budget,"formation_quarters":formation,
                              "goal_select_overhead_quarters":overhead,"setup_quarters":setup,
                              "review_workflow":review,"methods":row})
    # Actual adverse-policy checks: revoked evidence, stale cache, and
    # "guess PASS" given entirely absent evidence. Their defects are explicit
    # synthetic counterfactuals, not claimed characteristics of rivals.
    mutants=Counter()
    for _,g,avail,wid,ref,truth,_ in events:
        if ref!="PASS":
            mutants["always_pass_rejected"]+=1
        if g&~avail and fw.direct_plan(g,fw.full,wid)[0]=="PASS" and ref=="HOLD":
            mutants["revoked_evidence_reuse_rejected"]+=1
    # The schema of the first request is known; previous report values must
    # not be substituted for the fresh request. Count false reliance.
    for prev,cur in zip(events,events[1:]):
        if prev[4]=="PASS" and cur[4]!="PASS":
            mutants["prior_pass_reuse_rejected"]+=1
    assert all(mutants[k]>0 for k in ("always_pass_rejected","revoked_evidence_reuse_rejected","prior_pass_reuse_rejected"))
    for g in goals:
        q=g&-g
        assert fw.certify_report_set(g,fw.full,((q,0),(q,1)))=="INCONSISTENT"
        assert fw.certify_report_set(g,fw.full^q,((q,0),))=="UNAUTHORIZED"
        mutants["contradictory_fibers_inconsistent"]+=1
        mutants["unauthorized_report_scope_rejected"]+=1
    comparisons=Counter()
    for case in scenarios:
        arms=case["methods"]
        ours=arms["goal_integrated"]
        peers=[arms[k] for k in ("local_exact","optimized_fixed","adaptive_formation_cache")]
        best=max(x["completed"] for x in peers)
        best_resolved=max(x["requests"]-x["budget_unresolved"] for x in peers)
        ours_resolved=ours["requests"]-ours["budget_unresolved"]
        comparisons["eligible_completed_strictly_above_all_implemented_non_equivalent_arms"
                    if ours["completed"]>best else
                    "eligible_completed_ties_best_implemented_arm" if ours["completed"]==best else
                    "eligible_completed_below_best_implemented_arm"]+=1
        comparisons["resolved_strictly_above_all_implemented_non_equivalent_arms"
                    if ours_resolved>best_resolved else
                    "resolved_ties_best_implemented_arm" if ours_resolved==best_resolved else
                    "resolved_below_best_implemented_arm"]+=1
    return {"contract":{"n_facts":fw.n,"domain":[0,1,2],"goal_size":3,"goals_per_cycle":len(goals),
                        "cycles":cycles,"seed":142857,
                        "order":"each cycle has all ten goals and balanced case types independently shuffled",
                        "observation":"exact unweighted subset sum; subset must be contained in current authorized sources",
                        "common_qualification_quarters":4,"execution_quarters_per_eligible_completion":4,
                        "review_cost_quarters_per_supported_discharge":2,
                        "prior_review_arrivals":"1 each cycle plus one extra every fourth cycle; ready after 1 cycle, due after 3",
                        "scheduling":"FIFO; no truth lookahead; check budget at each read; completion cost separate",
                        "cache_semantics":"views only, never old values; LRU; equal K=3 preload",
                        "fixed_selection":"optimal clean-boundary catalog of size K over all non-singleton masks; not selected on mixed trace"},
            "optimized_catalog":stat,"reference_verdicts":dict(refs),
            "latent_unsafe":truth_counts[False],"latent_safe":truth_counts[True],
            "categories":dict(mix),"independent_exact_checks":dict(tests),
            "review_reserve_sensitivity":reviews,"scenarios":scenarios,
            "scenario_comparison_counts":dict(comparisons),"negative_controls":dict(mutants)}


def goal_horizon():
    """Reproduce the PRIOR abstract clean-boundary 220,000-request example.

    This is an ANALYTIC throughput stress comparison under declared
    hypothetical cost/observation capabilities, not the mixed trace and not
    a measurement of any deployed technology.  The arbitrary catalogue
    bound assumes even an ideal oracle can never solve unmatched goals in
    one read at the specified boundary world.
    """
    n=12;K=20;T=1000
    goals,ports=optimize_portfolios(n=n,caps=(K,))
    p=ports[0];M=len(goals)
    scale=4;budget=780*scale;review=10*scale;available=budget-review
    vectors={
        "individual_exact":[20]*M,
        "optimized_fixed_exact":[(2+r)*scale for r in p["per_goal_reads"]],
        "arbitrary_fixed_catalog_upper_bound":[3*scale]*K+[4*scale]*(M-K),
        "adaptive_instance_formation_upper_bound":[3*scale]*K+[4*scale]*(M-K),
        "goal_integrated":[13]*M,
        "generic_equal":[13]*M}
    results={}
    for name,values in vectors.items():
        setup=160 if name in ("goal_integrated","generic_equal") else 0
        costs=sorted(values)
        # Clairvoyant optimum: all equal-value jobs; smallest certificate
        # cost first. For the two upper bounds, cost vector is an optimistic
        # relaxation of the corresponding architecture, not an execution.
        count=0;backlog=0
        for t in range(T):
            avail=available-(setup if t==0 else 0)
            rem=avail;done=0
            for c in costs:
                if c>rem:break
                rem-=c;done+=1
            count+=done;backlog=max(0,backlog+sum(values)-avail)
        results[name]={"on_time_or_bound":count,"missed_or_lower_bound":M*T-count,
                       "work_backlog_or_lower_bound_quarters":backlog,
                       "required_per_cycle_or_lower_bound_quarters":sum(values),
                       "optimistic_upper_bound":name.endswith("_upper_bound")}
    assert results["goal_integrated"]==results["generic_equal"]
    assert results["goal_integrated"]["on_time_or_bound"]>results["arbitrary_fixed_catalog_upper_bound"]["on_time_or_bound"]
    return {"contract":{"n_facts":n,"goal_size":3,"distinct_goals":M,"cycles":T,"catalog_k":K,
                        "requests":M*T,"all_requests_latently_eligible":True,
                        "world":"0 inside goal and 1 elsewhere; legal alternatives each coordinate in [0,2]",
                        "observation_cost_quarters":scale,"qualification_and_execution_quarters":8,
                        "budget_per_cycle_quarters":budget,"review_allocation_per_cycle_quarters":review,
                        "goal_view_overhead_quarters":1,"goal_setup_quarters":160,
                        "instance_formation_quarters":4,
                        "review_note":"fixed external reserve only; independent review event simulation is separate",
                        "scheduler":"optimistic smallest exact/relaxed certificate cost first"},
            "fixed_catalog":{"selected_masks":p["selected_masks"],"reads_histogram":p["cost_histogram"],
                               "actual_total_reads":p["total_reads"],"arbitrary_catalog_read_floor":p["unrestricted_static_lower"]},
            "methods":results}


def objective_displacement():
    """Exhaustive finite allocation and absorbing-state refresh counterexample."""
    checks=0;cases={}
    for budget in range(1,55):
        for mandatory in range(1,budget+1):
            alloc=[(r+a,r,a) for r in range(budget//mandatory+1)
                   for a in range(budget-mandatory*r+1)]
            top=max(x[0] for x in alloc)
            opts=[r for o,r,a in alloc if o==top]
            # Optional activity available in abundance, equivalent count
            # metric values every optional and every eligible release at 1.
            if mandatory>1:assert max(opts)==0
            else:assert max(opts)>0 # equal cost is a tie, not strict starvation
            checks+=1
            if budget==24 and mandatory in (1,2,3,4):
                cases[str(mandatory)]={"budget":budget,"count_max":top,
                                        "release_min_over_count_optima":min(opts),
                                        "release_max_over_count_optima":max(opts),
                                        "goal_priority_releases":budget//mandatory}
    refresh=[];refresh_checks=0
    # Identical work capacities, valid releases, and separately protected
    # prior-review units. Discretionary history is not a mandatory re-review.
    for cap in range(1,51):
      for cost in range(1,11):
       for arrivals in (1,4,12,30):
        stock=0;stop=None
        for epoch in range(cap+2):
            effort=min(cap,stock)
            flow=min(arrivals,(cap-effort)//cost)
            if flow==0:
                stop=epoch+1
                # The same state produces the same zero-flow next period.
                assert min(arrivals,(cap-min(cap,stock))//cost)==0
                break
            stock+=flow
            assert 0<=stock<=cap
        assert stop is not None;refresh_checks+=1
    for cost in (3,4,5):
        cap=770;arrivals=220;stock=0
        series=[]
        for t in range(1,41):
            effort=min(cap,stock)
            flow=min(arrivals,(cap-effort)//cost)
            stock+=flow
            series.append({"cycle":t,"optional_refresh_work":effort,"released":flow,
                           "archived_artifacts":stock,
                           "goal_priority_released":min(arrivals,cap//cost),
                           "mandatory_review_reserved":10})
        first=next(i["cycle"] for i in series if i["released"]==0)
        assert all(i["released"]==0 for i in series[first-1:])
        refresh.append({"common_work_budget_after_mandatory_reserve":cap,"work_per_release":cost,
                        "arrivals_each_cycle":arrivals,"first_absorbing_zero_cycle":first,
                        "trace":series})
    return {"surrogate_allocations_checked":checks,"surrogate_examples":cases,
            "refresh_parameter_cases_checked":refresh_checks,"refresh_examples":refresh,
            "boundary":"Optional artefacts individually cost 1; genuine mandatory work not optional; no expiry/compaction in refresh model. Correctly designed dependency-aware or goal-first other methods avoid this failure."}


def sensitivity_summary():
    # Full grid from the generic work inequality, with both adverse and
    # favorable parameter cases retained. The inputs are not frequencies or
    # plausible empirical cost distributions.
    rows=[];totals=Counter()
    for n in (6,9,12):
      m=math.comb(n,3)
      for k in sorted(set((0,1,m//10,m//2,m))):
       for formation in (0,1,2,4,8):
        for overhead in (0,1,2,4,8):
         for setup in (0,40,160):
          for cycles in (1,10,100):
            floor=cycles*(4*m+(m-k)*min(4,formation))
            integrated=setup+cycles*m*(4+overhead)
            label="strict_below_optimistic_floor" if integrated<floor else "equals_floor" if integrated==floor else "above_floor_no_strict_claim"
            totals[label]+=1
            rows.append((n,k,formation,overhead,setup,cycles,label))
    # Do not portray above-floor case as baseline victory: lower bounds are
    # not necessarily attainable. Equal-capability general method ties.
    distributions=[]
    m=220;k=20
    for name,weights in (("uniform",[1]*m),("hot_20",[100]*20+[1]*(m-20)),
                         ("single_goal",[10000]+[0]*(m-1)),("only_20_goals",[1]*20+[0]*(m-20))):
        count=sum(weights);matches=sum(sorted(weights,reverse=True)[:k])
        distributions.append({"distribution":name,"requests":count,"max_one_read":matches,
                              "arbitrary_catalog_read_floor":2*count-matches,
                              "goal_view_reads":count})
    return {"grid":{"n_facts":[6,9,12],"goal_size":3,"K":"0, 1, m//10, m//2, m",
                    "formation_quarters":[0,1,2,4,8],"selection_overhead_quarters":[0,1,2,4,8],
                    "setup_quarters":[0,40,160],"cycles":[1,10,100],"count":len(rows)},
            "counts":dict(totals),"goal_concentration":distributions}


def run():
    result={"schema":"public-finite-interface-liveness-v1",
            "finite_observation_checks":finite_checks()}
    result["cache_dp_checks"],result["cache_examples"]=memo_exact_cache()
    result["clean_boundary_capacity"]=goal_horizon()
    result["mixed"]=mixed_comparison()
    result["objective_displacement"]=objective_displacement()
    result["sensitivity"]=sensitivity_summary()
    return result


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    group=parser.add_mutually_exclusive_group()
    group.add_argument("--verify",action="store_true",help="Recompute every result and check the reviewed JSON")
    group.add_argument("--write",action="store_true",help="Regenerate the JSON locally")
    a=parser.parse_args()
    path=Path(__file__).with_name("liveness_results.json")
    result=run()
    serialized=json.dumps(result,sort_keys=True,indent=2)+"\n"
    if a.write:
        path.write_text(serialized,encoding="utf-8")
        print("Wrote",path.name)
    elif a.verify:
        assert path.exists(),"Missing reviewed public result file"
        assert path.read_text(encoding="utf-8")==serialized,"Public result drift"
        print("PASS: independently recomputed all public liveness results")
    else:
        print(serialized,end="")


if __name__=="__main__":
    main()
