import LeanVerify.Invariants
namespace LeanVerify
theorem guglielmo_marconi_ai_curve_price_nonzero (supply : Nat) :
    guglielmo_marconi_aiCurvePrice supply > 0 := by
  unfold guglielmo_marconi_aiCurvePrice guglielmo_marconi_aiInitialPrice
  omega

theorem guglielmo_marconi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : guglielmo_marconi_aiDisburse st caller amt = none := by
  simp [guglielmo_marconi_aiDisburse, hAuth]

theorem guglielmo_marconi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : guglielmo_marconi_aiDisburse st caller amt = none := by
  unfold guglielmo_marconi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
