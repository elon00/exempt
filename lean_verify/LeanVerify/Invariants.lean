import LeanVerify.Transitions
namespace LeanVerify
def exemptSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= exemptMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
