import LeanVerify.Invariants
namespace LeanVerify
theorem evmcore_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evmcore_lensMint st amt val = none := by
  simp [evmcore_lensMint, hLock]

theorem evmcore_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evmcore_lensUnitCostWei) : evmcore_lensMint st amt val = none := by
  unfold evmcore_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem evmcore_lens_zero_owner_rejected (st : ContractState) :
    evmcore_lensAcceptOwner st 0 = none := by
  simp [evmcore_lensAcceptOwner]
end LeanVerify
