import LeanVerify.Invariants
namespace LeanVerify
theorem niccolo_machiavelli_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : niccolo_machiavelli_aiMint st amt val = none := by
  simp [niccolo_machiavelli_aiMint, hLock]

theorem niccolo_machiavelli_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * niccolo_machiavelli_aiUnitCostWei) : niccolo_machiavelli_aiMint st amt val = none := by
  unfold niccolo_machiavelli_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem niccolo_machiavelli_ai_zero_owner_rejected (st : ContractState) :
    niccolo_machiavelli_aiAcceptOwner st 0 = none := by
  simp [niccolo_machiavelli_aiAcceptOwner]
end LeanVerify
