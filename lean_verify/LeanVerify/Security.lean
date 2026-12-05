import LeanVerify.Invariants
namespace LeanVerify
theorem fanx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fanx_runMint st amt val = none := by
  simp [fanx_runMint, hLock]

theorem fanx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fanx_runUnitCostWei) : fanx_runMint st amt val = none := by
  unfold fanx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem fanx_run_zero_owner_rejected (st : ContractState) :
    fanx_runAcceptOwner st 0 = none := by
  simp [fanx_runAcceptOwner]
end LeanVerify
