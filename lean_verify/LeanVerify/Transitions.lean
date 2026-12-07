import LeanVerify.State
namespace LeanVerify
def homarus_lobster_claw_lockMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * homarus_lobster_claw_lockUnitCostWei then none
  else if st.totalSupply + amount > homarus_lobster_claw_lockMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def homarus_lobster_claw_lockAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
