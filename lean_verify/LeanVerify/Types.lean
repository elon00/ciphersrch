-- Grounded in ciphersrch (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphersrchUnitCostWei : Nat := 100000
def ciphersrchMaxCap : Nat := 10000
def ciphersrchDecimals : Nat := 18
inductive CiphersrchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
