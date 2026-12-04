import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_fhenix_encrypted_compute_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_fhenix_encrypted_computeMint st amt val = none := by
  simp [qmoosa_fhenix_encrypted_computeMint, hLock]

theorem qmoosa_fhenix_encrypted_compute_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_fhenix_encrypted_computeUnitCostWei) : qmoosa_fhenix_encrypted_computeMint st amt val = none := by
  unfold qmoosa_fhenix_encrypted_computeMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_fhenix_encrypted_compute_zero_owner_rejected (st : ContractState) :
    qmoosa_fhenix_encrypted_computeAcceptOwner st 0 = none := by
  simp [qmoosa_fhenix_encrypted_computeAcceptOwner]
end LeanVerify
