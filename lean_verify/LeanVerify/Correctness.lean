import LeanVerify.Security
namespace LeanVerify
theorem exempt_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : exemptMint st amt val = some st') :
    st'.totalSupply <= exemptMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold exemptMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem exempt_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : exemptMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold exemptMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
