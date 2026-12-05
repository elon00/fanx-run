import LeanVerify.Correctness
namespace LeanVerify
def fanx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fanx_runMint fanx_runInit 2 (2 * fanx_runUnitCostWei)).isSome = true := by decide
example : fanx_runMint { fanx_runInit with locked := 2 } 1 fanx_runUnitCostWei = none := by decide
example : fanx_runAcceptOwner fanx_runInit 0 = none := by decide
end LeanVerify
