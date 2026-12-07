-- Grounded in quantum-dot-cellular-array (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def quantum_dot_cellular_arrayUnitCostWei : Nat := 100000
def quantum_dot_cellular_arrayMaxCap : Nat := 10000
def quantum_dot_cellular_arrayDecimals : Nat := 18
inductive QuantumDotCellularArrayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
