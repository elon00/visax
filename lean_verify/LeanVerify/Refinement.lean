import LeanVerify.Correctness
namespace LeanVerify
def visaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (visaxMint visaxInit 2 (2 * visaxUnitCostWei)).isSome = true := by decide
example : visaxMint { visaxInit with locked := 2 } 1 visaxUnitCostWei = none := by decide
example : visaxAcceptOwner visaxInit 0 = none := by decide
end LeanVerify
