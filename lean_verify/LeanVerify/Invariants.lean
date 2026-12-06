import LeanVerify.Transitions
namespace LeanVerify
def zimbabwe_sovereign_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zimbabwe_sovereign_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
