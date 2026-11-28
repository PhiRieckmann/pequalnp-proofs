import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-59015: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_59015

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [0, 1]⟩, ⟨GateOp.and, [3, 4]⟩, ⟨GateOp.or, [5, 6]⟩, ⟨GateOp.and, [0, 8]⟩, ⟨GateOp.and, [1, 8]⟩, ⟨GateOp.not, [2]⟩, ⟨GateOp.and, [1, 11]⟩, ⟨GateOp.or, [7, 12]⟩, ⟨GateOp.or, [5, 13]⟩, ⟨GateOp.not, [14]⟩, ⟨GateOp.not, [0]⟩, ⟨GateOp.or, [3, 16]⟩, ⟨GateOp.and, [15, 17]⟩, ⟨GateOp.or, [10, 18]⟩, ⟨GateOp.or, [9, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_59015

theorem PEqualNP.Outside.L_meta_59015 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (270649642 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_59015.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
