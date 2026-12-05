import LeanVerify.Invariants
namespace LeanVerify
theorem agroprocess_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : agroprocess_aiExecute st n c sig = none := by
  simp [agroprocess_aiExecute, hP]

theorem agroprocess_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    agroprocess_aiExecute st n c false = none := by
  simp [agroprocess_aiExecute]

theorem agroprocess_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : agroprocess_aiExecute st n c sig = none := by
  unfold agroprocess_aiExecute
  rw [hSeen]
  simp
end LeanVerify
