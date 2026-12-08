import LeanVerify.Invariants
namespace LeanVerify
theorem zimbabwe_sovereign_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zimbabwe_sovereign_aiMint st amt val = none := by
  simp [zimbabwe_sovereign_aiMint, hLock]

theorem zimbabwe_sovereign_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zimbabwe_sovereign_aiUnitCostWei) : zimbabwe_sovereign_aiMint st amt val = none := by
  unfold zimbabwe_sovereign_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem zimbabwe_sovereign_ai_zero_owner_rejected (st : ContractState) :
    zimbabwe_sovereign_aiAcceptOwner st 0 = none := by
  simp [zimbabwe_sovereign_aiAcceptOwner]
end LeanVerify
