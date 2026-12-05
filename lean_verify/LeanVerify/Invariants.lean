import LeanVerify.Transitions
namespace LeanVerify
def isaac_newton_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= isaac_newton_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
