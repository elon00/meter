import LeanVerify.Transitions
namespace LeanVerify
def meterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
