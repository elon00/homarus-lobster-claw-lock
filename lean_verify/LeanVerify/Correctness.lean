import LeanVerify.Security
namespace LeanVerify
theorem homarus_lobster_claw_lock_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : homarus_lobster_claw_lockMint st amt val = some st') :
    st'.totalSupply <= homarus_lobster_claw_lockMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold homarus_lobster_claw_lockMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem homarus_lobster_claw_lock_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : homarus_lobster_claw_lockMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold homarus_lobster_claw_lockMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
