-- Grounded in crypto-token-bridge (contracts/LaunchpadToken.sol, contracts/QMoosaProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol)
namespace LeanVerify
def crypto_token_bridgeUnitCostWei : Nat := 1
def crypto_token_bridgeMaxCap : Nat := 10000
def crypto_token_bridgeDecimals : Nat := 9
inductive CryptoTokenBridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
