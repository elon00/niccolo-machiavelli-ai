import LeanVerify.Security
namespace LeanVerify
theorem niccolo_machiavelli_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : niccolo_machiavelli_aiMint st amt val = some st') :
    st'.totalSupply <= niccolo_machiavelli_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold niccolo_machiavelli_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem niccolo_machiavelli_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : niccolo_machiavelli_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold niccolo_machiavelli_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
