import LeanVerify.Invariants
namespace LeanVerify
theorem levelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : levelxMint st amt val = none := by
  simp [levelxMint, hLock]

theorem levelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * levelxUnitCostWei) : levelxMint st amt val = none := by
  unfold levelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem levelx_zero_owner_rejected (st : ContractState) :
    levelxAcceptOwner st 0 = none := by
  simp [levelxAcceptOwner]
end LeanVerify
