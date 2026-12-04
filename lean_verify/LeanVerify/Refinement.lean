import LeanVerify.Correctness
namespace LeanVerify
def passgxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (passgxMint passgxInit 2 (2 * passgxUnitCostWei)).isSome = true := by decide
example : passgxMint { passgxInit with locked := 2 } 1 passgxUnitCostWei = none := by decide
example : passgxAcceptOwner passgxInit 0 = none := by decide
end LeanVerify
