import LeanVerify.Correctness
namespace LeanVerify
def bubbleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bubbleMint bubbleInit 2 (2 * bubbleUnitCostWei)).isSome = true := by decide
example : bubbleMint { bubbleInit with locked := 2 } 1 bubbleUnitCostWei = none := by decide
example : bubbleAcceptOwner bubbleInit 0 = none := by decide
end LeanVerify
