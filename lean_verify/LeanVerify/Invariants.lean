import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_commodities_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_commodities_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
