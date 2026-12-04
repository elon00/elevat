import LeanVerify.Correctness
namespace LeanVerify
def elevatInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elevatMint elevatInit 2 (2 * elevatUnitCostWei)).isSome = true := by decide
example : elevatMint { elevatInit with locked := 2 } 1 elevatUnitCostWei = none := by decide
example : elevatAcceptOwner elevatInit 0 = none := by decide
end LeanVerify
