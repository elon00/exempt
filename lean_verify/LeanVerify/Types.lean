-- Grounded in exempt (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def exemptUnitCostWei : Nat := 1
def exemptMaxCap : Nat := 10000
def exemptDecimals : Nat := 9
inductive ExemptErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
