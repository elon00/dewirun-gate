import LeanVerify.Invariants
namespace LeanVerify
theorem dewirun_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dewirun_gateMint st amt val = none := by
  simp [dewirun_gateMint, hLock]

theorem dewirun_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dewirun_gateUnitCostWei) : dewirun_gateMint st amt val = none := by
  unfold dewirun_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem dewirun_gate_zero_owner_rejected (st : ContractState) :
    dewirun_gateAcceptOwner st 0 = none := by
  simp [dewirun_gateAcceptOwner]
end LeanVerify
