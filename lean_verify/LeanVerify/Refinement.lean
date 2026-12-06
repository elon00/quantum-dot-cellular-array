import LeanVerify.Correctness
namespace LeanVerify
def quantum_dot_cellular_arrayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_dot_cellular_arrayMint quantum_dot_cellular_arrayInit 2 (2 * quantum_dot_cellular_arrayUnitCostWei)).isSome = true := by decide
example : quantum_dot_cellular_arrayMint { quantum_dot_cellular_arrayInit with locked := 2 } 1 quantum_dot_cellular_arrayUnitCostWei = none := by decide
example : quantum_dot_cellular_arrayAcceptOwner quantum_dot_cellular_arrayInit 0 = none := by decide
end LeanVerify
