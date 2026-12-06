import LeanVerify.Correctness
namespace LeanVerify
def homarus_lobster_claw_lockInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (homarus_lobster_claw_lockMint homarus_lobster_claw_lockInit 2 (2 * homarus_lobster_claw_lockUnitCostWei)).isSome = true := by decide
example : homarus_lobster_claw_lockMint { homarus_lobster_claw_lockInit with locked := 2 } 1 homarus_lobster_claw_lockUnitCostWei = none := by decide
example : homarus_lobster_claw_lockAcceptOwner homarus_lobster_claw_lockInit 0 = none := by decide
end LeanVerify
