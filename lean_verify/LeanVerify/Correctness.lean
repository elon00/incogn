import LeanVerify.Security
namespace LeanVerify
theorem incogn_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : incognMint st amt val = some st') :
    st'.totalSupply <= incognMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold incognMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem incogn_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : incognMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold incognMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
