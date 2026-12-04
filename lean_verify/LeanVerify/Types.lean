-- Grounded in strikez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strikezUnitCostWei : Nat := 1
def strikezMaxCap : Nat := 10000
def strikezDecimals : Nat := 9
inductive StrikezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
