import LeanVerify.Transitions
namespace LeanVerify
def fanx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fanx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
