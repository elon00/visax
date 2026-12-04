import LeanVerify.Transitions
namespace LeanVerify
def visaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= visaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
