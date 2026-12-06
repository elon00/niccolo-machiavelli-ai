-- Grounded in niccolo-machiavelli-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def niccolo_machiavelli_aiUnitCostWei : Nat := 1
def niccolo_machiavelli_aiMaxCap : Nat := 10000
def niccolo_machiavelli_aiDecimals : Nat := 9
inductive NiccoloMachiavelliAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
