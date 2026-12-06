import LeanVerify.Correctness
namespace LeanVerify
def treasurx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treasurx_runMint treasurx_runInit 2 (2 * treasurx_runUnitCostWei)).isSome = true := by decide
example : treasurx_runMint { treasurx_runInit with locked := 2 } 1 treasurx_runUnitCostWei = none := by decide
example : treasurx_runAcceptOwner treasurx_runInit 0 = none := by decide
end LeanVerify
