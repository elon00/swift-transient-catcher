import LeanVerify.Invariants
namespace LeanVerify
theorem swift_transient_catcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swift_transient_catcherMint st amt val = none := by
  simp [swift_transient_catcherMint, hLock]

theorem swift_transient_catcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swift_transient_catcherUnitCostWei) : swift_transient_catcherMint st amt val = none := by
  unfold swift_transient_catcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem swift_transient_catcher_zero_owner_rejected (st : ContractState) :
    swift_transient_catcherAcceptOwner st 0 = none := by
  simp [swift_transient_catcherAcceptOwner]
end LeanVerify
