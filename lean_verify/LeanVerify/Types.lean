-- Grounded in centaur-human-agent-bridge (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def centaur_human_agent_bridgeUnitCostWei : Nat := 100000
def centaur_human_agent_bridgeMaxCap : Nat := 10000
def centaur_human_agent_bridgeDecimals : Nat := 18
inductive CentaurHumanAgentBridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
