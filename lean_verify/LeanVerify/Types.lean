-- Grounded in fanx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fanx_runUnitCostWei : Nat := 100000
def fanx_runMaxCap : Nat := 10000
def fanx_runDecimals : Nat := 18
inductive FanxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
