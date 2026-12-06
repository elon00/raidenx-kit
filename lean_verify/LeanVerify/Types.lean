-- Grounded in raidenx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidenx_kitUnitCostWei : Nat := 100000
def raidenx_kitMaxCap : Nat := 10000
def raidenx_kitDecimals : Nat := 18
inductive RaidenxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
