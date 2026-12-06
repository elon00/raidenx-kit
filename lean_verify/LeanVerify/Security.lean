import LeanVerify.Invariants
namespace LeanVerify
theorem raidenx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidenx_kitMint st amt val = none := by
  simp [raidenx_kitMint, hLock]

theorem raidenx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidenx_kitUnitCostWei) : raidenx_kitMint st amt val = none := by
  unfold raidenx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem raidenx_kit_zero_owner_rejected (st : ContractState) :
    raidenx_kitAcceptOwner st 0 = none := by
  simp [raidenx_kitAcceptOwner]
end LeanVerify
