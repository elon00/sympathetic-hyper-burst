import LeanVerify.Correctness
namespace LeanVerify
def sympathetic_hyper_burstInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sympathetic_hyper_burstMint sympathetic_hyper_burstInit 2 (2 * sympathetic_hyper_burstUnitCostWei)).isSome = true := by decide
example : sympathetic_hyper_burstMint { sympathetic_hyper_burstInit with locked := 2 } 1 sympathetic_hyper_burstUnitCostWei = none := by decide
example : sympathetic_hyper_burstAcceptOwner sympathetic_hyper_burstInit 0 = none := by decide
end LeanVerify
