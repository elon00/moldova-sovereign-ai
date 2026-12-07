-- Grounded in moldova-sovereign-ai (src/conway_consensus.py, src/pqc_layer.py, src/sovereign_core.py, src/x402_telemetry.py)
namespace LeanVerify
def moldova_sovereign_aiQuotaCap : Nat := 10000
def moldova_sovereign_aiEpochUnit : Nat := 100000
inductive MoldovaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
