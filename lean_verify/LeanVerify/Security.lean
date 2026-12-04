import LeanVerify.Invariants
namespace LeanVerify
theorem assetmesh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetmeshMint st amt val = none := by
  simp [assetmeshMint, hLock]

theorem assetmesh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetmeshUnitCostWei) : assetmeshMint st amt val = none := by
  unfold assetmeshMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetmesh_zero_owner_rejected (st : ContractState) :
    assetmeshAcceptOwner st 0 = none := by
  simp [assetmeshAcceptOwner]
end LeanVerify
