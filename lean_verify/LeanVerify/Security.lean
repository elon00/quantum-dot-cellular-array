import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_dot_cellular_array_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_dot_cellular_arrayMint st amt val = none := by
  simp [quantum_dot_cellular_arrayMint, hLock]

theorem quantum_dot_cellular_array_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_dot_cellular_arrayUnitCostWei) : quantum_dot_cellular_arrayMint st amt val = none := by
  unfold quantum_dot_cellular_arrayMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_dot_cellular_array_zero_owner_rejected (st : ContractState) :
    quantum_dot_cellular_arrayAcceptOwner st 0 = none := by
  simp [quantum_dot_cellular_arrayAcceptOwner]
end LeanVerify
