-- Grounded in meter (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meterUnitCostWei : Nat := 1
def meterMaxCap : Nat := 10000
def meterDecimals : Nat := 9
inductive MeterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
