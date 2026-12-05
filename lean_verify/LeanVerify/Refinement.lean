import LeanVerify.Correctness
namespace LeanVerify
def niccolo_machiavelli_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (niccolo_machiavelli_aiMint niccolo_machiavelli_aiInit 2 (2 * niccolo_machiavelli_aiUnitCostWei)).isSome = true := by decide
example : niccolo_machiavelli_aiMint { niccolo_machiavelli_aiInit with locked := 2 } 1 niccolo_machiavelli_aiUnitCostWei = none := by decide
example : niccolo_machiavelli_aiAcceptOwner niccolo_machiavelli_aiInit 0 = none := by decide
end LeanVerify
