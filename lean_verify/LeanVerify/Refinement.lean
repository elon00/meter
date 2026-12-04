import LeanVerify.Correctness
namespace LeanVerify
def meterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meterMint meterInit 2 (2 * meterUnitCostWei)).isSome = true := by decide
example : meterMint { meterInit with locked := 2 } 1 meterUnitCostWei = none := by decide
example : meterAcceptOwner meterInit 0 = none := by decide
end LeanVerify
