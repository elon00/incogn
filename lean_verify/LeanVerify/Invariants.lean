import LeanVerify.Transitions
namespace LeanVerify
def incognSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= incognMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
