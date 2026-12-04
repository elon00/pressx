import LeanVerify.Invariants
namespace LeanVerify
theorem pressx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pressxMint st amt val = none := by
  simp [pressxMint, hLock]

theorem pressx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pressxUnitCostWei) : pressxMint st amt val = none := by
  unfold pressxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pressx_zero_owner_rejected (st : ContractState) :
    pressxAcceptOwner st 0 = none := by
  simp [pressxAcceptOwner]
end LeanVerify
