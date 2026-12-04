import LeanVerify.Correctness
namespace LeanVerify
def shardxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shardxMint shardxInit 2 (2 * shardxUnitCostWei)).isSome = true := by decide
example : shardxMint { shardxInit with locked := 2 } 1 shardxUnitCostWei = none := by decide
example : shardxAcceptOwner shardxInit 0 = none := by decide
end LeanVerify
