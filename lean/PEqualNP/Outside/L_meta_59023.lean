import PEqualNP.Defs
import PEqualNP.Library.Helpers.Replay
import PEqualNP.Library.Helpers.ReplayCol

-- L-meta-59023: a circuit of 15 gates found by exact SAT synthesis (CaDiCaL), checked on every input
-- by one kernel evaluation over the truth-table columns (PEqualNP.Library.Helpers.ReplayCol).

namespace PEqualNP.Outside.L_meta_59023

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [0, 5]⟩, ⟨GateOp.or, [3, 4]⟩, ⟨GateOp.and, [3, 4]⟩, ⟨GateOp.or, [6, 8]⟩, ⟨GateOp.or, [1, 9]⟩, ⟨GateOp.and, [1, 9]⟩, ⟨GateOp.not, [10]⟩, ⟨GateOp.and, [7, 12]⟩, ⟨GateOp.or, [0, 13]⟩, ⟨GateOp.or, [5, 7]⟩, ⟨GateOp.and, [1, 15]⟩, ⟨GateOp.or, [12, 16]⟩, ⟨GateOp.and, [14, 15]⟩, ⟨GateOp.or, [11, 17]⟩, ⟨GateOp.or, [18, 19]⟩], 20⟩

end PEqualNP.Outside.L_meta_59023

theorem PEqualNP.Outside.L_meta_59023 : ∃ C : PEqualNP.CircuitLowerBounds.Circuit, PEqualNP.MetaComplexity.FanInTwo C ∧ C.size ≤ 15 ∧ ∀ i j : Fin 6, C.eval (List.ofFn fun k : Fin 6 => decide (k = i ∨ k = j)) = (270650938 : ℕ).testBit (6 * min i.val j.val + max i.val j.val) :=
  ⟨PEqualNP.Outside.L_meta_59023.circ, PEqualNP.Library.Helpers.Replay.fanInTwoB_sound (by decide +kernel), by decide +kernel, by decide +kernel⟩
