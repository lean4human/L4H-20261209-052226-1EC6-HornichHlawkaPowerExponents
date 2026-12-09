-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

universe u

private theorem midpointPower (α : ℝ) (h₁ : 1 < α) (h₂ : α < 2) :
    3 + (3 : ℝ) ^ α < 3 * (2 : ℝ) ^ α := by
  have hconcave := Real.strictConcaveOn_rpow (p := α - 1)
    (by linarith) (by linarith)
  obtain ⟨_, hstrict⟩ := hconcave
  have hmid := hstrict (x := 1) (y := 3)
    (by norm_num [Set.mem_Ici]) (by norm_num [Set.mem_Ici]) (by norm_num)
    (a := 1 / 2) (b := 1 / 2) (by norm_num) (by norm_num) (by norm_num)
  norm_num [smul_eq_mul, Real.one_rpow, Real.rpow_sub_one] at hmid
  linarith

private theorem hornichHlawkaClassification : wishpool_target_prop.{u} := by
  change hornichHlawkaPowerExponents.{u} = ∅
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro α hα
  rcases hα with ⟨⟨h₁, h₂⟩, h⟩
  -- Lift the real line to the universe of the quantified space.
  let : InnerProductSpace ℝ (ULift.{u} ℝ) :=
    InnerProductSpace.induced (ULift.moduleEquiv (R := ℝ) (M := ℝ))
  have htriple := h ℝ (ULift.{u} ℝ) (ULift.up 1) (ULift.up 1) (ULift.up (-3))
  change ‖(1 : ℝ) + 1‖ ^ α + ‖(1 : ℝ) + -3‖ ^ α + ‖(-3 : ℝ) + 1‖ ^ α ≤
    ‖(1 : ℝ)‖ ^ α + ‖(1 : ℝ)‖ ^ α + ‖(-3 : ℝ)‖ ^ α + ‖(1 : ℝ) + 1 + -3‖ ^ α at htriple
  norm_num [Real.norm_eq_abs] at htriple
  linarith [midpointPower α h₁ h₂]

-- Match the universe inference of the generated challenge declaration.
theorem wishpool_solution : wishpool_target_prop := hornichHlawkaClassification
