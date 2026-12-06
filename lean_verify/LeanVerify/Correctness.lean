import LeanVerify.Security
namespace LeanVerify
theorem swift_transient_catcher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : swift_transient_catcherMint st amt val = some st') :
    st'.totalSupply <= swift_transient_catcherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold swift_transient_catcherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem swift_transient_catcher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : swift_transient_catcherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold swift_transient_catcherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
