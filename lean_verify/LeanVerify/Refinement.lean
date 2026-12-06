import LeanVerify.Correctness
namespace LeanVerify
def zimbabwe_sovereign_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zimbabwe_sovereign_aiMint zimbabwe_sovereign_aiInit 2 (2 * zimbabwe_sovereign_aiUnitCostWei)).isSome = true := by decide
example : zimbabwe_sovereign_aiMint { zimbabwe_sovereign_aiInit with locked := 2 } 1 zimbabwe_sovereign_aiUnitCostWei = none := by decide
example : zimbabwe_sovereign_aiAcceptOwner zimbabwe_sovereign_aiInit 0 = none := by decide
end LeanVerify
