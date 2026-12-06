-- Grounded in teleport-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def teleport_runUnitCostWei : Nat := 100000
def teleport_runMaxCap : Nat := 10000
def teleport_runDecimals : Nat := 18
inductive TeleportRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
