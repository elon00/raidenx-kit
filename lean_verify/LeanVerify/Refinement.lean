import LeanVerify.Correctness
namespace LeanVerify
def raidenx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidenx_kitMint raidenx_kitInit 2 (2 * raidenx_kitUnitCostWei)).isSome = true := by decide
example : raidenx_kitMint { raidenx_kitInit with locked := 2 } 1 raidenx_kitUnitCostWei = none := by decide
example : raidenx_kitAcceptOwner raidenx_kitInit 0 = none := by decide
end LeanVerify
