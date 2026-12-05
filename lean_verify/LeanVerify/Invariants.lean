import LeanVerify.Transitions
namespace LeanVerify
def gregor_mendel_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gregor_mendel_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
