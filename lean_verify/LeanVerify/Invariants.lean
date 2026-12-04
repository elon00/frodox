import LeanVerify.Transitions
namespace LeanVerify
def frodoxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= frodoxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
