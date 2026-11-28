import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58884: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58884

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [4, 5]⟩, ⟨GateOp.or, [1, 6]⟩, ⟨GateOp.or, [2, 7]⟩, ⟨GateOp.or, [3, 6]⟩, ⟨GateOp.and, [8, 9]⟩, ⟨GateOp.or, [0, 10]⟩, ⟨GateOp.and, [1, 5]⟩, ⟨GateOp.and, [2, 4]⟩, ⟨GateOp.or, [0, 13]⟩, ⟨GateOp.and, [7, 14]⟩, ⟨GateOp.or, [13, 15]⟩, ⟨GateOp.or, [11, 14]⟩, ⟨GateOp.not, [17]⟩, ⟨GateOp.or, [12, 18]⟩, ⟨GateOp.or, [16, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58884

theorem PEqualNP.Outside.L_meta_58884 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2181554 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58884.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
