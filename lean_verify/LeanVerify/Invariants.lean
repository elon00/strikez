import LeanVerify.Transitions
namespace LeanVerify
def strikezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strikezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
