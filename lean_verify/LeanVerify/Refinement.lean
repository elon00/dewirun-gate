import LeanVerify.Correctness
namespace LeanVerify
def dewirun_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dewirun_gateMint dewirun_gateInit 2 (2 * dewirun_gateUnitCostWei)).isSome = true := by decide
example : dewirun_gateMint { dewirun_gateInit with locked := 2 } 1 dewirun_gateUnitCostWei = none := by decide
example : dewirun_gateAcceptOwner dewirun_gateInit 0 = none := by decide
end LeanVerify
