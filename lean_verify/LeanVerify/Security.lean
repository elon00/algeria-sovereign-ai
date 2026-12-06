import LeanVerify.Invariants
namespace LeanVerify
theorem algeria_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : algeria_sovereign_aiExecute st n c sig = none := by
  simp [algeria_sovereign_aiExecute, hP]

theorem algeria_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    algeria_sovereign_aiExecute st n c false = none := by
  simp [algeria_sovereign_aiExecute]

theorem algeria_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : algeria_sovereign_aiExecute st n c sig = none := by
  unfold algeria_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
