import LeanVerify.Invariants
namespace LeanVerify
theorem crypto_token_bridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crypto_token_bridgeMint st amt val = none := by
  simp [crypto_token_bridgeMint, hLock]

theorem crypto_token_bridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crypto_token_bridgeUnitCostWei) : crypto_token_bridgeMint st amt val = none := by
  unfold crypto_token_bridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypto_token_bridge_zero_owner_rejected (st : ContractState) :
    crypto_token_bridgeAcceptOwner st 0 = none := by
  simp [crypto_token_bridgeAcceptOwner]
end LeanVerify
