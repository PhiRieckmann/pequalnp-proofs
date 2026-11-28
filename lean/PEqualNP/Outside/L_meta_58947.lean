import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58947: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58947

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [1, 3]⟩, ⟨GateOp.not, [6]⟩, ⟨GateOp.or, [2, 7]⟩, ⟨GateOp.or, [1, 8]⟩, ⟨GateOp.or, [2, 6]⟩, ⟨GateOp.and, [3, 9]⟩, ⟨GateOp.and, [6, 8]⟩, ⟨GateOp.or, [0, 12]⟩, ⟨GateOp.and, [5, 10]⟩, ⟨GateOp.or, [10, 13]⟩, ⟨GateOp.or, [11, 13]⟩, ⟨GateOp.and, [10, 16]⟩, ⟨GateOp.or, [14, 17]⟩, ⟨GateOp.not, [18]⟩, ⟨GateOp.and, [15, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58947

theorem PEqualNP.Outside.L_meta_58947 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (6374577 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58947.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
