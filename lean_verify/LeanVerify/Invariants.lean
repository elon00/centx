import LeanVerify.Transitions
namespace LeanVerify
def centxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= centxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
