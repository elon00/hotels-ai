-- Grounded in hotels-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def hotels_aiUnitCostWei : Nat := 1
def hotels_aiMaxCap : Nat := 10000
def hotels_aiDecimals : Nat := 9
inductive HotelsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
