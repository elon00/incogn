-- Grounded in incogn (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def incognUnitCostWei : Nat := 1
def incognMaxCap : Nat := 10000
def incognDecimals : Nat := 9
inductive IncognErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
