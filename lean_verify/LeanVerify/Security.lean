import LeanVerify.Invariants
namespace LeanVerify
theorem moldova_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : moldova_sovereign_aiExecute st n c sig = none := by
  simp [moldova_sovereign_aiExecute, hP]

theorem moldova_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    moldova_sovereign_aiExecute st n c false = none := by
  simp [moldova_sovereign_aiExecute]

theorem moldova_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : moldova_sovereign_aiExecute st n c sig = none := by
  unfold moldova_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
