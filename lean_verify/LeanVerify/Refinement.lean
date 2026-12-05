import LeanVerify.Correctness
namespace LeanVerify
def isaac_newton_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (isaac_newton_aiMint isaac_newton_aiInit 2 (2 * isaac_newton_aiUnitCostWei)).isSome = true := by decide
example : isaac_newton_aiMint { isaac_newton_aiInit with locked := 2 } 1 isaac_newton_aiUnitCostWei = none := by decide
example : isaac_newton_aiAcceptOwner isaac_newton_aiInit 0 = none := by decide
end LeanVerify
