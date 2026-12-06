import LeanVerify.Correctness
namespace LeanVerify
def teleport_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (teleport_runMint teleport_runInit 2 (2 * teleport_runUnitCostWei)).isSome = true := by decide
example : teleport_runMint { teleport_runInit with locked := 2 } 1 teleport_runUnitCostWei = none := by decide
example : teleport_runAcceptOwner teleport_runInit 0 = none := by decide
end LeanVerify
