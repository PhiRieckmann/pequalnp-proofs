import PEqualNP.Defs

-- L-meta-76183: a monotone circuit of 20 gates found by exact SAT synthesis (CaDiCaL) on the 36 inputs
-- with one row and one column on; Represents and ReadsBack are checked by decide.

namespace PEqualNP.Outside.L_meta_76183_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [7, 9]⟩, ⟨GateOp.or, [6, 8]⟩, ⟨GateOp.or, [6, 12]⟩, ⟨GateOp.or, [8, 11]⟩, ⟨GateOp.or, [15, 12]⟩, ⟨GateOp.and, [0, 16]⟩, ⟨GateOp.or, [10, 13]⟩, ⟨GateOp.and, [1, 18]⟩, ⟨GateOp.or, [11, 13]⟩, ⟨GateOp.and, [2, 20]⟩, ⟨GateOp.and, [3, 9]⟩, ⟨GateOp.or, [11, 14]⟩, ⟨GateOp.and, [4, 23]⟩, ⟨GateOp.or, [10, 14]⟩, ⟨GateOp.and, [5, 25]⟩, ⟨GateOp.or, [17, 19]⟩, ⟨GateOp.or, [27, 21]⟩, ⟨GateOp.or, [28, 22]⟩, ⟨GateOp.or, [29, 24]⟩, ⟨GateOp.or, [30, 26]⟩], 31⟩

end PEqualNP.Outside.L_meta_76183_aux

theorem PEqualNP.Outside.L_meta_76183 :
    ∃ C : PEqualNP.CircuitLowerBounds.Circuit,
      PEqualNP.MetaComplexity.Monotone2 C ∧
      PEqualNP.MetaComplexity.NestedCover.ReadsBack 12 C ∧
      C.size ≤ 22 ∧
      PEqualNP.Represents.Represents (fun (i : Fin 6) (j : Fin 6) => Nat.testBit 29714699630 (6 * i.val + j.val)) C := by
  refine ⟨PEqualNP.Outside.L_meta_76183_aux.circ, ?_, by decide, by decide, by decide⟩
  intro g hg
  simp only [PEqualNP.Outside.L_meta_76183_aux.circ, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
