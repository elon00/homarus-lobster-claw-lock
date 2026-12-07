import LeanVerify.Invariants
namespace LeanVerify
theorem homarus_lobster_claw_lock_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : homarus_lobster_claw_lockMint st amt val = none := by
  simp [homarus_lobster_claw_lockMint, hLock]

theorem homarus_lobster_claw_lock_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * homarus_lobster_claw_lockUnitCostWei) : homarus_lobster_claw_lockMint st amt val = none := by
  unfold homarus_lobster_claw_lockMint
  simp [Nat.not_le_of_lt hUnder]

theorem homarus_lobster_claw_lock_zero_owner_rejected (st : ContractState) :
    homarus_lobster_claw_lockAcceptOwner st 0 = none := by
  simp [homarus_lobster_claw_lockAcceptOwner]
end LeanVerify
