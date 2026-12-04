import LeanVerify.Transitions
namespace LeanVerify
def newtonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= newtonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
