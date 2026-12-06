import LeanVerify.Transitions
namespace LeanVerify
def soulx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soulx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
