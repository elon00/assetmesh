-- Grounded in assetmesh (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetmeshUnitCostWei : Nat := 100000
def assetmeshMaxCap : Nat := 10000
def assetmeshDecimals : Nat := 18
inductive AssetmeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
