import LeanVerify.Invariants
namespace LeanVerify
theorem ciphersrch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphersrchMint st amt val = none := by
  simp [ciphersrchMint, hLock]

theorem ciphersrch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphersrchUnitCostWei) : ciphersrchMint st amt val = none := by
  unfold ciphersrchMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphersrch_zero_owner_rejected (st : ContractState) :
    ciphersrchAcceptOwner st 0 = none := by
  simp [ciphersrchAcceptOwner]
end LeanVerify
