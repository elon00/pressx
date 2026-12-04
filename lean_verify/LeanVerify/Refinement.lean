import LeanVerify.Correctness
namespace LeanVerify
def pressxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pressxMint pressxInit 2 (2 * pressxUnitCostWei)).isSome = true := by decide
example : pressxMint { pressxInit with locked := 2 } 1 pressxUnitCostWei = none := by decide
example : pressxAcceptOwner pressxInit 0 = none := by decide
end LeanVerify
