import LeanVerify.Correctness
namespace LeanVerify
def rollupgate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollupgate_kitMint rollupgate_kitInit 2 (2 * rollupgate_kitUnitCostWei)).isSome = true := by decide
example : rollupgate_kitMint { rollupgate_kitInit with locked := 2 } 1 rollupgate_kitUnitCostWei = none := by decide
example : rollupgate_kitAcceptOwner rollupgate_kitInit 0 = none := by decide
end LeanVerify
