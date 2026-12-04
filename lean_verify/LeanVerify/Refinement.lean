import LeanVerify.Correctness
namespace LeanVerify
def assetmeshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetmeshMint assetmeshInit 2 (2 * assetmeshUnitCostWei)).isSome = true := by decide
example : assetmeshMint { assetmeshInit with locked := 2 } 1 assetmeshUnitCostWei = none := by decide
example : assetmeshAcceptOwner assetmeshInit 0 = none := by decide
end LeanVerify
