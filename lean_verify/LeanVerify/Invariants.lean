import LeanVerify.Transitions
namespace LeanVerify
def rollupgate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollupgate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
