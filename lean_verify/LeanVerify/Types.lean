-- Grounded in levelx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def levelxUnitCostWei : Nat := 1
def levelxMaxCap : Nat := 10000
def levelxDecimals : Nat := 9
inductive LevelxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
