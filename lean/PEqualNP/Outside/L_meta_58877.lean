import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58877: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58877

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [4, 5]⟩, ⟨GateOp.and, [0, 6]⟩, ⟨GateOp.or, [0, 6]⟩, ⟨GateOp.or, [2, 7]⟩, ⟨GateOp.and, [4, 8]⟩, ⟨GateOp.and, [1, 10]⟩, ⟨GateOp.and, [2, 5]⟩, ⟨GateOp.or, [3, 12]⟩, ⟨GateOp.or, [1, 13]⟩, ⟨GateOp.or, [9, 11]⟩, ⟨GateOp.not, [15]⟩, ⟨GateOp.and, [8, 16]⟩, ⟨GateOp.and, [9, 14]⟩, ⟨GateOp.or, [17, 18]⟩, ⟨GateOp.not, [19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58877

theorem PEqualNP.Outside.L_meta_58877 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2180788 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58877.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
