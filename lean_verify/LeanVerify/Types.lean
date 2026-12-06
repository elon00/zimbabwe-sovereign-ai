-- Grounded in zimbabwe-sovereign-ai (contracts/ZimbabweSovereignToken.sol, scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py)
namespace LeanVerify
def zimbabwe_sovereign_aiUnitCostWei : Nat := 100000
def zimbabwe_sovereign_aiMaxCap : Nat := 10000
def zimbabwe_sovereign_aiDecimals : Nat := 18
inductive ZimbabweSovereignAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
