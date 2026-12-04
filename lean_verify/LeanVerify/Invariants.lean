import LeanVerify.Transitions
namespace LeanVerify
def crypto_token_bridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crypto_token_bridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
