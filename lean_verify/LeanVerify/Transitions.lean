import LeanVerify.State
namespace LeanVerify
def quantum_dot_cellular_arrayMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * quantum_dot_cellular_arrayUnitCostWei then none
  else if st.totalSupply + amount > quantum_dot_cellular_arrayMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def quantum_dot_cellular_arrayAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
