import LeanVerify.Invariants
namespace LeanVerify
theorem shardx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shardxMint st amt val = none := by
  simp [shardxMint, hLock]

theorem shardx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shardxUnitCostWei) : shardxMint st amt val = none := by
  unfold shardxMint
  simp [Nat.not_le_of_lt hUnder]

theorem shardx_zero_owner_rejected (st : ContractState) :
    shardxAcceptOwner st 0 = none := by
  simp [shardxAcceptOwner]
end LeanVerify
