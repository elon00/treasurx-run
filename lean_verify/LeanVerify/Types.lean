-- Grounded in treasurx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treasurx_runUnitCostWei : Nat := 100000
def treasurx_runMaxCap : Nat := 10000
def treasurx_runDecimals : Nat := 18
inductive TreasurxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
