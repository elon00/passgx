-- Grounded in passgx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def passgxUnitCostWei : Nat := 1
def passgxMaxCap : Nat := 10000
def passgxDecimals : Nat := 9
inductive PassgxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
