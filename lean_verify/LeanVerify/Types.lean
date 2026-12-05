-- Grounded in gregor-mendel-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def gregor_mendel_aiUnitCostWei : Nat := 1
def gregor_mendel_aiMaxCap : Nat := 10000
def gregor_mendel_aiDecimals : Nat := 9
inductive GregorMendelAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
