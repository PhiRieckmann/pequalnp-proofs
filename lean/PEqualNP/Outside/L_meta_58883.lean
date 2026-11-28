import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58883: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58883

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [1, 4]⟩, ⟨GateOp.or, [2, 4]⟩, ⟨GateOp.and, [4, 6]⟩, ⟨GateOp.and, [3, 7]⟩, ⟨GateOp.or, [5, 9]⟩, ⟨GateOp.not, [0]⟩, ⟨GateOp.or, [1, 11]⟩, ⟨GateOp.or, [2, 3]⟩, ⟨GateOp.not, [10]⟩, ⟨GateOp.not, [13]⟩, ⟨GateOp.and, [0, 15]⟩, ⟨GateOp.and, [13, 14]⟩, ⟨GateOp.and, [12, 17]⟩, ⟨GateOp.or, [16, 18]⟩, ⟨GateOp.or, [8, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58883

theorem PEqualNP.Outside.L_meta_58883 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2180915 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58883.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
