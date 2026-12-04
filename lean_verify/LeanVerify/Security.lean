import LeanVerify.Invariants
namespace LeanVerify
theorem passgx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : passgxMint st amt val = none := by
  simp [passgxMint, hLock]

theorem passgx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * passgxUnitCostWei) : passgxMint st amt val = none := by
  unfold passgxMint
  simp [Nat.not_le_of_lt hUnder]

theorem passgx_zero_owner_rejected (st : ContractState) :
    passgxAcceptOwner st 0 = none := by
  simp [passgxAcceptOwner]
end LeanVerify
