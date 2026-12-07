import LeanVerify.Correctness
namespace LeanVerify
def centaur_human_agent_bridgeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (centaur_human_agent_bridgeMint centaur_human_agent_bridgeInit 2 (2 * centaur_human_agent_bridgeUnitCostWei)).isSome = true := by decide
example : centaur_human_agent_bridgeMint { centaur_human_agent_bridgeInit with locked := 2 } 1 centaur_human_agent_bridgeUnitCostWei = none := by decide
example : centaur_human_agent_bridgeAcceptOwner centaur_human_agent_bridgeInit 0 = none := by decide
end LeanVerify
