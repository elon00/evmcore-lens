import LeanVerify.Transitions
namespace LeanVerify
def evmcore_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evmcore_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
