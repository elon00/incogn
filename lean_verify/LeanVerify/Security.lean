import LeanVerify.Invariants
namespace LeanVerify
theorem incogn_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : incognMint st amt val = none := by
  simp [incognMint, hLock]

theorem incogn_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * incognUnitCostWei) : incognMint st amt val = none := by
  unfold incognMint
  simp [Nat.not_le_of_lt hUnder]

theorem incogn_zero_owner_rejected (st : ContractState) :
    incognAcceptOwner st 0 = none := by
  simp [incognAcceptOwner]
end LeanVerify
