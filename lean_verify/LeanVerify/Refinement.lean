import LeanVerify.Correctness
namespace LeanVerify
def frodoxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (frodoxMint frodoxInit 2 (2 * frodoxUnitCostWei)).isSome = true := by decide
example : frodoxMint { frodoxInit with locked := 2 } 1 frodoxUnitCostWei = none := by decide
example : frodoxAcceptOwner frodoxInit 0 = none := by decide
end LeanVerify
