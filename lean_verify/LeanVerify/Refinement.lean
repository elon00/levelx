import LeanVerify.Correctness
namespace LeanVerify
def levelxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (levelxMint levelxInit 2 (2 * levelxUnitCostWei)).isSome = true := by decide
example : levelxMint { levelxInit with locked := 2 } 1 levelxUnitCostWei = none := by decide
example : levelxAcceptOwner levelxInit 0 = none := by decide
end LeanVerify
