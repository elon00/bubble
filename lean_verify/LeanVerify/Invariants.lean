import LeanVerify.Transitions
namespace LeanVerify
def bubbleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bubbleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
