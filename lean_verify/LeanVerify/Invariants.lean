import LeanVerify.Transitions
namespace LeanVerify
def swift_transient_catcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swift_transient_catcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
