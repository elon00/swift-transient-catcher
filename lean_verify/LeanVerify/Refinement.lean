import LeanVerify.Correctness
namespace LeanVerify
def swift_transient_catcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swift_transient_catcherMint swift_transient_catcherInit 2 (2 * swift_transient_catcherUnitCostWei)).isSome = true := by decide
example : swift_transient_catcherMint { swift_transient_catcherInit with locked := 2 } 1 swift_transient_catcherUnitCostWei = none := by decide
example : swift_transient_catcherAcceptOwner swift_transient_catcherInit 0 = none := by decide
end LeanVerify
