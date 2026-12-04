import LeanVerify.Invariants
namespace LeanVerify
theorem meter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meterMint st amt val = none := by
  simp [meterMint, hLock]

theorem meter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meterUnitCostWei) : meterMint st amt val = none := by
  unfold meterMint
  simp [Nat.not_le_of_lt hUnder]

theorem meter_zero_owner_rejected (st : ContractState) :
    meterAcceptOwner st 0 = none := by
  simp [meterAcceptOwner]
end LeanVerify
