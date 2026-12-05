import LeanVerify.Invariants
namespace LeanVerify
theorem bch_dao_cashtoken_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_dao_cashtoken_aiMint st amt val = none := by
  simp [bch_dao_cashtoken_aiMint, hLock]

theorem bch_dao_cashtoken_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_dao_cashtoken_aiUnitCostWei) : bch_dao_cashtoken_aiMint st amt val = none := by
  unfold bch_dao_cashtoken_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_dao_cashtoken_ai_zero_owner_rejected (st : ContractState) :
    bch_dao_cashtoken_aiAcceptOwner st 0 = none := by
  simp [bch_dao_cashtoken_aiAcceptOwner]
end LeanVerify
