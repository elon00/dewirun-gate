-- Grounded in dewirun-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dewirun_gateUnitCostWei : Nat := 100000
def dewirun_gateMaxCap : Nat := 10000
def dewirun_gateDecimals : Nat := 18
inductive DewirunGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
