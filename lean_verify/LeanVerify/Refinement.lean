import LeanVerify.Correctness
namespace LeanVerify
def idgate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (idgate_kitMint idgate_kitInit 2 (2 * idgate_kitUnitCostWei)).isSome = true := by decide
example : idgate_kitMint { idgate_kitInit with locked := 2 } 1 idgate_kitUnitCostWei = none := by decide
example : idgate_kitAcceptOwner idgate_kitInit 0 = none := by decide
end LeanVerify
