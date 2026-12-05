import LeanVerify.Transitions
namespace LeanVerify
def hotels_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hotels_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
