import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58901: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58901

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [2, 4]⟩, ⟨GateOp.or, [4, 5]⟩, ⟨GateOp.and, [0, 7]⟩, ⟨GateOp.or, [0, 7]⟩, ⟨GateOp.or, [1, 5]⟩, ⟨GateOp.or, [2, 9]⟩, ⟨GateOp.or, [3, 10]⟩, ⟨GateOp.and, [11, 12]⟩, ⟨GateOp.or, [1, 13]⟩, ⟨GateOp.and, [1, 13]⟩, ⟨GateOp.or, [4, 14]⟩, ⟨GateOp.not, [16]⟩, ⟨GateOp.or, [15, 17]⟩, ⟨GateOp.or, [8, 18]⟩, ⟨GateOp.or, [6, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58901

theorem PEqualNP.Outside.L_meta_58901 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2182455 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58901.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
