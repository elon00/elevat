-- Grounded in elevat (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elevatUnitCostWei : Nat := 1
def elevatMaxCap : Nat := 10000
def elevatDecimals : Nat := 9
inductive ElevatErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
