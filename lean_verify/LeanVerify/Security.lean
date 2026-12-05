import LeanVerify.Invariants
namespace LeanVerify
theorem isaac_newton_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : isaac_newton_aiMint st amt val = none := by
  simp [isaac_newton_aiMint, hLock]

theorem isaac_newton_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * isaac_newton_aiUnitCostWei) : isaac_newton_aiMint st amt val = none := by
  unfold isaac_newton_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem isaac_newton_ai_zero_owner_rejected (st : ContractState) :
    isaac_newton_aiAcceptOwner st 0 = none := by
  simp [isaac_newton_aiAcceptOwner]
end LeanVerify
