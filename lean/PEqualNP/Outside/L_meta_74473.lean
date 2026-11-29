import PEqualNP.Defs

-- L-meta-74473: a monotone circuit of 12 gates found by exact SAT synthesis (CaDiCaL) on the 25 inputs
-- with one row and one column on; Represents and ReadsBack are checked by decide.

namespace PEqualNP.Outside.L_meta_74473_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [5, 6]⟩, ⟨GateOp.and, [0, 10]⟩, ⟨GateOp.or, [7, 10]⟩, ⟨GateOp.and, [1, 12]⟩, ⟨GateOp.or, [11, 13]⟩, ⟨GateOp.or, [5, 8]⟩, ⟨GateOp.and, [2, 15]⟩, ⟨GateOp.or, [14, 16]⟩, ⟨GateOp.or, [5, 9]⟩, ⟨GateOp.and, [3, 18]⟩, ⟨GateOp.or, [17, 19]⟩, ⟨GateOp.or, [20, 4]⟩], 21⟩

end PEqualNP.Outside.L_meta_74473_aux

theorem PEqualNP.Outside.L_meta_74473 :
    ∃ C : PEqualNP.CircuitLowerBounds.Circuit,
      PEqualNP.MetaComplexity.Monotone2 C ∧
      PEqualNP.MetaComplexity.NestedCover.ReadsBack 10 C ∧
      C.size ≤ 12 ∧
      PEqualNP.Represents.Represents (fun (i : Fin 5) (j : Fin 5) => Nat.testBit 33072355 (5 * i.val + j.val)) C := by
  refine ⟨PEqualNP.Outside.L_meta_74473_aux.circ, ?_, by decide, by decide, by decide⟩
  intro g hg
  simp only [PEqualNP.Outside.L_meta_74473_aux.circ, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
