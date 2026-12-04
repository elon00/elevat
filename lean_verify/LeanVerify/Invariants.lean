import LeanVerify.Transitions
namespace LeanVerify
def elevatSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elevatMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
