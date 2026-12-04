import LeanVerify.Invariants
namespace LeanVerify
theorem newton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : newtonMint st amt val = none := by
  simp [newtonMint, hLock]

theorem newton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * newtonUnitCostWei) : newtonMint st amt val = none := by
  unfold newtonMint
  simp [Nat.not_le_of_lt hUnder]

theorem newton_zero_owner_rejected (st : ContractState) :
    newtonAcceptOwner st 0 = none := by
  simp [newtonAcceptOwner]
end LeanVerify
