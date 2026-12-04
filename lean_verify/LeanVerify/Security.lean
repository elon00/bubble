import LeanVerify.Invariants
namespace LeanVerify
theorem bubble_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bubbleMint st amt val = none := by
  simp [bubbleMint, hLock]

theorem bubble_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bubbleUnitCostWei) : bubbleMint st amt val = none := by
  unfold bubbleMint
  simp [Nat.not_le_of_lt hUnder]

theorem bubble_zero_owner_rejected (st : ContractState) :
    bubbleAcceptOwner st 0 = none := by
  simp [bubbleAcceptOwner]
end LeanVerify
