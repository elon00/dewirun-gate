import LeanVerify.Transitions
namespace LeanVerify
def dewirun_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dewirun_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
