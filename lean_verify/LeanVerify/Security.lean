import LeanVerify.Invariants
namespace LeanVerify
theorem soulx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soulx_lensMint st amt val = none := by
  simp [soulx_lensMint, hLock]

theorem soulx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soulx_lensUnitCostWei) : soulx_lensMint st amt val = none := by
  unfold soulx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem soulx_lens_zero_owner_rejected (st : ContractState) :
    soulx_lensAcceptOwner st 0 = none := by
  simp [soulx_lensAcceptOwner]
end LeanVerify
