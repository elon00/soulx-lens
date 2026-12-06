import LeanVerify.Correctness
namespace LeanVerify
def soulx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soulx_lensMint soulx_lensInit 2 (2 * soulx_lensUnitCostWei)).isSome = true := by decide
example : soulx_lensMint { soulx_lensInit with locked := 2 } 1 soulx_lensUnitCostWei = none := by decide
example : soulx_lensAcceptOwner soulx_lensInit 0 = none := by decide
end LeanVerify
