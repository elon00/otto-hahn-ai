import LeanVerify.Invariants
namespace LeanVerify
theorem otto_hahn_ai_curve_price_nonzero (supply : Nat) :
    otto_hahn_aiCurvePrice supply > 0 := by
  unfold otto_hahn_aiCurvePrice otto_hahn_aiInitialPrice
  omega

theorem otto_hahn_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : otto_hahn_aiDisburse st caller amt = none := by
  simp [otto_hahn_aiDisburse, hAuth]

theorem otto_hahn_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : otto_hahn_aiDisburse st caller amt = none := by
  unfold otto_hahn_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
