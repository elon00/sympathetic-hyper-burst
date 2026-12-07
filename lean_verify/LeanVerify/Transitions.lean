import LeanVerify.State
namespace LeanVerify
def sympathetic_hyper_burstMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * sympathetic_hyper_burstUnitCostWei then none
  else if st.totalSupply + amount > sympathetic_hyper_burstMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def sympathetic_hyper_burstAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
