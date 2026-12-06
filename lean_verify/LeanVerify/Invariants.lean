import LeanVerify.Transitions
namespace LeanVerify
def treasurx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treasurx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
