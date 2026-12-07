import LeanVerify.Invariants
namespace LeanVerify
theorem sympathetic_hyper_burst_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sympathetic_hyper_burstMint st amt val = none := by
  simp [sympathetic_hyper_burstMint, hLock]

theorem sympathetic_hyper_burst_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sympathetic_hyper_burstUnitCostWei) : sympathetic_hyper_burstMint st amt val = none := by
  unfold sympathetic_hyper_burstMint
  simp [Nat.not_le_of_lt hUnder]

theorem sympathetic_hyper_burst_zero_owner_rejected (st : ContractState) :
    sympathetic_hyper_burstAcceptOwner st 0 = none := by
  simp [sympathetic_hyper_burstAcceptOwner]
end LeanVerify
