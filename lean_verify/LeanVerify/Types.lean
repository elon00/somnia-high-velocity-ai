-- Grounded in somnia-high-velocity-ai (contracts/SOMVELProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_high_velocity_aiUnitCostWei : Nat := 100000
def somnia_high_velocity_aiMaxCap : Nat := 10000
def somnia_high_velocity_aiDecimals : Nat := 9
inductive SomniaHighVelocityAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
