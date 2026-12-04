import LeanVerify.Correctness
namespace LeanVerify
def incognInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (incognMint incognInit 2 (2 * incognUnitCostWei)).isSome = true := by decide
example : incognMint { incognInit with locked := 2 } 1 incognUnitCostWei = none := by decide
example : incognAcceptOwner incognInit 0 = none := by decide
end LeanVerify
