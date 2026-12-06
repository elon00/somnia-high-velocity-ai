import LeanVerify.Transitions
namespace LeanVerify
def somnia_high_velocity_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_high_velocity_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
