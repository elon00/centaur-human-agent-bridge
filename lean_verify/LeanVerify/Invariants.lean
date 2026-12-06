import LeanVerify.Transitions
namespace LeanVerify
def centaur_human_agent_bridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= centaur_human_agent_bridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
