import LeanVerify.Correctness
namespace LeanVerify
def centxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (centxMint centxInit 2 (2 * centxUnitCostWei)).isSome = true := by decide
example : centxMint { centxInit with locked := 2 } 1 centxUnitCostWei = none := by decide
example : centxAcceptOwner centxInit 0 = none := by decide
end LeanVerify
