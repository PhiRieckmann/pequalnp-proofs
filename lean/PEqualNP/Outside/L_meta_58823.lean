import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58823: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58823

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [0, 4]⟩, ⟨GateOp.or, [1, 5]⟩, ⟨GateOp.and, [2, 3]⟩, ⟨GateOp.or, [2, 3]⟩, ⟨GateOp.or, [4, 8]⟩, ⟨GateOp.or, [5, 9]⟩, ⟨GateOp.not, [11]⟩, ⟨GateOp.or, [10, 12]⟩, ⟨GateOp.not, [7]⟩, ⟨GateOp.or, [11, 14]⟩, ⟨GateOp.and, [13, 15]⟩, ⟨GateOp.not, [16]⟩, ⟨GateOp.and, [6, 17]⟩, ⟨GateOp.and, [14, 17]⟩, ⟨GateOp.or, [18, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58823

theorem PEqualNP.Outside.L_meta_58823 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2114606 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58823.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
