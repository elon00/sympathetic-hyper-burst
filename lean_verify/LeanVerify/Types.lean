-- Grounded in sympathetic-hyper-burst (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sympathetic_hyper_burstUnitCostWei : Nat := 100000
def sympathetic_hyper_burstMaxCap : Nat := 10000
def sympathetic_hyper_burstDecimals : Nat := 18
inductive SympatheticHyperBurstErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
