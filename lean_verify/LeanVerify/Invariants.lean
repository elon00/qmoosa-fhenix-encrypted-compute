import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_fhenix_encrypted_computeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_fhenix_encrypted_computeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
