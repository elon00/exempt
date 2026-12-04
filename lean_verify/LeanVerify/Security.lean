import LeanVerify.Invariants
namespace LeanVerify
theorem exempt_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : exemptMint st amt val = none := by
  simp [exemptMint, hLock]

theorem exempt_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * exemptUnitCostWei) : exemptMint st amt val = none := by
  unfold exemptMint
  simp [Nat.not_le_of_lt hUnder]

theorem exempt_zero_owner_rejected (st : ContractState) :
    exemptAcceptOwner st 0 = none := by
  simp [exemptAcceptOwner]
end LeanVerify
