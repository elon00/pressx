-- Grounded in pressx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pressxUnitCostWei : Nat := 1
def pressxMaxCap : Nat := 10000
def pressxDecimals : Nat := 9
inductive PressxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
