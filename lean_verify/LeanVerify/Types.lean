-- Grounded in soulx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def soulx_lensUnitCostWei : Nat := 100000
def soulx_lensMaxCap : Nat := 10000
def soulx_lensDecimals : Nat := 18
inductive SoulxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
