-- Grounded in qmoosa-rwa-commodities-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_commodities_testsUnitCostWei : Nat := 100000
def qmoosa_rwa_commodities_testsMaxCap : Nat := 10000
def qmoosa_rwa_commodities_testsDecimals : Nat := 18
inductive QmoosaRwaCommoditiesTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
