import LeanVerify.Invariants
namespace LeanVerify
theorem hotels_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hotels_aiMint st amt val = none := by
  simp [hotels_aiMint, hLock]

theorem hotels_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hotels_aiUnitCostWei) : hotels_aiMint st amt val = none := by
  unfold hotels_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hotels_ai_zero_owner_rejected (st : ContractState) :
    hotels_aiAcceptOwner st 0 = none := by
  simp [hotels_aiAcceptOwner]
end LeanVerify
