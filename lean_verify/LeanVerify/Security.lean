import LeanVerify.Invariants
namespace LeanVerify
theorem teleport_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : teleport_runMint st amt val = none := by
  simp [teleport_runMint, hLock]

theorem teleport_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * teleport_runUnitCostWei) : teleport_runMint st amt val = none := by
  unfold teleport_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem teleport_run_zero_owner_rejected (st : ContractState) :
    teleport_runAcceptOwner st 0 = none := by
  simp [teleport_runAcceptOwner]
end LeanVerify
