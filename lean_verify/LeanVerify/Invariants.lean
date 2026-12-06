import LeanVerify.Transitions
namespace LeanVerify
def sympathetic_hyper_burstSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sympathetic_hyper_burstMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
