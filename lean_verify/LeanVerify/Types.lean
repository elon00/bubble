-- Grounded in bubble (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bubbleUnitCostWei : Nat := 1
def bubbleMaxCap : Nat := 10000
def bubbleDecimals : Nat := 9
inductive BubbleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
