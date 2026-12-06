import LeanVerify.Transitions
namespace LeanVerify
def quantum_dot_cellular_arraySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_dot_cellular_arrayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
