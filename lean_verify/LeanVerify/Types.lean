-- Grounded in newton (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def newtonUnitCostWei : Nat := 1
def newtonMaxCap : Nat := 10000
def newtonDecimals : Nat := 9
inductive NewtonErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
