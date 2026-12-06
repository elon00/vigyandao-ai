import LeanVerify.Invariants
namespace LeanVerify
theorem vigyandao_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vigyandao_aiExecute st n c sig = none := by
  simp [vigyandao_aiExecute, hP]

theorem vigyandao_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vigyandao_aiExecute st n c false = none := by
  simp [vigyandao_aiExecute]

theorem vigyandao_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vigyandao_aiExecute st n c sig = none := by
  unfold vigyandao_aiExecute
  rw [hSeen]
  simp
end LeanVerify
