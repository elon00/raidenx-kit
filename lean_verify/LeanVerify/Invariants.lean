import LeanVerify.Transitions
namespace LeanVerify
def raidenx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidenx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
