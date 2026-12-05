import LeanVerify.Correctness
namespace LeanVerify
def evmcore_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evmcore_lensMint evmcore_lensInit 2 (2 * evmcore_lensUnitCostWei)).isSome = true := by decide
example : evmcore_lensMint { evmcore_lensInit with locked := 2 } 1 evmcore_lensUnitCostWei = none := by decide
example : evmcore_lensAcceptOwner evmcore_lensInit 0 = none := by decide
end LeanVerify
