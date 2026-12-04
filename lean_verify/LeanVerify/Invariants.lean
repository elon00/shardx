import LeanVerify.Transitions
namespace LeanVerify
def shardxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shardxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
