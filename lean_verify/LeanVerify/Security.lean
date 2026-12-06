import LeanVerify.Invariants
namespace LeanVerify
theorem treasurx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treasurx_runMint st amt val = none := by
  simp [treasurx_runMint, hLock]

theorem treasurx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treasurx_runUnitCostWei) : treasurx_runMint st amt val = none := by
  unfold treasurx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem treasurx_run_zero_owner_rejected (st : ContractState) :
    treasurx_runAcceptOwner st 0 = none := by
  simp [treasurx_runAcceptOwner]
end LeanVerify
