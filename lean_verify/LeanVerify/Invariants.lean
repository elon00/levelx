import LeanVerify.Transitions
namespace LeanVerify
def levelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= levelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
