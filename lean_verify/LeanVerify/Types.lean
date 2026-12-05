-- Grounded in isaac-newton-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def isaac_newton_aiUnitCostWei : Nat := 1
def isaac_newton_aiMaxCap : Nat := 10000
def isaac_newton_aiDecimals : Nat := 9
inductive IsaacNewtonAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
