import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_commodities_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_commodities_testsMint st amt val = none := by
  simp [qmoosa_rwa_commodities_testsMint, hLock]

theorem qmoosa_rwa_commodities_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_commodities_testsUnitCostWei) : qmoosa_rwa_commodities_testsMint st amt val = none := by
  unfold qmoosa_rwa_commodities_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_commodities_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_commodities_testsAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_commodities_testsAcceptOwner]
end LeanVerify
