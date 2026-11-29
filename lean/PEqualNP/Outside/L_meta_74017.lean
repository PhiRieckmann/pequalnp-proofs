import PEqualNP.Defs

-- L-meta-74017: a monotone circuit of 16 gates found by exact SAT synthesis (CaDiCaL) on the 25 inputs
-- with one row and one column on; Represents and ReadsBack are checked by decide.

namespace PEqualNP.Outside.L_meta_74017_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [5, 6]⟩, ⟨GateOp.or, [7, 8]⟩, ⟨GateOp.or, [9, 10]⟩, ⟨GateOp.or, [5, 11]⟩, ⟨GateOp.and, [0, 13]⟩, ⟨GateOp.or, [10, 11]⟩, ⟨GateOp.and, [1, 15]⟩, ⟨GateOp.and, [2, 12]⟩, ⟨GateOp.or, [7, 12]⟩, ⟨GateOp.and, [3, 18]⟩, ⟨GateOp.or, [8, 9]⟩, ⟨GateOp.and, [4, 20]⟩, ⟨GateOp.or, [14, 16]⟩, ⟨GateOp.or, [22, 17]⟩, ⟨GateOp.or, [23, 19]⟩, ⟨GateOp.or, [24, 21]⟩], 25⟩

end PEqualNP.Outside.L_meta_74017_aux

theorem PEqualNP.Outside.L_meta_74017 :
    ∃ C : PEqualNP.CircuitLowerBounds.Circuit,
      PEqualNP.MetaComplexity.Monotone2 C ∧
      PEqualNP.MetaComplexity.NestedCover.ReadsBack 10 C ∧
      C.size ≤ 19 ∧
      PEqualNP.Represents.Represents (fun (i : Fin 5) (j : Fin 5) => Nat.testBit 25939437 (5 * i.val + j.val)) C := by
  refine ⟨PEqualNP.Outside.L_meta_74017_aux.circ, ?_, by decide, by decide, by decide⟩
  intro g hg
  simp only [PEqualNP.Outside.L_meta_74017_aux.circ, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
