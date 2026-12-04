-- Grounded in shardx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shardxUnitCostWei : Nat := 100000
def shardxMaxCap : Nat := 10000
def shardxDecimals : Nat := 18
inductive ShardxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
