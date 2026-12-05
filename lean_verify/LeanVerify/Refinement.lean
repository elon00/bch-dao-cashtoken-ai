import LeanVerify.Correctness
namespace LeanVerify
def bch_dao_cashtoken_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_dao_cashtoken_aiMint bch_dao_cashtoken_aiInit 2 (2 * bch_dao_cashtoken_aiUnitCostWei)).isSome = true := by decide
example : bch_dao_cashtoken_aiMint { bch_dao_cashtoken_aiInit with locked := 2 } 1 bch_dao_cashtoken_aiUnitCostWei = none := by decide
example : bch_dao_cashtoken_aiAcceptOwner bch_dao_cashtoken_aiInit 0 = none := by decide
end LeanVerify
