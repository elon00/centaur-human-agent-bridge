import LeanVerify.Security
namespace LeanVerify
theorem centaur_human_agent_bridge_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : centaur_human_agent_bridgeMint st amt val = some st') :
    st'.totalSupply <= centaur_human_agent_bridgeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold centaur_human_agent_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem centaur_human_agent_bridge_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : centaur_human_agent_bridgeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold centaur_human_agent_bridgeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
