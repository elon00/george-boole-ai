import LeanVerify.Invariants
namespace LeanVerify
theorem george_boole_ai_curve_price_nonzero (supply : Nat) :
    george_boole_aiCurvePrice supply > 0 := by
  unfold george_boole_aiCurvePrice george_boole_aiInitialPrice
  omega

theorem george_boole_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : george_boole_aiDisburse st caller amt = none := by
  simp [george_boole_aiDisburse, hAuth]

theorem george_boole_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : george_boole_aiDisburse st caller amt = none := by
  unfold george_boole_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
