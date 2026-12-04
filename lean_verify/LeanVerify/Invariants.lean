import LeanVerify.Transitions
namespace LeanVerify
def ciphersrchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphersrchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
