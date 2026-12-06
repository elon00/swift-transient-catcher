-- Grounded in swift-transient-catcher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swift_transient_catcherUnitCostWei : Nat := 100000
def swift_transient_catcherMaxCap : Nat := 10000
def swift_transient_catcherDecimals : Nat := 18
inductive SwiftTransientCatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
