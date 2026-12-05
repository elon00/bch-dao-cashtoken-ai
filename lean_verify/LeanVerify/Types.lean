-- Grounded in bch-dao-cashtoken-ai (contracts/BCHDAOProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_dao_cashtoken_aiUnitCostWei : Nat := 100000
def bch_dao_cashtoken_aiMaxCap : Nat := 10000
def bch_dao_cashtoken_aiDecimals : Nat := 9
inductive BchDaoCashtokenAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
