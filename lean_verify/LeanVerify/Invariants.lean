import LeanVerify.Transitions
namespace LeanVerify
def pressxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pressxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
