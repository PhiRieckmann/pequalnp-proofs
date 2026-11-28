import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58912: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58912

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [0, 2]⟩, ⟨GateOp.or, [1, 6]⟩, ⟨GateOp.or, [5, 7]⟩, ⟨GateOp.and, [2, 8]⟩, ⟨GateOp.or, [4, 8]⟩, ⟨GateOp.and, [2, 10]⟩, ⟨GateOp.or, [3, 7]⟩, ⟨GateOp.and, [0, 12]⟩, ⟨GateOp.and, [3, 10]⟩, ⟨GateOp.or, [11, 12]⟩, ⟨GateOp.or, [0, 15]⟩, ⟨GateOp.or, [9, 14]⟩, ⟨GateOp.or, [13, 17]⟩, ⟨GateOp.not, [18]⟩, ⟨GateOp.and, [16, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58912

theorem PEqualNP.Outside.L_meta_58912 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2198705 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58912.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
