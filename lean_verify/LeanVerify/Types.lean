-- Grounded in qmoosa-fhenix-encrypted-compute (contracts/FhenixResearchStorage.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_fhenix_encrypted_computeUnitCostWei : Nat := 100000
def qmoosa_fhenix_encrypted_computeMaxCap : Nat := 10000
def qmoosa_fhenix_encrypted_computeDecimals : Nat := 18
inductive QmoosaFhenixEncryptedComputeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
