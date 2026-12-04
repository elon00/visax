-- Grounded in visax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def visaxUnitCostWei : Nat := 1
def visaxMaxCap : Nat := 10000
def visaxDecimals : Nat := 9
inductive VisaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
