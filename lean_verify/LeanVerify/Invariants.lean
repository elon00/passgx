import LeanVerify.Transitions
namespace LeanVerify
def passgxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= passgxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
