import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58940: a circuit of 14 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58940

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [1, 2]⟩, ⟨GateOp.or, [0, 6]⟩, ⟨GateOp.or, [1, 2]⟩, ⟨GateOp.and, [0, 8]⟩, ⟨GateOp.or, [4, 7]⟩, ⟨GateOp.or, [4, 6]⟩, ⟨GateOp.not, [3]⟩, ⟨GateOp.or, [9, 11]⟩, ⟨GateOp.and, [8, 12]⟩, ⟨GateOp.or, [10, 11]⟩, ⟨GateOp.and, [12, 13]⟩, ⟨GateOp.not, [16]⟩, ⟨GateOp.or, [14, 15]⟩, ⟨GateOp.and, [17, 18]⟩], 19⟩

end PEqualNP.Outside.L_meta_58940

theorem PEqualNP.Outside.L_meta_58940 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (4343977 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58940.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
