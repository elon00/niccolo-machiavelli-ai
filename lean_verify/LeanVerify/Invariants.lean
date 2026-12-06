import LeanVerify.Transitions
namespace LeanVerify
def niccolo_machiavelli_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= niccolo_machiavelli_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
