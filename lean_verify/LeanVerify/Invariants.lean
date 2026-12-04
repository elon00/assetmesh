import LeanVerify.Transitions
namespace LeanVerify
def assetmeshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetmeshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
