import LeanVerify.Correctness
namespace LeanVerify
def exemptInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (exemptMint exemptInit 2 (2 * exemptUnitCostWei)).isSome = true := by decide
example : exemptMint { exemptInit with locked := 2 } 1 exemptUnitCostWei = none := by decide
example : exemptAcceptOwner exemptInit 0 = none := by decide
end LeanVerify
