import LeanVerify.Invariants
namespace LeanVerify
theorem rollupgate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollupgate_kitMint st amt val = none := by
  simp [rollupgate_kitMint, hLock]

theorem rollupgate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollupgate_kitUnitCostWei) : rollupgate_kitMint st amt val = none := by
  unfold rollupgate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollupgate_kit_zero_owner_rejected (st : ContractState) :
    rollupgate_kitAcceptOwner st 0 = none := by
  simp [rollupgate_kitAcceptOwner]
end LeanVerify
