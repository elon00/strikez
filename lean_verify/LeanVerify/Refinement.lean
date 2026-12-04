import LeanVerify.Correctness
namespace LeanVerify
def strikezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strikezMint strikezInit 2 (2 * strikezUnitCostWei)).isSome = true := by decide
example : strikezMint { strikezInit with locked := 2 } 1 strikezUnitCostWei = none := by decide
example : strikezAcceptOwner strikezInit 0 = none := by decide
end LeanVerify
