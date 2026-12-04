import LeanVerify.Invariants
namespace LeanVerify
theorem frodox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : frodoxMint st amt val = none := by
  simp [frodoxMint, hLock]

theorem frodox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * frodoxUnitCostWei) : frodoxMint st amt val = none := by
  unfold frodoxMint
  simp [Nat.not_le_of_lt hUnder]

theorem frodox_zero_owner_rejected (st : ContractState) :
    frodoxAcceptOwner st 0 = none := by
  simp [frodoxAcceptOwner]
end LeanVerify
