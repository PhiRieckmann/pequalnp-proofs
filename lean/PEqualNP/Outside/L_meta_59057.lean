import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-59057: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_59057

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [0, 3]⟩, ⟨GateOp.and, [0, 5]⟩, ⟨GateOp.and, [0, 7]⟩, ⟨GateOp.and, [1, 2]⟩, ⟨GateOp.or, [6, 8]⟩, ⟨GateOp.or, [5, 10]⟩, ⟨GateOp.or, [0, 11]⟩, ⟨GateOp.or, [1, 10]⟩, ⟨GateOp.and, [2, 9]⟩, ⟨GateOp.or, [2, 13]⟩, ⟨GateOp.and, [12, 15]⟩, ⟨GateOp.or, [12, 15]⟩, ⟨GateOp.or, [14, 16]⟩, ⟨GateOp.not, [17]⟩, ⟨GateOp.or, [18, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_59057

theorem PEqualNP.Outside.L_meta_59057 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (274860334 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_59057.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
