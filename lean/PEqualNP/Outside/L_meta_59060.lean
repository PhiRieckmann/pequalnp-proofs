import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-59060: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_59060

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [0, 1]⟩, ⟨GateOp.or, [2, 5]⟩, ⟨GateOp.or, [3, 7]⟩, ⟨GateOp.or, [5, 7]⟩, ⟨GateOp.and, [0, 9]⟩, ⟨GateOp.and, [2, 5]⟩, ⟨GateOp.or, [6, 11]⟩, ⟨GateOp.and, [9, 10]⟩, ⟨GateOp.or, [1, 13]⟩, ⟨GateOp.or, [0, 14]⟩, ⟨GateOp.or, [7, 15]⟩, ⟨GateOp.and, [8, 15]⟩, ⟨GateOp.or, [12, 17]⟩, ⟨GateOp.not, [16]⟩, ⟨GateOp.or, [18, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_59060

theorem PEqualNP.Outside.L_meta_59060 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (274860846 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_59060.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
