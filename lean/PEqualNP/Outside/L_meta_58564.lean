import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58564: a circuit of 13 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58564

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [4, 5]⟩, ⟨GateOp.and, [1, 6]⟩, ⟨GateOp.or, [0, 7]⟩, ⟨GateOp.or, [1, 8]⟩, ⟨GateOp.or, [2, 8]⟩, ⟨GateOp.or, [6, 9]⟩, ⟨GateOp.and, [10, 11]⟩, ⟨GateOp.not, [3]⟩, ⟨GateOp.and, [12, 13]⟩, ⟨GateOp.or, [10, 11]⟩, ⟨GateOp.not, [15]⟩, ⟨GateOp.or, [14, 16]⟩, ⟨GateOp.or, [7, 17]⟩], 18⟩

end PEqualNP.Outside.L_meta_58564

theorem PEqualNP.Outside.L_meta_58564 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 14 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2297143 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58564.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
