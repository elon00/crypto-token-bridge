import LeanVerify.Correctness
namespace LeanVerify
def crypto_token_bridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crypto_token_bridgeMint crypto_token_bridgeInit 2 (2 * crypto_token_bridgeUnitCostWei)).isSome = true := by decide
example : crypto_token_bridgeMint { crypto_token_bridgeInit with locked := 2 } 1 crypto_token_bridgeUnitCostWei = none := by decide
example : crypto_token_bridgeAcceptOwner crypto_token_bridgeInit 0 = none := by decide
end LeanVerify
