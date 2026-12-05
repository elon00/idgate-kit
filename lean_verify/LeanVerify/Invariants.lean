import LeanVerify.Transitions
namespace LeanVerify
def idgate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= idgate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
