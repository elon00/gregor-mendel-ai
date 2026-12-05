import LeanVerify.Correctness
namespace LeanVerify
def gregor_mendel_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gregor_mendel_aiMint gregor_mendel_aiInit 2 (2 * gregor_mendel_aiUnitCostWei)).isSome = true := by decide
example : gregor_mendel_aiMint { gregor_mendel_aiInit with locked := 2 } 1 gregor_mendel_aiUnitCostWei = none := by decide
example : gregor_mendel_aiAcceptOwner gregor_mendel_aiInit 0 = none := by decide
end LeanVerify
