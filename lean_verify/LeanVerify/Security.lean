import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_high_velocity_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_high_velocity_aiMint st amt val = none := by
  simp [somnia_high_velocity_aiMint, hLock]

theorem somnia_high_velocity_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_high_velocity_aiUnitCostWei) : somnia_high_velocity_aiMint st amt val = none := by
  unfold somnia_high_velocity_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_high_velocity_ai_zero_owner_rejected (st : ContractState) :
    somnia_high_velocity_aiAcceptOwner st 0 = none := by
  simp [somnia_high_velocity_aiAcceptOwner]
end LeanVerify
