import LeanVerify.Invariants
namespace LeanVerify
theorem centaur_human_agent_bridge_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : centaur_human_agent_bridgeMint st amt val = none := by
  simp [centaur_human_agent_bridgeMint, hLock]

theorem centaur_human_agent_bridge_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * centaur_human_agent_bridgeUnitCostWei) : centaur_human_agent_bridgeMint st amt val = none := by
  unfold centaur_human_agent_bridgeMint
  simp [Nat.not_le_of_lt hUnder]

theorem centaur_human_agent_bridge_zero_owner_rejected (st : ContractState) :
    centaur_human_agent_bridgeAcceptOwner st 0 = none := by
  simp [centaur_human_agent_bridgeAcceptOwner]
end LeanVerify
