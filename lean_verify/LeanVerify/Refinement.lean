import LeanVerify.Correctness
namespace LeanVerify
def ciphersrchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphersrchMint ciphersrchInit 2 (2 * ciphersrchUnitCostWei)).isSome = true := by decide
example : ciphersrchMint { ciphersrchInit with locked := 2 } 1 ciphersrchUnitCostWei = none := by decide
example : ciphersrchAcceptOwner ciphersrchInit 0 = none := by decide
end LeanVerify
