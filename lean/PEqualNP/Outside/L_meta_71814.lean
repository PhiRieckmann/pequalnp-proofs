import PEqualNP.Defs

-- L-meta-71814: a monotone circuit of 10 gates found by exact SAT synthesis (CaDiCaL) on the 25 inputs
-- with one row and one column on; Represents and ReadsBack are checked by decide.

namespace PEqualNP.Outside.L_meta_71814_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [0, 4]⟩, ⟨GateOp.and, [6, 10]⟩, ⟨GateOp.not, [9]⟩, ⟨GateOp.or, [1, 2]⟩, ⟨GateOp.or, [5, 13]⟩, ⟨GateOp.and, [12, 14]⟩, ⟨GateOp.or, [3, 4]⟩, ⟨GateOp.and, [9, 16]⟩, ⟨GateOp.or, [15, 17]⟩, ⟨GateOp.or, [11, 18]⟩], 19⟩

end PEqualNP.Outside.L_meta_71814_aux

theorem PEqualNP.Outside.L_meta_71814 :
    ∃ C : PEqualNP.CircuitLowerBounds.Circuit,
      PEqualNP.MetaComplexity.FanInTwo C ∧
      PEqualNP.MetaComplexity.NestedCover.ReadsBack 10 C ∧
      C.size ≤ 11 ∧
      PEqualNP.Represents.Represents (fun (i : Fin 5) (j : Fin 5) => Nat.testBit 20495843 (5 * i.val + j.val)) C := by
  refine ⟨PEqualNP.Outside.L_meta_71814_aux.circ, ?_, by decide, by decide, by decide⟩
  intro g hg
  simp only [PEqualNP.Outside.L_meta_71814_aux.circ, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
