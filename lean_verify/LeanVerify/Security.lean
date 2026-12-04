import LeanVerify.Invariants
namespace LeanVerify
theorem strikez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strikezMint st amt val = none := by
  simp [strikezMint, hLock]

theorem strikez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strikezUnitCostWei) : strikezMint st amt val = none := by
  unfold strikezMint
  simp [Nat.not_le_of_lt hUnder]

theorem strikez_zero_owner_rejected (st : ContractState) :
    strikezAcceptOwner st 0 = none := by
  simp [strikezAcceptOwner]
end LeanVerify
