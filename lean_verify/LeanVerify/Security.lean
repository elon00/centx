import LeanVerify.Invariants
namespace LeanVerify
theorem centx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : centxMint st amt val = none := by
  simp [centxMint, hLock]

theorem centx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * centxUnitCostWei) : centxMint st amt val = none := by
  unfold centxMint
  simp [Nat.not_le_of_lt hUnder]

theorem centx_zero_owner_rejected (st : ContractState) :
    centxAcceptOwner st 0 = none := by
  simp [centxAcceptOwner]
end LeanVerify
