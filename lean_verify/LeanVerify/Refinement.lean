import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_fhenix_encrypted_computeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_fhenix_encrypted_computeMint qmoosa_fhenix_encrypted_computeInit 2 (2 * qmoosa_fhenix_encrypted_computeUnitCostWei)).isSome = true := by decide
example : qmoosa_fhenix_encrypted_computeMint { qmoosa_fhenix_encrypted_computeInit with locked := 2 } 1 qmoosa_fhenix_encrypted_computeUnitCostWei = none := by decide
example : qmoosa_fhenix_encrypted_computeAcceptOwner qmoosa_fhenix_encrypted_computeInit 0 = none := by decide
end LeanVerify
