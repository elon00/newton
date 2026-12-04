import LeanVerify.Correctness
namespace LeanVerify
def newtonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (newtonMint newtonInit 2 (2 * newtonUnitCostWei)).isSome = true := by decide
example : newtonMint { newtonInit with locked := 2 } 1 newtonUnitCostWei = none := by decide
example : newtonAcceptOwner newtonInit 0 = none := by decide
end LeanVerify
