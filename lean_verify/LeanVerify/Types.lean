-- Grounded in frodox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def frodoxUnitCostWei : Nat := 1
def frodoxMaxCap : Nat := 10000
def frodoxDecimals : Nat := 9
inductive FrodoxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
