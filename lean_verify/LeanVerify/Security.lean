import LeanVerify.Invariants
namespace LeanVerify
theorem elevat_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elevatMint st amt val = none := by
  simp [elevatMint, hLock]

theorem elevat_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elevatUnitCostWei) : elevatMint st amt val = none := by
  unfold elevatMint
  simp [Nat.not_le_of_lt hUnder]

theorem elevat_zero_owner_rejected (st : ContractState) :
    elevatAcceptOwner st 0 = none := by
  simp [elevatAcceptOwner]
end LeanVerify
