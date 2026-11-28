import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-58925: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_58925

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.and, [0, 2]⟩, ⟨GateOp.or, [3, 6]⟩, ⟨GateOp.or, [1, 7]⟩, ⟨GateOp.or, [4, 7]⟩, ⟨GateOp.or, [5, 9]⟩, ⟨GateOp.and, [1, 10]⟩, ⟨GateOp.or, [2, 11]⟩, ⟨GateOp.or, [4, 5]⟩, ⟨GateOp.and, [12, 13]⟩, ⟨GateOp.or, [0, 14]⟩, ⟨GateOp.and, [10, 15]⟩, ⟨GateOp.or, [12, 13]⟩, ⟨GateOp.not, [17]⟩, ⟨GateOp.and, [8, 18]⟩, ⟨GateOp.or, [16, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_58925

theorem PEqualNP.Outside.L_meta_58925 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (2297022 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_58925.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
