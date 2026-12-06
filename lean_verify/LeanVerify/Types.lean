-- Grounded in homarus-lobster-claw-lock (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def homarus_lobster_claw_lockUnitCostWei : Nat := 100000
def homarus_lobster_claw_lockMaxCap : Nat := 10000
def homarus_lobster_claw_lockDecimals : Nat := 18
inductive HomarusLobsterClawLockErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
