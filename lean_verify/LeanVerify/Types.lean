-- Grounded in rollupgate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollupgate_kitUnitCostWei : Nat := 100000
def rollupgate_kitMaxCap : Nat := 10000
def rollupgate_kitDecimals : Nat := 18
inductive RollupgateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
