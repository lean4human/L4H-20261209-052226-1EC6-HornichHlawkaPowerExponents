import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

universe u

def hornichHlawkaPowerExponents : Set ℝ :=
  {α | α ∈ Set.Ioo (1 : ℝ) 2 ∧
    ∀ (𝕜 : Type) [RCLike 𝕜] (E : Type u) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
      (x y z : E),
      ‖x + y‖ ^ α + ‖y + z‖ ^ α + ‖z + x‖ ^ α ≤
        ‖x‖ ^ α + ‖y‖ ^ α + ‖z‖ ^ α + ‖x + y + z‖ ^ α}

def wishpool_target_prop : Prop :=
  hornichHlawkaPowerExponents.{u} = ∅
