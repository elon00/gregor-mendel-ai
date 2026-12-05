import LeanVerify.Invariants
namespace LeanVerify
theorem gregor_mendel_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gregor_mendel_aiMint st amt val = none := by
  simp [gregor_mendel_aiMint, hLock]

theorem gregor_mendel_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gregor_mendel_aiUnitCostWei) : gregor_mendel_aiMint st amt val = none := by
  unfold gregor_mendel_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem gregor_mendel_ai_zero_owner_rejected (st : ContractState) :
    gregor_mendel_aiAcceptOwner st 0 = none := by
  simp [gregor_mendel_aiAcceptOwner]
end LeanVerify
