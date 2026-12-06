import LeanVerify.Transitions
namespace LeanVerify
def teleport_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= teleport_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
