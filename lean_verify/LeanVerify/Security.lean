import LeanVerify.Invariants
namespace LeanVerify
theorem visax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : visaxMint st amt val = none := by
  simp [visaxMint, hLock]

theorem visax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * visaxUnitCostWei) : visaxMint st amt val = none := by
  unfold visaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem visax_zero_owner_rejected (st : ContractState) :
    visaxAcceptOwner st 0 = none := by
  simp [visaxAcceptOwner]
end LeanVerify
