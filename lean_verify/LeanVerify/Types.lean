-- Grounded in agroprocess-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def agroprocess_aiQuotaCap : Nat := 10000
def agroprocess_aiEpochUnit : Nat := 100000
inductive AgroprocessAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
