import PEqualNP.Defs

-- L-meta-71818: a monotone circuit of 13 gates found by exact SAT synthesis (CaDiCaL) on the 25 inputs
-- with one row and one column on; Represents and ReadsBack are checked by decide.

namespace PEqualNP.Outside.L_meta_71818_aux

open PEqualNP.CircuitLowerBounds

def circ : Circuit := ⟨[⟨GateOp.or, [6, 7]⟩, ⟨GateOp.or, [5, 9]⟩, ⟨GateOp.and, [0, 10]⟩, ⟨GateOp.or, [1, 2]⟩, ⟨GateOp.or, [5, 8]⟩, ⟨GateOp.or, [14, 10]⟩, ⟨GateOp.and, [13, 15]⟩, ⟨GateOp.and, [3, 11]⟩, ⟨GateOp.or, [6, 11]⟩, ⟨GateOp.and, [4, 18]⟩, ⟨GateOp.or, [12, 16]⟩, ⟨GateOp.or, [20, 17]⟩, ⟨GateOp.or, [21, 19]⟩], 22⟩

end PEqualNP.Outside.L_meta_71818_aux

theorem PEqualNP.Outside.L_meta_71818 :
    ∃ C : PEqualNP.CircuitLowerBounds.Circuit,
      PEqualNP.MetaComplexity.FanInTwo C ∧
      PEqualNP.MetaComplexity.NestedCover.ReadsBack 10 C ∧
      C.size ≤ 14 ∧
      PEqualNP.Represents.Represents (fun (i : Fin 5) (j : Fin 5) => Nat.testBit 20495846 (5 * i.val + j.val)) C := by
  refine ⟨PEqualNP.Outside.L_meta_71818_aux.circ, ?_, by decide, by decide, by decide⟩
  intro g hg
  simp only [PEqualNP.Outside.L_meta_71818_aux.circ, List.mem_cons, List.not_mem_nil, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> simp
