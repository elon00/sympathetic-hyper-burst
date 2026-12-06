import LeanVerify.Security
namespace LeanVerify
theorem sympathetic_hyper_burst_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sympathetic_hyper_burstMint st amt val = some st') :
    st'.totalSupply <= sympathetic_hyper_burstMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sympathetic_hyper_burstMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sympathetic_hyper_burst_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sympathetic_hyper_burstMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sympathetic_hyper_burstMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
