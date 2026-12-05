import LeanVerify.Invariants
namespace LeanVerify
theorem idgate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : idgate_kitMint st amt val = none := by
  simp [idgate_kitMint, hLock]

theorem idgate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * idgate_kitUnitCostWei) : idgate_kitMint st amt val = none := by
  unfold idgate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem idgate_kit_zero_owner_rejected (st : ContractState) :
    idgate_kitAcceptOwner st 0 = none := by
  simp [idgate_kitAcceptOwner]
end LeanVerify
